"""Restore Elite Redux map actors from the verified game's ROM."""

import argparse
import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image


ROM_MD5 = "5cfc389c1e6849dc7aa76093aa5c619e"
MAP_GROUPS = 0x116DDC8
GRAPHICS_TABLE = 0xA6951C
GRAPHICS_COUNT = 277
PALETTE_TABLE = 0xA6E120
PALETTE_COUNT = 53


def pointer(rom, offset):
    value = struct.unpack_from("<I", rom, offset)[0]
    if not 0x08000000 <= value < 0x0A000000:
        raise ValueError(f"Invalid ROM pointer at {offset:X}: {value:X}")
    address = value - 0x08000000
    if address >= len(rom):
        raise ValueError(f"ROM pointer outside file at {offset:X}")
    return address


def palettes_from_rom(rom):
    palettes = {}
    for index in range(PALETTE_COUNT):
        record = PALETTE_TABLE + index * 8
        tag = struct.unpack_from("<H", rom, record + 4)[0]
        values = struct.unpack_from("<16H", rom, pointer(rom, record))
        palettes[tag] = [
            (
                (value & 31) * 255 // 31,
                ((value >> 5) & 31) * 255 // 31,
                ((value >> 10) & 31) * 255 // 31,
                0 if color == 0 else 255,
            )
            for color, value in enumerate(values)
        ]
    return palettes


def sprite_from_rom(rom, graphics_id, palettes):
    info = pointer(rom, GRAPHICS_TABLE + graphics_id * 4)
    palette_tag = struct.unpack_from("<H", rom, info + 2)[0]
    width, height = struct.unpack_from("<HH", rom, info + 8)
    if width not in (8, 16, 32, 48, 64, 88, 96) or height not in (8, 16, 32, 40, 48, 64, 96):
        raise ValueError(f"Unexpected actor dimensions for graphics ID {graphics_id}")
    if palette_tag not in palettes:
        raise ValueError(f"Missing actor palette {palette_tag:X} for graphics ID {graphics_id}")
    images = pointer(rom, info + 0x1C)
    expected = width * height // 2
    picture = None
    for index in range(16):
        frame = images + index * 8
        try:
            candidate = pointer(rom, frame)
        except ValueError:
            break
        size = struct.unpack_from("<H", rom, frame + 4)[0]
        if size >= expected and candidate + expected <= len(rom):
            picture = candidate
            break
    if picture is None:
        raise ValueError(f"No complete actor frame for graphics ID {graphics_id}")
    raw = rom[picture:picture + expected]
    palette = palettes[palette_tag]
    pixels = []
    for y in range(height):
        for x in range(width):
            tile = (y // 8) * (width // 8) + x // 8
            packed = raw[tile * 32 + (y % 8) * 4 + x % 8 // 2]
            pixels.append(palette[(packed >> (4 * (x & 1))) & 15])
    image = Image.new("RGBA", (width, height))
    image.putdata(pixels)
    result = io.BytesIO()
    image.save(result, format="PNG", optimize=True)
    return result.getvalue(), width, height


def map_objects_from_rom(rom, authored):
    corrected = {}
    graphics_ids = {0}
    dynamic = set()
    for key, objects in authored.items():
        group, number = map(int, key.split(":"))
        header = pointer(rom, pointer(rom, MAP_GROUPS + group * 4) + number * 4)
        events = pointer(rom, header + 4)
        count = rom[events]
        if count != len(objects):
            raise ValueError(f"Actor count differs for map {key}: {count} vs {len(objects)}")
        templates = pointer(rom, events + 4) if count else 0
        recovered = []
        for index, previous in enumerate(objects):
            record = templates + index * 24
            local_id = rom[record]
            graphics_id = struct.unpack_from("<H", rom, record + 2)[0]
            x, y = struct.unpack_from("<HH", rom, record + 4)
            movement = rom[record + 9]
            flag = struct.unpack_from("<H", rom, record + 20)[0]
            if (local_id, x, y, flag) != (
                previous["localId"], previous["x"], previous["y"], previous["flag"]
            ):
                raise ValueError(f"Actor template differs for map {key}, local ID {local_id}")
            recovered.append({
                "localId": local_id,
                "graphicsId": graphics_id,
                "movementType": movement,
                "x": x,
                "y": y,
                "flag": flag,
            })
            if graphics_id < GRAPHICS_COUNT:
                graphics_ids.add(graphics_id)
            else:
                dynamic.add(graphics_id)
        corrected[key] = recovered
    return corrected, graphics_ids, dynamic


def extract(rom_path, package_path):
    rom = rom_path.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("This extractor supports only the verified Elite Redux 2.65 Beta 2 ROM")
    with ZipFile(package_path) as package:
        authored = json.loads(package.read("battle_dex/map_objects.json"))
        if "overworld_sprites/index.json" in package.namelist():
            raise ValueError("Package already contains overworld sprites")
    corrected, ids, dynamic = map_objects_from_rom(rom, authored)
    palettes = palettes_from_rom(rom)
    additions = {
        "battle_dex/map_objects.json": json.dumps(corrected, separators=(",", ":")).encode()
    }
    index = {}
    for graphics_id in sorted(ids):
        png, width, height = sprite_from_rom(rom, graphics_id, palettes)
        path = f"objects/sprites/{graphics_id}.png"
        additions[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    additions["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    temporary = package_path.with_suffix(package_path.suffix + ".tmp")
    with ZipFile(package_path) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as target:
        for item in source.infolist():
            if item.filename in additions:
                continue
            target.writestr(item, source.read(item.filename))
        for name, data in additions.items():
            target.writestr(name, data)
    with ZipFile(temporary) as package:
        if package.testzip() is not None:
            raise ValueError("Updated package failed integrity check")
    temporary.replace(package_path)
    print(f"Recovered {len(ids)} original actor sprites across {len(corrected)} maps")
    print(f"Dynamic graphics IDs requiring live resolution: {sorted(dynamic)}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", required=True, type=Path)
    parser.add_argument("--package", required=True, type=Path)
    options = parser.parse_args()
    extract(options.rom, options.package)
