"""Read original DQ4 PS1 field models and sprites without changing the disc."""
import argparse
import hashlib
import json
import math
import struct
from collections import Counter
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / 'build/dq4-ps1-053'


def u32(data, at=0):
    return struct.unpack_from('<I', data, at)[0]


def lzss(data, expected):
    ring = bytearray(4096)
    write, at, flags = 4078, 0, 0
    result = bytearray()
    while at < len(data) and len(result) < expected:
        flags >>= 1
        if not flags & 0x100:
            flags = data[at] | 0xff00
            at += 1
        if flags & 1:
            values = [data[at]]
            at += 1
            for value in values:
                result.append(value)
                ring[write] = value
                write = (write + 1) & 4095
        else:
            lo, hi = data[at:at + 2]
            at += 2
            offset, count = lo | ((hi & 240) << 4), (hi & 15) + 3
            for i in range(count):
                value = ring[(offset + i) & 4095]
                result.append(value)
                ring[write] = value
                write = (write + 1) & 4095
    if not expected <= len(result) <= expected + 17:
        raise ValueError(('LZSS length', len(result), expected))
    return bytes(result[:expected])


def resources(archive, block):
    result = {}
    for entry in block['subBlocks']:
        start, size = entry['offset'], entry['length']
        data = archive[start:start + size]
        if entry['flags'] == 0x500:
            data = lzss(data, entry['uncompressedLength'])
        result.setdefault(entry['type'], []).append(data)
    return result


def rgb555(data, preserve_semi=False):
    v = np.asarray(data, dtype=np.uint16)
    return np.stack(((v & 31) * 255 // 31, ((v >> 5) & 31) * 255 // 31,
                     ((v >> 10) & 31) * 255 // 31, np.where(v == 0, 0, np.where(preserve_semi & ((v & 0x8000) != 0), 127, 255))), axis=-1).astype(np.uint8)


def table(data, base, offset_mask=0xffffffff):
    count = u32(data, base) & 0xffffff
    if count > 65536:
        raise ValueError(('Invalid directory', base, count))
    return [base + 4 * (value & offset_mask) for value in struct.unpack_from('<' + 'I' * count, data, base + 4)]


PACKET_BYTES = {0x20: 24, 0x28: 28, 0x30: 28, 0x38: 40,
                0x24: 32, 0x2c: 40, 0x34: 40, 0x3c: 52}


def part_polygons(data, part):
    polygons = []
    at = part + 12
    while u32(data, at):
        count, flags = struct.unpack_from('<HH', data, at)
        at += 4
        for _ in range(count):
            command = data[at + 3]
            opcode = command & 0x7c
            if opcode not in PACKET_BYTES:
                raise ValueError(('Unknown primitive', hex(part), hex(part), hex(at),
                                  hex(command), count, hex(flags)))
            size = PACKET_BYTES[opcode]
            corners = 4 if opcode & 8 else 3
            textured = bool(opcode & 4)
            gouraud = bool(opcode & 16)
            vertices = np.array(struct.unpack_from('<' + 'h' * (corners * 3), data, at + 4),
                                dtype=np.float64).reshape(corners, 3)
            uv_at = at + 4 + corners * 6
            if textured:
                if corners == 3:
                    u0, v0, u1, v1, palette, u2, v2, texture = struct.unpack_from('<4BH2BH', data, uv_at)
                    uv = np.array([[u0, v0], [u1, v1], [u2, v2]], dtype=np.float64)
                    color_at = uv_at + 10
                else:
                    u0, v0, palette, u1, v1, texture, u2, v2, u3, v3 = struct.unpack_from('<2BH2BH4B', data, uv_at)
                    uv = np.array([[u0, v0], [u1, v1], [u2, v2], [u3, v3]], dtype=np.float64)
                    color_at = uv_at + 12
            else:
                palette, texture, uv = 0, 0, None
                color_at = uv_at
            colors = [list(data[at:at + 3])]
            if gouraud:
                stride = 4 if textured else 3
                colors += [list(data[color_at + i * stride:color_at + i * stride + 3]) for i in range(corners - 1)]
            else:
                colors *= corners
            polygons.append({'vertices': vertices, 'uv': uv, 'colors': np.array(colors),
                             'palette': palette, 'texture': texture, 'flags': flags,
                             'command': command, 'offset': at})
            at += size + (corners * 4 if flags & 0x1000 else 0)
    return polygons


def models(data, preserve_semi=False):
    sections = [4 * value for value in struct.unpack_from('<23I', data)]
    base = sections[0]
    result = []
    for model in table(data, base) if base else []:
        polygons = []
        for part in table(data, model):
            # Model-part offsets are relative to the model directory, not the model.
            part += base - model
            polygons.extend(part_polygons(data, part))
        result.append(polygons)
    billboards = [part_polygons(data, part) for part in table(data, sections[1], 65535)] if sections[1] else []
    textures = []
    if sections[10]:
        at = sections[10]
        count = u32(data, at)
        at += 4
        for _ in range(count):
            position, width, height, dwords = struct.unpack_from('<IHHI', data, at)
            at += 12
            raw = np.frombuffer(data[at:at + dwords * 4], dtype=np.uint8)
            at += dwords * 4
            if len(raw) != width * height * 2:
                raise ValueError('Texture dimensions do not match payload')
            pixels = np.stack((raw & 15, raw >> 4), axis=-1).reshape(height, width * 4)
            textures.append({'position': position, 'pixels': pixels,
                             'bytes': raw.reshape(height, width * 2)})
    palettes = []
    if sections[11]:
        at = sections[11]
        count, large = struct.unpack_from('<HH', data, at)
        palettes = list(rgb555(np.frombuffer(data, dtype='<u2', count=count * 16, offset=at + 4).reshape(count, 16), preserve_semi))
        if large:
            palettes += list(rgb555(np.frombuffer(data, dtype='<u2', count=large * 256,
                                                  offset=at + 4 + count * 32).reshape(large, 256), preserve_semi))
    instances = []
    if sections[17]:
        at = sections[17]
        count = u32(data, at)
        for i in range(count):
            values = struct.unpack_from('<14h', data, at + 4 + i * 28)
            instances.append({'model': values[0], 'position': values[1:4], 'rotation': values[4:7],
                              'scale': values[7:10], 'id': values[10], 'flags': values[11] & 65535,
                              'extra': values[12:]})
    return result, textures, palettes, instances, sections, billboards


def indexed_page(textures, index, depth, max_u=None):
    if index < 0 or index >= len(textures) or depth not in (0, 1):
        raise ValueError('Invalid native indexed texture page')
    if depth == 0:
        return textures[index]['pixels']
    first = textures[index]['bytes']
    if max_u is None or max_u < first.shape[1]:
        return first
    if first.shape[1] != 128 or index + 1 >= len(textures):
        raise ValueError('Missing adjacent native 8-bit texture block')
    second = textures[index + 1]['bytes']
    if second.shape[1] != 128 or max_u >= 256:
        raise ValueError('Invalid adjacent native 8-bit texture block')
    height = max(first.shape[0], second.shape[0])
    page = np.zeros((height, 256), dtype=np.uint8)
    page[:first.shape[0], :128] = first
    page[:second.shape[0], 128:] = second
    return page


def transform(vertices, instance):
    result = vertices * np.array(instance['scale']) / 4096
    for axis, angle in enumerate(instance['rotation']):
        a = angle * math.tau / 4096
        c, s = math.cos(a), math.sin(a)
        rotation = [np.array([[1, 0, 0], [0, c, -s], [0, s, c]]),
                    np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]]),
                    np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])][axis]
        result = result @ rotation.T
    return result + np.array(instance['position'])


def cross(a, b):
    return a[..., 0] * b[..., 1] - a[..., 1] * b[..., 0]


def rasterize(model_data, destination, scale=.2):
    model_list, textures, palettes, instances, _, billboards = model_data
    selected = []
    for instance in instances:
        kind = (instance['flags'] >> 9) & 7
        if not instance['flags'] & 1 or kind not in (0, 1):
            continue
        group = model_list if kind == 0 else billboards
        for polygon in group[instance['model']]:
            vertices = transform(polygon['vertices'], instance)
            # Fixed oblique projection keeps every field location in the companion map.
            projected = np.stack((vertices[:, 0], -.75 * vertices[:, 2] + .75 * vertices[:, 1]), axis=-1) * scale
            depth = vertices[:, 2] + vertices[:, 1]
            selected.append((polygon, projected, depth))
    if not selected:
        raise ValueError('No native terrain instances')
    points = np.concatenate([p[1] for p in selected])
    low, high = np.floor(points.min(axis=0)) - 4, np.ceil(points.max(axis=0)) + 4
    width, height = (high - low).astype(int)
    if width <= 0 or height <= 0 or max(width, height) > 65536:
        raise ValueError('Invalid native field bounds')
    used = set()
    report = {'pixels': [int(width), int(height)], 'projectionScale': scale,
              'origin': (-low).tolist(), 'polygons': len(selected), 'nativeInstances': len(instances)}
    if width * height > 8_000_000 or max(width, height) > 4096:
        directory = destination.with_suffix('')
        directory.mkdir(parents=True, exist_ok=True)
        report['tiles'] = []
        edge = 1024
        for y in range(0, height, edge):
            for x in range(0, width, edge):
                w, h = min(edge, width - x), min(edge, height - y)
                canvas, referenced = rasterize_region(selected, textures, palettes, low + [x, y], w, h)
                used.update(referenced)
                if not canvas[..., 3].any():
                    continue
                name = f'{x:05d}_{y:05d}.png'
                Image.fromarray(canvas).save(directory / name)
                report['tiles'].append({'x': int(x), 'y': int(y), 'width': int(w), 'height': int(h),
                                        'file': directory.name + '/' + name})
    else:
        canvas, used = rasterize_region(selected, textures, palettes, low, width, height)
        Image.fromarray(canvas).save(destination)
    report['texturePaletteReferences'] = sorted(used)
    return report


def rasterize_region(selected, textures, palettes, low, width, height):
    canvas = np.zeros((height, width, 4), dtype=np.uint8)
    zbuffer = np.full((height, width), np.inf)
    used = set()
    for polygon, vertices, depths in selected:
        vertices = vertices - low
        if vertices[:, 0].max() < 0 or vertices[:, 1].max() < 0 or vertices[:, 0].min() >= width or vertices[:, 1].min() >= height:
            continue
        triangles = [(0, 1, 2)] + ([(1, 3, 2)] if len(vertices) == 4 else [])
        if all(abs(cross(vertices[b] - vertices[a], vertices[c] - vertices[a])) < 1e-6 for a, b, c in triangles):
            continue
        textured = polygon['uv'] is not None
        if textured:
            texture_index = polygon['texture'] & 63
            texture_depth = (polygon['texture'] >> 6) & 3
            palette_index = polygon['palette'] & 0x7fff
            if texture_index >= len(textures) or palette_index >= len(palettes):
                raise ValueError(('Texture reference', texture_index, palette_index, len(textures), len(palettes)))
            tex = indexed_page(textures, texture_index, texture_depth, float(polygon['uv'][:, 0].max()))
            pal = palettes[palette_index]
            used.add((texture_index, palette_index))
        for tri in triangles:
            v = vertices[list(tri)]
            x0, y0 = np.maximum(0, np.floor(v.min(axis=0))).astype(int)
            x1, y1 = np.minimum([width - 1, height - 1], np.ceil(v.max(axis=0))).astype(int)
            area = cross(v[1] - v[0], v[2] - v[0])
            if abs(area) < 1e-6 or x1 < x0 or y1 < y0:
                continue
            yy, xx = np.mgrid[y0:y1 + 1, x0:x1 + 1]
            xy = np.stack((xx + .5, yy + .5), axis=-1)
            a = cross(v[1] - xy, v[2] - xy) / area
            b = cross(v[2] - xy, v[0] - xy) / area
            c = 1 - a - b
            weights = np.stack((a, b, c), axis=-1)
            inside = (weights.min(axis=-1) >= -1e-7)
            z = weights @ depths[list(tri)]
            zview = zbuffer[y0:y1 + 1, x0:x1 + 1]
            inside &= z < zview
            colors = weights @ polygon['colors'][list(tri)]
            if textured:
                uv = np.floor(weights @ polygon['uv'][list(tri)] + .5).astype(int)
                # The original field's texture pages use local UV coordinates.
                pixels = pal[tex[uv[..., 1] % tex.shape[0], uv[..., 0] % tex.shape[1]]]
                inside &= pixels[..., 3] != 0
                rgb = np.minimum(255, pixels[..., :3] * (colors / 128))
            else:
                rgb = colors
            view = canvas[y0:y1 + 1, x0:x1 + 1]
            view[inside, :3] = np.clip(rgb[inside], 0, 255).astype(np.uint8)
            view[inside, 3] = 255
            zview[inside] = z[inside]
    return canvas, used


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--archive-offset', type=lambda x: int(x, 0), default=0xd003000)
    parser.add_argument('--output', type=Path, default=WORK / 'native-field-probe')
    parser.add_argument('--census', action='store_true')
    args = parser.parse_args()
    index = json.loads((WORK / 'hbd-index.json').read_text())
    archive = (WORK / 'disc-files/HBD1PS1D.Q41').read_bytes()
    if args.census:
        report = {'fields': [], 'errors': [], 'spriteContainers': [], 'types': Counter()}
        for block in index['blocks']:
            for sub in block['subBlocks']:
                report['types'][sub['type']] += 1
            selected = dict(block)
            selected['subBlocks'] = [s for s in block['subBlocks'] if s['type'] in (6, 13, 14, 31)]
            try:
                r = resources(archive, selected)
                if 31 in r and 6 in r:
                    field = models(r[6][0])
                    report['fields'].append({'mapId': u32(r[31][0]), 'archiveOffset': block['archiveOffset'],
                                             'models': len(field[0]), 'billboards': len(field[5]),
                                             'instances': len(field[3]), 'textures': len(field[1]),
                                             'palettes': len(field[2]),
                                             'instanceFlags': dict(Counter(i['flags'] for i in field[3]))})
                for kind in (13, 14):
                    for n, data in enumerate(r.get(kind, [])):
                        if len(data) < 16 or u32(data) != 12:
                            continue
                        directory = u32(data, 4)
                        palettes = u32(data, 8)
                        if not 12 <= directory < palettes < len(data):
                            continue
                        count = u32(data, directory)
                        if count > 2048:
                            continue
                        ids = [struct.unpack_from('<H', data, directory + 4 + i * 8)[0] for i in range(count)]
                        report['spriteContainers'].append({'archiveOffset': block['archiveOffset'],
                                                            'type': kind, 'index': n, 'ids': ids})
            except Exception as error:
                report['errors'].append({'archiveOffset': block['archiveOffset'], 'error': str(error)})
        args.output.mkdir(parents=True, exist_ok=True)
        (args.output / 'census.json').write_text(json.dumps(report, indent=2) + '\n')
        print(json.dumps({'parsedFields': len(report['fields']), 'failures': len(report['errors']),
                          'spriteContainers': len(report['spriteContainers']), 'types': report['types']}))
        return
    block = next(x for x in index['blocks'] if x['archiveOffset'] == args.archive_offset)
    data = resources(archive, block)
    args.output.mkdir(parents=True, exist_ok=True)
    field = models(data[6][0])
    report = rasterize(field, args.output / 'terrain.png')
    report.update({'mapId': u32(data[31][0]), 'archiveOffset': args.archive_offset,
                   'sourceSha256': hashlib.sha256(data[6][0]).hexdigest(),
                   'allModelPolygons': [len(p) for p in field[0]], 'instances': field[3]})
    (args.output / 'report.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'instances'}))


if __name__ == '__main__':
    main()
