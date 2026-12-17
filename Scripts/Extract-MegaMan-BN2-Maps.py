"""Extract Battle Network 2 rooms using the native map archive tables."""

import argparse
import importlib.util
import io
import json
import struct
import zipfile
from pathlib import Path


def decoder():
    path = Path(__file__).with_name('Extract-MegaMan-BN1-Maps.py')
    spec = importlib.util.spec_from_file_location('megaman_bn1_maps', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def pointer(rom, offset):
    value = struct.unpack_from('<I', rom, offset)[0]
    if not 0x08000000 <= value < 0x08000000 + len(rom):
        raise ValueError(f'Invalid ROM pointer at {offset:06x}: {value:08x}')
    return value - 0x08000000


def room_tables(rom):
    world_table = pointer(rom, 0x1d2b0)
    online_table = pointer(rom, 0x1d2b8)
    online_end = pointer(rom, 0x1d2b4)
    if (world_table, online_table, online_end) != (0x1f1d0, 0x1f1f4, 0x1fc00):
        raise ValueError('Unexpected Battle Network 2 map table layout')
    for kind, start, end, first_area, limit in (
        ('Overworld', world_table, online_table, 0, pointer(rom, online_table)),
        ('Network', online_table, 0x1f248, 0x80, online_end),
    ):
        starts = []
        for offset in range(start, end, 4):
            value = struct.unpack_from('<I', rom, offset)[0]
            starts.append(pointer(rom, offset) if value else None)
        for area, area_start in enumerate(starts):
            if area_start is None:
                continue
            next_start = next((value for value in starts[area + 1:] if value is not None), limit)
            if next_start <= area_start or (next_start - area_start) % 12:
                raise ValueError(f'Invalid {kind} area {area + 1} room table')
            for room, offset in enumerate(range(area_start, next_start, 12)):
                if rom[offset:offset + 12] == bytes(12):
                    continue
                archives = tuple(pointer(rom, offset + index * 4) for index in range(3))
                map_id = (room << 8) | (first_area + area)
                name = f'{kind} {area + 1} - Room {room + 1}'
                if map_id == 0x0900:
                    name = 'Classroom'
                yield map_id, name, offset, archives


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('pack', type=Path)
    parser.add_argument('--preview', type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if len(rom) != 0x1000000 or rom[0xac:0xb0] != b'AE2E':
        raise ValueError('Expected the 16 MiB English Battle Network 2 GBA ROM')

    render = decoder().extract
    if '_part01.zip' not in args.pack.name:
        raise ValueError('Output path must end in _part01.zip')
    catalog = {'maps': []}
    images = []
    for map_id, name, record, archives in room_tables(rom):
        # Network 17 room 1 loads barricade graphics over the base archive tiles.
        # These ROM bytes match the game's live VRAM; without them the barriers
        # decode as stray digits in the packaged full-room map.
        barrier_tiles = (
            (0x11a0, 0x7baa40, 0x220),
            (0x5ac0, 0x7ba7e0, 0xa0),
            (0x5b60, 0x7ba800, 0x20),
            (0x5b80, 0x7ba8a0, 0x60),
            (0x5be0, 0x7ba840, 0x20),
            (0x5c00, 0x7ba920, 0xc0),
            (0x5cc0, 0x7ba940, 0x20),
            (0x5ce0, 0x7baa00, 0x40),
        ) if map_id == 0x0090 else ()
        image = render(rom, map_id, archive_override=archives, tile_overrides=barrier_tiles)
        entry = {
            'id': map_id,
            'name': name,
            'file': f'map_{map_id:04x}.png',
            'width': image.width,
            'height': image.height,
            'archive_pointer': 0x08000000 + record,
        }
        if (map_id & 0xff) >= 0x80:
            entry['excluded_background_layers'] = ['BG1']
        catalog['maps'].append(entry)
        output = io.BytesIO()
        image.save(output, 'PNG', optimize=True)
        images.append(('maps/' + entry['file'], output.getvalue()))
        if map_id == 0x0900 and args.preview:
            args.preview.parent.mkdir(parents=True, exist_ok=True)
            image.save(args.preview)

    catalog_bytes = (json.dumps(catalog, indent=2) + '\n').encode('utf-8')
    parts = [[('maps/catalog.json', catalog_bytes)]]
    sizes = [len(catalog_bytes)]
    for name, data in images:
        if sizes[-1] + len(data) > 3_500_000:
            parts.append([])
            sizes.append(0)
        parts[-1].append((name, data))
        sizes[-1] += len(data)

    args.pack.parent.mkdir(parents=True, exist_ok=True)
    for index, entries in enumerate(parts, 1):
        path = args.pack.with_name(args.pack.name.replace('_part01.zip', f'_part{index:02}.zip'))
        with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED) as pack:
            for name, data in entries:
                pack.writestr(name, data)
        if path.stat().st_size >= 4_000_000:
            raise ValueError(f'Map part exceeds 4 MB: {path}')
        print(f'{path.name}: {path.stat().st_size} bytes')
    print(f"Packaged {len(catalog['maps'])} Battle Network 2 maps in {len(parts)} parts")


if __name__ == '__main__':
    main()
