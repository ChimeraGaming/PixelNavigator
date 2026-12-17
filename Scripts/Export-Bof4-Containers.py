"""Export shared native treasure models, textures and their per-area model IDs."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np

spec = importlib.util.spec_from_file_location('geometry', Path(__file__).with_name('Export-Bof4-Geometry.py'))
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)
t = g.t


def fingerprint(model, model_id):
    at = t.u32(model, 0x24 + model_id * 4)
    return hashlib.sha256(model[at:at + 8 + t.u16(model, at) * 24]).digest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path('build/issues/bof4'))
    parser.add_argument('--iso', type=Path)
    parser.add_argument('--files', type=Path)
    parser.add_argument('--catalog', type=Path)
    parser.add_argument('--stage', type=Path)
    args = parser.parse_args()
    iso = args.iso or args.root / 'game.iso'
    stage = args.stage or args.root / 'rebuilt'
    files = json.loads((args.files or args.root / 'files.json').read_text())
    catalog = json.loads((args.catalog or stage / 'maps/catalog.json').read_text())
    with iso.open('rb') as disc:
        def parts(name):
            entry = next(e for e in files if e['name'] == name)
            disc.seek(entry['lba'] * 2048)
            return t.chunks(disc.read(entry['size']))
        reference = next(b for a, f, b in parts('/BIN/WORLD/AREAD160.EMI;1') if a == 0x80069800)
        signatures = [fingerprint(reference, i) for i in (5, 6, 7)]
        initial = parts('/BIN/SYSTEM/INIT.EMI;1')
        palette = next(b for a, f, b in initial if a == 0x80036200)
        pages, _ = t.materials(initial + [(0x80036400, 0, palette)])
        models = []
        for model_id in (5, 6, 7):
            isolated = bytearray(reference)
            scene = t.u32(isolated, 0xc4)
            isolated[scene + 2] = 1
            isolated[scene + 4:scene + 16] = struct.pack('<4B4h', model_id, 0, 0x20, 0, 4, 0, 4, 0)
            # Slots 29 to 31 are patched by the native field loader to the
            # shared INIT texture and CLUTs. They are absent from area uploads.
            isolated[0xe4 + 29:0xe4 + 32] = bytes((13, 13, 13))
            isolated[0x104 + 29:0x104 + 32] = bytes((0xd2, 0xb2, 0xf2))
            models.append([(xyz, uv, np.full(4, 0x4210, dtype=np.uint16), 256, clut, flags)
                           for xyz, uv, colors, page, clut, flags in t.scenery(isolated, 0)])
        mapping = {}
        for area in sorted({e['areaKey'] for e in catalog['maps'] if not e['runtimeDependent']}):
            model = next(b for a, f, b in parts('/BIN/WORLD/AREA%s.EMI;1' % area) if a == 0x80069800)
            matches = {}
            for i in range(model[1]):
                signature = fingerprint(model, i)
                if signature in signatures:
                    matches[str(i)] = signatures.index(signature)
            if matches: mapping[area] = matches
    destination = stage / 'maps/containers.bin'
    with destination.open('wb') as out:
        out.write(b'BFC1' + struct.pack('<I', len(palette) // 2) + palette)
        texture = pages[13].astype('uint8')
        out.write(struct.pack('<II', texture.shape[1], texture.shape[0]) + texture.tobytes())
        for polygons in models: g.write_polygons(out, polygons)
    (destination.parent / 'container_models.json').write_text(json.dumps(mapping, separators=(',', ':')))
    print('Original closed chest, opened chest and pickup bag exported for %d area banks, %d model IDs.' %
          (len(mapping), sum(len(v) for v in mapping.values())))


if __name__ == '__main__': main()
