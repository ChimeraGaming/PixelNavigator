"""Extract BOF1 ABFE revision 0 map resources without emulator code or save data."""
import argparse
import hashlib
import json
import struct
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SHA1 = 'b30533f68037b47d5439bab0182169e4a643a38d'


def extract(path):
    rom = path.read_bytes()
    if hashlib.sha1(rom).hexdigest() != SHA1:
        raise ValueError('Expected Breath of Fire USA ABFE revision 0')
    half = lambda at: struct.unpack_from('<H', rom, at)[0]
    word = lambda at: struct.unpack_from('<I', rom, at)[0]
    files = {}
    banks = []
    for bank in range(9):
        offsets = [word(0xf9244 + bank * 16 + i * 4) - 0x08000000 for i in range(4)]
        count, attributes = half(offsets[0]), half(offsets[1]) * 4
        layout = rom[offsets[0] + 2:offsets[0] + 2 + count]
        expanded = []
        for index, value in enumerate(layout):
            value *= 4
            for bit in range(2 if bank == 8 else 3):
                if rom[offsets[0] + 2 + count + index // 8 + bit * (count // 8)] & (0x80 >> (index & 7)):
                    value |= 1024 << bit
            expanded.append(value)
        cells = []
        for index in range(attributes):
            value = rom[offsets[1] + 2 + index]
            for bit in range(2):
                if rom[offsets[1] + 2 + attributes + index // 8 + bit * ((attributes + 7) // 8)] & (0x80 >> (index & 7)):
                    value |= 256 << bit
            cells.append(value)
        name = 'maps/bank_%02d.bin' % bank
        files[name] = (struct.pack('<HH', count, attributes) + struct.pack('<%dH' % count, *expanded)
                       + struct.pack('<%dH' % attributes, *cells)
                       + rom[offsets[2]:offsets[2] + 8192] + rom[offsets[3]:offsets[3] + 1024])
        banks.append(dict(id=bank, file=name, layoutCount=count, attributeCount=attributes,
                          pointers=[value + 0x08000000 for value in offsets]))
    # Native initialization reverses each 16 by 16 sector block and places two blocks across.
    grid = bytearray(8192)
    for block in range(32):
        at = word(0xf91c4 + block * 4) - 0x08000000
        for y in range(16):
            for x in range(16):
                grid[(block // 2 * 16 + y) * 32 + block % 2 * 16 + x] = rom[at + 255 - y * 16 - x]
    files['maps/sectors.bin'] = grid
    files['sprites/templates.bin'] = rom[0x1e4804:0x1f4abc]
    def name(pointer):
        text = []
        for value in rom[pointer:pointer + 64]:
            if value == 0:
                break
            if value == 2:
                text.append(' ')
            elif 0x20 <= value <= 0x29:
                text.append(chr(ord('0') + value - 0x20))
            elif 0x2a <= value <= 0x43:
                text.append(chr(ord('A') + value - 0x2a))
            elif 0x48 <= value <= 0x61:
                text.append(chr(ord('a') + value - 0x48))
            elif value == 0xef:
                text.append('.')
            elif value == 0xf0:
                text.append('-')
            elif value == 0x44:
                text.append('/')
        return ''.join(text).strip()

    items = [name(word(0x14f530 + index * 4) - 0x08000000) for index in range(256)]
    enemies = []
    for index in range(128):
        at = 0x2d1698 + index * 31
        reward = 0x2d4674 + rom[at + 20] * 5
        multiplier = rom[at + 26] >> 4
        drop = rom[reward + 4]
        drops = sorted(set(rom[0x152a44 + drop * 2 + value] for value in rom[0x152a04:0x152a14]))
        enemies.append(dict(id=index, name=name(word(0x14e47c + index * 4) - 0x08000000),
                            hp=half(at + 9), ap=half(at + 11), level=rom[at + 13],
                            power=rom[at + 15] * 2, defense=rom[at + 16] * 2, speed=rom[at + 17],
                            xp=half(reward) * multiplier, zenny=half(reward + 2) * multiplier,
                            drops=[items[item] for item in drops if item < len(items)]))
    files['battle/enemies.json'] = json.dumps(dict(schema=1, enemies=enemies), separators=(',', ':')).encode()
    maps = []
    pickups = 0
    treasures = 0
    for map_id in range(496):
        descriptor = rom[0xf92d4 + map_id]
        items = []
        offset = half(0x2210fc + map_id * 2)
        if offset:
            if offset < 1024 or offset > 1173:
                raise ValueError('Unexpected hidden pickup table offset')
            for index in range(64):
                x, y, value = struct.unpack_from('<HHH', rom, 0x2210fc + offset + index * 6)
                items.append(dict(x=x & 0x7ff0, y=y & 0xfff0, item=value & 255,
                                  flag=value >> 8, direction=x & 15))
                if x & 0x8000:
                    break
            else:
                raise ValueError('Unterminated hidden pickup table')
        pickups += len(items)
        chests = []
        offset = half(0x21e97c + map_id * 2)
        if offset:
            if offset < 992 or offset > 3063:
                raise ValueError('Unexpected treasure table offset')
            flag_byte = rom[0x21e97c + offset]
            for index in range(8):
                x, y, value = struct.unpack_from('<HHH', rom, 0x21e97c + offset + 1 + index * 6)
                chests.append(dict(x=x & 0xfff0, y=y & 0xfff0, item=value & 255,
                                   kind=value >> 8, flagByte=flag_byte, flagBit=index,
                                   wide=(y & 15) == 7, openedTiles=not bool(x & 2)))
                if x & 1:
                    break
            else:
                raise ValueError('Unterminated treasure table')
        treasures += len(chests)
        # Native transition records used by USA routine 0x08029A9C.
        at = 0x1ac308 + half(0x1abb54 + map_id * 2)
        at += rom[at] + 1
        exits = []
        for index in range(rom[at]):
            x, y, dx, dy, destination, direction = struct.unpack_from('<HHHHHB', rom, at + 1 + index * 11)
            if x & 0x8000:
                continue
            exits.append(dict(x=x, y=y, destination=destination & 0x7fff, direction=direction))
        maps.append(dict(id=map_id, bank=descriptor >> 4, type=descriptor & 7,
                         special=bool(descriptor & 8), pickups=items, treasures=chests, exits=exits))
    catalog = dict(schema=1, game='breath_of_fire_gba', code='ABFE', revision=0,
                   romSha1=SHA1, banks=banks, maps=maps,
                   source='Original USA GBA cartridge resources',
                   rendering='Native 2D tiles, two map layers, live palettes and sprite templates')
    catalog['openedChestTiles'] = [half(0xa652c + index * 2) for index in range(4)]
    files['maps/catalog.json'] = json.dumps(catalog, separators=(',', ':')).encode()
    destination = ROOT / 'Maps/GBA/breath_of_fire/breath_of_fire/usa/breath_of_fire_gba_maps_usa.zip'
    destination.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(destination, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for name, data in files.items():
            archive.writestr(name, data)
    bundled_path = ROOT / 'Scripts/bundled-maps.json'
    bundled = json.loads(bundled_path.read_text(encoding='utf-8-sig'))
    bundled = [entry for entry in bundled if entry['game'] != 'breath_of_fire_gba']
    bundled.append(dict(game='breath_of_fire_gba', archives=[destination.relative_to(ROOT).as_posix()], entries=list(files)))
    bundled_path.write_text(json.dumps(bundled, indent=2) + '\n', encoding='utf-8')
    print('Extracted %d map descriptors, 9 layout banks, %d hidden and %d treasure references, %d bytes' %
          (len(maps), pickups, treasures, destination.stat().st_size))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    extract(parser.parse_args().rom)
