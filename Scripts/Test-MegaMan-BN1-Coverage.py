"""Audit every native overworld archive against the map ZIP and optional APK."""
import argparse
import hashlib
import io
import json
import struct
import zipfile
from pathlib import Path
from PIL import Image


def native_maps(rom):
    offline = struct.unpack_from('<6I', rom, 0x12bf4)
    online = struct.unpack_from('<17I', rom, 0x12c0c)
    battle = struct.unpack_from('<I', rom, 0x12c50)[0]
    boundaries = sorted(set(p for p in offline + online + (battle,) if p))
    maps, empty = {}, []
    for base, pointers in ((0, offline), (0x80, online)):
        for area, pointer in enumerate(pointers):
            if not pointer:
                continue
            end = next(p for p in boundaries if p > pointer)
            assert (end - pointer) % 12 == 0
            for room in range((end - pointer) // 12):
                map_id = base + area + (room << 8)
                archives = struct.unpack_from('<III', rom, pointer - 0x08000000 + room * 12)
                if archives == (0, 0, 0):
                    empty.append(map_id)
                    continue
                assert all(0x08000000 <= p < 0x08800000 for p in archives), (map_id, archives)
                width, height = rom[archives[2] - 0x08000000:archives[2] - 0x08000000 + 2]
                maps[map_id] = (width * 8, height * 8)
    return maps, empty


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('pack', type=Path)
    parser.add_argument('--apk', type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    assert rom[0xac:0xb0] == b'AREE' and rom[0xbc] == 0
    expected, empty = native_maps(rom)
    with zipfile.ZipFile(args.pack) as archive:
        catalog_bytes = archive.read('maps/catalog.json')
        catalog = json.loads(catalog_bytes)['maps']
        actual = {m['id']: m for m in catalog}
        assert len(actual) == len(catalog)
        assert set(actual) == set(expected), {'missing': sorted(set(expected) - set(actual)), 'unexpected': sorted(set(actual) - set(expected))}
        assert 0x288 in actual and actual[0x288]['name'] == 'ACDC Yai PC'
        for map_id, size in expected.items():
            item = actual[map_id]
            assert (item['width'], item['height']) == size
            if map_id & 255 >= 0x80:
                assert item.get('excluded_background_layers') == ['BG1'], map_id
            else:
                assert 'excluded_background_layers' not in item, map_id
            with Image.open(io.BytesIO(archive.read('maps/' + item['file']))) as image:
                assert image.size == size and image.getbbox() is not None, map_id
                assert len(image.getcolors(size[0] * size[1])) > 10, map_id
                if map_id & 255 >= 0x80:
                    assert image.convert('RGB').getpixel((0, 0)) == (0, 0, 0), map_id
        bundle = next(g for g in json.loads(Path(__file__).with_name('bundled-maps.json').read_text(encoding='utf-8')) if g['game'] == 'mega_man_battle_network')
        assert set(bundle['entries']) == set(archive.namelist())
        if args.apk:
            with zipfile.ZipFile(args.apk) as apk:
                prefix = 'assets/games/mega_man_battle_network/'
                for entry in archive.namelist():
                    assert hashlib.sha256(archive.read(entry)).digest() == hashlib.sha256(apk.read(prefix + entry)).digest(), entry
    print(f'PASS: all {len(expected)} native overworld maps packaged; {len(empty)} empty ROM slots excluded. Yai PC included. Every map has its native dimensions and artwork.')
    if args.apk:
        print('PASS: full catalog and every map match the signed APK; bundle allowlist is complete.')


if __name__ == '__main__':
    main()
