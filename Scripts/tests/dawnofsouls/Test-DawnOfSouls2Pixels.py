"""Compare FF2 field/world terrain with preserved native video and uploaded OAM.

World graphics and colors come from the capture, independently checking the ROM
world grid, mapping tables, TSA, layer order and display camera. Normal terrain
comes from the packaged original map image. Uploaded OAM avoids comparing the
next queued actor frame with the previous displayed frame.
"""
import argparse
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image


def word(data, offset):
    return struct.unpack_from("<I", data, offset)[0]


def render_oam(vram, palette, oam, display_control):
    assert display_control & 0x40, "This audit requires native one-dimensional OBJ tile mapping"
    layer = np.zeros((160, 240, 4), dtype=np.uint16)
    dimensions = (((8, 8), (16, 16), (32, 32), (64, 64)),
                  ((16, 8), (32, 8), (32, 16), (64, 32)),
                  ((8, 16), (8, 32), (16, 32), (32, 64)))
    # Lower OAM indices win when pieces overlap at the same native priority.
    for index in reversed(range(128)):
        attr0, attr1, attr2, unused = struct.unpack_from("<4H", oam, index * 8)
        if attr0 & 0x300 == 0x200:
            continue
        assert not attr0 & 0x3F00, "Unsupported affine, blended, mosaic or 8bpp OBJ in fixture"
        shape = attr0 >> 14
        assert shape < 3
        width, height = dimensions[shape][attr1 >> 14]
        left, top = attr1 & 511, attr0 & 255
        if left >= 256:
            left -= 512
        if top >= 160:
            top -= 256
        tile, bank = attr2 & 1023, 256 + (attr2 >> 12) * 16
        for y in range(height):
            for x in range(width):
                sx = width - 1 - x if attr1 & 0x1000 else x
                sy = height - 1 - y if attr1 & 0x2000 else y
                graphic = tile + (sy // 8) * (width // 8) + sx // 8
                value = vram[0x10000 + graphic * 32 + (sy & 7) * 4 + (sx & 7) // 2]
                value = (value >> ((sx & 1) * 4)) & 15
                if value and 0 <= left + x < 240 and 0 <= top + y < 160:
                    priority = (attr2 >> 10) & 3
                    previous = layer[top + y, left + x, 3]
                    if previous and priority > (previous >> 1):
                        continue
                    layer[top + y, left + x, :3] = palette[bank + value]
                    layer[top + y, left + x, 3] = 1 | (priority << 1)
    return layer


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("capture", type=Path, help="Capture prefix without suffix")
    parser.add_argument("--terrain", type=Path, help="Original normal-map PNG; omitted for world map 0")
    parser.add_argument("--world-image", type=Path, help="ROM-derived world PNG for a static, nonanimated pixel audit")
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()
    prefix = str(args.capture)
    rom = args.rom.read_bytes()
    ram = Path(prefix + "-ewram.bin").read_bytes()
    vram = Path(prefix + "-vram.bin").read_bytes()
    io = Path(prefix + "-io.bin").read_bytes()
    oam = Path(prefix + "-oam.bin").read_bytes()
    palette_bytes = Path(prefix + "-palette.bin").read_bytes()
    colors = np.array([tuple((value >> shift) & 31 for shift in (0, 5, 10))
                       for value in struct.unpack("<512H", palette_bytes)], dtype=np.uint16)
    allocation = word(ram, 0x1F1C) - 0x02000000
    field = word(ram, allocation + 16) - 0x02000000
    map_id = struct.unpack_from("<H", ram, field + 0x14DB6)[0]
    camera = struct.unpack_from("<ii", ram, field + 0x14D90)
    scroll = struct.unpack_from("<HH", io, 0x18)
    # Queued camera/actors can be one update ahead of the uploaded display state.
    displayed = tuple(value + ((upload - value + 128) % 256 - 128)
                      for value, upload in zip(camera, scroll))
    expected = np.empty((160, 240, 3), dtype=np.uint16)
    expected[:] = colors[0]
    static_world = np.ones((160, 240), dtype=bool)
    animated_graphics = (set(range(22, 32)) | set(range(54, 64)) | set(range(86, 90))
                         | set(range(92, 96)) | set(range(118, 122)) | set(range(124, 128)),
                         set(range(247, 255)))
    if map_id == 0:
        assert args.terrain is None
        assert struct.unpack_from("<H", io, 0xC)[0] & 0x80
        assert struct.unpack_from("<H", io, 0xE)[0] & 0x80
        for y in range(160):
            for x in range(240):
                wx, wy = (displayed[0] + x) & 4095, (displayed[1] + y) & 4095
                cell = struct.unpack_from("<H", rom, 0x8A89F8 + ((wy // 16) * 256 + wx // 16) * 2)[0]
                corner = ((wy // 8) & 1) * 2 + ((wx // 8) & 1)
                for bank, value, table, base in ((0, cell >> 8, 0x25239C, 0), (1, cell & 255, 0x252468, 0x4000)):
                    tile = struct.unpack_from("<H", rom, table + value * 2)[0]
                    graphic = rom[0x88CC10 + tile * 4 + corner]
                    color = vram[base + graphic * 64 + (wy & 7) * 8 + (wx & 7)]
                    dynamic = graphic in animated_graphics[bank]
                    if color or dynamic:
                        static_world[y, x] = not dynamic and color not in (12, 13, 14)
                    if color:
                        expected[y, x] = colors[color]
        terrain_source = "ROM grid/mappings/TSA with native uploaded 8bpp VRAM and palette"
    else:
        assert args.terrain is not None, "Supply the extracted normal-map PNG"
        terrain = np.array(Image.open(args.terrain).convert("RGB"), dtype=np.uint16)
        ys = (np.arange(160) + displayed[1]) % terrain.shape[0]
        xs = (np.arange(240) + displayed[0]) % terrain.shape[1]
        expected = (terrain[ys[:, None], xs[None, :]] * 31 + 127) // 255
        terrain_source = str(args.terrain)
    core = np.array(Image.open(prefix + ".png").convert("RGB"), dtype=np.uint16)
    native = (core * 31 + 127) // 255
    # The local core publishes RGB565; recover the original five-bit green.
    native[:, :, 1] = ((core[:, :, 1] * 63 + 127) // 255) >> 1
    oam_layer = render_oam(vram, colors, oam, struct.unpack_from("<H", io)[0])
    oam_mask = oam_layer[:, :, 3] != 0
    terrain_equal = (expected == native).all(axis=2)
    visible_oam = oam_mask.copy()
    if map_id != 0:
        control = struct.unpack_from("<H", io, 0xC)[0]
        assert not control & 0xC080, "This normal-field audit requires the native 32x32 4bpp BG2 plane"
        char_base, map_base = ((control >> 2) & 3) * 0x4000, ((control >> 8) & 31) * 0x800
        for y, x in zip(*np.where(oam_mask)):
            wx, wy = (int(x) + scroll[0]) & 255, (int(y) + scroll[1]) & 255
            entry = struct.unpack_from("<H", vram, map_base + ((wy // 8) * 32 + wx // 8) * 2)[0]
            sx = 7 - (wx & 7) if entry & 0x400 else wx & 7
            sy = 7 - (wy & 7) if entry & 0x800 else wy & 7
            value = vram[char_base + (entry & 1023) * 32 + sy * 4 + sx // 2]
            value = (value >> ((sx & 1) * 4)) & 15
            if value and (control & 3) < (oam_layer[y, x, 3] >> 1):
                visible_oam[y, x] = False
    expected[visible_oam] = oam_layer[:, :, :3][visible_oam]
    equal = (expected == native).all(axis=2)
    report = {"capture": prefix, "mapId": map_id, "queuedCamera": list(camera),
              "displayedCamera": list(displayed), "terrainSource": terrain_source,
              "terrainPixels": int((~oam_mask).sum()),
              "matchedTerrainPixels": int((terrain_equal & ~oam_mask).sum()),
              "uploadedOamPixels": int(oam_mask.sum()), "oamPixelsBehindForeground": int((oam_mask & ~visible_oam).sum()), "comparedPixels": 38400,
              "matchedPixels": int(equal.sum()), "differentPixels": int((~equal).sum())}
    if args.world_image:
        assert map_id == 0
        world = np.array(Image.open(args.world_image).convert("RGB"), dtype=np.uint16)
        ys = (np.arange(160) + displayed[1]) % 4096
        xs = (np.arange(240) + displayed[0]) % 4096
        static_expected = (world[ys[:, None], xs[None, :]] * 31 + 127) // 255
        static_valid = static_world & ~oam_mask
        static_equal = (static_expected == native).all(axis=2)
        report["staticWorldAsset"] = str(args.world_image)
        report["comparedStaticAssetPixels"] = int(static_valid.sum())
        report["matchedStaticAssetPixels"] = int((static_equal & static_valid).sum())
        report["differentStaticAssetPixels"] = int((~static_equal & static_valid).sum())
        report["excludedAnimatedGraphicIds"] = [sorted(values) for values in animated_graphics]
        report["excludedAnimatedPaletteIndices"] = [12, 13, 14]
        assert static_equal[static_valid].all(), "Static original world PNG differs from native video"
    if args.report:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(json.dumps(report, indent=2) + "\n")
        Image.fromarray(((expected * 255 + 15) // 31).astype(np.uint8)).save(args.report.with_suffix(".png"))
    print(json.dumps(report))
    assert equal.all(), "FF2 reconstructed terrain/OAM differs from native video"


if __name__ == "__main__":
    main()
