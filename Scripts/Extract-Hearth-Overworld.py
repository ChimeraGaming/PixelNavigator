"""Recover original Hearth 0.1.22 overworld artwork from the verified ROM."""

import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_hearth.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_hearth/v0.1.22/pokemon_hearth_maps_v0.1.22.zip"
MD5 = "136ad124515896e9e219d7c1a2faa9ca"
GRAPHICS_TABLE = 0x45B194
PALETTE_START = 0x4546EC
PALETTE_END = 0x4548F4


def half(data, offset):
    return struct.unpack_from("<H", data, offset)[0]


def pointer(data, offset):
    address = struct.unpack_from("<I", data, offset)[0] - 0x08000000
    if not 0 <= address < len(data):
        raise ValueError(f"Invalid Hearth ROM pointer at {offset:X}")
    return address


def palettes(data):
    found = {}
    for offset in range(PALETTE_START, PALETTE_END, 8):
        tag = half(data, offset + 4)
        if not 0x1100 <= tag <= 0x17FF:
            continue
        try:
            address = pointer(data, offset)
        except ValueError:
            continue
        values = struct.unpack_from("<16H", data, address)
        found[tag] = [
            ((v & 31) * 255 // 31, ((v >> 5) & 31) * 255 // 31,
             ((v >> 10) & 31) * 255 // 31, 0 if i == 0 else 255)
            for i, v in enumerate(values)
        ]
    return found


def sprite(data, graphics_id, colors):
    info = pointer(data, GRAPHICS_TABLE + graphics_id * 4)
    tag = half(data, info + 2)
    width, height = struct.unpack_from("<HH", data, info + 8)
    if width not in (8, 16, 32, 48, 64, 88, 96) or height not in (8, 16, 32, 40, 48, 64, 96):
        raise ValueError(f"Unexpected graphics size for {graphics_id}")
    if tag not in colors:
        raise ValueError(f"Missing original palette {tag:X} for {graphics_id}")
    frames = pointer(data, info + 0x1C)
    length = width * height // 2
    picture = None
    for index in range(16):
        record = frames + index * 8
        try:
            address = pointer(data, record)
        except ValueError:
            break
        if half(data, record + 4) >= length and address + length <= len(data):
            picture = address
            break
    if picture is None:
        raise ValueError(f"No complete original graphics frame for {graphics_id}")
    raw = data[picture:picture + length]
    pixels = []
    for y in range(height):
        for x in range(width):
            tile = y // 8 * (width // 8) + x // 8
            packed = raw[tile * 32 + y % 8 * 4 + x % 8 // 2]
            pixels.append(colors[tag][(packed >> (4 * (x & 1))) & 15])
    image = Image.new("RGBA", (width, height))
    image.putdata(pixels)
    output = io.BytesIO()
    image.save(output, "PNG", optimize=True)
    return output.getvalue(), width, height


def main():
    data = ROM.read_bytes()
    if hashlib.md5(data).hexdigest() != MD5:
        raise ValueError("Unsupported Hearth ROM")
    with ZipFile(PACKAGE) as archive:
        if "overworld_sprites/index.json" in archive.namelist():
            raise ValueError("Hearth overworld graphics already installed")
        objects = json.loads(archive.read("battle_dex/map_objects.json"))
    ids = {0}
    ids.update(actor["graphicsId"] for entries in objects.values() for actor in entries
               if actor["graphicsId"] not in (242, 243, 253, 254, 255))
    colors = palettes(data)
    additions, index = {}, {}
    skipped = []
    for graphics_id in sorted(ids):
        try:
            picture, width, height = sprite(data, graphics_id, colors)
        except ValueError as error:
            skipped.append((graphics_id, str(error)))
            continue
        path = f"objects/sprites/{graphics_id}.png"
        additions[path] = picture
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    if len(index) < 160 or 20 not in ids or 44 not in ids:
        raise ValueError(f"Hearth sprite coverage unexpectedly low: {len(index)}")
    additions["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    with ZipFile(PACKAGE) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as target:
        for entry in source.infolist():
            target.writestr(entry, source.read(entry.filename))
        for name, content in additions.items():
            target.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("Updated Hearth package failed integrity check")
    temporary.replace(PACKAGE)
    print(f"Recovered {len(index)} original Hearth actor sprites; skipped {skipped}")


if __name__ == "__main__":
    main()
