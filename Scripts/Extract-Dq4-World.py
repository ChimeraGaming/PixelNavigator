"""Decode original DQ4 PS1 Type25 terrain into additive native world scenes."""
import argparse
import hashlib
import importlib.util
import io
import json
import struct
import zlib
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / 'build/dq4-ps1-053'
OUTPUT = WORK / 'world-atlas/outputs'
TILE_SIZE = 200
spec = importlib.util.spec_from_file_location('dq4_native', ROOT / 'Scripts/Extract-Dq4-Native.py')
native = importlib.util.module_from_spec(spec)
spec.loader.exec_module(native)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, separators=(',', ':')) + '\n', encoding='utf-8')


def read_world(data):
    sections = [native.u32(data, i * 4) * 4 for i in range(6)]
    if sections[0] != 24 or sections != sorted(sections) or sections[-1] >= len(data):
        raise ValueError('Invalid original world section offsets')
    at = sections[0]
    page_count = native.u32(data, at)
    at += 4
    pages = []
    for _ in range(page_count):
        width, height = struct.unpack_from('<HH', data, at)
        at += 4
        size = width * height * 2
        pages.append(np.frombuffer(data, dtype='u1', count=size, offset=at).reshape(height, width * 2))
        at += size
    if at != sections[1]:
        raise ValueError('Original world texture block does not match directory')
    palette_count = native.u32(data, sections[1])
    palettes = native.rgb555(np.frombuffer(data, dtype='<u2', count=palette_count * 256,
                                          offset=sections[1] + 4).reshape(palette_count, 256), True)
    if sections[1] + 4 + palette_count * 512 != sections[2]:
        raise ValueError('Unknown original world palette layout')
    uv_count = native.u32(data, sections[2])
    uvs = np.frombuffer(data, dtype='u1', count=uv_count * 8, offset=sections[2] + 4).reshape(uv_count, 4, 2)
    if sections[2] + 4 + uv_count * 8 != sections[3]:
        raise ValueError('Unknown original world UV layout')
    descriptor_count = native.u32(data, sections[3])
    descriptors = np.frombuffer(data, dtype='<u4', count=descriptor_count, offset=sections[3] + 4)
    width, height, flags = struct.unpack_from('<HHI', data, sections[4])
    grid = np.frombuffer(data, dtype='<u2', count=width * height, offset=sections[4] + 8).reshape(height, width)
    if sections[4] + 8 + width * height * 2 != sections[5] or int(grid.max() & 4095) >= descriptor_count:
        raise ValueError('Unknown original world tile grid layout')
    values = descriptors[grid & 4095]
    page_indices = (values >> 14) & 7
    palette_indices = (values >> 12) & 3
    template_indices = (values >> 8) & 15
    if int(page_indices.max()) >= page_count or int(palette_indices.max()) >= palette_count or int(template_indices.max()) >= uv_count:
        raise ValueError('Original terrain tile references outside native directory')
    origins = np.stack(((values & 3) * 64 + ((values >> 5) & 3) * 16,
                        ((values >> 2) & 7) * 32 + ((values >> 7) & 1) * 16), axis=-1)
    return {'sections': sections, 'pages': pages, 'palettes': palettes, 'uvs': uvs,
            'descriptors': descriptors, 'grid': grid, 'values': values,
            'pageIndices': page_indices, 'paletteIndices': palette_indices,
            'templateIndices': template_indices, 'origins': origins, 'flags': flags,
            'animationGroups': native.u32(data, sections[5])}


def terrain_groups(world):
    height, width = world['grid'].shape
    rows, cols = np.indices((height, width))
    x = (cols - width // 2) * TILE_SIZE
    z = (rows - height // 2) * TILE_SIZE
    positions = np.zeros((height, width, 4, 3), dtype=np.float32)
    positions[:, :, :, 0] = x[:, :, None] + np.array([0, TILE_SIZE, 0, TILE_SIZE])
    positions[:, :, :, 2] = z[:, :, None] - np.array([0, 0, TILE_SIZE, TILE_SIZE])
    uv = world['uvs'][world['templateIndices']].astype(np.float32) + world['origins'][:, :, None, :]
    groups, images = {}, []
    triangles = [0, 1, 2, 1, 3, 2]
    pairs = sorted(set(zip(world['pageIndices'].ravel().tolist(), world['paletteIndices'].ravel().tolist())))
    for page, palette in pairs:
        colors = world['palettes'][palette][world['pages'][page]]
        image_index = len(images)
        images.append(colors)
        select = (world['pageIndices'] == page) & (world['paletteIndices'] == palette)
        corners = positions[select][:, triangles]
        coords = uv[select][:, triangles] / np.array([colors.shape[1], colors.shape[0]], dtype=np.float32)
        # Native FT4 is modulated by neutral 128/128/128, with no elevation.
        vertices = np.zeros((len(corners), 6, 11), dtype=np.float32)
        vertices[:, :, :3] = corners
        vertices[:, :, 6:8] = coords
        vertices[:, :, 8:11] = 1
        groups[(image_index, 0)] = [vertices.reshape(-1, 11)]
    bounds = np.array([[-width // 2 * TILE_SIZE, 0, (-height // 2 - 1) * TILE_SIZE],
                       [(width - width // 2) * TILE_SIZE, 0, (height - 1 - height // 2) * TILE_SIZE]], dtype=float)
    return groups, images, bounds


def add_locations(data, groups, images, bounds):
    models, pages, palettes, instances, _, billboards = native.models(data, preserve_semi=True)
    textures = {}
    skipped = []
    static_vertices = 0
    for instance in instances:
        kind = (instance['flags'] >> 9) & 7
        if not instance['flags'] & 1 or kind not in (0, 1):
            continue
        for polygon in (models if kind == 0 else billboards)[instance['model']]:
            if polygon['uv'] is not None:
                ti, pi, depth = polygon['texture'] & 63, polygon['palette'] & 0x7fff, (polygon['texture'] >> 6) & 3
                if ti >= len(pages) or pi >= len(palettes):
                    skipped.append({'texture': ti, 'palette': pi})
                    continue
                pair = ti, pi, depth
                if pair not in textures:
                    pixels = pages[ti]['bytes' if depth == 1 else 'pixels']
                    textures[pair] = len(images)
                    images.append(np.asarray(palettes[pi][pixels], dtype=np.uint8))
                image = textures[pair]
                height, width = images[image].shape[:2]
                uv = polygon['uv'] / np.array([width, height])
            else:
                image, uv = -1, np.zeros((len(polygon['vertices']), 2))
            positions = native.transform(polygon['vertices'], instance)
            bounds[0] = np.minimum(bounds[0], positions.min(axis=0))
            bounds[1] = np.maximum(bounds[1], positions.max(axis=0))
            anchor = np.asarray(instance['position'], dtype=float) if kind == 1 else np.zeros(3)
            positions -= anchor
            colors = polygon['colors'] / 128.
            material = kind | (2 | (((polygon['texture'] >> 8) & 3) << 2) if polygon['command'] & 2 else 0) | (16 if polygon['command'] & 1 else 0)
            triangles = [0, 1, 2] + ([1, 3, 2] if len(positions) == 4 else [])
            vertices = np.zeros((len(triangles), 11), dtype=np.float32)
            vertices[:, :3] = positions[triangles]
            vertices[:, 3:6] = anchor
            vertices[:, 6:8] = uv[triangles]
            vertices[:, 8:11] = colors[triangles]
            groups.setdefault((image, material), []).append(vertices)
            static_vertices += len(triangles)
    return static_vertices, skipped


def write_scene(path, groups, images, bounds):
    payload = io.BytesIO()
    payload.write(b'DQ4M002\0')
    payload.write(struct.pack('>6fII', *bounds.ravel(), len(images), len(groups)))
    for image in images:
        height, width = image.shape[:2]
        payload.write(struct.pack('>II', width, height))
        payload.write(image.tobytes())
    count = 0
    for (image, material), parts in sorted(groups.items()):
        data = np.concatenate(parts).astype('>f4')
        if len(data) % 3 or data.shape[1] != 11 or not np.isfinite(data).all():
            raise ValueError('Invalid native scene vertices')
        payload.write(struct.pack('>iiI', image, material, len(data)))
        payload.write(data.tobytes())
        count += len(data)
    raw = payload.getvalue()
    if len(raw) > 96 * 1024 * 1024:
        raise ValueError('World scene exceeds application decode budget')
    compressed = zlib.compress(raw, 6)
    if zlib.decompress(compressed) != raw:
        raise ValueError('World scene compression roundtrip failed')
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(compressed)
    return {'file': 'maps/scenes/' + path.name, 'sha256': sha(compressed), 'bytes': len(compressed),
            'uncompressedBytes': len(raw), 'vertices': count, 'textures': len(images),
            'groups': len(groups), 'bounds': bounds.ravel().tolist(), 'world': True}


def preview(world, path):
    height, width = world['grid'].shape
    result = np.zeros((height * 16, width * 16, 4), dtype='u1')
    for row in range(height):
        for col in range(width):
            page = int(world['pageIndices'][row, col])
            palette = int(world['paletteIndices'][row, col])
            origin = world['origins'][row, col]
            template = world['uvs'][int(world['templateIndices'][row, col])]
            if not np.array_equal(template, [[0, 0], [15, 0], [0, 15], [15, 15]]):
                raise ValueError('Preview needs a native UV-template rasterizer')
            u, v = map(int, origin)
            tile = world['palettes'][palette][world['pages'][page][v:v + 16, u:u + 16]]
            if tile.shape != (16, 16, 4):
                raise ValueError('Original tile crop crosses native page boundary')
            top = (height - row - 1) * 16
            result[top:top + 16, col * 16:col * 16 + 16] = tile
    Image.fromarray(result).save(path)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--preview', action='store_true')
    args = parser.parse_args()
    OUTPUT.mkdir(parents=True, exist_ok=True)
    archive = (WORK / 'disc-files/HBD1PS1D.Q41').read_bytes()
    if sha(archive) != 'a637b6bb1bb0c3208fe85728ba6af95c475b3c16b677eea019458b665ae27f51':
        raise ValueError('Unexpected original patched disc archive')
    blocks = json.loads((WORK / 'hbd-index.json').read_text(encoding='utf-8'))['blocks']
    variants = {}
    fields = {}
    scenes = {}
    report = {'sourceArchiveSha256': sha(archive), 'tileSize': TILE_SIZE, 'variants': [],
              'nativeRenderer': {'loadAddress': '0x8013bf04', 'tileDraw': '0x8013f738',
                                 'tilePositions': '0x8013fb94', 'tileDescriptor': '0x8013fd10',
                                 'texturePage': '0x8013fd44', 'uvOrigins': '0x8013fdb0',
                                 'captureHolder': '0x80142138', 'nativeCellSize': 100,
                                 'nativeScale': 8192, 'matrixUnit': 4096}}
    for block in blocks:
        selected = [entry for entry in block['subBlocks'] if entry['type'] in (6, 25, 31, 39)]
        if not any(entry['type'] == 25 for entry in selected) or not any(entry['type'] == 31 for entry in selected):
            continue
        resources = native.resources(archive, dict(block, subBlocks=selected))
        if 39 not in resources or 6 not in resources:
            continue
        map_id = native.u32(resources[31][0])
        script_id = native.u32(resources[39][0])
        terrain, locations = resources[25][0], resources[6][0]
        key = sha(terrain), sha(locations)
        if key not in variants:
            name = 'world-main' if map_id in (415, 499, 520, 966, 996, 1086, 1180) else 'world-' + str(map_id)
            if name in scenes:
                name += '-' + key[0][:8]
            world = read_world(terrain)
            groups, images, bounds = terrain_groups(world)
            static_vertices, skipped = add_locations(locations, groups, images, bounds)
            if skipped:
                raise ValueError(('Original world location textures unavailable', skipped))
            scene = write_scene(OUTPUT / 'maps/scenes' / (name + '.dq4mesh'), groups, images, bounds)
            scenes[name] = scene
            variants[key] = name
            item = {'scene': name, 'mapIds': [], 'scriptIds': [], 'terrainSha256': key[0],
                    'locationsSha256': key[1], 'gridSize': list(world['grid'].shape[::-1]),
                    'tileDescriptors': len(world['descriptors']), 'nativePages': len(world['pages']),
                    'pageSizes': [[page.shape[1], page.shape[0]] for page in world['pages']],
                    'nativeAnimationGroups': world['animationGroups'], 'nativeAnimationPhase': 'Initial original descriptor phase',
                    'locationVertices': static_vertices, 'sourceArchiveOffsets': [], 'sceneMetadata': scene}
            report['variants'].append(item)
            if args.preview:
                preview(world, OUTPUT / (name + '-terrain-preview.png'))
        name = variants[key]
        item = next(item for item in report['variants'] if item['scene'] == name)
        for k, value in [('mapIds', map_id), ('scriptIds', script_id), ('sourceArchiveOffsets', block['archiveOffset'])]:
            if value not in item[k]:
                item[k].append(value)
        entry = {'mapId': map_id, 'scriptId': script_id, 'geometry': name, 'sprites': {}, 'world': True}
        field_key = 'world:' + str(script_id)
        if field_key in fields and fields[field_key]['geometry'] != name:
            raise ValueError(('Ambiguous original world script', field_key))
        fields[field_key] = entry
    if not fields:
        raise ValueError('No original world fields found')
    write_json(OUTPUT / 'maps/world/catalog.json', {'schema': 1, 'fields': fields, 'scenes': scenes})
    report.update({'fieldKeys': sorted(fields), 'sceneCount': len(scenes),
                   'totalCompressedBytes': sum(entry['bytes'] for entry in scenes.values()),
                   'totalUncompressedBytes': sum(entry['uncompressedBytes'] for entry in scenes.values())})
    write_json(OUTPUT / 'world-export-report.json', report)
    print(json.dumps(report, separators=(',', ':')), flush=True)


if __name__ == '__main__':
    main()
