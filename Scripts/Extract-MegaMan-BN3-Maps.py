"""Extract Battle Network 3 Blue rooms from the native map archive."""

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
    groups = []
    for offset in range(0x2505c, 0x250d8, 4):
        value = struct.unpack_from('<I', rom, offset)[0]
        groups.append(pointer(rom, offset) if value else None)
    if groups[0] != 0x250d8 or groups[24] != 0x25684 or groups[30] != 0x257b0:
        raise ValueError('Unexpected Battle Network 3 Blue room table')
    for index, start in enumerate(groups):
        if start is None:
            continue
        end = next((value for value in groups[index + 1:] if value is not None), 0x25918)
        if end <= start or (end - start) % 12:
            raise ValueError(f'Invalid room table at {start:06x}')
        if index < 12:
            area, kind = index, 'Overworld'
        elif index >= 16:
            area, kind = 0x88 + index - 16, 'Network'
        else:
            raise ValueError(f'Unexpected area index {index}')
        for room, record in enumerate(range(start, end, 12)):
            if rom[record:record + 12] == bytes(12):
                continue
            archives = tuple(pointer(rom, record + part * 4) for part in range(3))
            map_id = (room << 8) | area
            yield map_id, f'{kind} {index + 1 if index < 12 else index - 15} - Room {room + 1}', record, archives


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('pack', type=Path)
    parser.add_argument('--preview', type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if len(rom) != 0x800000 or rom[0xac:0xb0] != b'A3XE':
        raise ValueError('Expected the USA Battle Network 3 Blue GBA ROM')
    if '_part01.zip' not in args.pack.name:
        raise ValueError('Output path must end in _part01.zip')

    render = decoder().extract
    catalog = {'maps': []}
    images = []
    for map_id, name, record, archives in room_tables(rom):
        image = render(rom, map_id, archive_override=archives)
        entry = {
            'id': map_id,
            'name': name,
            'file': f'map_{map_id:04x}.png',
            'width': image.width,
            'height': image.height,
            'archive_pointer': 0x08000000 + record,
        }
        if (map_id & 255) >= 0x88:
            entry['excluded_background_layers'] = ['BG1']
        catalog['maps'].append(entry)
        output = io.BytesIO()
        image.save(output, 'PNG', optimize=True)
        images.append(('maps/' + entry['file'], output.getvalue()))
        if map_id == 0x90 and args.preview:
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
    print(f"Packaged {len(catalog['maps'])} Battle Network 3 Blue maps in {len(parts)} parts")


if __name__ == '__main__':
    main()
