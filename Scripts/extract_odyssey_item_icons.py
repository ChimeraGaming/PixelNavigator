"""Extract original Odyssey Bag item icons from its ROM art table."""
from pathlib import Path
import struct

from extract_clover_item_icons import decompress, icon


ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / 'build/gba-party-comparisons/roms/pokemon_odyssey.gba'
OUTPUT = ROOT / 'Assets/app-assets/games/pokemon_odyssey/hud/native/icons'
ART = 0x3D4294
ITEMS = 0x3DB028


def main():
    rom = ROM.read_bytes()
    if len(rom) != 0x2000000:
        raise ValueError('Expected original Odyssey ROM')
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
    if count < 300 or not all((OUTPUT / f'{item}.png').is_file() for item in (3, 4, 13, 86, 205, 361)):
        raise ValueError('Odyssey item art extraction was incomplete')
    print(f'Extracted {count} original Odyssey item icons')


if __name__ == '__main__':
    main()
