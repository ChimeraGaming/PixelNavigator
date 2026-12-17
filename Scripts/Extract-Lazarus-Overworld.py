"""Extract original Lazarus v2 overworld actor artwork from its verified ROM."""

import argparse
import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_lazarus.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_lazarus/v2/pokemon_lazarus_maps_v2.zip"
ROM_MD5 = "65581ef54ca858242db11429f469295f"
GRAPHICS_TABLE = 0x7AC948
GRAPHICS_COUNT = 485
PALETTE_RANGES = ((0x7B6704, 0x7B6820), (0x7B69C4, 0x7B6A34))


def pointer(rom, offset):
    value = struct.unpack_from("<I", rom, offset)[0] - 0x08000000
    if not 0 <= value < len(rom):
        raise ValueError(f"Invalid ROM pointer at {offset:X}")
    return value


def palettes(rom):
    found = {}
    for start, end in PALETTE_RANGES:
        for at in range(start, end, 8):
            tag = struct.unpack_from("<H", rom, at + 4)[0]
            if not 0x1100 <= tag <= 0x1138:
                continue
            address = pointer(rom, at)
            values = struct.unpack_from("<16H", rom, address)
            found[tag] = [
                ((v & 31) * 255 // 31, ((v >> 5) & 31) * 255 // 31,
                 ((v >> 10) & 31) * 255 // 31, 0 if i == 0 else 255)
                for i, v in enumerate(values)
            ]
    return found


def sprite(rom, graphics_id, colors):
    info = pointer(rom, GRAPHICS_TABLE + graphics_id * 4)
    tag = struct.unpack_from("<H", rom, info + 2)[0]
    width, height = struct.unpack_from("<HH", rom, info + 8)
    if width not in (8, 16, 32, 48, 56, 64, 88, 96, 128) or height not in (8, 16, 32, 40, 48, 56, 64, 96):
        raise ValueError(f"Unexpected dimensions for graphics {graphics_id}")
    if tag not in colors:
        raise ValueError(f"Missing palette {tag:X} for graphics {graphics_id}")
    frames = pointer(rom, info + 0x1C)
    length = width * height // 2
    image_at = None
    for index in range(16):
        record = frames + index * 8
        try:
            candidate = pointer(rom, record)
        except ValueError:
            break
        if struct.unpack_from("<H", rom, record + 4)[0] >= length and candidate + length <= len(rom):
            image_at = candidate
            break
    if image_at is None:
        raise ValueError(f"No complete frame for graphics {graphics_id}")
    raw = rom[image_at:image_at + length]
    pixels = []
    for y in range(height):
        for x in range(width):
            tile = y // 8 * (width // 8) + x // 8
            packed = raw[tile * 32 + y % 8 * 4 + x % 8 // 2]
            pixels.append(colors[tag][(packed >> (4 * (x & 1))) & 15])
    picture = Image.new("RGBA", (width, height))
    picture.putdata(pixels)
    output = io.BytesIO()
    picture.save(output, "PNG", optimize=True)
    return output.getvalue(), width, height


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    rom = ROM.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("Unsupported Lazarus ROM")
    with ZipFile(PACKAGE) as archive:
        if "overworld_sprites/index.json" in archive.namelist():
            raise ValueError("Lazarus overworld sprites already installed")
        objects = json.loads(archive.read("battle_dex/map_objects.json"))
    graphics_ids = {0}
    graphics_ids.update(
        actor["graphicsId"] for entries in objects.values() for actor in entries
        if 0 <= actor["graphicsId"] < GRAPHICS_COUNT
    )
    colors = palettes(rom)
    additions, index, skipped = {}, {}, []
    for graphics_id in sorted(graphics_ids):
        try:
            png, width, height = sprite(rom, graphics_id, colors)
        except ValueError as error:
            skipped.append((graphics_id, str(error)))
            continue
        path = f"objects/sprites/{graphics_id}.png"
        additions[path] = png
        index[str(graphics_id)] = {"file": path, "width": width, "height": height}
    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        for graphics_id in (0, 4, 17, 59, 64, 86):
            path = f"objects/sprites/{graphics_id}.png"
            if path in additions:
                (args.preview_dir / f"{graphics_id}.png").write_bytes(additions[path])
        print(f"Extracted {len(index)} sprites; skipped {skipped[:30]}")
        return
    if len(index) < 100 or any(str(value) not in index for value in (4, 59, 86)):
        raise ValueError(f"Lazarus sprite coverage unexpectedly low: {len(index)}, {skipped[:20]}")
    additions["overworld_sprites/index.json"] = json.dumps(index, separators=(",", ":")).encode()
    temporary = PACKAGE.with_suffix(PACKAGE.suffix + ".tmp")
    with ZipFile(PACKAGE) as source, ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as target:
        for entry in source.infolist():
            target.writestr(entry, source.read(entry.filename))
        for name, content in additions.items():
            target.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("Updated Lazarus package failed integrity check")
    temporary.replace(PACKAGE)
    print(f"Added {len(index)} original Lazarus actor sprites; skipped {skipped[:30]}")


if __name__ == "__main__":
    main()
