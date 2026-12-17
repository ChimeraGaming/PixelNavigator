"""Extract Clover's original 24 by 24 Bag icons from its item art table."""
from pathlib import Path
import struct
from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / 'build/gba-party-comparisons/roms/pokemon_clover.gba'
OUTPUT = ROOT / 'Assets/app-assets/games/pokemon_clover/hud/native/icons'
ART = 0x3D4294
ITEMS = 0x3DB028


def decompress(rom, address, expected):
    start = address - 0x08000000
    if start < 0 or start + 4 > len(rom) or rom[start] != 0x10:
        raise ValueError('Missing original item art')
    length = int.from_bytes(rom[start + 1:start + 4], 'little')
    if length != expected:
        raise ValueError('Unexpected original item art size')
    output = bytearray()
    at = start + 4
    while len(output) < expected:
        flags = rom[at]
        at += 1
        for bit in range(7, -1, -1):
            if flags & (1 << bit):
                command = (rom[at] << 8) | rom[at + 1]
                at += 2
                count = (command >> 12) + 3
                distance = (command & 0xFFF) + 1
                if distance > len(output):
                    raise ValueError('Invalid item art back reference')
                for _ in range(count):
                    output.append(output[-distance])
            else:
                output.append(rom[at])
                at += 1
            if len(output) >= expected:
                break
    return output[:expected]


def icon(tiles, palette):
    colors = []
    for index in range(16):
        color = struct.unpack_from('<H', palette, index * 2)[0]
        colors.append(((color & 31) * 255 // 31,
                       ((color >> 5) & 31) * 255 // 31,
                       ((color >> 10) & 31) * 255 // 31,
                       0 if index == 0 else 255))
    image = Image.new('RGBA', (24, 24))
    pixels = image.load()
    for tile in range(9):
        tx, ty = (tile % 3) * 8, (tile // 3) * 8
        for y in range(8):
            for x in range(8):
                value = tiles[tile * 32 + y * 4 + x // 2]
                pixels[tx + x, ty + y] = colors[(value >> (4 * (x % 2))) & 15]
    return image


def main():
    rom = ROM.read_bytes()
    if len(rom) != 0x1000000 or rom[ITEMS + 349 * 44:ITEMS + 349 * 44 + 12] != b'\xc6\xd5\xe6\xdb\xd9\x00\xca\xd5\xe6\xd7\xd9\xe0':
        raise ValueError('Expected Clover 1.3.3 item table')
    OUTPUT.mkdir(parents=True, exist_ok=True)
    count = 0
    for item in range(1, 1001):
        at = ITEMS + item * 44
        if struct.unpack_from('<H', rom, at + 14)[0] != item:
            continue
        graphic, colors = struct.unpack_from('<II', rom, ART + item * 8)
        try:
            result = icon(decompress(rom, graphic, 288), decompress(rom, colors, 32))
        except (IndexError, ValueError):
            continue
        result.save(OUTPUT / f'{item}.png', optimize=True)
        count += 1
    if not (350 <= count <= 1000) or not (OUTPUT / '349.png').is_file():
        raise ValueError('Clover item art extraction was incomplete')
    print(f'Extracted {count} original Clover item icons')


if __name__ == '__main__':
    main()
