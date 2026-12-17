"""Read Crystal's native Dex graphics, orders and entry text from the cartridge."""
import hashlib
import json
import re
import struct
import zipfile
from pathlib import Path
from crystal_menu_assets import raw_tiles
from extract_crystal_awakening import decompress, palettes, pointer

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'build/crystal-awakening-reference/pokezelda-main'
PACK = ROOT / 'Maps/GBC/pokemon/pokemon_crystal_awakening/v1.2.8/pokemon_crystal_awakening_maps_v1.2.8.zip'


def encode(value, chars):
    result = bytearray()
    symbols = sorted(chars, key=len, reverse=True)
    while value:
        symbol = next((s for s in symbols if value.startswith(s)), None)
        assert symbol is not None, value
        result.append(chars[symbol])
        value = value[len(symbol):]
    return bytes(result)


def extract(rom, metadata):
    gfx = list(re.finditer(rb'\x21(..)\x11\x10\x93\xcd..\x21(..)\x11\x00\x80\xcd..\x3e\x06\xcd', rom, re.S))
    assert len(gfx) == 1
    pos = pointer(gfx[0].start() // 0x4000, struct.unpack('<H', gfx[0].group(1))[0])
    tiles = decompress(rom, pos)
    assert len(tiles) == 58 * 16 and tiles == raw_tiles(SOURCE / 'gfx/pokedex/pokedex.png')[:len(tiles)]
    original_pals = palettes(SOURCE / 'gfx/sgb/predef.pal')
    encoded_pals = b''.join(struct.pack('<H', round(r*31/255) | round(g*31/255) << 5 | round(b*31/255) << 10) for r,g,b in original_pals)
    pal_at = rom.find(encoded_pals)
    assert pal_at >= 0
    dex = {'sources': {'tiles': pos, 'palette': pal_at + 29 * 8},
           'colors': original_pals[29*4:30*4], 'entries': []}
    symbols = re.findall(r'^\s*const (\w+)', (SOURCE / 'constants/pokemon_constants.asm').read_text(), re.M)[:251]
    for kind, file in [('new','dex_order_new.asm'), ('alpha','dex_order_alpha.asm')]:
        order = re.findall(r'^\s*db (\w+)', (SOURCE / ('data/pokemon/' + file)).read_text(), re.M)
        values = [symbols.index(symbol) + 1 for symbol in order]
        assert len(values) == 251 and len(set(values)) == 251
        at = rom.find(bytes(values))
        assert at >= 0
        dex[kind + 'Order'] = values
        dex['sources'][kind + 'Order'] = at
    paths = re.findall(r'INCLUDE "(data/pokemon/dex_entries/[^\"]+)"', (SOURCE / 'data/pokemon/dex_entries.asm').read_text())
    assert len(paths) == 251
    for index, path in enumerate(paths, 1):
        text = (SOURCE / path).read_text()
        header = re.search(r'db "([^\"]+)"', text)[1]
        height, weight = map(int, re.search(r'dw (\d+),\s*(\d+)', text).groups())
        lines = re.findall(r'^\s*(db|next|page)\s+"([^\"]+)"', text, re.M)[1:]
        encoded = bytearray(encode(header, metadata['characters']))
        encoded.extend(struct.pack('<HH', height, weight))
        pages = [[]]
        for command, value in lines:
            if command == 'page':
                encoded.append(0x50)
                pages.append([])
            elif command == 'next':
                encoded.append(0x4e)
            encoded.extend(encode(value, metadata['characters']))
            pages[-1].append(value.replace('@', '').replace('#', 'POKé'))
        assert len(pages) == 2
        at = rom.find(encoded)
        assert at >= 0, path
        dex['entries'].append({'category': header.replace('@', ''), 'height':height, 'weight':weight,
                               'pages':['\n'.join(page) for page in pages], 'romOffset':at})
    return {'menus/dex_tiles.bin': tiles, 'menus/dex.json': json.dumps(dex, ensure_ascii=False).encode('utf-8')}, dex


def main():
    rom = (ROOT / 'build/issues/crystal-game.gbc').read_bytes()
    with zipfile.ZipFile(PACK) as archive:
        entries = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    metadata = json.loads(dict((entry.filename, data) for entry, data in entries)['menus/native.json'])
    output, dex = extract(rom, metadata)
    temp = PACK.with_suffix('.updated.zip')
    with zipfile.ZipFile(temp, 'w') as archive:
        for entry,data in entries:
            archive.writestr(entry, output.pop(entry.filename, data))
        for name,data in output.items():
            archive.writestr(name,data,compress_type=zipfile.ZIP_DEFLATED)
    with zipfile.ZipFile(temp) as archive:
        assert archive.testzip() is None
        for entry,data in entries:
            if entry.filename not in ('menus/dex.json','menus/dex_tiles.bin'):
                assert archive.read(entry.filename) == data
    temp.replace(PACK)
    proof = {'romMd5': hashlib.md5(rom).hexdigest(), 'sources':dex['sources'], 'verifiedEntries':251,
             'packageSha256':hashlib.sha256(PACK.read_bytes()).hexdigest(),
             'limits':'ROM data and graphics verified. Live page appearance is not certified.'}
    (ROOT / 'build/checklist-work-20261007/crystal-dex-extraction-proof.json').write_text(json.dumps(proof,indent=2)+'\n')
    print(json.dumps(proof,indent=2))


if __name__ == '__main__':
    main()
