"""Package original field polygons and materials for camera-oriented rendering."""
import argparse
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np

spec = importlib.util.spec_from_file_location('rebuild', Path(__file__).with_name('Rebuild-Bof4-Maps.py'))
rebuild = importlib.util.module_from_spec(spec)
spec.loader.exec_module(rebuild)
t = rebuild.terrain


def write_polygons(out, polygons):
    out.write(struct.pack('<I', len(polygons)))
    for xyz, uv, colors, page, palette, flags in polygons:
        out.write(struct.pack('<2IiI', len(xyz), page, palette, flags))
        for p, tex, color in zip(xyz, uv, colors):
            out.write(struct.pack('<3f2BH', *p, int(tex[0]) & 255, int(tex[1]) & 255, int(color)))


def export(parts, destination):
    model = next(b for a, f, b in parts if a == 0x80069800)
    pages, palettes = t.materials(parts)
    floors = [t.geometry(model, i) for i in range(model[0])]
    scenes = [t.scenery(model, i) for i in range(model[3])]
    descriptors = [rebuild.linked_scenes(model, i) for i in range(model[3])]
    props = {}
    for descriptor in range(model[3]):
        scene = t.u32(model, 0xc4 + descriptor * 4)
        for i in range(model[scene + 2]):
            at = scene + 4 + i * 12
            model_id, _, orientation, _ = model[at:at+4]
            if orientation & 0x20 or model_id >= model[1] or model_id in props: continue
            isolated = bytearray(model)
            isolated[scene + 2] = 1
            isolated[scene + 4:scene + 16] = model[at:at+12]
            isolated[scene + 6] |= 0x20
            struct.pack_into('<3h', isolated, scene + 8, 4, 0, 4)
            polygons = t.scenery(isolated, descriptor)
            if not polygons or any(p[4] < 0 or p[4]*16 + (256 if p[3]&128 else 16) > len(palettes) for p in polygons): continue
            props[model_id] = polygons
    all_polygons = [p for group in floors + scenes + list(props.values()) for p in group]
    used = sorted({p[3] for p in all_polygons})
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('wb') as out:
        out.write(b'BFV2' + struct.pack('<5I', len(used), len(palettes), len(floors), len(scenes), len(props)))
        out.write(palettes.astype('<u2').tobytes())
        for page in used:
            pixels = pages[page].astype('uint8')
            out.write(struct.pack('<3I', page, pixels.shape[1], pixels.shape[0]))
            out.write(pixels.tobytes())
        for group in floors: write_polygons(out, group)
        for descriptor, (linked, group) in enumerate(zip(descriptors, scenes)):
            out.write(struct.pack('<I', model[t.u32(model, 0xc4 + descriptor * 4)]))
            out.write(struct.pack('<I', len(linked)) + struct.pack('<%dI' % len(linked), *linked))
            write_polygons(out, group)
        for model_id, group in sorted(props.items()):
            out.write(struct.pack('<I', model_id))
            write_polygons(out, group)
    return len(all_polygons)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path('build/issues/bof4'))
    args = parser.parse_args()
    files = json.loads((args.root / 'files.json').read_text())
    catalog = json.loads((args.root / 'rebuilt/maps/catalog.json').read_text())
    areas = sorted({e['areaKey'] for e in catalog['maps'] if not e['runtimeDependent']})
    total = 0
    with (args.root / 'game.iso').open('rb') as disc:
        for index, area in enumerate(areas):
            source = next(f for f in files if f['name'] == '/BIN/WORLD/AREA%s.EMI;1' % area)
            disc.seek(source['lba'] * 2048)
            total += export(t.chunks(disc.read(source['size'])), args.root / 'rebuilt/maps/geometry' / (area + '.bin'))
            if (index+1) % 40 == 0: print('Native geometry %d/%d' % (index+1, len(areas)), flush=True)
    print('Exported %d field geometry banks, %d native polygons' % (len(areas), total), flush=True)


if __name__ == '__main__': main()
