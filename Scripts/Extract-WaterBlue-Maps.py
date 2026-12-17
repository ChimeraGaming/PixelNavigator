"""Extract Water Blue v1.4ml map pictures from the verified ROM."""

import argparse
import hashlib
import io
import json
import struct
from collections import Counter, defaultdict
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM_PATH = ROOT / "build/azul_agua_beta1.4ml.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_water_blue/v1.4ml/pokemon_water_blue_maps_v1.4ml.zip"
ROM_SHA256 = "b1a3e543dfdbd41997e6ffd9c76fb1ed883a1b5c44a09e2e2dba2751bbde6877"
GROUP_TABLE = 0xA0BD04
GROUP_COUNT = 44
PRIMARY_METATILES = 0x280
METATILE_BYTES = 24
METATILE_LAYERS = 3


class Rom:
    def __init__(self, data):
        self.data = data

    def u16(self, at):
        return struct.unpack_from("<H", self.data, at)[0]

    def u32(self, at):
        return struct.unpack_from("<I", self.data, at)[0]

    def ptr(self, at):
        value = self.u32(at) - 0x08000000
        if not 0 <= value < len(self.data):
            raise ValueError(f"Invalid pointer at {at:X}")
        return value


def decompress(data, at):
    if data[at] != 0x10:
        raise ValueError(f"Not LZ77 at {at:X}")
    expected = int.from_bytes(data[at + 1:at + 4], "little")
    output = bytearray()
    pos = at + 4
    while len(output) < expected:
        flags = data[pos]
        pos += 1
        for bit in range(7, -1, -1):
            if flags & (1 << bit):
                a, b = data[pos:pos + 2]
                pos += 2
                length = (a >> 4) + 3
                distance = ((a & 15) << 8 | b) + 1
                if distance > len(output):
                    raise ValueError(f"Invalid LZ77 displacement at {at:X}")
                for _ in range(length):
                    output.append(output[-distance])
            else:
                output.append(data[pos])
                pos += 1
            if len(output) >= expected:
                break
    return bytes(output)


def palette(rom, primary, secondary):
    result = []
    for index in range(16):
        source = primary if index < 7 else secondary
        at = rom.ptr(source + 8) + index * 32
        colors = []
        for color in range(16):
            value = rom.u16(at + color * 2)
            colors.append(((value & 31) * 255 // 31,
                           ((value >> 5) & 31) * 255 // 31,
                           ((value >> 10) & 31) * 255 // 31))
        result.append(colors)
    return result


def graphics(rom, tileset, default_count):
    at = rom.ptr(tileset + 4)
    if rom.data[tileset] == 1:
        return decompress(rom.data, at)
    return rom.data[at:at + default_count * 32]


def build_tiles(rom, primary, secondary):
    first = graphics(rom, primary, 640)
    second = graphics(rom, secondary, 384)
    colors = palette(rom, primary, secondary)
    first_count = len(first) // 32
    output = []
    for raw in (first, second):
        for at in range(0, len(raw) - 31, 32):
            pixels = []
            for value in raw[at:at + 32]:
                pixels.extend((value & 15, value >> 4))
            output.append(pixels)
    return output, colors, first_count


def render_map(rom, layout, tile_cache):
    width, height = rom.u32(layout), rom.u32(layout + 4)
    if not 1 <= width <= 256 or not 1 <= height <= 256 or width * height > 20000:
        raise ValueError(f"Invalid map size at {layout:X}")
    primary, secondary = rom.ptr(layout + 16), rom.ptr(layout + 20)
    key = (primary, secondary)
    if key not in tile_cache:
        tile_cache[key] = build_tiles(rom, primary, secondary)
    tiles, colors, primary_count = tile_cache[key]
    map_at = rom.ptr(layout + 12)
    output = Image.new("RGB", (width * 16, height * 16))
    pixels = output.load()
    output.paste(colors[0][0], (0, 0, width * 16, height * 16))

    for my in range(height):
        for mx in range(width):
            metatile = rom.u16(map_at + (my * width + mx) * 2) & 0x3ff
            tileset = primary if metatile < PRIMARY_METATILES else secondary
            index = metatile if tileset == primary else metatile - PRIMARY_METATILES
            base = rom.ptr(tileset + 12) + index * METATILE_BYTES
            for layer in range(METATILE_LAYERS):
                for part in range(4):
                    entry = rom.u16(base + (layer * 4 + part) * 2)
                    tile_id = entry & 0x3ff
                    if tile_id >= len(tiles):
                        continue
                    color_set = colors[(entry >> 12) & 15]
                    flip_x = bool(entry & 0x400)
                    flip_y = bool(entry & 0x800)
                    tile = tiles[tile_id]
                    x0 = mx * 16 + part % 2 * 8
                    y0 = my * 16 + part // 2 * 8
                    for dy in range(8):
                        sy = 7 - dy if flip_y else dy
                        for dx in range(8):
                            sx = 7 - dx if flip_x else dx
                            color = tile[sy * 8 + sx]
                            if color != 0:
                                pixels[x0 + dx, y0 + dy] = color_set[color]
    return output


def maps(rom):
    starts = [rom.ptr(GROUP_TABLE + group * 4) for group in range(GROUP_COUNT)]
    for group, start in enumerate(starts):
        end = starts[group + 1] if group + 1 < len(starts) else GROUP_TABLE
        if end < start or (end - start) % 4:
            raise ValueError(f"Invalid map group {group}")
        for number in range((end - start) // 4):
            header = rom.ptr(start + number * 4)
            yield group, number, header, rom.ptr(header)


def object_catalog(rom, entries):
    result = {}
    for group, number, header, layout in entries:
        events = rom.ptr(header + 4)
        count = rom.data[events]
        if count > 80:
            raise ValueError(f"Invalid object count in map {group}:{number}")
        objects = []
        if count:
            start = rom.ptr(events + 4)
            width, height = rom.u32(layout), rom.u32(layout + 4)
            for index in range(count):
                at = start + index * 24
                x, y = struct.unpack_from("<hh", rom.data, at + 4)
                if not -20 <= x <= width + 20 or not -20 <= y <= height + 20:
                    raise ValueError(f"Invalid object position in map {group}:{number}")
                objects.append({
                    "localId": rom.data[at],
                    "graphicsId": (rom.data[at + 1] if globals().get("GRAPHICS_ID_OFFSET", 2) == 1 else rom.u16(at + 2)),
                    "movementType": rom.data[at + 9],
                    "x": x,
                    "y": y,
                    "flag": rom.u16(at + 20),
                })
        if objects:
            result[f"{group}:{number}"] = objects
    return result


def item_names():
    votes = defaultdict(Counter)
    for package in (ROOT / "Maps/GBA/pokemon").rglob("*.zip"):
        if "pokemon_water_blue" in package.parts:
            continue
        with ZipFile(package) as archive:
            if "battle_dex/map_items.json" not in archive.namelist():
                continue
            catalog = json.loads(archive.read("battle_dex/map_items.json"))
        names = defaultdict(Counter)
        for entries in catalog.values():
            for item in entries:
                if isinstance(item.get("itemId"), int) and item.get("name"):
                    names[item["itemId"]][item["name"]] += 1
        for item_id, choices in names.items():
            votes[item_id][choices.most_common(1)[0][0]] += 1
    return {item_id: choices.most_common(1)[0][0]
            for item_id, choices in votes.items() if item_id < 400}


def item_catalog(rom, entries):
    names = item_names()
    result = {}
    unknown_pickups = []
    for group, number, header, _ in entries:
        events = rom.ptr(header + 4)
        collected = []
        object_count = rom.data[events]
        if object_count:
            start = rom.ptr(events + 4)
            for index in range(object_count):
                at = start + index * 24
                graphics_id = rom.data[at + 1] if globals().get("GRAPHICS_ID_OFFSET", 2) == 1 else rom.u16(at + 2)
                if graphics_id != 92:
                    continue
                x, y = struct.unpack_from("<hh", rom.data, at + 4)
                script = rom.ptr(at + 16)
                marker = rom.data[script:script + 32].find(bytes((0x1a, 0, 0x80)))
                item_id = rom.u16(script + marker + 3) if marker >= 0 else 0
                if item_id == 0:
                    unknown_pickups.append((group, number, rom.data[at]))
                collected.append({"kind": "pickup", "x": x, "y": y,
                                  "itemId": item_id,
                                  "name": names.get(item_id, f"Item #{item_id}" if item_id else "Item"),
                                  "flag": rom.u16(at + 20)})
        hidden_count = rom.data[events + 3]
        if hidden_count:
            start = rom.ptr(events + 16)
            for index in range(hidden_count):
                at = start + index * 12
                if rom.data[at + 5] != 7:
                    continue
                x, y = struct.unpack_from("<HH", rom.data, at)
                raw = rom.u32(at + 8)
                item_id = raw & 0xffff
                collected.append({"kind": "hidden", "x": x, "y": y,
                                  "itemId": item_id,
                                  "name": names.get(item_id, f"Item #{item_id}"),
                                  "hiddenId": raw >> 16 & 0xff})
        if collected:
            result[f"{group}:{number}"] = collected
    print(f"Found {sum(map(len, result.values()))} items; {len(unknown_pickups)} pickup scripts need names")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    data = ROM_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != ROM_SHA256:
        raise ValueError("Water Blue ROM does not match verified v1.4ml build")
    rom = Rom(data)
    entries = list(maps(rom))
    if len(entries) != 429:
        raise ValueError(f"Expected 429 maps, got {len(entries)}")
    cache = {}
    objects = object_catalog(rom, entries)
    items = item_catalog(rom, entries)
    print(f"Found {sum(map(len, objects.values()))} authored objects on {len(objects)} maps")
    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        samples = {(0, 0), (0, 5), (1, 0), (2, 0)}
        for group, number, _, layout in entries:
            if (group, number) in samples:
                render_map(rom, layout, cache).save(args.preview_dir / f"map_{group}_{number}.png")
        print(f"Previewed {len(samples)} maps using {len(cache)} tileset pairs")
        return
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(PACKAGE, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        archive.writestr("battle_dex/map_objects.json", json.dumps(objects, separators=(",", ":")))
        archive.writestr("battle_dex/map_items.json", json.dumps(items, separators=(",", ":")))
        for group, number, _, layout in entries:
            picture = render_map(rom, layout, cache)
            output = io.BytesIO()
            picture.save(output, format="PNG", optimize=True)
            archive.writestr(f"maps/map_{group}_{number}.png", output.getvalue())
    print(f"Extracted {len(entries)} maps using {len(cache)} tileset pairs")


if __name__ == "__main__":
    main()
