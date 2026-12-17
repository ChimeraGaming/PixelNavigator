"""Record original Crown map palette banks for live lighting reconstruction."""

import argparse
import json
import struct
from pathlib import Path


HEADERS = Path('Assets/app-assets/games/pokemon_crown/catalog/map_headers.json')
OUTPUT = Path('Assets/app-assets/games/pokemon_crown/catalog/map_palettes.json')
ROM_BASE = 0x08000000


def pointer(rom, offset):
    value = struct.unpack_from('<I', rom, offset)[0] - ROM_BASE
    if value < 0 or value >= len(rom):
        raise ValueError(f'Invalid ROM pointer at {offset:x}')
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('rom', type=Path, help='Original Crown beta1-v9 GBA ROM')
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    headers = json.loads(HEADERS.read_text())
    layout_offsets = sorted({entry['layoutOffset'] for entry in headers})
    palettes = []
    palette_index = {}
    layouts = {}
    for layout in layout_offsets:
        primary = pointer(rom, pointer(rom, layout + 16) + 8)
        secondary = pointer(rom, pointer(rom, layout + 20) + 8)
        baseline = b''.join(
            rom[(primary if bank < 7 else secondary) + bank * 32:
                (primary if bank < 7 else secondary) + (bank + 1) * 32]
            for bank in range(13)
        )
        if len(baseline) != 416:
            raise ValueError(f'Incomplete palette for layout {layout:x}')
        hex_palette = baseline.hex()
        if hex_palette not in palette_index:
            palette_index[hex_palette] = len(palettes)
            palettes.append(hex_palette)
        layouts[f'{layout:x}'] = palette_index[hex_palette]
    OUTPUT.write_text(json.dumps({'layouts': layouts, 'palettes': palettes}, separators=(',', ':')) + '\n')
    print(f'Recorded {len(layouts)} layouts and {len(palettes)} original palette sets')


if __name__ == '__main__':
    main()
