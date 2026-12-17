"""Export native map links from the supported Unbound 2.1.1.1 ROM."""
import argparse
import hashlib
import json
import struct
from pathlib import Path


def extract(rom):
    if hashlib.md5(rom).hexdigest() != '9cad8e771940e7f7094d13911552cef0':
        raise ValueError('Expected Unbound English 2.1.1.1')
    word = lambda at: struct.unpack_from('<I', rom, at)[0]
    offset = lambda pointer: pointer - 0x08000000
    banks = [offset(word(0xb70498 + group * 4) ^ 0xb749de) for group in range(57)]
    boundaries = sorted(set(banks))
    maps = {}
    for group, bank in enumerate(banks):
        end = next((b for b in boundaries if b > bank), len(rom))
        for number in range(min(256, (end - bank) // 4)):
            header = offset(word(bank + number * 4))
            if not 0 <= header < len(rom) - 28:
                break
            layout, events, _, connections = [offset(word(header + n * 4)) for n in range(4)]
            if not 0 <= layout < len(rom) - 24:
                break
            width, height = word(layout), word(layout + 4)
            if not 0 < width <= 512 or not 0 < height <= 512:
                break
            warps = []
            if 0 <= events < len(rom) - 20:
                array = offset(word(events + 8))
                for index in range(rom[events + 1]):
                    x, y, elevation, target_warp, target_number, target_group = struct.unpack_from('<hhBBBB', rom, array + index * 8)
                    warps.append(dict(x=x, y=y, warp=index, elevation=elevation, targetWarp=target_warp, target=f'{target_group}:{target_number}'))
            edges = []
            if 0 <= connections < len(rom) - 8:
                count, array = word(connections), offset(word(connections + 4))
                if count > 16:
                    raise ValueError('Invalid native connection count')
                for index in range(count):
                    direction, shift, target_group, target_number = struct.unpack_from('<IiBB', rom, array + index * 12)
                    edges.append(dict(direction=direction, shift=shift, target=f'{target_group}:{target_number}'))
            maps[f'{group}:{number}'] = dict(layout=layout, events=events, width=width, height=height, warps=warps, connections=edges)
    for data in maps.values():
        for link in data['warps'] + data['connections']:
            link['available'] = link['target'] in maps
    return dict(romMd5=hashlib.md5(rom).hexdigest(), maps=maps)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('--output', type=Path, default=Path('Assets/app-assets/games/pokemon_unbound/catalog/map_exits.json'))
    args = parser.parse_args()
    data = extract(args.rom.read_bytes())
    args.output.write_text(json.dumps(data, separators=(',', ':')), encoding='utf-8')
    print(f"Exported {len(data['maps'])} maps and {sum(len(m['warps']) for m in data['maps'].values())} warps")
