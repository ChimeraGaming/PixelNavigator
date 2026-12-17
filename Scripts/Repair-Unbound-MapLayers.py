"""Restore native layer-type 3 upper tiles in the existing Unbound map package."""
import argparse
import io
import json
import struct
import zipfile
from functools import lru_cache
from pathlib import Path
from PIL import Image
import runpy

decompress = runpy.run_path(str(Path(__file__).with_name('Extract-Unbound-Badges.py')))['decompress']


def repair(rom, package, staging):
    @lru_cache(None)
    def tileset(address):
        graphics, palettes, blocks = struct.unpack_from('<3I', rom, address + 4)
        attributes = struct.unpack_from('<I', rom, address + 20)[0]
        graphics, palettes, blocks, attributes = [n - 0x08000000 if n else 0 for n in
                                                  (graphics, palettes, blocks, attributes)]
        data = decompress(rom, graphics) if rom[address] else rom[graphics:graphics + 0x5000]
        return data, palettes, blocks, attributes

    overlays = {}
    with zipfile.ZipFile(package) as source, zipfile.ZipFile(staging, 'w', zipfile.ZIP_DEFLATED) as target:
        for entry in source.infolist():
            data = source.read(entry)
            if entry.filename.startswith('maps/layout_') and entry.filename.endswith('.png') and '.layers.' not in entry.filename:
                address = int(entry.filename.split('_')[1].split('.')[0], 16)
                width, height, border, grid, primary, secondary = struct.unpack_from('<6I', rom, address)
                primary, secondary = tileset(primary - 0x08000000), tileset(secondary - 0x08000000)
                grid = struct.unpack_from('<' + str(width * height) + 'H', rom, grid - 0x08000000)
                image = Image.open(io.BytesIO(data)).convert('RGBA')
                if image.size != (width * 16, height * 16):
                    raise ValueError('Map dimensions differ: ' + entry.filename)
                overlay = Image.new('RGBA', image.size)
                cells = 0
                for i, value in enumerate(grid):
                    block = value & 1023
                    bank = primary if block < 640 else secondary
                    block = block if block < 640 else block - 640
                    attributes = struct.unpack_from('<I', rom, bank[3] + block * 4)[0]
                    if attributes >> 28 != 3:
                        continue
                    cells += 1
                    # The native third layer uses the next four tile entries.
                    tiles = struct.unpack_from('<4H', rom, bank[2] + block * 16 + 16)
                    for quarter, tile in enumerate(tiles):
                        tile_id, palette_id = tile & 1023, tile >> 12
                        graphics = primary[0] if tile_id < 640 else secondary[0]
                        tile_id = tile_id if tile_id < 640 else tile_id - 640
                        packed = graphics[tile_id * 32:(tile_id + 1) * 32]
                        if len(packed) != 32:
                            if tile_id * 32 >= len(graphics):
                                continue
                            raise ValueError('Incomplete original map tile')
                        palette_source = primary if palette_id < 7 else secondary
                        palette = struct.unpack_from('<16H', rom, palette_source[1] + palette_id * 32)
                        for y in range(8):
                            for x in range(8):
                                sx, sy = (7 - x if tile & 1024 else x), (7 - y if tile & 2048 else y)
                                index = packed[sy * 4 + sx // 2] >> ((sx % 2) * 4) & 15
                                if not index:
                                    continue
                                color = palette[index]
                                pixel = ((color & 31) * 8, ((color >> 5) & 31) * 8, ((color >> 10) & 31) * 8, 255)
                                overlay.putpixel(((i % width) * 16 + (quarter % 2) * 8 + x,
                                                  (i // width) * 16 + (quarter // 2) * 8 + y), pixel)
                if cells and overlay.getbbox():
                    image.alpha_composite(overlay)
                    output = io.BytesIO()
                    image.save(output, format='PNG')
                    data = output.getvalue()
                    output = io.BytesIO()
                    overlay.save(output, format='PNG')
                    overlays[entry.filename.replace('.png', '.layers.png')] = output.getvalue()
            if '.layers.png' not in entry.filename:
                target.writestr(entry, data)
        for name, data in overlays.items():
            target.writestr(name, data)
    return overlays


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    package = root / 'Maps/GBA/pokemon/pokemon_unbound/v2.1.1.1/pokemon_unbound_maps_v2.1.1.1.zip'
    backup = root / 'build/issues/unbound-maps-before-layers.zip'
    if not backup.exists():
        backup.write_bytes(package.read_bytes())
    staging = root / 'build/issues/unbound-maps-layers.zip'
    overlays = repair(args.rom.read_bytes(), backup, staging)
    staging.replace(package)
    path = root / 'Scripts/bundled-maps.json'
    groups = json.loads(path.read_text(encoding='utf-8-sig'))
    if not any(group['game'] == 'pokemon_unbound' for group in groups):
        groups.append(dict(game='pokemon_unbound', archives=[package.relative_to(root).as_posix()], entries=[]))
    for group in groups:
        if group['game'] == 'pokemon_unbound':
            group['entries'] = sorted({entry for entry in group['entries'] if '.layers.png' not in entry} | overlays.keys())
    path.write_text(json.dumps(groups, separators=(',', ':')), encoding='utf-8')
    print(f'Restored original upper layers in {len(overlays)} maps; sparse overlays also repair older installed map packs.')
