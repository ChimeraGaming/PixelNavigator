"""Prepare original DQ4 field artwork and compact lookup metadata for download."""
import argparse
from concurrent.futures import ProcessPoolExecutor, as_completed
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / 'build/dq4-ps1-053'
OUTPUT = WORK / 'asset-pack'
spec = importlib.util.spec_from_file_location('dq4_native', ROOT / 'Scripts/Extract-Dq4-Native.py')
native = importlib.util.module_from_spec(spec)
spec.loader.exec_module(native)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, separators=(',', ':')) + '\n')


def sprites(data, cache):
    pixel_base, directory, palette_base = struct.unpack_from('<3I', data)
    if pixel_base != 12:
        raise ValueError('Unknown original sprite container')
    at = pixel_base
    count = native.u32(data, at)
    at += 4
    pages = []
    for _ in range(count):
        width, height = struct.unpack_from('<HH', data, at)
        at += 4
        raw = np.frombuffer(data[at:at + width * height * 2], dtype=np.uint8)
        at += len(raw)
        pages.append(np.stack((raw & 15, raw >> 4), axis=-1).reshape(height, width * 4))
    if (at + 3) & ~3 != directory:
        raise ValueError(('Sprite pixel block length', at, directory))
    palette_count = native.u32(data, palette_base)
    palettes = {}
    for i in range(palette_count):
        graphic, words = struct.unpack_from('<HH', data, palette_base + 4 + i * 4)
        start = palette_base + words * 4
        palettes[graphic] = data[start:start + 32]
    result = {}
    for i in range(native.u32(data, directory)):
        graphic, words, directions = struct.unpack_from('<HHI', data, directory + 4 + i * 8)
        if directions not in (1, 4, 8):
            raise ValueError(('Sprite directions', graphic, directions))
        frames_at = directory + words * 4
        frames = [struct.unpack_from('<10h', data, frames_at + j * 20) for j in range(directions * 4)]
        anchor_x, anchor_y = frames[0][:2]
        fingerprint = b''.join(struct.pack('<8h', (frame[0] - anchor_x) & 255,
                                          (frame[1] - anchor_y) & 255,
                                          *(frame[2:4] + frame[6:])) for frame in frames)
        palette_bytes = palettes[graphic]
        palette = native.rgb555(np.frombuffer(palette_bytes, dtype='<u2'))
        width = max(abs(frame[2]) for frame in frames)
        height = max(abs(frame[3]) for frame in frames)
        sheet = np.zeros((height * directions, width * 4, 4), dtype=np.uint8)
        metadata = []
        for j, frame in enumerate(frames):
            x, y, w, h, page, reserved, ox, oy, world_w, world_h = frame
            flip_x, flip_y = w < 0, h < 0
            if flip_x:
                x += w + 1
            if flip_y:
                y += h + 1
            w, h = abs(w), abs(h)
            if min(x, y) < 0 or not 0 <= page < len(pages):
                raise ValueError(('Sprite frame bounds', graphic, frame))
            indices = pages[page][y:y + h, x:x + w]
            if indices.shape != (h, w):
                raise ValueError(('Sprite crop bounds', graphic, frame, indices.shape))
            if flip_x:
                indices = indices[:, ::-1]
            if flip_y:
                indices = indices[::-1]
            left, top = (j % 4) * width, (j // 4) * height
            sheet[top:top + h, left:left + w] = palette[indices]
            metadata.append([left, top, w, h, ox, oy, world_w, world_h])
        key = sha(palette_bytes + json.dumps(metadata).encode() + sheet.tobytes())[:32]
        if key not in cache:
            Image.fromarray(sheet).save(OUTPUT / 'sprites' / (key + '.png'))
            cache[key] = {'file': 'sprites/' + key + '.png', 'directions': directions,
                          'paletteSha256': sha(palette_bytes), 'frameFingerprintSha256': sha(fingerprint),
                          'frameFingerprints': [], 'frames': metadata}
        fingerprint_sha = sha(fingerprint)
        if fingerprint_sha not in cache[key]['frameFingerprints']:
            cache[key]['frameFingerprints'].append(fingerprint_sha)
        result[str(graphic)] = key
    return result


def prepare():
    for name in ('maps/terrain', 'sprites'):
        (OUTPUT / name).mkdir(parents=True, exist_ok=True)
    source = (WORK / 'disc-files/HBD1PS1D.Q41').read_bytes()
    if sha(source) != 'a637b6bb1bb0c3208fe85728ba6af95c475b3c16b677eea019458b665ae27f51':
        raise ValueError('Unexpected patched game archive')
    index = json.loads((WORK / 'hbd-index.json').read_text())['blocks']
    sprite_cache, globals_, fields, jobs = {}, {}, {}, {}
    report = {'fieldBlocks': 0, 'walkableBlocks': 0, 'duplicateFields': 0, 'nonWalkableBlocks': 0}
    (WORK / 'geometry-cache').mkdir(exist_ok=True)
    for block in index:
        types = {sub['type'] for sub in block['subBlocks']}
        if 14 in types:
            selected = dict(block, subBlocks=[s for s in block['subBlocks'] if s['type'] == 14])
            for data in native.resources(source, selected)[14]:
                for graphic, key in sprites(data, sprite_cache).items():
                    existing = globals_.get(graphic)
                    if existing and existing != key:
                        raise ValueError(('Conflicting global sprite', graphic))
                    globals_[graphic] = key
        if 31 not in types:
            continue
        report['fieldBlocks'] += 1
        if 7 not in types:
            report['nonWalkableBlocks'] += 1
            continue
        selected = dict(block, subBlocks=[s for s in block['subBlocks'] if s['type'] in (6, 7, 13, 31, 39)])
        data = native.resources(source, selected)
        geometry, collision, script = data[6][0], data[7][0], data[39][0]
        if len(collision) < 64:
            raise ValueError('Collision signature too short')
        geometry_key = sha(geometry)[:32]
        field_key = str(native.u32(script)) + ':' + sha(collision[:64])
        local_sprites = {}
        for container in data.get(13, []):
            for graphic, key in sprites(container, sprite_cache).items():
                local_sprites.setdefault(graphic, [])
                if key not in local_sprites[graphic]:
                    local_sprites[graphic].append(key)
        entry = {'mapId': native.u32(data[31][0]), 'scriptId': native.u32(script),
                 'geometry': geometry_key, 'sprites': local_sprites,
                 'collisionSha256': sha(collision), 'collisionBytes': len(collision)}
        if field_key in fields:
            if fields[field_key]['geometry'] != geometry_key:
                raise ValueError(('Ambiguous native field', field_key))
            for graphic, keys in local_sprites.items():
                choices = fields[field_key]['sprites'].setdefault(graphic, [])
                for key in keys:
                    if key not in choices:
                        choices.append(key)
            report['duplicateFields'] += 1
        else:
            fields[field_key] = entry
        if geometry_key not in jobs:
            path = WORK / 'geometry-cache' / (geometry_key + '.bin')
            path.write_bytes(geometry)
            jobs[geometry_key] = {'key': geometry_key, 'source': str(path), 'mapId': entry['mapId']}
        report['walkableBlocks'] += 1
    write_json(OUTPUT / 'sprites/catalog.json', {'sprites': sprite_cache, 'global': globals_})
    write_json(OUTPUT / 'maps/catalog.json', {'schema': 1, 'fields': fields})
    write_json(WORK / 'geometry-jobs.json', list(jobs.values()))
    report.update({'fieldKeys': len(fields), 'uniqueGeometry': len(jobs),
                   'spriteSheets': len(sprite_cache), 'globalSprites': len(globals_)})
    write_json(WORK / 'asset-preparation.json', report)
    print(json.dumps(report), flush=True)


def render(job):
    destination = OUTPUT / 'maps/terrain' / (job['key'] + '.png')
    metadata = destination.with_suffix('.json')
    if metadata.exists():
        existing = json.loads(metadata.read_text())
        if existing.get('rendererSchema') == 3:
            return existing
    result = native.rasterize(native.models(Path(job['source']).read_bytes()), destination)
    result.update({'rendererSchema': 3, 'geometry': job['key']})
    if 'tiles' in result:
        for tile in result['tiles']:
            tile['file'] = 'maps/terrain/' + tile['file']
            tile['sha256'] = sha((OUTPUT / tile['file']).read_bytes())
    else:
        result.update({'file': 'maps/terrain/' + destination.name, 'sha256': sha(destination.read_bytes())})
    write_json(metadata, result)
    return result


def render_all(workers):
    jobs = json.loads((WORK / 'geometry-jobs.json').read_text())
    report = {'completed': [], 'errors': []}
    with ProcessPoolExecutor(max_workers=workers) as pool:
        futures = {pool.submit(render, job): job for job in jobs}
        for future in as_completed(futures):
            job = futures[future]
            try:
                report['completed'].append(future.result())
            except Exception as error:
                report['errors'].append({'geometry': job['key'], 'mapId': job['mapId'], 'error': str(error)})
            count = len(report['completed']) + len(report['errors'])
            if count % 25 == 0 or count == len(jobs):
                write_json(WORK / 'geometry-render-report.json', report)
                print(json.dumps({'processed': count, 'total': len(jobs), 'errors': len(report['errors'])}), flush=True)
    write_json(OUTPUT / 'maps/terrain/catalog.json', {x['geometry']: x for x in report['completed']})
    write_json(WORK / 'geometry-render-report.json', report)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=('prepare', 'render'))
    parser.add_argument('--workers', type=int, default=4)
    args = parser.parse_args()
    if args.action == 'prepare':
        prepare()
    else:
        render_all(args.workers)


if __name__ == '__main__':
    main()
