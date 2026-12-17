"""Extract Crown Beta 1 v9 32 by 32 item icons and the native normal font from the original ROM."""

import hashlib
import json
import struct
import sys
from importlib.machinery import SourceFileLoader
from pathlib import Path
from PIL import Image


ROM_MD5 = "2f344190e3c288fea360fa3e13f2c614"
ITEMS = 0x1BC6DD0
ITEM_SIZE = 68
FONT, WIDTHS = 0x1F3100, 0x1FB100
ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "Assets/app-assets/games/pokemon_crown/hud/native"

rom = Path(sys.argv[1]).read_bytes()
if hashlib.md5(rom).hexdigest() != ROM_MD5:
    raise SystemExit("Expected Pokemon Crown Beta 1 v9")


def u32(at):
    return struct.unpack_from("<I", rom, at)[0]


def offset(pointer):
    value = pointer - 0x08000000
    return value if 0 <= value < len(rom) else None


def decompress(at, expected):
    if at is None or rom[at] != 0x10 or int.from_bytes(rom[at + 1:at + 4], "little") != expected:
        raise ValueError("Missing original item art")
    output = bytearray()
    at += 4
    while len(output) < expected:
        flags = rom[at]
        at += 1
        for bit in range(7, -1, -1):
            if len(output) >= expected:
                break
            if flags & (1 << bit):
                command = (rom[at] << 8) | rom[at + 1]
                at += 2
                distance = (command & 0xFFF) + 1
                if distance > len(output):
                    raise ValueError("Invalid item art back reference")
                for _ in range((command >> 12) + 3):
                    output.append(output[-distance])
            else:
                output.append(rom[at])
                at += 1
    return bytes(output)


def icon(tiles, palette):
    colors = []
    for index in range(16):
        color = struct.unpack_from("<H", palette, index * 2)[0]
        colors.append(((color & 31) * 255 // 31, ((color >> 5) & 31) * 255 // 31,
                       ((color >> 10) & 31) * 255 // 31, 0 if index == 0 else 255))
    image = Image.new("RGBA", (32, 32))
    pixels = image.load()
    for tile in range(16):
        left, top = (tile % 4) * 8, (tile // 4) * 8
        for y in range(8):
            for x in range(8):
                value = tiles[tile * 32 + y * 4 + x // 2]
                pixels[left + x, top + y] = colors[(value >> (4 * (x % 2))) & 15]
    return image


# The game's text routine reads these exact addresses.
if u32(0x658C) != 0x08000000 + FONT or u32(0x6594) != 0x08000000 + WIDTHS:
    raise SystemExit("Crown font references changed")
(OUTPUT / "icons").mkdir(parents=True, exist_ok=True)
(OUTPUT / "font_normal.bin").write_bytes(rom[FONT:FONT + 512 * 64])
(OUTPUT / "width_normal.bin").write_bytes(rom[WIDTHS:WIDTHS + 512])
symbols = SourceFileLoader("crown_text", str(ROOT / "Scripts/Extract-Unbound-Localization.py")).load_module().CHARS
characters = {value: key for key, value in symbols.items()}
characters[" "] = 0xFB
(OUTPUT / "font_map.json").write_text(json.dumps(characters, ensure_ascii=False), encoding="utf-8")

count = 0
for item in range(1, 2048):
    record = ITEMS + item * ITEM_SIZE
    if offset(u32(record + 8)) is None:
        break
    try:
        art = icon(decompress(offset(u32(record + 0x3C)), 512), decompress(offset(u32(record + 0x40)), 32))
    except (IndexError, ValueError):
        continue
    art.save(OUTPUT / "icons" / f"{item}.png", optimize=True)
    count += 1
if not (OUTPUT / "icons/33.png").is_file():
    raise SystemExit("Crown item art extraction was incomplete")
print(f"Extracted {count} original Crown item icons")
