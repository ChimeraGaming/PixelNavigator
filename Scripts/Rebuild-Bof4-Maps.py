"""Rebuild the USA map package from original disc terrain and placements."""
import argparse
import concurrent.futures
import hashlib
import io
import importlib.util
import json
import re
import shutil
import struct
import zipfile
from pathlib import Path

spec = importlib.util.spec_from_file_location('terrain', Path(__file__).with_name('Extract-Bof4-Maps.py'))
terrain = importlib.util.module_from_spec(spec)
spec.loader.exec_module(terrain)
RENDERER = 'native-height-up-declared-layers-v4'


def linked_scenes(model, descriptor):
    # Native setup at 0x80142e7c derives the layer count from scene flags.
    # The render loop at 0x801422e4 walks base + count - 1 down to base.
    if descriptor >= model[3]: return [descriptor]
    scenes = [terrain.u32(model, 0xc4 + i * 4) for i in range(model[3])]
    for root in range(descriptor + 1):
        end = root + ((model[scenes[root] + 3] & 14) >> 1) + 1
        if root <= descriptor < end:
            return list(range(root, min(end, len(scenes))))
    raise AssertionError(descriptor)


def actors(parts, area, stage):
    animation = next((data for address, flags, data in parts if address == 0x8003e000), b'')
    if not animation: return
    if next(flags for address, flags, data in parts if address == 0x8003e000) == 1:
        spec = importlib.util.spec_from_file_location('party', Path(__file__).with_name('Extract-Bof4-Field-Party.py'))
        party = importlib.util.module_from_spec(spec); spec.loader.exec_module(party)
        animation = party.decompress(animation)
    palette = next((data for address, flags, data in parts if address == 0x80038200), b'')
    metadata = next((data for address, flags, data in parts if address == 0x8004e000), b'')
    uploads = [(address, data) for address, flags, data in parts if flags == 3 and ((address >> 8) & 255)]
    destination = stage / 'maps' / 'actors' / (area + '.bin')
    destination.parent.mkdir(exist_ok=True)
    with destination.open('wb') as out:
        out.write(b'BOF2' + struct.pack('<I', len(animation)) + animation)
        out.write(struct.pack('<I', len(palette)) + palette)
        out.write(struct.pack('<I', len(metadata)) + metadata)
        out.write(struct.pack('<I', len(uploads)))
        for address, data in uploads:
            out.write(struct.pack('<II', address, len(data)) + data)
        # Scripted 3D objects use live NPC records rather than static scenery.
        model = next(data for address, flags, data in parts if address == 0x80069800)
        pages, palettes = terrain.materials(parts)
        props = {}
        runtime_palettes = set()
        for descriptor in range(model[3]):
            scene = terrain.u32(model, 0xc4 + descriptor * 4)
            for i in range(model[scene + 2]):
                at = scene + 4 + i * 12
                model_id, _, orientation, _ = model[at:at+4]
                if orientation & 0x20 or model_id >= model[1] or model_id in props or model_id in runtime_palettes: continue
                isolated = bytearray(model)
                isolated[scene + 2] = 1
                isolated[scene + 4:scene + 16] = model[at:at+12]
                isolated[scene + 6] |= 0x20
                struct.pack_into('<3h', isolated, scene + 8, 4, 0, 4)
                polygons = terrain.scenery(isolated, descriptor)
                if not polygons: continue
                if any(flag*16 + (256 if page&128 else 16) > len(palettes) or flag < 0
                       for xyz, uv, colors, page, flag, blend in polygons):
                    print('Runtime palette required: %s model %d' % (area, model_id), flush=True)
                    runtime_palettes.add(model_id)
                    continue
                image, metadata = terrain.render(polygons, pages, palettes, size=640)
                if not image.getbbox(): continue
                png = io.BytesIO(); image.save(png, format='PNG')
                props[model_id] = (metadata, png.getvalue())
        out.write(b'PRP1' + struct.pack('<I', len(props)))
        for model_id, (metadata, png) in sorted(props.items()):
            out.write(struct.pack('<I4fI', model_id, metadata['projectedMinX'], metadata['projectedMinY'],
                                  metadata['renderScale'], metadata['margin'], len(png)) + png)


def signature(model, palette):
    block = bytearray(model[:4096])
    for offset in (0x101, 0x102, 0x103, 0x121, 0x122, 0x123):
        block[offset] = 0
    return hashlib.sha256(block + palette[:1024]).hexdigest()


def rebuild_actors(job):
    iso, source, entries, stage = job
    with open(iso, 'rb') as disc:
        disc.seek(source['lba'] * 2048)
        parts = terrain.chunks(disc.read(source['size']))
    actors(parts, entries[0]['areaKey'], Path(stage))
    return entries


def rebuild(job):
    iso, source, entries, stage = job
    stage = Path(stage)
    with open(iso, 'rb') as disc:
        disc.seek(source['lba'] * 2048)
        original = disc.read(source['size'])
    parts = terrain.chunks(original)
    model = next(b for a, f, b in parts if a == 0x80069800)
    pages, palettes = terrain.materials(parts)
    actors(parts, entries[0]['areaKey'], stage)
    results = []
    for old in entries:
        entry = dict(old)
        # This extractor uses the static projection. The device camera export
        # writes native-default images and their matching metadata afterward.
        entry['projection'] = 'iso-se'
        descriptor = entry['descriptor']
        scenes = linked_scenes(model, descriptor)
        floors = sorted(set(model[terrain.u32(model, 0xc4 + i * 4)] for i in scenes)) if descriptor < model[3] else [descriptor]
        entry['layerOrder'] = list(reversed(floors))
        destination = stage / 'maps' / entry['file']
        metadata_path = destination.with_suffix('.json')
        fingerprint = hashlib.sha256(RENDERER.encode() + original + json.dumps(entry, sort_keys=True).encode()).hexdigest()
        if destination.exists() and metadata_path.exists():
            cached = json.loads(metadata_path.read_text())
            if cached.get('sourceFingerprint') == fingerprint:
                results.append(cached['entry'])
                continue
        polys = []
        for layer in entry.get('layerOrder', [descriptor]):
            polys.extend(terrain.geometry(model, layer))
        if descriptor < model[3]:
            for scene in scenes: polys.extend(terrain.scenery(model, scene))
        image, metadata = terrain.render(polys, pages, palettes)
        if not image.getbbox():
            # Some descriptors contain only a transparent weather overlay.
            # Keep the scene terrain visible when an actor references that layer.
            polys = []
            for layer in reversed(range(model[0])):
                polys.extend(terrain.geometry(model, layer))
            if model[3]: polys.extend(terrain.scenery(model, 0))
            image, metadata = terrain.render(polys, pages, palettes)
            entry['overlayDescriptor'] = True
        assert image.getbbox(), entry['key']
        image.save(destination)
        entry.update(metadata, width=image.width, height=image.height,
                     playerOffsetX=0, playerOffsetY=0, playerOffsetZ=0,
                     runtimeDependent=False,
                     pngSha256=hashlib.sha256(destination.read_bytes()).hexdigest())
        metadata_path.write_text(json.dumps({'sourceFingerprint': fingerprint, 'entry': entry}))
        results.append(entry)
    return results


def arena(job):
    iso, source, stage = job
    stage = Path(stage)
    with open(iso, 'rb') as disc:
        disc.seek(source['lba'] * 2048)
        parts = terrain.chunks(disc.read(source['size']))
    model = next(b for a, f, b in parts if a == 0x80069800)
    palette = next(b for a, f, b in parts if a == 0x80036400)
    match = re.search(r'(AREAB|BOSS)(\d+)', source['name'])
    number = int(match.group(2))
    kind = 'arena' if match.group(1) == 'AREAB' else 'boss'
    path = stage / 'maps' / 'battle' / ('%s_%03d.png' % (kind, number))
    cache_path = path.with_suffix('.json')
    if path.exists() and cache_path.exists():
        cached = json.loads(cache_path.read_text())
        if cached.get('renderer') == RENDERER: return cached
    pages, palettes = terrain.materials(parts)
    polys = []
    for layer in range(model[0]):
        polys.extend(terrain.geometry(model, layer))
    if model[3]:
        polys.extend(terrain.scenery(model, 0))
    image, metadata = terrain.render(polys, pages, palettes)
    assert image.getbbox(), source['name']
    image.save(path)
    result = dict(id=number, kind=kind, renderer=RENDERER, file='battle/' + path.name, signature=signature(model, palette),
                  pngSha256=hashlib.sha256(path.read_bytes()).hexdigest(), **metadata)
    cache_path.write_text(json.dumps(result))
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--iso', type=Path, required=True)
    parser.add_argument('--files', type=Path, required=True)
    parser.add_argument('--catalog', type=Path, required=True)
    parser.add_argument('--stage', type=Path, required=True)
    parser.add_argument('--workers', type=int, default=2)
    parser.add_argument('--package', type=Path)
    parser.add_argument('--actors-only', action='store_true')
    args = parser.parse_args()
    (args.stage / 'maps' / 'battle').mkdir(parents=True, exist_ok=True)
    files = json.loads(args.files.read_text())
    catalog = json.loads(args.catalog.read_text())
    known = {e['key'] for e in catalog['maps']}
    # Include native layouts that the former terrain-only exporter skipped.
    with args.iso.open('rb') as disc:
        for source in files:
            match = re.fullmatch(r'/BIN/WORLD/AREA([DEMS]\d+)\.EMI;1', source['name'])
            if not match or match.group(1) in ('D143', 'E005'): continue
            area = match.group(1)
            disc.seek(source['lba'] * 2048)
            parts = terrain.chunks(disc.read(source['size']))
            model = next((b for a, f, b in parts if a == 0x80069800), None)
            if model is None: continue
            for descriptor in range(model[3]):
                key = area + ':' + str(descriptor)
                if key in known: continue
                floor = model[terrain.u32(model, 0xc4 + descriptor * 4)]
                catalog['maps'].append(dict(key=key, areaKey=area, descriptor=descriptor,
                    name='AREA' + area, file='area_%s_d%03d.png' % (area.lower(), descriptor),
                    projection='iso-se', playerOffsetX=8, playerOffsetY=8, playerOffsetZ=8,
                    layerOrder=list(reversed(range(model[0]))) if descriptor == 0 else [floor]))
    jobs, retained = [], []
    for area in sorted(set(e['areaKey'] for e in catalog['maps'])):
        entries = [e for e in catalog['maps'] if e['areaKey'] == area]
        if area == 'D143':
            # Credits reuse previous scene VRAM, rather than loading field materials.
            for entry in entries:
                entry['runtimeDependent'] = True
                retained.append(entry)
            continue
        source = next(f for f in files if f['name'] == '/BIN/WORLD/AREA%s.EMI;1' % area)
        jobs.append((str(args.iso), source, entries, str(args.stage)))
    updated = []
    with concurrent.futures.ProcessPoolExecutor(max_workers=args.workers) as executor:
        for count, result in enumerate(executor.map(rebuild_actors if args.actors_only else rebuild, jobs), 1):
            updated.extend(result)
            if count % 10 == 0:
                print('Field areas %d/%d, maps %d' % (count, len(jobs), len(updated)), flush=True)
        sources = [] if args.actors_only else [f for f in files if re.fullmatch(r'/BIN/BWORLD/(AREAB|BOSS)\d+\.EMI;1', f['name'])]
        arenas = json.loads((args.stage / 'maps' / 'battle' / 'catalog.json').read_text())['arenas'] if args.actors_only else []
        for count, result in enumerate(executor.map(arena, [(str(args.iso), f, str(args.stage)) for f in sources]), 1):
            arenas.append(result)
            if count % 10 == 0:
                print('Battle arenas %d/%d' % (count, len(sources)), flush=True)
    for e in retained:
        found = False
        for archive in Path('Maps/PS1/breath_of_fire/breath_of_fire_iv/usa').glob('*.zip'):
            with zipfile.ZipFile(archive) as z:
                name = 'maps/' + e['file']
                if name in z.namelist():
                    (args.stage / name).write_bytes(z.read(name)); found = True; break
        assert found, e['key']
    catalog['maps'] = sorted(updated + retained, key=lambda e: (e['areaKey'], e['descriptor']))
    catalog['mapCount'] = len(catalog['maps'])
    catalog['projection']['nativeYAxisDown'] = False
    catalog['build']['renderer'] = RENDERER
    (args.stage / 'maps' / 'catalog.json').write_text(json.dumps(catalog, separators=(',', ':')))
    (args.stage / 'maps' / 'battle' / 'catalog.json').write_text(json.dumps({'arenas': arenas}, separators=(',', ':')))
    world_source = next(f for f in files if f['name'] == '/BIN/WORLD/AREAE005.EMI;1')
    with args.iso.open('rb') as disc:
        disc.seek(world_source['lba'] * 2048); parts = terrain.chunks(disc.read(world_source['size']))
    model = next(b for a, f, b in parts if a == 0x80069800)
    pages, palettes = terrain.materials(parts)
    image, metadata = terrain.render(terrain.geometry(model, 0) + terrain.geometry(model, 1), pages, palettes, top=True)
    (args.stage / 'maps' / 'world').mkdir(exist_ok=True)
    image.save(args.stage / 'maps' / 'world' / 'terrain.png')
    (args.stage / 'maps' / 'world' / 'terrain.json').write_text(json.dumps(metadata))
    print('Completed: %d rebuilt field maps, %d runtime credits, %d battle arenas and world terrain' % (len(updated), len(retained), len(arenas)), flush=True)
    spec = importlib.util.spec_from_file_location('containers', Path(__file__).with_name('Export-Bof4-Containers.py'))
    containers = importlib.util.module_from_spec(spec); spec.loader.exec_module(containers)
    import sys
    previous = sys.argv
    try:
        sys.argv = [str(Path(__file__).with_name('Export-Bof4-Containers.py')), '--iso', str(args.iso), '--files', str(args.files), '--catalog', str(args.stage / 'maps/catalog.json'), '--stage', str(args.stage)]
        containers.main()
    finally: sys.argv = previous
    if args.package:
        args.package.mkdir(parents=True, exist_ok=True)
        outputs = [args.package / ('breath_of_fire_iv_maps_vusa_part%02d.zip' % (i+1)) for i in range(8)]
        archives = [zipfile.ZipFile(p, 'w', compression=zipfile.ZIP_DEFLATED, compresslevel=6) for p in outputs]
        try:
            paths = sorted(p for p in (args.stage / 'maps').rglob('*') if p.is_file() and (p.suffix in ('.png', '.bin') or p.name == 'catalog.json' or p.name in ('terrain.json', 'container_models.json')))
            # Preserve every original non-map asset in the existing package.
            written = set()
            original_root = Path('Maps/PS1/breath_of_fire/breath_of_fire_iv/usa')
            for old_zip in sorted(original_root.glob('*.zip')):
                with zipfile.ZipFile(old_zip) as original:
                    for name in original.namelist():
                        if name.startswith('maps/') or name in written: continue
                        archives[0].writestr(name, original.read(name)); written.add(name)
            for i, path in enumerate(paths):
                name = path.relative_to(args.stage).as_posix()
                # Cached per-map metadata is private and not part of the package.
                if name in written: continue
                archives[i % 8].write(path, name); written.add(name)
        finally:
            for z in archives: z.close()
        print('ZIP packages staged: ' + str(args.package), flush=True)


if __name__ == '__main__':
    main()
