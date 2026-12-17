"""Extract Mariomon Anniversary's original overworld actor frames."""

import argparse
import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image


ROM_MD5 = "0b1ea12c364366c69b0393e74bff864a"
GRAPHICS_TABLE = 0x769E10
GRAPHICS_COUNT = 329
PALETTE_TABLE = GRAPHICS_TABLE + GRAPHICS_COUNT * 4
PALETTE_COUNT = 138


def pointer(rom, offset):
    value = struct.unpack_from("<I", rom, offset)[0]
    if not 0x08000000 <= value < 0x0A000000:
        raise ValueError(f"Invalid ROM pointer at {offset:X}: {value:X}")
    address = value - 0x08000000
    if address >= len(rom):
        raise ValueError(f"ROM pointer outside file at {offset:X}")
    return address


def read_palettes(rom):
    palettes = {}
    for index in range(PALETTE_COUNT):
        record = PALETTE_TABLE + index * 8
        tag = struct.unpack_from("<H", rom, record + 4)[0]
        values = struct.unpack_from("<16H", rom, pointer(rom, record))
        if tag in palettes or not 0x1100 <= tag <= 0x17FF:
            raise ValueError(f"Invalid overworld palette tag {tag:X}")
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


def frame(rom, graphics_id, palettes):
    info = pointer(rom, GRAPHICS_TABLE + graphics_id * 4)
    palette_tag = struct.unpack_from("<H", rom, info + 2)[0]
    width, height = struct.unpack_from("<HH", rom, info + 8)
    if width not in (8, 16, 32, 48, 64, 88, 96) or height not in (8, 16, 32, 40, 48, 64, 96):
        raise ValueError(f"Unexpected actor dimensions for graphics ID {graphics_id}")
    if palette_tag not in palettes:
        raise ValueError(f"Missing palette {palette_tag:X} for graphics ID {graphics_id}")
    frames = pointer(rom, info + 0x1C)
    expected = width * height // 2
    picture = None
    for index in range(16):
        record = frames + index * 8
        try:
            candidate = pointer(rom, record)
        except ValueError:
            break
        size = struct.unpack_from("<H", rom, record + 4)[0]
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
            packed = raw[tile * 32 + (y % 8) * 4 + (x % 8) // 2]
            pixels.append(palette[(packed >> (4 * (x & 1))) & 15])
    image = Image.new("RGBA", (width, height))
    image.putdata(pixels)
    output = io.BytesIO()
    image.save(output, format="PNG", optimize=True)
    return output.getvalue(), width, height


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", required=True, type=Path)
    parser.add_argument("--package", required=True, type=Path)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("This extractor supports only the verified Mariomon Anniversary ROM")
    palettes = read_palettes(rom)
    with ZipFile(args.package) as package:
        authored = json.loads(package.read("battle_dex/map_objects.json"))
        if "overworld_sprites/index.json" in package.namelist():
            raise ValueError("Package already contains overworld sprites")
    sprite_ids = {0, 125, 190}
    sprite_ids.update(
        actor["graphicsId"]
        for actors in authored.values()
        for actor in actors
        if actor["graphicsId"] < GRAPHICS_COUNT
    )
    sprite_ids.difference_update({62, 277})  # Empty entries in the ROM's graphics table.
    additions = {}
    index = {}
    for graphics_id in sorted(sprite_ids):
        png, width, height = frame(rom, graphics_id, palettes)
        path = f"objects/sprites/{graphics_id}.png"
        additions[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    additions["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        for graphics_id in (125, 190):
            (args.preview_dir / f"{graphics_id}.png").write_bytes(additions[f"objects/sprites/{graphics_id}.png"])
        print(f"Previews saved to {args.preview_dir}")
        return
    temporary = args.package.with_suffix(args.package.suffix + ".tmp")
    with ZipFile(args.package) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as target:
        for entry in source.infolist():
            target.writestr(entry, source.read(entry.filename))
        for name, data in additions.items():
            target.writestr(name, data)
    with ZipFile(temporary) as package:
        if package.testzip() is not None:
            raise ValueError("Updated Mariomon package failed integrity check")
    temporary.replace(args.package)
    print(f"Added {len(sprite_ids)} original overworld sprites; {len(authored)} map object lists inspected")


if __name__ == "__main__":
    main()
