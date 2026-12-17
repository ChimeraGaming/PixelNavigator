"""Extract map item icons from the verified Lazarus v2 cartridge."""

import hashlib
import io
import json
import struct
from pathlib import Path
from zipfile import ZipFile

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_lazarus.gba"
MAPS = ROOT / "Maps/GBA/pokemon/pokemon_lazarus/v2/pokemon_lazarus_maps_v2.zip"
OUTPUT = ROOT / "Assets/app-assets/games/pokemon_lazarus/hud/native"
ROM_MD5 = "65581ef54ca858242db11429f469295f"
ITEM_TABLE = 0x868548
ITEM_STRIDE = 80


def pointer(rom, at):
    address = struct.unpack_from("<I", rom, at)[0] - 0x08000000
    if not 0 <= address < len(rom):
        raise ValueError(f"Invalid Lazarus icon pointer at {at:X}")
    return address


def decompress(rom, at, sizes):
    if rom[at] != 0x10:
        raise ValueError(f"Expected GBA LZ77 data at {at:X}")
    length = int.from_bytes(rom[at + 1:at + 4], "little")
    if length not in sizes:
        raise ValueError(f"Unexpected icon data size {length} at {at:X}")
    result = bytearray()
    cursor = at + 4
    while len(result) < length:
        flags = rom[cursor]
        cursor += 1
        for bit in range(7, -1, -1):
            if len(result) >= length:
                break
            if flags & (1 << bit):
                first, second = rom[cursor:cursor + 2]
                cursor += 2
                count = (first >> 4) + 3
                back = ((first & 15) << 8) + second + 1
                if back > len(result):
                    raise ValueError(f"Invalid LZ77 back reference at {at:X}")
                for _ in range(count):
                    result.append(result[-back])
            else:
                result.append(rom[cursor])
                cursor += 1
    return result[:length]


def icon(rom, identifier):
    record = ITEM_TABLE + identifier * ITEM_STRIDE
    graphics = decompress(rom, pointer(rom, record + 72), (0x120, 0x200))
    palette = decompress(rom, pointer(rom, record + 76), (32,))
    if len(palette) != 32:
        raise ValueError(f"Invalid palette for item {identifier}")
    side = 24 if len(graphics) == 0x120 else 32
    colors = []
    for index in range(16):
        value = struct.unpack_from("<H", palette, index * 2)[0]
        colors.append((
            (value & 31) * 255 // 31,
            ((value >> 5) & 31) * 255 // 31,
            ((value >> 10) & 31) * 255 // 31,
            0 if index == 0 else 255,
        ))
    pixels = []
    for y in range(side):
        for x in range(side):
            tile = (y // 8) * (side // 8) + x // 8
            packed = graphics[tile * 32 + (y % 8) * 4 + (x % 8) // 2]
            pixels.append(colors[(packed >> (4 * (x & 1))) & 15])
    picture = Image.new("RGBA", (side, side))
    picture.putdata(pixels)
    buffer = io.BytesIO()
    picture.save(buffer, "PNG", optimize=True)
    return buffer.getvalue()


def main():
    rom = ROM.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("Unsupported Lazarus ROM")
    with ZipFile(MAPS) as archive:
        map_items = json.loads(archive.read("battle_dex/map_items.json"))
    names = {}
    for entries in map_items.values():
        for item in entries:
            identifier = item["itemId"]
            if identifier > 0 and item["name"]:
                names[identifier] = item["name"]
    directory = OUTPUT / "items"
    directory.mkdir(parents=True, exist_ok=True)
    extracted = {}
    for identifier, name in sorted(names.items()):
        try:
            data = icon(rom, identifier)
        except (ValueError, IndexError):
            continue
        (directory / f"{identifier}.png").write_bytes(data)
        extracted[str(identifier)] = name
    if len(extracted) < 100 or extracted.get("465") != "King's Rock" or extracted.get("104") != "Exp. Candy S":
        raise ValueError("Lazarus icon coverage failed validation")
    (OUTPUT / "item_icons.json").write_text(
        json.dumps(extracted, ensure_ascii=False, separators=(",", ":")), encoding="utf-8"
    )
    print(f"Extracted {len(extracted)} original Lazarus map item icons")


if __name__ == "__main__":
    main()
