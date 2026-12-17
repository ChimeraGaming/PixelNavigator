"""Check the packaged Awakening ROM layouts, event references and field capture."""
import hashlib
import io
import json
import argparse
import struct
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
parser = argparse.ArgumentParser()
parser.add_argument('--package-only', action='store_true')
args = parser.parse_args()
package = ROOT / "Maps/GBC/pokemon/pokemon_crystal_awakening/v1.2.8/pokemon_crystal_awakening_maps_v1.2.8.zip"
with zipfile.ZipFile(package) as archive:
    catalog = json.loads(archive.read("maps/maps.json"))
    runtime = json.loads(archive.read("maps/runtime.json"))
    sprites = json.loads(archive.read("overworld/sprites.json"))
    species = json.loads(archive.read("battle_dex/species.json"))
    assert len(catalog) == 408
    assert len(species) == 251 and len({mon["id"] for mon in species}) == 251
    assert [mon['nationalDex'] for mon in species] == list(range(1, 252))
    by_id = {mon["id"]: mon for mon in species}
    for number, name, mon_type in [(152, "Chikorita", 12), (155, "Cyndaquil", 10), (158, "Totodile", 11), (161, "Sentret", 0), (251, "Celebi", 14)]:
        assert by_id[number]["name"] == name and by_id[number]["type1"] == mon_type
    assert all(0 <= mon["type1"] <= 17 and 0 <= mon["type2"] <= 17 for mon in species)
    assert runtime["paletteBank"] == 0x13 and runtime["enemyMon"] == 0xd206
    assert archive.testzip() is None
    badge_png = archive.read("hud/badges.png")
    assert struct.unpack(">II", badge_png[16:24]) == (256, 16)
    badges = json.loads(archive.read("hud/badges.json"))
    assert badges["count"] == 16 and badges["order"][0] == "Zephyr" and badges["order"][8] == "Boulder"
    for key, metadata in catalog.items():
        group, number = key.split(":")
        image = archive.read(f"maps/map_{group}_{number}.png")
        width, height = struct.unpack(">II", image[16:24])
        assert width == metadata["width"] * 32 and height == metadata["height"] * 32
        meta = archive.read(f"tilesets/{metadata['tileset']}.meta")
        collision = archive.read(f"tilesets/{metadata['tileset']}.collision")
        assert len(collision) == len(meta)//4
        assert all(block * 16 + 16 <= len(meta) for block in metadata["blocks"])
        for warp in metadata["warps"]:
            assert 0 <= warp["x"] < width // 16 and 0 <= warp["y"] < height // 16
            assert f"{warp['group']}:{warp['number']}" in catalog
        for edge in metadata['connections']:
            target = catalog[edge['target']]
            offset = edge['offset']
            assert edge['direction'] in ('north', 'south', 'west', 'east')
            if edge['direction'] in ('north', 'south'):
                assert max(0, offset) < min(metadata['width'], offset + target['width'])
            else:
                assert max(0, offset) < min(metadata['height'], offset + target['height'])
        for item in metadata["items"]:
            assert item["flag"] < 2048
    assert sum(len(metadata['connections']) for metadata in catalog.values()) == 144
    for key, metadata in sprites.items():
        assert len(archive.read(f"overworld/{key}.2bpp")) == metadata["frames"] * 64
    assert sprites['83']['frames'] == 1
    assert all(any(obj['sprite'] == 83 and obj['flag'] == item['flag'] for obj in metadata['objects'])
               for metadata in catalog.values() for item in metadata['items'] if not item['hidden'])
    for mon in species:
        assert archive.read(f"battle_dex/{mon['id']}.png").startswith(b"\x89PNG")
        assert archive.read(f"battle_dex/shiny/{mon['id']}.png").startswith(b"\x89PNG")
        for variant in ('', 'shiny/'):
            portrait = Image.open(io.BytesIO(archive.read(f"battle_dex/{variant}{mon['id']}.png"))).convert('RGBA')
            assert portrait.size == (56, 56) and any(color[3] == 0 for color in portrait.getdata())
    pidgey = Image.open(io.BytesIO(archive.read('battle_dex/16.png'))).convert('RGBA')
    assert any(color == (255, 255, 255, 255) for color in pidgey.getdata()), 'Preserve enclosed white feather details'
    for mon in species:
        for prefix in ['', 'shiny/', 'frame2/', 'frame2/shiny/']:
            icon = archive.read(f"menus/icons/{prefix}{mon['id']}.png")
            assert struct.unpack('>II', icon[16:24]) == (16, 16)
    rom = (ROOT/'build/issues/crystal-game.gbc').read_bytes()
    menu = json.loads(archive.read('menus/native.json'))
    assert menu['displayColorSpace'] == 'DISPLAY_P3'
    assert len(archive.read('menus/held_icons.bin')) == 32
    assert menu['textboxFrame'] == 0xcfce and len(archive.read('menus/frames.bin')) == 432
    assert len(menu['moveNames']) == 253 and len(menu['tmMoves']) == 57
    assert len(menu['movePP'])==253 and len(menu['baseData'])==251
    from importlib.util import spec_from_file_location, module_from_spec
    spec = spec_from_file_location('crystal_bag_metadata', ROOT / 'Scripts/crystal_bag_metadata.py')
    bag_module = module_from_spec(spec)
    spec.loader.exec_module(bag_module)
    attributes, attribute_origin = bag_module.item_attributes(rom, ROOT / 'build/crystal-awakening-reference/pokezelda-main')
    assert menu['itemAttributes'] == attributes and menu['itemAttributeSource'] == attribute_origin
    party_source = menu['partyMenuSource']
    assert party_source['linkMode'] == 0xc2dc
    field_bytes = bytes.fromhex(party_source['fieldMoveBytes'])
    assert rom[party_source['fieldMoveOffset']:party_source['fieldMoveOffset'] + len(field_bytes)] == field_bytes
    assert menu['fieldMoves'] == list(field_bytes[2::3])
    for entry in ('menus/icons/egg.png', 'menus/icons/frame2/egg.png', 'menus/front/egg.png'):
        image = Image.open(io.BytesIO(archive.read(entry))).convert('RGBA')
        assert image.size == ((56,56) if '/front/' in entry else (16,16))
        assert any(color[3] == 0 for color in image.getdata())
    assert menu['nativeInput']['palettes']==0x5080 and menu['nativeInput']['animationTiles']==0x6000
    assert menu['nativeInput']['paddedFront']==0xa001
    assert menu['nativeActions']['mapStatus']==0xd432 and menu['nativeActions']['scriptMode']==0xd437 and menu['nativeActions']['scriptRunning']==0xd438
    assert menu['nativeActions']['repelEffect']==0xdca3 and menu['nativeActions']['repelType']==0xdca0
    assert len(menu['moveData'])==253 and menu['moveData'][0]=={'power':40,'type':0}
    for button,stream in menu['nativeInput']['streams'].items():
        at=stream['bank']*0x4000+stream['address']-0x4000
        assert rom[at:at+3]==bytes([int(button),0,255])
    assert rom.count(bytes.fromhex('f070f53e05e0702180d03e80e0680e69'))==1
    assert rom.count(bytes.fromhex('1101a00e31f09d47'))==2
    for number in range(1,252):
        for variant in ('','shiny/'):
            png=archive.read(f'menus/front/{variant}{number}.png')
            assert struct.unpack('>II',png[16:24])==(56,56)
    assert menu['descriptions']['191'] == menu['moveDescriptions'][str(menu['tmMoves'][0])]
    for original in menu['sources']:
        data = archive.read(f"menus/{original['name']}.bin")
        assert data == rom[original['romOffset']:original['romOffset']+original['bytes']]
    encounters = json.loads(archive.read('maps/encounters.json'))
    assert encounters['dailyFlags'] == 0xdc1e and encounters['fishingSwarm'] == 0xdfd0
    assert len(encounters['fishing']) == 13
    for group in encounters['fishing'].values():
        assert len(group['rods']) == 3
        for rod in group['rods']:
            assert len(rod) == 2
            for slots in rod:
                assert abs(sum(slot['chance'] for slot in slots)-100) < 0.0001
                assert all(1 <= slot['id'] <= 251 and 1 <= slot['level'] <= 100 for slot in slots)
    capture = ROOT / "build/issues/crystal-room"
    if capture.exists():
        ram = (capture / "d000.bin").read_bytes()
        fixed = (capture / "c000.bin").read_bytes()
        assert archive.read("maps/header.bin") == (capture / "100.bin").read_bytes()
        room = catalog[f"{ram[0xcb7]}:{ram[0xcb8]}"]
        assert room["width"] == ram[0x19f] and room["height"] == ram[0x19e]
        stride = room["width"] + 6
        blocks = [fixed[0x800 + (y + 3) * stride + x + 3] for y in range(room["height"]) for x in range(room["width"])]
        assert blocks[0] == 0x14 and blocks[4] == 0x1f and blocks[13] == 0x1b
        assert room["blocks"][4] != blocks[4]  # The live bedroom callback changed this block.
        gfx = archive.read("tilesets/20.gfx")
        assert gfx[:64] == (capture / "8000.bin").read_bytes()[0x1000:0x1040]
    if not args.package_only:
        manifest = ET.parse(ROOT / 'Android/AndroidManifest.xml').getroot()
        version = manifest.attrib['{http://schemas.android.com/apk/res/android}versionName']
        with zipfile.ZipFile(ROOT / f'Releases/PixelNavigator_{version}.apk') as apk:
            for name in archive.namelist():
                assert apk.read('assets/games/pokemon_crystal_awakening/' + name) == archive.read(name), name
print(f"Passed: 408 maps, {len(sprites)} original object sprites, 251 normal/shiny species, live bedroom changes")
print("SHA256 " + hashlib.sha256(package.read_bytes()).hexdigest())
