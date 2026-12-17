"""Render all native BOF2 GBA area maps into 256px ROM-derived tiles.

Requires a verified Europe AB2P revision-0 ROM and Pillow. The source ROM is
read only. BG3 and BG2 are composed with the same transparent tile rules as
the GBA; dynamic actors are supplied by the live tracker separately.
"""
import argparse
import hashlib
import importlib.util
import io
import json
import struct
import zipfile
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
EXTRACTOR_PATH = ROOT / 'Scripts/Extract-Bof2-Gba.py'
spec = importlib.util.spec_from_file_location('bof2_extract', EXTRACTOR_PATH)
extractor = importlib.util.module_from_spec(spec)
spec.loader.exec_module(extractor)


def half(data, offset):
    return struct.unpack_from('<H', data, offset)[0]


def palette_mask(rom, palette_id):
    at = extractor.PALETTE_INDEX + half(
        rom, extractor.PALETTE_INDEX + palette_id * 2)
    return rom[at]


def palette_for_area(rom, palette_id):
    palette = bytearray(256)
    at = extractor.PALETTE_INDEX + half(rom, extractor.PALETTE_INDEX + palette_id * 2)
    mask = palette_mask(rom, palette_id)
    at += 1
    for bank in range(1, 8):
        if mask & (1 << (bank - 1)):
            chunk = half(rom, at)
            at += 2
            start = extractor.PALETTE_CHUNKS + chunk
            if start + 32 > extractor.PALETTE_CHUNK_END:
                raise ValueError('Palette chunk out of bounds: %d' % palette_id)
            palette[bank * 32:(bank + 1) * 32] = rom[start:start + 32]
    colors = []
    for index in range(128):
        raw = half(palette, index * 2)
        colors.append(((raw & 31) * 255 // 31,
                       ((raw >> 5) & 31) * 255 // 31,
                       ((raw >> 10) & 31) * 255 // 31, 255))
    return colors


def graphics_for_area(area, resources, raw_graphics):
    vram = bytearray(0x8000)
    for assignment in area['graphics']:
        item = resources[assignment['resource']]
        source = item['offset']
        size = item['size']
        target = assignment['vramOffset']
        if target + size > len(vram) or source + size > len(raw_graphics):
            raise ValueError('Area %d graphics bounds' % area['id'])
        vram[target:target + size] = raw_graphics[source:source + size]
    # The loader synthesizes these solid-color tiles rather than storing them.
    for number in range(1, 16):
        vram[number * 32:(number + 1) * 32] = bytes([number * 17]) * 32
    return vram


def make_renderer(rom, area, resources, raw_graphics, layout, low, high,
                  q_offset, pages):
    # World area 0 preserves the palette loaded by area 88. Its descriptor's
    # palette ID 2 has an empty mask, while both areas use identical graphics.
    # Live world banks 3-7 match palette 0's ROM chunks byte-for-byte; banks
    # 1-2 are game-cycled variants of the same ROM colors.
    palette_id = 0 if area['id'] == 0 and area['paletteId'] == 2 else area['paletteId']
    colors = palette_for_area(rom, palette_id)
    vram = graphics_for_area(area, resources, raw_graphics)
    tile_cache = {}
    metatile_cache = {}
    pair_cache = {}
    blank = Image.new('RGBA', (16, 16))

    def tile(raw_entry):
        cached = tile_cache.get(raw_entry)
        if cached is not None:
            return cached
        number = raw_entry & 1023
        bank = (raw_entry >> 10) & 7
        flip_x = bool(raw_entry & 0x4000)
        flip_y = bool(raw_entry & 0x8000)
        image = Image.new('RGBA', (8, 8))
        px = image.load()
        start = number * 32
        for y in range(8):
            sy = 7 - y if flip_y else y
            for x in range(8):
                sx = 7 - x if flip_x else x
                raw = vram[start + sy * 4 + (sx >> 1)]
                value = (raw >> ((sx & 1) * 4)) & 15
                if value:
                    px[x, y] = colors[bank * 16 + value]
        tile_cache[raw_entry] = image
        return image

    def metatile(number):
        cached = metatile_cache.get(number)
        if cached is not None:
            return cached
        q_at = q_offset + number * 8
        if q_at + 8 > len(rom):
            raise ValueError('Area %d q index %d out of ROM' % (area['id'], number))
        entries = struct.unpack_from('<4H', rom, q_at)
        image = Image.new('RGBA', (16, 16))
        for index, entry in enumerate(entries):
            image.alpha_composite(tile(entry), ((index & 1) * 8,
                                                 (index >> 1) * 8))
        metatile_cache[number] = image
        return image

    def group_id(x, y, base):
        a, b = y & 255, x & 255
        block = pages[base + (a & 0xF0) + ((b >> 4) & 15)] << 6
        index = block + ((a & 14) << 2) + ((b & 14) >> 1)
        if index * 2 + 2 > len(layout):
            raise ValueError('Area %d layout index %d out of range' %
                             (area['id'], index))
        metatile_id = half(layout, index * 2)
        sub = metatile_id * 4 + (a & 1) * 2 + (b & 1)
        if sub >= len(low) or sub >= len(high):
            raise ValueError('Area %d tile index %d out of range' %
                             (area['id'], sub))
        return (high[sub] << 8) | low[sub]

    def pair(bg3, bg2):
        key = (bg3, bg2)
        cached = pair_cache.get(key)
        if cached is not None:
            return cached
        entries3 = struct.unpack_from('<4H', rom, q_offset + bg3 * 8)
        entries2 = struct.unpack_from('<4H', rom, q_offset + bg2 * 8)
        if all((entry & 1023) == 15 for entry in entries3 + entries2):
            image = blank
        else:
            image = Image.new('RGBA', (16, 16))
            image.alpha_composite(metatile(bg3))
            image.alpha_composite(metatile(bg2))
        pair_cache[key] = image
        return image

    def render_block(block_x, block_y):
        image = Image.new('RGBA', (256, 256))
        for iy in range(16):
            y = block_y * 16 + iy
            for ix in range(16):
                x = block_x * 16 + ix
                bg3 = group_id(x, y, 0x100)
                bg2 = group_id(x, y, 0)
                image.alpha_composite(pair(bg3, bg2), (ix * 16, iy * 16))
        return image

    return render_block


def make_index_renderer(rom, area, resources, raw_graphics, layout, low,
                        high, q_offset, pages):
    """Return native BG palette indices for areas with inherited colors.

    Zero means preserve the static pixel; indices 1..127 are live BG palette
    lookups. This uses the same ROM layout, q definitions and VRAM resources
    as the RGBA renderer, before any palette colors are applied.
    """
    vram = graphics_for_area(area, resources, raw_graphics)
    tile_cache, metatile_cache, pair_cache = {}, {}, {}

    def overlay(dst, src, xy):
        dst.paste(src, xy, src.point(lambda value: 255 if value else 0))

    def tile(entry):
        cached = tile_cache.get(entry)
        if cached is not None:
            return cached
        number = entry & 1023
        bank = (entry >> 10) & 7
        flip_x = bool(entry & 0x4000)
        flip_y = bool(entry & 0x8000)
        image = Image.new('L', (8, 8))
        pixels = image.load()
        start = number * 32
        for y in range(8):
            sy = 7 - y if flip_y else y
            for x in range(8):
                sx = 7 - x if flip_x else x
                value = (vram[start + sy * 4 + (sx >> 1)] >> ((sx & 1) * 4)) & 15
                pixels[x, y] = bank * 16 + value if value else 0
        tile_cache[entry] = image
        return image

    def metatile(number):
        cached = metatile_cache.get(number)
        if cached is not None:
            return cached
        entries = struct.unpack_from('<4H', rom, q_offset + number * 8)
        image = Image.new('L', (16, 16))
        for index, entry in enumerate(entries):
            overlay(image, tile(entry), ((index & 1) * 8, (index >> 1) * 8))
        metatile_cache[number] = image
        return image

    def group_id(x, y, base):
        a, b = y & 255, x & 255
        block = pages[base + (a & 0xF0) + ((b >> 4) & 15)] << 6
        index = block + ((a & 14) << 2) + ((b & 14) >> 1)
        metatile_id = half(layout, index * 2)
        sub = metatile_id * 4 + (a & 1) * 2 + (b & 1)
        return (high[sub] << 8) | low[sub]

    def pair(bg3, bg2):
        key = (bg3, bg2)
        cached = pair_cache.get(key)
        if cached is not None:
            return cached
        entries3 = struct.unpack_from('<4H', rom, q_offset + bg3 * 8)
        entries2 = struct.unpack_from('<4H', rom, q_offset + bg2 * 8)
        image = Image.new('L', (16, 16))
        if not all((entry & 1023) == 15 for entry in entries3 + entries2):
            overlay(image, metatile(bg3), (0, 0))
            overlay(image, metatile(bg2), (0, 0))
        pair_cache[key] = image
        return image

    def render_block(block_x, block_y):
        image = Image.new('L', (256, 256))
        for iy in range(16):
            y = block_y * 16 + iy
            for ix in range(16):
                x = block_x * 16 + ix
                image.paste(pair(group_id(x, y, 0x100), group_id(x, y, 0)),
                            (ix * 16, iy * 16))
        return image

    return render_block

def render(rom_path, output):
    rom = rom_path.read_bytes()
    sha1 = hashlib.sha1(rom).hexdigest()
    if sha1 not in (extractor.CLEAN_SHA1, extractor.ENHANCED_SHA1):
        raise ValueError('Expected verified BOF2 Europe AB2P ROM')
    staging = output.with_suffix('.resources.zip')
    extractor.extract(rom_path, staging)
    with zipfile.ZipFile(staging) as source:
        catalog = json.loads(source.read('maps/catalog.json'))
        resources = catalog['resources']
        raw_graphics = source.read('graphics/resources.4bpp')
        raw_entries = {name: source.read(name) for name in source.namelist()
                       if name != 'maps/catalog.json'}
    final = output.with_suffix('.rendering.zip')
    count_tiles = 0
    count_pixels = 0
    visible_areas = 0
    theme_cache = {}
    group_cache = {}
    archive_names = set()
    try:
        with zipfile.ZipFile(final, 'w', zipfile.ZIP_DEFLATED,
                             compresslevel=6, allowZip64=True) as archive:
            for name, data in raw_entries.items():
                archive.writestr(name, data)
                archive_names.add(name)
            for ordinal, area in enumerate(catalog['areas']):
                area_id = area['id']
                descriptor_at = extractor.AREA_DESCRIPTORS + area['descriptorOffset']
                flags = rom[descriptor_at]
                orientation = flags & 1
                pages, authored, _, _, raw_fill = extractor.decode_area_overlay(
                    rom, descriptor_at, orientation)
                group = extractor.group_index_from_descriptor(rom, descriptor_at)
                theme = group * 2 + (1 if raw_fill & 0x80 else 0)
                if theme not in theme_cache:
                    theme_cache[theme] = extractor.decode_layout_stream(rom, theme)
                if group not in group_cache:
                    low_at, q_at, _ = extractor.group_pointers(rom, group)
                    low, high = extractor.decode_group_tile_high(rom, low_at)
                    group_cache[group] = (low, high, q_at)
                low, high, q_at = group_cache[group]
                renderer = make_renderer(rom, area, resources, raw_graphics,
                                         theme_cache[theme], low, high, q_at, pages)
                inherited_palette = palette_mask(rom, area['paletteId']) != 0x7f
                index_renderer = (make_index_renderer(
                    rom, area, resources, raw_graphics, theme_cache[theme],
                    low, high, q_at, pages) if inherited_palette else None)
                authored_blocks = {(index & 15, index >> 4)
                                   for index in range(256)
                                   if authored[index] or authored[0x100 + index]}
                if not authored_blocks:
                    raise ValueError('Area %d has no authored blocks' % area_id)
                min_x = min(x for x, _ in authored_blocks)
                max_x = max(x for x, _ in authored_blocks)
                min_y = min(y for _, y in authored_blocks)
                max_y = max(y for _, y in authored_blocks)
                # Sparse descriptors write exceptional chunks; default terrain
                # fills the authored rectangle. The 240x160 viewport can expose
                # one extra 256px chunk at its edges. Include that halo only
                # where the ROM compositor paints nonblack terrain, preserving
                # true black void around rooms.
                interior = [(x, y, False) for y in range(min_y, max_y + 1)
                            for x in range(min_x, max_x + 1)]
                halo = [(x, y, True)
                        for y in range(max(0, min_y - 1), min(15, max_y + 1) + 1)
                        for x in range(max(0, min_x - 1), min(15, max_x + 1) + 1)
                        if not (min_x <= x <= max_x and min_y <= y <= max_y)]
                overview_min_x = max(0, min_x - 1)
                overview_min_y = max(0, min_y - 1)
                overview_max_x = min(15, max_x + 1)
                overview_max_y = min(15, max_y + 1)
                overview_size = ((overview_max_x - overview_min_x + 1) * 64,
                                 (overview_max_y - overview_min_y + 1) * 64)
                overview_static = Image.new('RGBA', overview_size)
                overview_index = (Image.new('L', overview_size)
                                  if index_renderer is not None else None)
                tiles = []
                area_has_color = False
                halo_count = 0
                content_bounds = None
                for block_x, block_y, is_halo in interior + halo:
                    image = renderer(block_x, block_y)
                    has_color = any(image.getextrema()[channel][1] > 0
                                    for channel in range(3))
                    if is_halo and (not area_has_color or not has_color):
                        continue
                    area_has_color |= has_color
                    halo_count += int(is_halo)
                    # The cartridge stores small rooms in whole 256px blocks.
                    # Black void inside the final blocks is not part of the
                    # room, even though the exported PNG is fully opaque.
                    # Keep an exact world-pixel bound for fitting/cropping.
                    visible = image.convert('RGB').getbbox()
                    overview_xy = ((block_x - overview_min_x) * 64,
                                   (block_y - overview_min_y) * 64)
                    overview_static.paste(
                        image.resize((64, 64), Image.Resampling.NEAREST),
                        overview_xy)
                    path = 'maps/area_%03d/tile_%02d_%02d.png' % (
                        area_id, block_x, block_y)
                    stream = io.BytesIO()
                    image.save(stream, format='PNG', optimize=False,
                               compress_level=6)
                    archive.writestr(path, stream.getvalue())
                    archive_names.add(path)
                    tile_entry = dict(path=path, worldX=block_x * 256,
                                      worldY=block_y * 256,
                                      widthPx=256, heightPx=256,
                                      source='defaultHalo' if is_halo else 'authoredBounds')
                    if index_renderer is not None:
                        index_path = 'maps/area_%03d/index_%02d_%02d.png' % (
                            area_id, block_x, block_y)
                        index_image = index_renderer(block_x, block_y)
                        indexed_visible = index_image.getbbox()
                        if indexed_visible is not None:
                            if visible is None:
                                visible = indexed_visible
                            else:
                                visible = (min(visible[0], indexed_visible[0]),
                                           min(visible[1], indexed_visible[1]),
                                           max(visible[2], indexed_visible[2]),
                                           max(visible[3], indexed_visible[3]))
                        overview_index.paste(
                            index_image.resize((64, 64), Image.Resampling.NEAREST),
                            overview_xy)
                        index_stream = io.BytesIO()
                        index_image.save(index_stream, format='PNG',
                                         optimize=False, compress_level=6)
                        archive.writestr(index_path, index_stream.getvalue())
                        archive_names.add(index_path)
                        tile_entry['paletteIndexPath'] = index_path
                    if visible is not None:
                        tile_bounds = (block_x * 256 + visible[0],
                                       block_y * 256 + visible[1],
                                       block_x * 256 + visible[2],
                                       block_y * 256 + visible[3])
                        if content_bounds is None:
                            content_bounds = tile_bounds
                        else:
                            content_bounds = (
                                min(content_bounds[0], tile_bounds[0]),
                                min(content_bounds[1], tile_bounds[1]),
                                max(content_bounds[2], tile_bounds[2]),
                                max(content_bounds[3], tile_bounds[3]))
                    tiles.append(tile_entry)
                    count_tiles += 1
                    count_pixels += 256 * 256
                area['mapTiles'] = tiles
                area['worldX'] = min(tile['worldX'] for tile in tiles)
                area['worldY'] = min(tile['worldY'] for tile in tiles)
                area['widthPx'] = max(tile['worldX'] + 256 for tile in tiles) - area['worldX']
                area['heightPx'] = max(tile['worldY'] + 256 for tile in tiles) - area['worldY']
                if content_bounds is not None:
                    area['contentBounds'] = dict(
                        worldX=content_bounds[0], worldY=content_bounds[1],
                        widthPx=content_bounds[2] - content_bounds[0],
                        heightPx=content_bounds[3] - content_bounds[1])
                crop_left = (area['worldX'] // 256 - overview_min_x) * 64
                crop_top = (area['worldY'] // 256 - overview_min_y) * 64
                crop_box = (crop_left, crop_top,
                            crop_left + area['widthPx'] // 4,
                            crop_top + area['heightPx'] // 4)
                overview_path = 'maps/area_%03d/overview_4x.png' % area_id
                overview_stream = io.BytesIO()
                overview_static.crop(crop_box).save(
                    overview_stream, format='PNG', optimize=False,
                    compress_level=6)
                archive.writestr(overview_path, overview_stream.getvalue())
                archive_names.add(overview_path)
                overview_entry = dict(path=overview_path, worldX=area['worldX'],
                                      worldY=area['worldY'],
                                      widthPx=area['widthPx'],
                                      heightPx=area['heightPx'], downsample=4)
                if overview_index is not None:
                    overview_index_path = (
                        'maps/area_%03d/overview_index_4x.png' % area_id)
                    overview_index_stream = io.BytesIO()
                    overview_index.crop(crop_box).save(
                        overview_index_stream, format='PNG', optimize=False,
                        compress_level=6)
                    archive.writestr(overview_index_path,
                                     overview_index_stream.getvalue())
                    archive_names.add(overview_index_path)
                    overview_entry['paletteIndexPath'] = overview_index_path
                area['overview'] = overview_entry
                area['groupIndex'] = group
                area['themeIndex'] = theme
                area['authoredBlockCount'] = len(authored_blocks)
                area['defaultHaloTileCount'] = halo_count
                area['descriptorClass'] = 'special' if flags & 0x08 else 'field'
                area['mapVisualStatus'] = ('visible' if area_has_color else
                                           'paletteInherited' if index_renderer is not None else
                                           'blank')
                visible_areas += int(area_has_color)
                if ordinal % 25 == 0 or ordinal + 1 == len(catalog['areas']):
                    print('Rendered %d/%d areas; %d PNG tiles' %
                          (ordinal + 1, len(catalog['areas']), count_tiles),
                          flush=True)
            catalog['schema'] = 2
            catalog['renderingStatus'] = 'Complete native ROM field maps'
            catalog['mapFormat'] = 'native 256px RGBA PNG tiles'
            catalog['mapCount'] = len(catalog['areas'])
            catalog['mapTileCount'] = count_tiles
            catalog['overviewFormat'] = 'nearest-neighbor 4x ROM tile reduction'
            catalog['overviewCount'] = len(catalog['areas'])
            catalog['defaultHaloTileCount'] = sum(
                area['defaultHaloTileCount'] for area in catalog['areas'])
            catalog['mapBoundPolicy'] = 'authored rectangle plus nonblack one-cell ROM default halo'
            catalog['visibleMapCount'] = visible_areas
            catalog['inheritedPaletteMapCount'] = sum(
                area['mapVisualStatus'] == 'paletteInherited'
                for area in catalog['areas'])
            catalog['blankMapCount'] = sum(
                area['mapVisualStatus'] == 'blank'
                for area in catalog['areas'])
            catalog['renderableMapCount'] = (catalog['visibleMapCount'] +
                                             catalog['inheritedPaletteMapCount'])
            catalog['worldCoordinateUnits'] = 'native GBA pixels'
            catalog['paletteIndexFormat'] = 'inherited-palette PNG L: 0=static, 1..127=live BG palette index'
            catalog['paletteIndexedAreaCount'] = sum(
                palette_mask(rom, area['paletteId']) != 0x7f
                for area in catalog['areas'])
            if len(catalog['areas']) != 466 or count_tiles < 3162 or visible_areas != 426:
                raise ValueError('Unexpected BOF2 map coverage')
            for area in catalog['areas']:
                for tile in area['mapTiles']:
                    if tile['path'] not in archive_names:
                        raise ValueError('Missing map tile ' + tile['path'])
                if area['overview']['path'] not in archive_names:
                    raise ValueError('Missing overview for area %d' % area['id'])
                index_path = area['overview'].get('paletteIndexPath')
                if index_path and index_path not in archive_names:
                    raise ValueError('Missing overview index for area %d' %
                                     area['id'])
            archive.writestr('maps/catalog.json', json.dumps(
                catalog, separators=(',', ':')).encode('utf-8'))
        output.parent.mkdir(parents=True, exist_ok=True)
        final.replace(output)
    finally:
        if staging.exists():
            staging.unlink()
        if final.exists():
            final.unlink()
    print('Complete: %d areas, %d tiles, %d pixels, %d bytes, SHA256 %s' %
          (len(catalog['areas']), count_tiles, count_pixels, output.stat().st_size,
           hashlib.sha256(output.read_bytes()).hexdigest()), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('--output', type=Path, default=ROOT /
                        'Maps/GBA/breath_of_fire/breath_of_fire_ii/europe/breath_of_fire_ii_gba_maps_europe.zip')
    args = parser.parse_args()
    render(args.rom, args.output)
