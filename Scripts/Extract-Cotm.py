"""Read original USA room placements and enemy statistics into the castle package."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parent.parent
COUNTS = [6, 26, 8, 25, 4, 26, 9, 28, 26, 24, 20, 6, 21, 3, 25]
BOSSES = {68: 0xb3, 76: 0xb4, 84: 0xb5, 89: 0xb6, 95: 0xb7,
          100: 0xb8, 101: 0xb9, 102: 0xba, 103: 0xbb, 104: 0xbc}
RELICS = ['Dash Boots', 'Double', 'Tackle', 'Kick Boots', 'Heavy Ring',
          'Map', 'Cleansing', 'Roc Wing', 'Last Key']

def extract(path):
    rom = path.read_bytes()
    assert len(rom) == 0x800000 and rom[0xa0:0xb0] == b'DRACULA AGB1AAME'
    data = json.loads((ROOT / 'Scripts/data/cotm-enemies.json').read_text())
    artwork = json.loads((ROOT / 'Assets/app-assets/games/castlevania_circle_of_the_moon/sprites/enemies.json').read_text())['frames']
    types = {int(k): v for k, v in data['types'].items()}
    controllers = {int(k): v for k, v in data['controllers'].items()}
    actors = dict(types)
    actors.update(controllers)
    def pointer(at):
        value = struct.unpack_from('<I', rom, at)[0] - 0x08000000
        assert 0 <= value < len(rom)
        return value
    enemies = []
    for enemy, name in data['names'].items():
        enemy = int(enemy)
        hp = struct.unpack_from('<H', rom, 0xcb2b8 + enemy * 20 + 2)[0]
        icon = f'sprites/enemies/{enemy:03d}.png'
        pose = artwork.get(str(enemy), dict(x=0, y=0))
        enemies.append(dict(id=enemy, name=name, hp=hp, bossFlag=BOSSES.get(enemy, -1), artX=pose['x'], artY=pose['y'],
                            icon=icon if (ROOT / 'Assets/app-assets/games/castlevania_circle_of_the_moon' / icon).exists() else ''))
    rooms, placements = [], []
    for area, count in enumerate(COUNTS):
        origins = pointer(0x66eb08 + area * 4)
        descriptors = pointer(0xd9a40 + area * 4)
        for room in range(count):
            gx, gy = rom[origins + room * 2:origins + room * 2 + 2]
            ox, oy = gx * 64 - 188, gy * 64 - 60
            rooms.append(dict(area=area, room=room, x=ox, y=oy))
            start = pointer(descriptors + room * 28)
            for index in range(256):
                at = start + index * 12
                x, y, kind, variant, flag, bits = struct.unpack_from('<hhHHHH', rom, at)
                if bits & 0x8000:
                    break
                enemy = actors.get(kind)
                name, category = '', ''
                if enemy is not None:
                    name, category = data['names'][str(enemy)], 'enemy'
                elif kind == 0x1e4 and variant < 3:
                    name, category = ['Heart max up', 'HP max up', 'MP max up'][variant], 'item'
                elif kind == 0x1e8 and variant < len(RELICS):
                    name, category = RELICS[variant], 'item'
                elif kind == 0x1e7:
                    name, category = 'Shinning Armor', 'item'
                elif kind == 0x1e6:
                    name, category = 'DSS card', 'item'
                elif kind in (0x1de, 0x1df):
                    name, category = 'Candle', 'candle'
                if not name:
                    continue
                placements.append(dict(pointer=at + 0x08000000, area=area, room=room,
                    x=ox + x / 4, y=oy + y / 4, type=kind, variant=variant,
                    flag=flag, requiresSet=bool(bits & 0x200), name=name, kind=category,
                    enemy=-1 if enemy is None else enemy))
            else:
                raise ValueError('Unterminated room entity list')
    return dict(romSha256=sha256(rom).hexdigest(), rooms=rooms, enemies=enemies,
                types=types, controllers=controllers, placements=placements)

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    args = parser.parse_args()
    catalog = extract(args.rom)
    package = ROOT / 'Maps/GBA/castlevania/castlevania_circle_of_the_moon/usa/castlevania_circle_of_the_moon_maps_usa_part01.zip'
    with ZipFile(package) as archive:
        entries = {name: archive.read(name) for name in archive.namelist() if name != 'maps/catalog.json'}
    entries['maps/catalog.json'] = json.dumps(catalog, separators=(',', ':')).encode()
    sprite_root = ROOT / 'Assets/app-assets/games/castlevania_circle_of_the_moon/sprites'
    for file in sorted((sprite_root / 'enemies').glob('*.png')):
        entries['sprites/enemies/' + file.name] = file.read_bytes()
    entries['sprites/enemies.json'] = (sprite_root / 'enemies.json').read_bytes()
    entries['sprites/nathan_idle.png'] = (sprite_root / 'nathan_idle.png').read_bytes()
    replacement = package.with_suffix('.tmp')
    with ZipFile(replacement, 'w', ZIP_DEFLATED, compresslevel=9) as archive:
        for name, content in entries.items():
            archive.writestr(name, content)
    with ZipFile(replacement) as archive:
        assert archive.testzip() is None
    replacement.replace(package)
    bundle_path = ROOT / 'Scripts/bundled-maps.json'
    bundles = json.loads(bundle_path.read_text())
    for bundle in bundles:
        if bundle['game'] == 'castlevania_circle_of_the_moon':
            bundle['entries'] = sorted(entries)
    bundle_path.write_text(json.dumps(bundles, separators=(',', ':')))
    print(f"Packaged {len(catalog['placements'])} native placements across {len(catalog['rooms'])} rooms")
