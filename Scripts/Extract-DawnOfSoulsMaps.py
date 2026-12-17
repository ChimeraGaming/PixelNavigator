"""Extract Final Fantasy I maps from a user-supplied Dawn of Souls GBA ROM."""

from __future__ import annotations

import argparse
import hashlib
import json
import struct
from pathlib import Path

from PIL import Image


# Base maps, indexed by the native field map ID. The table at 0x1D6908
# contains feature chunks and must never be indexed as a field atlas.
MAP_RECORDS = 0x21F274
MAP_RECORD_SIZE = 32
TILESETS = 0x21DC54
MAP_COUNT = 212
TILESET_COUNT = 60


def pointer(data: bytes, offset: int) -> int:
    address = struct.unpack_from("<I", data, offset)[0]
    if not 0x08000000 <= address < 0x08000000 + len(data):
        raise ValueError(f"Invalid ROM pointer at {offset:06X}: {address:08X}")
    return address - 0x08000000


def decompress(data: bytes, offset: int) -> bytes:
    if data[offset] != 0x10:
        raise ValueError(f"Expected GBA LZ77 stream at {offset:06X}")
    size = int.from_bytes(data[offset + 1:offset + 4], "little")
    result = bytearray()
    source = offset + 4
    while len(result) < size:
        flags = data[source]
        source += 1
        for bit in range(8):
            if len(result) >= size:
                break
            if flags & (0x80 >> bit):
                first, second = data[source:source + 2]
                source += 2
                count = (first >> 4) + 3
                distance = (((first & 15) << 8) | second) + 1
                if distance > len(result):
                    raise ValueError(f"Invalid LZ77 backreference at {offset:06X}")
                for _ in range(count):
                    result.append(result[-distance])
            else:
                result.append(data[source])
                source += 1
    return bytes(result[:size])


def palette_colors(data: bytes, offset: int) -> list[tuple[int, int, int, int]]:
    count = struct.unpack_from("<I", data, offset + 4)[0]
    if count > 256:
        raise ValueError(f"Invalid palette at {offset:06X}")
    colors = []
    for index in range(count):
        value = struct.unpack_from("<H", data, offset + 8 + index * 2)[0]
        colors.append(tuple((((value >> shift) & 31) << 3) |
                            (((value >> shift) & 31) >> 2)
                            for shift in (0, 5, 10)) + (255,))
    return colors


def render_map(data: bytes, map_id: int, alternate: bool = False,
               tile_remap: tuple[int, ...] | None = None) -> Image.Image:
    if not 0 <= map_id < MAP_COUNT:
        raise ValueError(f"Invalid field map ID: {map_id}")
    map_offset = pointer(data, MAP_RECORDS + map_id * MAP_RECORD_SIZE)
    layout = decompress(data, map_offset)
    width, height = struct.unpack_from("<HH", layout, 4)
    if not 1 <= width <= 512 or not 1 <= height <= 512 or len(layout) != ((8 + width * height * 2 + 3) & ~3):
        raise ValueError(f"Unexpected map dimensions for map {map_id}")
    tileset_id = struct.unpack_from("<I", data, MAP_RECORDS + map_id * MAP_RECORD_SIZE + 4)[0]
    if not 0 <= tileset_id < TILESET_COUNT:
        raise ValueError(f"Invalid tileset ID: {tileset_id}")
    tileset = TILESETS + tileset_id * 36
    tsa = decompress(data, pointer(data, tileset))
    graphics = decompress(data, pointer(data, tileset + 4))
    colors = palette_colors(data, pointer(data, tileset + (12 if alternate else 8)))
    if len(tsa) != 8204 or graphics[6] not in (0, 1):
        raise ValueError("Invalid terrain resource header")
    eight_bit = bool(graphics[6])
    metatiles = {}
    image = Image.new("RGBA", (width * 16, height * 16), colors[0])
    pixels = image.load()
    for y in range(height):
        for x in range(width):
            tile_id = struct.unpack_from("<H", layout, 8 + (y * width + x) * 2)[0]
            if tile_remap is not None:
                if tile_id >= len(tile_remap):
                    raise ValueError(f"Metatile {tile_id} exceeds native remap table")
                tile_id = tile_remap[tile_id]
            cache_key = (tile_id, alternate)
            if cache_key in metatiles:
                image.paste(metatiles[cache_key], (x * 16, y * 16))
                continue
            index = tile_id & 0x3FF
            base = 12 + ((index >> 4) * 256) + ((index & 15) * 4)
            if alternate:
                base += 0x1000
            if base + 0xC2 >= len(tsa):
                raise ValueError(f"Metatile {tile_id} exceeds TSA data")
            for layer in (0, 0x40):
                for tile_y in range(2):
                    for tile_x in range(2):
                        entry = struct.unpack_from(
                            "<H", tsa, base + layer + tile_y * 0x80 + tile_x * 2
                        )[0]
                        graphic_index = entry & 1023
                        # The native renderer reserves the final VRAM tile as blank.
                        if graphic_index == 1023:
                            continue
                        color_bank = (entry >> 12) & 15
                        for py in range(8):
                            for px in range(8):
                                sx = 7 - px if entry & 0x400 else px
                                sy = 7 - py if entry & 0x800 else py
                                graphic_offset = (8 + graphic_index * 64 + sy * 8 + sx
                                                  if eight_bit else
                                                  8 + graphic_index * 32 + sy * 4 + sx // 2)
                                if graphic_offset >= len(graphics):
                                    raise ValueError(f"Graphic {graphic_index} exceeds tile data")
                                pixel_index = (graphics[graphic_offset] if eight_bit else
                                               (graphics[graphic_offset] >> (4 * (sx & 1))) & 15)
                                if layer and pixel_index == 0:
                                    continue
                                palette_index = pixel_index if eight_bit else color_bank * 16 + pixel_index
                                if palette_index >= len(colors):
                                    raise ValueError(f"Palette index {palette_index} exceeds palette")
                                if palette_index < len(colors):
                                    pixels[x * 16 + tile_x * 8 + px,
                                           y * 16 + tile_y * 8 + py] = colors[palette_index]
            metatiles[cache_key] = image.crop((x * 16, y * 16, x * 16 + 16, y * 16 + 16))
    return image


def map_features(data: bytes, map_id: int) -> list[dict]:
    """Read the native variable-length feature list without guessing event effects."""
    offset = pointer(data, 0x1E4F40 + map_id * 4)
    records = []
    sizes = {0: 10, 1: 8, 2: 16, 3: 8, 4: 8, 5: 8}
    for _ in range(4096):
        kind = struct.unpack_from("<H", data, offset)[0]
        if kind == 0xFFFF:
            return records
        if kind not in sizes:
            raise ValueError(f"Unknown map feature type {kind} at {offset:06X}")
        size = sizes[kind]
        record = {"type": kind, "romOffset": offset,
                  "raw": data[offset:offset + size].hex()}
        if kind == 2:
            record.update({
                "slot": sum(r["type"] == 2 for r in records),
                "scriptId": struct.unpack_from("<H", data, offset + 2)[0],
                "spawnX": struct.unpack_from("<h", data, offset + 4)[0] * 16 + 8,
                "spawnY": struct.unpack_from("<h", data, offset + 6)[0] * 16 + 8,
                "spriteId": data[offset + 8],
            })
        records.append(record)
        offset += size
    raise ValueError("Unterminated map feature list")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--map", type=int)
    parser.add_argument("--alternate", action="store_true")
    args = parser.parse_args()
    data = args.rom.read_bytes()
    if data[0xA0:0xA8] != b"FF1&2DAW":
        raise SystemExit("This is not a Final Fantasy I & II: Dawn of Souls ROM")
    args.output.mkdir(parents=True, exist_ok=True)
    ids = [args.map] if args.map is not None else range(MAP_COUNT)
    rendered = 0
    catalog = {}
    for map_id in ids:
        try:
            image = render_map(data, map_id, args.alternate)
        except ValueError as error:
            raise ValueError(f"Map {map_id}: {error}") from error
        image.save(args.output / f"ff1_{map_id:03d}.png")
        rendered += 1
        record = MAP_RECORDS + map_id * MAP_RECORD_SIZE
        catalog[str(map_id)] = {
            "file": f"ff1_{map_id:03d}.png", "width": image.width,
            "height": image.height, "layoutOffset": pointer(data, record),
            "tilesetId": struct.unpack_from("<I", data, record + 4)[0],
            "features": map_features(data, map_id),
            "name": "Cornelia" if map_id == 58 else ("World map" if map_id == 0 else f"Area {map_id}"),
        }
    (args.output / "catalog.json").write_text(json.dumps({
        "romSha256": hashlib.sha256(data).hexdigest(), "tileSize": 16,
        "content": "Base terrain only; actors and item state are separate.",
        "maps": catalog,
    }, indent=2) + "\n")
    print(f"ROM SHA256: {hashlib.sha256(data).hexdigest()}")
    print(f"Rendered {rendered} of {len(ids)} FF1 base terrain records")


if __name__ == "__main__":
    main()
