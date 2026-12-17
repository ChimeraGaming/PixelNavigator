"""Extract USA BN1 maps with the game's BG character bases and layer order."""
import argparse
import io
import json
import struct
import zipfile
from pathlib import Path
from PIL import Image


def lz(rom, offset):
    assert rom[offset] == 0x10
    size = int.from_bytes(rom[offset + 1:offset + 4], 'little')
    offset += 4
    result = bytearray()
    while len(result) < size:
        flags = rom[offset]
        offset += 1
        for bit in range(7, -1, -1):
            if len(result) >= size:
                break
            if flags & (1 << bit):
                a, b = rom[offset:offset + 2]
                offset += 2
                count, distance = (a >> 4) + 3, ((a & 15) << 8) + b + 1
                for _ in range(count):
                    result.append(result[-distance])
            else:
                result.append(rom[offset])
                offset += 1
    return result[:size]


def archives(rom, map_id):
    area, room = map_id & 255, map_id >> 8
    table = 0x12bf4 if area < 0x80 else 0x12c0c
    group = struct.unpack_from('<I', rom, table + (area if area < 0x80 else area - 0x80) * 4)[0] - 0x08000000
    return [p - 0x08000000 for p in struct.unpack_from('<III', rom, group + room * 12)]


def extract(rom, map_id, direct_tasks=(), archive_override=None, tile_overrides=()):
    tiles, pal, maps = archive_override if archive_override is not None else archives(rom, map_id)
    vram = bytearray(0x10000)
    for bank in range(3):
        words, source, destination = struct.unpack_from('<III', rom, tiles + bank * 12)
        data = lz(rom, tiles + source)
        assert len(data) >= words * 4 and destination + words * 4 <= 0xe000
        vram[destination:destination + words * 4] = data[:words * 4]
    for pointer in direct_tasks:
        task = pointer - 0x08000000
        destination, words = struct.unpack_from('<II', rom, task)
        assert rom[task + 8] == 0 and 0x06000000 <= destination < 0x06008000
        source = struct.unpack_from('<I', rom, task + 12)[0] - 0x08000000
        destination -= 0x06000000
        assert 0 < words * 4 <= 0x8000 - destination and 0 <= source <= len(rom) - words * 4
        vram[destination:destination + words * 4] = rom[source:source + words * 4]
    for destination, source, length in tile_overrides:
        assert destination % 32 == 0 and source % 32 == 0 and length % 32 == 0
        assert 0 <= destination <= len(vram) - length and 0 <= source <= len(rom) - length
        vram[destination:destination + length] = rom[source:source + length]
    length = struct.unpack_from('<I', rom, pal)[0]
    palette = [(0, 0, 0, 0)] * 256
    for i in range(length // 2):
        c = struct.unpack_from('<H', rom, pal + 4 + i * 2)[0]
        palette[i] = tuple(((c >> shift) & 31) * 255 // 31 for shift in (0, 5, 10)) + (255,)
    width, height = rom[maps:maps + 2]
    offsets = struct.unpack_from('<III', rom, maps + 4)
    tilemaps = bytes(rom[maps:maps + 16]) + lz(rom, maps + 16)
    image = Image.new('RGBA', (width * 8, height * 8), (0, 0, 0, 255))
    pixels = image.load()
    # Native priorities are BG1=3, BG2=2, BG3=1. BG3 uses character block 1.
    # Every online area uses BG1 as a repeating, sometimes animated backdrop.
    # Keep the walkable BG2/BG3 map but never bake BG1 into the map image.
    online = (map_id & 255) >= 0x80
    for layer in ([1, 2] if online else [0, 1, 2]):
        char_base = 0x4000 if layer == 2 else 0
        for cell in range(width * height):
            entry = struct.unpack_from('<H', tilemaps, offsets[layer] + cell * 2)[0]
            tile, bank = entry & 1023, entry >> 12
            x, y = cell % width * 8, cell // width * 8
            for py in range(8):
                ty = 7 - py if entry & 0x800 else py
                for px in range(8):
                    tx = 7 - px if entry & 0x400 else px
                    value = vram[char_base + tile * 32 + ty * 4 + tx // 2]
                    index = (value >> (4 * (tx & 1))) & 15
                    if index:
                        pixels[x + px, y + py] = palette[bank * 16 + index]
    return image


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('pack', type=Path)
    parser.add_argument('--preview', type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    assert rom[0xac:0xb0] == b'AREE' and rom[0xbc] == 0 and len(rom) == 0x800000
    with zipfile.ZipFile(args.pack) as archive:
        entries = {name: archive.read(name) for name in archive.namelist()}
    previous = {item['id']: item for item in json.loads(entries['maps/catalog.json'])['maps']}
    definitions = json.loads(Path(__file__).with_name('megaman-bn1-maps.json').read_text(encoding='utf-8'))
    catalog = {'maps': []}
    for definition in definitions['maps']:
        assert archives(rom, definition['id']) == definition['archives'], definition
        item = {'id': definition['id'], 'name': definition['name'], 'file': f"map_{definition['id']:04x}.png"}
        if item['id'] & 255 >= 0x80:
            item['excluded_background_layers'] = ['BG1']
        image = extract(rom, item['id'], definition.get('direct_tasks', []))
        item['width'], item['height'] = image.size
        if item['id'] in previous:
            assert image.size == (previous[item['id']]['width'], previous[item['id']]['height'])
            item['name'] = previous[item['id']]['name']
        catalog['maps'].append(item)
        buffer = io.BytesIO()
        image.save(buffer, format='PNG', optimize=True)
        entries['maps/' + item['file']] = buffer.getvalue()
        if item['id'] == 0x90 and args.preview:
            args.preview.parent.mkdir(parents=True, exist_ok=True)
            image.save(args.preview)
    assert set(previous).issubset({item['id'] for item in catalog['maps']})
    entries['maps/catalog.json'] = (json.dumps(catalog, indent=2) + '\n').encode('utf-8')
    temporary = args.pack.with_suffix('.tmp.zip')
    with zipfile.ZipFile(temporary, 'w', zipfile.ZIP_DEFLATED) as archive:
        for name, data in entries.items():
            archive.writestr(name, data)
    temporary.replace(args.pack)
    print(f"Packaged {len(catalog['maps'])} native overworld maps; added {len(catalog['maps'])-len(previous)} missing maps. Online backdrop omitted.")


if __name__ == '__main__':
    main()
