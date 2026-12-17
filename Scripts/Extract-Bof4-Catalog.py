"""Update rewards from the original enemy records and captured native name bank."""
import argparse
import json
import struct
from pathlib import Path


def half(data, at):
    return struct.unpack_from('<H', data, at)[0]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--capture', type=Path, required=True)
    parser.add_argument('--native', type=Path, required=True)
    parser.add_argument('--catalog', type=Path, required=True)
    args = parser.parse_args()
    ram = args.capture.read_bytes()
    native = json.loads(args.native.read_text())
    catalog = json.loads(args.catalog.read_text(encoding='utf-8'))
    banks = []
    for section in range(6):
        base = 0x21800 + struct.unpack_from('<I', ram, 0x21800 + section * 4)[0]
        names = []
        for index in range(half(ram, base) // 2):
            start = base + half(ram, base + index * 2)
            names.append(ram[start:ram.index(b'\0', start)].decode('ascii'))
        banks.append(names)
    assert banks[0][1] == 'Healing Herb' and banks[1][30] == 'HiddenDagger'

    def reward(row, offset):
        item, rank = half(row, offset), half(row, offset + 2)
        if item in (0, 0xffff):
            return None
        section, index = item >> 8, item & 255
        assert section < len(banks) and index < len(banks[section]), (item, rank)
        name = banks[section][index]
        assert name and name != 'Nothing', (item, rank)
        return {'name': name, 'rateRank': rank, 'nativeItemId': item}

    for entry in catalog['enemies']:
        row = bytes.fromhex(native[entry['name']]['row'])
        entry.setdefault('skillsVerified', entry.get('rewardsVerified', True))
        entry['steal'] = reward(row, 56)
        drop = reward(row, 60)
        entry['drops'] = [drop] if drop else []
        entry['rewardsVerified'] = True
    args.catalog.write_text(json.dumps(catalog, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    print(f"Verified native drops and steals for {len(catalog['enemies'])} entries.")


if __name__ == '__main__':
    main()
