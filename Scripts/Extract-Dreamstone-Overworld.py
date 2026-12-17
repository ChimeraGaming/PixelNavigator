"""Add Dreamstone's original ROM overworld frames to its map package."""

import argparse
import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image


ROM_MD5 = "9accb8a1e8cec1c263575679aa0de502"
GRAPHICS_TABLE = 0x5D7D88
PALETTE_TABLE_START = 0x5D20C0
PALETTE_TABLE_END = 0x5D22D0
GRAPHICS_COUNT = 276


def pointer(rom, offset):
    value = struct.unpack_from("<I", rom, offset)[0]
    if not 0x08000000 <= value < 0x0A000000:
        raise ValueError(f"Invalid Dreamstone ROM pointer at {offset:X}: {value:X}")
    return value - 0x08000000


def colors(rom):
    result = {}
    for offset in range(PALETTE_TABLE_START, PALETTE_TABLE_END, 8):
        tag = struct.unpack_from("<H", rom, offset + 4)[0]
        if not 0x1100 <= tag < 0x1200:
            continue
        address = pointer(rom, offset)
        values = struct.unpack_from("<16H", rom, address)
        result[tag] = [
            ((value & 31) * 255 // 31,
             ((value >> 5) & 31) * 255 // 31,
             ((value >> 10) & 31) * 255 // 31,
             0 if index == 0 else 255)
            for index, value in enumerate(values)
        ]
    return result


def frame(rom, graphics_id, palettes):
    info = pointer(rom, GRAPHICS_TABLE + graphics_id * 4)
    palette_tag = struct.unpack_from("<H", rom, info + 2)[0]
    width, height = struct.unpack_from("<HH", rom, info + 8)
    if width not in (8, 16, 32, 48, 64, 88, 96) or height not in (8, 16, 32, 40, 48, 64, 96):
        raise ValueError(f"Unexpected overworld dimensions for {graphics_id}")
    if palette_tag not in palettes:
        raise ValueError(f"Missing original palette for {graphics_id}")
    images = pointer(rom, info + 0x1C)
    expected = width * height // 2
    picture = None
    for index in range(16):
        offset = images + index * 8
        try:
            candidate = pointer(rom, offset)
        except ValueError:
            break
        size = struct.unpack_from("<H", rom, offset + 4)[0]
        if size >= expected and candidate + expected <= len(rom):
            picture = candidate
            break
    if picture is None:
        raise ValueError(f"Incomplete overworld frame for {graphics_id}")
    raw = rom[picture:picture + expected]
    palette = palettes[palette_tag]
    pixels = []
    for y in range(height):
        for x in range(width):
            tile = (y // 8) * (width // 8) + x // 8
            value = raw[tile * 32 + (y % 8) * 4 + x % 8 // 2]
            pixels.append(palette[(value >> (4 * (x & 1))) & 15])
    image = Image.new("RGBA", (width, height))
    image.putdata(pixels)
    output = io.BytesIO()
    image.save(output, format="PNG", optimize=True)
    return output.getvalue(), width, height


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", required=True, type=Path)
    parser.add_argument("--package", required=True, type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("This extractor supports only the verified Dreamstone ROM")
    palettes = colors(rom)
    with ZipFile(args.package) as package:
        authored = json.loads(package.read("battle_dex/map_objects.json"))
    graphics_ids = {0}
    graphics_ids.update(
        actor["graphicsId"] for actors in authored.values() for actor in actors
    )
    if max(graphics_ids) >= GRAPHICS_COUNT:
        raise ValueError("Authored object has an unknown Dreamstone graphics ID")
    additions = {}
    index = {}
    for graphics_id in sorted(graphics_ids):
        png, width, height = frame(rom, graphics_id, palettes)
        path = f"objects/sprites/{graphics_id}.png"
        additions[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    additions["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    temporary = args.package.with_suffix(args.package.suffix + ".tmp")
    with ZipFile(args.package) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as target:
        if "overworld_sprites/index.json" in source.namelist():
            raise ValueError("Package already has overworld sprites")
        for entry in source.infolist():
            target.writestr(entry, source.read(entry.filename))
        for name, data in additions.items():
            target.writestr(name, data)
    with ZipFile(temporary) as package:
        if package.testzip() is not None:
            raise ValueError("Updated Dreamstone package failed integrity check")
    temporary.replace(args.package)
    print(f"Added {len(graphics_ids)} verified ROM sprites to {args.package}")


if __name__ == "__main__":
    main()
