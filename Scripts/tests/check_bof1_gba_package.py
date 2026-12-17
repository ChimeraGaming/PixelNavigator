"""Audit the native BOF1 GBA package and its exact bundled APK resources."""
import hashlib
import json
import struct
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
package = ROOT / 'Maps/GBA/breath_of_fire/breath_of_fire/usa/breath_of_fire_gba_maps_usa.zip'
with zipfile.ZipFile(package) as archive:
    assert archive.testzip() is None
    catalog = json.loads(archive.read('maps/catalog.json'))
    assert catalog['code'] == 'ABFE' and catalog['revision'] == 0
    assert len(catalog['maps']) == 496 and len(catalog['banks']) == 9
    assert catalog['openedChestTiles'] == [0x72d2, 0x76d2, 0x72d3, 0x76d3]
    for bank in catalog['banks']:
        data = archive.read(bank['file'])
        count, cells = struct.unpack_from('<HH', data)
        assert count == bank['layoutCount'] and cells == bank['attributeCount']
        assert len(data) == 4 + count * 2 + cells * 2 + 8192 + 1024
        attrs = struct.unpack_from('<%dH' % cells, data, 4 + count * 2)
        assert max(attrs) < 1024
    hidden = treasures = exits = 0
    for i, area in enumerate(catalog['maps']):
        assert area['id'] == i and 0 <= area['bank'] < 9 and 0 <= area['type'] <= 4
        for item in area['pickups']:
            assert 0 <= item['flag'] < 256 and item['x'] % 16 == 0 and item['y'] % 16 == 0
            hidden += 1
        for chest in area['treasures']:
            assert 0 <= chest['flagByte'] < 64 and 0 <= chest['flagBit'] < 8
            assert chest['x'] % 16 == 0 and chest['y'] % 16 == 0
            treasures += 1
        for entry in area['exits']:
            assert 0 <= entry['destination'] < 496 and 0 <= entry['x'] < 32768 and 0 <= entry['y'] < 65536
            exits += 1
    assert hidden == 25 and treasures == 810
    assert exits == 790 and len(catalog['maps'][0]['exits']) == 73
    assert catalog['maps'][13]['exits'][0]['x'] == 504 and catalog['maps'][13]['exits'][0]['y'] == 16908
    enemies = json.loads(archive.read('battle/enemies.json'))['enemies']
    assert len(enemies) == 128
    assert enemies[21]['name'] == 'Slime' and enemies[21]['xp'] == 1 and enemies[21]['zenny'] == 3
    assert enemies[5]['name'] == 'Flea' and enemies[5]['xp'] == 3 and enemies[5]['zenny'] == 4
    assert set(enemies[21]['drops']) == {'Herb', 'Antdt'}
    assert len(archive.namelist()) == 13
    with zipfile.ZipFile(ROOT / 'Releases/PixelNavigator_0.4.3.apk') as apk:
        for name in archive.namelist():
            assert apk.read('assets/games/breath_of_fire_gba/' + name) == archive.read(name), name
        assert 'classes15.dex' in apk.namelist()
        assert apk.read('assets/game_asset_packs.json') == (ROOT / 'Assets/app-assets/game_asset_packs.json').read_bytes()
    packs = json.loads((ROOT / 'Assets/app-assets/game_asset_packs.json').read_text(encoding='utf-8'))['packs']
    pack = next(value for value in packs if value['gameId'] == 'breath_of_fire_gba')
    assert pack['shards'][0]['sha256'] == hashlib.sha256(package.read_bytes()).hexdigest()
    assert pack['shards'][0]['bytes'] == package.stat().st_size
for name, expected in {
    'PixelNavigator_0.4.2.apk': '0e99dc99fd3e2a86586df09de378a5144674234b252af064aa94d38a297f1505',
    'PixelNavigator_0.4.2-retroarch-test.apk': '0ac5b99f9237a958f65a949f416bf5d752d041b2b77d805c5354ed958ef5be94',
}.items():
    assert hashlib.sha256((ROOT / 'Releases' / name).read_bytes()).hexdigest() == expected, name
print('Nine native banks, 496 descriptors, 25 hidden, 810 shared treasure and 790 entrance/exit references audited.')
print('All 13 APK resources match the source ZIP; registry and frozen APK checks pass.')
