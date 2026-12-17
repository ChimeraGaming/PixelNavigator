"""Extract Red Sun rooms from their native two-layer map archives."""

import argparse
import importlib.util
import io
import json
import struct
import zipfile
from pathlib import Path

from PIL import Image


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


def rooms(rom):
    root = 0x282fc
    groups = [pointer(rom, root + i * 4) if struct.unpack_from('<I', rom, root + i * 4)[0] else None
              for i in range(29)]
    if groups[2] != 0x28370 or groups[16] != 0x2858c or groups[24] != 0x287fc:
        raise ValueError('Unexpected Red Sun room table')
    for index in range(2, 29):
        start = groups[index]
        if start is None:
            continue
        end = next((value for value in groups[index + 1:] if value is not None), 0x28904)
        if end <= start or (end - start) % 12:
            raise ValueError(f'Invalid Red Sun room group {index}')
        kind = 'Network' if index >= 16 else 'Overworld'
        # The first two world-table slots contain scene data rather than
        # background archives. Live overworld area zero starts at slot two.
        area = (0x88 + index - 16) if index >= 16 else index - 2
        for room, offset in enumerate(range(start, end, 12)):
            if rom[offset:offset + 12] == bytes(12):
                continue
            archives = tuple(pointer(rom, offset + n * 4) for n in range(3))
            map_id = (room << 8) | area
            yield map_id, f'{kind} {index - 15 if index >= 16 else index - 1} - Room {room + 1}', offset, archives


def render(rom, archives, online, lz):
    tiles, palette_at, map_at = archives
    graphics = bytearray(0x10000)
    for bank in range(2):
        words, source, destination = struct.unpack_from('<III', rom, tiles + bank * 12)
        if words == 0:
            continue
        pixels = lz(rom, tiles + source)
        if words * 4 > len(pixels) or destination + words * 4 > len(graphics):
            raise ValueError(f'Invalid graphics task at {tiles:06x}')
        graphics[destination:destination + words * 4] = pixels[:words * 4]
    if struct.unpack_from('<I', rom, palette_at)[0] != 512:
        raise ValueError(f'Invalid palette at {palette_at:06x}')
    colors = []
    for value in struct.unpack_from('<256H', rom, palette_at + 4):
        colors.append(tuple(((value >> shift) & 31) * 255 // 31 for shift in (0, 5, 10)) + (255,))
    width, height = rom[map_at:map_at + 2]
    if width < 8 or height < 8:
        raise ValueError(f'Invalid room size at {map_at:06x}')
    offsets = struct.unpack_from('<II', rom, map_at + 4)
    tilemaps = rom[map_at:map_at + 12] + lz(rom, map_at + 12)
    if any(offset + width * height * 2 > len(tilemaps) for offset in offsets):
        raise ValueError(f'Invalid tilemap layers at {map_at:06x}')
    image = Image.new('RGBA', (width * 8, height * 8), (0, 0, 0, 255))
    output = image.load()
    # Overworld layer one holds foreground furnishings and must cover layer zero.
    for layer in ([0] if online else [0, 1]):
        base = 0
        for cell in range(width * height):
            entry = struct.unpack_from('<H', tilemaps, offsets[layer] + cell * 2)[0]
            tile = entry & 1023
            bank = entry >> 12
            x0, y0 = cell % width * 8, cell // width * 8
            for dy in range(8):
                sy = 7 - dy if entry & 0x800 else dy
                for dx in range(8):
                    sx = 7 - dx if entry & 0x400 else dx
                    if not online or layer == 0:
                        at = base + tile * 64 + sy * 8 + sx
                        index = graphics[at] if at < len(graphics) else 0
                    else:
                        at = base + tile * 32 + sy * 4 + sx // 2
                        index = (graphics[at] >> (4 * (sx & 1))) & 15 if at < len(graphics) else 0
                        if index:
                            index += bank * 16
                    if index:
                        output[x0 + dx, y0 + dy] = colors[index]
    return image


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('pack', type=Path)
    parser.add_argument('--preview', type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if len(rom) != 0x800000 or rom[0xac:0xb0] != b'B4WE':
        raise ValueError('Expected USA Battle Network 4 Red Sun')
    if '_part01.zip' not in args.pack.name:
        raise ValueError('Output path must end in _part01.zip')
    lz = decoder().lz
    catalog = {'maps': []}
    parts = [[]]
    sizes = [0]
    for map_id, name, record, archives in rooms(rom):
        online = (map_id & 255) >= 0x88
        image = render(rom, archives, online, lz)
        entry = {'id': map_id, 'name': name, 'file': f'map_{map_id:04x}.png',
                 'width': image.width, 'height': image.height,
                 'origin_x': image.width // 2, 'origin_y': image.height // 2,
                 'archive_pointer': 0x08000000 + record}
        if online:
            entry['excluded_background_layers'] = ['BG3']
        catalog['maps'].append(entry)
        output = io.BytesIO()
        image.save(output, 'PNG', optimize=True)
        path, data = 'maps/' + entry['file'], output.getvalue()
        if sizes[-1] + len(data) > 3_500_000:
            parts.append([])
            sizes.append(0)
        parts[-1].append((path, data))
        sizes[-1] += len(data)
        if map_id == 0x90 and args.preview:
            args.preview.parent.mkdir(parents=True, exist_ok=True)
            image.save(args.preview)
    catalog_data = (json.dumps(catalog, indent=2) + '\n').encode()
    parts[0].insert(0, ('maps/catalog.json', catalog_data))
    args.pack.parent.mkdir(parents=True, exist_ok=True)
    for index, files in enumerate(parts, 1):
        path = args.pack.with_name(args.pack.name.replace('_part01.zip', f'_part{index:02}.zip'))
        with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED) as archive:
            for name, data in files:
                archive.writestr(name, data)
        if path.stat().st_size >= 4_000_000:
            raise ValueError(f'Map part exceeds 4 MB: {path}')
        print(path.name, path.stat().st_size)
    print(f"Packaged {len(catalog['maps'])} Red Sun rooms")


if __name__ == '__main__':
    main()
