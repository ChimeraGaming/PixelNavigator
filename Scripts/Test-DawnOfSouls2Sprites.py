"""Audit FF2 indexed frame coverage and original colors against a native field capture."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("sprites", type=Path)
parser.add_argument("--capture", type=Path)
parser.add_argument("--report", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
catalog = json.loads((args.sprites / "catalog.json").read_text())
assert catalog["romSha256"] == hashlib.sha256(rom).hexdigest()
assert set(catalog["sprites"]) == {str(index) for index in range(110)}
assert catalog["sprites"]["99"]["externalGraphics"] and not catalog["sprites"]["99"]["frames"]
count = 0
for record in catalog["sprites"].values():
    for frame in record["frames"].values():
        assert frame["indexed"]
        files = set(frame.get("variantFiles", {"0": frame["file"]}).values())
        if record.get("worldObject"):
            assert set(frame["variantFiles"]) == {"0", "1", "2", "3"}
        for filename in files:
            image = Image.open(args.sprites / filename)
            pixels = np.array(image)
            assert image.mode == "RGBA" and image.size == (frame["width"], frame["height"])
            assert pixels[:, :, 0].max() <= (79 if record.get("worldObject") else 15)
            assert not pixels[:, :, 1:3].any()
            assert set(np.unique(pixels[:, :, 3])) <= {0, 255}
            assert ((pixels[:, :, 0] & 15)[pixels[:, :, 3] != 0] != 0).all()
        count += 1
references = set()
for map_id in range(393):
    index = struct.unpack_from("<H", rom, 0x24A2A8 + map_id * 84 + 0x4E)[0]
    pointer, size, zero = struct.unpack_from("<IHH", rom, 0x243528 + index * 8)
    for slot in range(size):
        value = rom[pointer - 0x08000000 + slot * 20]
        if value != 255:
            references.add(value)
assert 99 not in references and all(catalog["sprites"][str(value)]["frames"] for value in references)
report = {"sprites": 110, "worldObjectKinds": 10, "indexedFrames": count, "referencedSpriteIds": sorted(references),
          "reservedUnreferencedGraphicsIds": [99]}
if args.capture:
    prefix = str(args.capture)
    ram = Path(prefix + "-ewram.bin").read_bytes()
    palette = Path(prefix + "-palette.bin").read_bytes()[512:]
    core = np.array(Image.open(prefix + ".png").convert("RGB"))
    # The copied capture exposes the FF2 field pointer through its game object.
    allocation = struct.unpack_from("<I", ram, 0x1F1C)[0] - 0x02000000
    field = struct.unpack_from("<I", ram, allocation + 16)[0] - 0x02000000
    state = struct.unpack_from("<I", ram, field + 0x1562C)[0] - 0x02000000
    camera_x, camera_y = struct.unpack_from("<ii", ram, field + 0x14D90)
    layer = Image.new("RGBA", (240, 160))
    actors = []
    for slot in range(24):
        at = state + 0x44 + slot * 0x34
        sprite_id = struct.unpack_from("<H", ram, at)[0]
        if sprite_id in (255, 65535) or not ram[at + 4] & 1:
            continue
        address = f"{struct.unpack_from('<I', ram, field + 0x8490 + slot * 32 + 12)[0]:08x}"
        frame = catalog["sprites"][str(sprite_id)]["frames"][address]
        indices = np.array(Image.open(args.sprites / frame["file"]))
        colors = []
        for value in struct.unpack_from("<16H", palette, ram[at + 0x2F] * 32):
            colors.append(tuple((((value >> shift) & 31) << 3) | (((value >> shift) & 31) >> 2) for shift in (0, 5, 10)) + (255,))
        pixels = np.array(colors, dtype=np.uint8)[indices[:, :, 0]]
        pixels[:, :, 3] = indices[:, :, 3]
        x, y = struct.unpack_from("<HH", ram, at + 0xE)
        ox, oy = struct.unpack_from("<hh", ram, at + 0x1C)
        x, y = (x >> 4) + 8 + ox, (y >> 4) + 5 + oy
        layer.alpha_composite(Image.fromarray(pixels), (x - camera_x + frame["offsetX"], y - camera_y + frame["offsetY"]))
        actors.append({"slot": slot, "spriteId": sprite_id, "frame": address, "paletteBank": ram[at + 0x2F]})
    expected = np.array(layer)
    valid = expected[:, :, 3] != 0
    source = ((expected[:, :, :3].astype(np.uint16) * 31 + 127) // 255)
    native = ((core.astype(np.uint16) * 31 + 127) // 255)
    native[:, :, 1] = (((core[:, :, 1].astype(np.uint16) * 63 + 127) // 255) >> 1)
    equal = (source == native).all(axis=2)
    report["capture"] = {"actors": actors, "comparedSpritePixels": int(valid.sum()),
                         "matchedSpritePixels": int((valid & equal).sum()),
                         "differentSpritePixels": int((valid & ~equal).sum())}
    assert equal[valid].all(), "Indexed FF2 actor pixels differ from native video"
    if struct.unpack_from("<H", ram, field + 0x14DB6)[0] == 0:
        spec = importlib.util.spec_from_file_location("extractor", Path(__file__).with_name("Extract-DawnOfSouls2Sprites.py"))
        extractor = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(extractor)
        spec = importlib.util.spec_from_file_location("ff2", Path(__file__).parent / "tests/dawnofsouls/Probe-DawnOfSoulsFF2.py")
        ff2 = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(ff2)
        global_state = struct.unpack_from("<I", ram, field + 0x15628)[0] - 0x02000000
        story = struct.unpack_from("<H", ram, global_state + 0x4C4)[0]
        profile = int(bool(story & 0x20)) | (int(bool(story & 0x40)) << 1)
        graphics = extractor.world_graphics(rom, ff2.NativeCodec(rom), profile)
        uploaded = Path(prefix + "-vram.bin").read_bytes()[0x10000:0x11800]
        assert graphics == uploaded, "Original world-object resources differ from native uploaded OBJ graphics"
        report["capture"]["worldObjectProfile"] = profile
        report["capture"]["nativeWorldObjUploadBytesMatched"] = len(graphics)
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report))
