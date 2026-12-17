"""Extract Egg artwork and Party menu rules, checking them against the ROM."""
import hashlib
import io
import json
import re
import struct
import zipfile
from pathlib import Path
from PIL import Image
from crystal_menu_assets import raw_tiles
from extract_crystal_awakening import decompress, pointer, palettes

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'build/crystal-awakening-reference/pokezelda-main'
PACK = ROOT / 'Maps/GBC/pokemon/pokemon_crystal_awakening/v1.2.8/pokemon_crystal_awakening_maps_v1.2.8.zip'


def assets(rom, metadata):
    constants = re.findall(r'^\s*const (\w+)', (SOURCE / 'constants/move_constants.asm').read_text(), re.M)
    symbols = re.findall(r'^\s*db MONMENU_FIELD_MOVE,\s*MONMENUITEM_(\w+),\s*(\w+)',
                         (SOURCE / 'data/mon_menu.asm').read_text(), re.M)
    items = re.findall(r'^\s*const MONMENUITEM_(\w+)', (SOURCE / 'constants/menu_constants.asm').read_text(), re.M)
    table = b''.join(bytes([0, items.index(item) + 1, constants.index(move)]) for item, move in symbols)
    at = rom.find(table)
    assert at >= 0 and rom.find(table, at + 1) < 0
    metadata['fieldMoves'] = [constants.index(move) for _, move in symbols]
    metadata['partyMenuSource'] = {'fieldMoveOffset': at, 'fieldMoveBytes': table.hex()}
    matches = list(re.finditer(rb'\xcd..\xfa..\xfe\xfd\x28.\xfa(..)\xa7\x20.', rom, re.S))
    assert len(matches) == 1
    link = struct.unpack('<H', matches[0].group(1))[0]
    assert 0xc000 <= link < 0xd000
    metadata['partyMenuSource'].update(linkMode=link, menuSignatureOffset=matches[0].start())
    output = {}
    raw = raw_tiles(SOURCE / 'gfx/icons/egg.png')
    icon_at = rom.find(raw)
    assert icon_at >= 0 and len(raw) == 128
    colors = palettes(SOURCE / 'gfx/stats/party_menu_ob.pal')[8:12]
    for frame in range(2):
        image = Image.new('RGBA', (16, 16))
        for y in range(16):
            for x in range(16):
                pos = frame * 64 + ((y // 8) * 2 + x // 8) * 16 + (y % 8) * 2
                shade = (raw[pos] >> (7 - x % 8) & 1) | (raw[pos + 1] >> (7 - x % 8) & 1) << 1
                image.putpixel((x, y), (*colors[shade], 255) if shade else (0, 0, 0, 0))
        out = io.BytesIO()
        image.save(out, format='PNG')
        output['menus/icons/' + ('frame2/' if frame else '') + 'egg.png'] = out.getvalue()
    table = metadata['summarySources']['picPointers']
    bank, address = struct.unpack_from('<BH', rom, table + 252 * 6)
    front_at = pointer(bank + 0x36, address)
    raw = decompress(rom, front_at)
    assert len(raw) >= 400
    original = Image.open(SOURCE / 'gfx/pokemon/egg/front.png').convert('RGB')
    source_shades = {}
    palette_at = metadata['summarySources']['palettes'] + 253 * 8
    words = struct.unpack_from('<HH', rom, palette_at)
    colors = [(255, 255, 255), *[tuple(((word >> shift) & 31) * 255 // 31 for shift in (0, 5, 10)) for word in words], (0, 0, 0)]
    image = Image.new('RGBA', (56, 56))
    for y in range(40):
        for x in range(40):
            pos = ((x // 8) * 5 + y // 8) * 16 + (y % 8) * 2
            shade = (raw[pos] >> (7 - x % 8) & 1) | (raw[pos + 1] >> (7 - x % 8) & 1) << 1
            source_shades.setdefault(original.getpixel((x, y)), set()).add(shade)
            image.putpixel((47 - x, y + 16), (*colors[shade], 255) if shade else (0, 0, 0, 0))
    assert all(len(value) == 1 for value in source_shades.values())
    assert source_shades[(255, 255, 255)] == {0} and source_shades[(0, 0, 0)] == {3}
    out = io.BytesIO()
    image.save(out, format='PNG')
    output['menus/front/egg.png'] = out.getvalue()
    metadata['partyMenuSource'].update(eggIconOffset=icon_at, eggFrontOffset=front_at, eggPaletteOffset=palette_at)
    return output


def main():
    rom = (ROOT / 'build/issues/crystal-game.gbc').read_bytes()
    with zipfile.ZipFile(PACK) as archive:
        entries = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    metadata = json.loads(dict((entry.filename, data) for entry, data in entries)['menus/native.json'])
    output = assets(rom, metadata)
    output['menus/native.json'] = json.dumps(metadata, ensure_ascii=False).encode('utf-8')
    temporary = PACK.with_suffix('.updated.zip')
    with zipfile.ZipFile(temporary, 'w') as archive:
        for entry, data in entries:
            archive.writestr(entry, output.pop(entry.filename, data))
        for name, data in output.items():
            archive.writestr(name, data, compress_type=zipfile.ZIP_DEFLATED)
    with zipfile.ZipFile(temporary) as archive:
        assert archive.testzip() is None
        for entry, data in entries:
            if entry.filename != 'menus/native.json':
                assert archive.read(entry.filename) == data
    temporary.replace(PACK)
    proof = {'romMd5': hashlib.md5(rom).hexdigest(), 'source': metadata['partyMenuSource'],
             'packageSha256': hashlib.sha256(PACK.read_bytes()).hexdigest(),
             'limits': 'ROM extraction proof. Native live screen comparisons remain required.'}
    (ROOT / 'build/checklist-work-20261007/crystal-party-metadata-proof.json').write_text(json.dumps(proof, indent=2) + '\n')
    print(json.dumps(proof, indent=2))


if __name__ == '__main__':
    main()
