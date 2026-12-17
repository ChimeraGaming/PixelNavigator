"""Audit native field uploads, scripted models and a captured starting area."""
import collections
import importlib.util
import json
import struct
import zipfile
from pathlib import Path

import numpy as np


def module(name, filename):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(filename))
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


rebuild = module('rebuild', 'Rebuild-Bof4-Maps.py')
party = module('party', 'Extract-Bof4-Field-Party.py')
t = rebuild.terrain


def actor_bank(path):
    data = path.read_bytes()
    assert data[:4] == b'BOF2', path
    offset = 4
    banks = []
    for _ in range(3):
        size, = struct.unpack_from('<I', data, offset)
        offset += 4
        banks.append(data[offset:offset + size])
        offset += size
    count, = struct.unpack_from('<I', data, offset)
    offset += 4
    uploads = []
    for _ in range(count):
        address, size = struct.unpack_from('<II', data, offset)
        offset += 8
        uploads.append((address, data[offset:offset + size]))
        offset += size
    assert data[offset:offset + 4] == b'PRP1', path
    count, = struct.unpack_from('<I', data, offset + 4)
    offset += 8
    props = set()
    for _ in range(count):
        model, _, _, _, _, size = struct.unpack_from('<I4fI', data, offset)
        props.add(model)
        offset += 24 + size
    assert offset == len(data), path
    return banks, uploads, props


def native_props(model):
    result = {}
    for descriptor in range(model[3]):
        scene = t.u32(model, 0xc4 + descriptor * 4)
        for index in range(model[scene + 2]):
            at = scene + 4 + index * 12
            model_id, _, orientation, _ = model[at:at + 4]
            if orientation & 0x20 or model_id >= model[1] or model_id in result:
                continue
            isolated = bytearray(model)
            isolated[scene + 2] = 1
            isolated[scene + 4:scene + 16] = model[at:at + 12]
            isolated[scene + 6] |= 0x20
            struct.pack_into('<3h', isolated, scene + 8, 4, 0, 4)
            result[model_id] = t.scenery(isolated, descriptor)
    return result


def main():
    root = Path('build/issues/bof4')
    catalog = json.loads((root / 'rebuilt/maps/catalog.json').read_text())
    files = json.loads((root / 'files.json').read_text())
    areas = sorted({e['areaKey'] for e in catalog['maps'] if not e['runtimeDependent']})
    totals = collections.Counter()
    gaps = []
    starting = None
    ram_path = root / 'newgame-e015-ram.bin'
    ram = ram_path.read_bytes() if ram_path.exists() else None
    with (root / 'game.iso').open('rb') as disc:
        for index, area in enumerate(areas):
            entry = next(f for f in files if f['name'] == '/BIN/WORLD/AREA%s.EMI;1' % area)
            disc.seek(entry['lba'] * 2048)
            parts = t.chunks(disc.read(entry['size']))
            banks, uploads, props = actor_bank(root / 'rebuilt/maps/actors' / (area + '.bin'))
            expected = []
            for address in (0x8003e000, 0x80038200, 0x8004e000):
                _, flags, data = next(p for p in parts if p[0] == address)
                expected.append(party.decompress(data) if flags == 1 else data)
            assert banks == expected, ('Original actor bank mismatch', area)
            native_uploads = [(a, b) for a, flags, b in parts if flags == 3 and (a >> 8) & 255]
            assert uploads == native_uploads, ('Original GPU upload mismatch', area)
            totals['areas'] += 1
            totals['actorBanks'] += len(banks)
            totals['gpuUploads'] += len(uploads)
            totals['gpuUploadBytes'] += sum(len(b) for _, b in uploads)
            totals['packagedProps'] += len(props)
            model = next(b for a, _, b in parts if a == 0x80069800)
            pages, palette = t.materials(parts)
            available = set()
            for model_id, polygons in native_props(model).items():
                if not polygons:
                    totals['emptyNativeProps'] += 1
                    continue
                bad = sorted({(p[3], p[4]) for p in polygons
                              if p[4] < 0 or p[4] * 16 + (256 if p[3] & 128 else 16) > len(palette)})
                if bad:
                    gaps.append(dict(area=area, model=model_id, kind='runtimePalette',
                                     materials=[dict(page=p, palette=c) for p, c in bad],
                                     polygons=len(polygons)))
                    continue
                if model_id not in props:
                    image, _ = t.render(polygons, pages, palette, size=640)
                    if not image.getbbox():
                        totals['transparentNativeProps'] += 1
                        continue
                available.add(model_id)
                totals['texturedPropPolygons'] += len(polygons)
            assert available == props, ('Missing extractable scripted model', area, available - props, props - available)
            if area == 'E015' and ram is not None:
                assert t.u16(ram, 0x11c944) == 0x80f, 'Capture is not E015'
                live_palette = ram[0x36400:0x36400 + len(palette) * 2]
                assert live_palette == palette.astype('<u2').tobytes(), 'E015 loaded terrain colors changed'
                assert banks[1] == ram[0x38200:0x38200 + len(banks[1])], 'E015 loaded NPC palette differs'
                assert banks[0] == ram[0x3e000:0x3e000 + len(banks[0])], 'E015 loaded animation data differs'
                live = []
                for slot in range(32):
                    at = 0x1172b0 + slot * 200
                    flags = ram[at]
                    if flags & 3 != 3:
                        continue
                    live.append(dict(slot=slot, model=ram[at + 84], type='object' if flags & 4 else 'sprite',
                                     position=[t.u32(ram, at + k) / 8192 for k in (12, 16, 20)]))
                assert {e['model'] for e in live if e['type'] == 'object'} == {5, 6}
                starting = dict(area='E015', palettesMatch=True, animationBytesMatch=True,
                                terrainTexturePages=len({p[3] for i in range(model[0]) for p in t.geometry(model, i)}),
                                models=sorted(props), liveActors=live,
                                limitation='GPU upload bytes match the disc and package; current GPU VRAM is not captured.')
            if (index + 1) % 40 == 0:
                print('Original texture/actor banks %d/%d' % (index + 1, len(areas)), flush=True)
    output = root / 'texture-audit'
    output.mkdir(exist_ok=True)
    dex_root = Path('Assets/app-assets/games/breath_of_fire_iv/battle_dex')
    dex_bytes = (dex_root / 'enemies.json').read_bytes()
    enemies = json.loads(dex_bytes)['enemies']
    no_art = [e['name'] for e in enemies if not e.get('sprite')]
    missing_art = [dict(name=e['name'], file=e['sprite']) for e in enemies
                   if e.get('sprite') and not (dex_root / 'enemies' / e['sprite']).is_file()]
    with zipfile.ZipFile('Releases/PixelNavigator_0.4.2.apk') as apk:
        prefix = 'assets/games/breath_of_fire_iv/battle_dex/'
        assert apk.read(prefix + 'enemies.json') == dex_bytes, 'Release enemy catalog differs'
        for e in enemies:
            path = dex_root / 'enemies' / e.get('sprite', '')
            if path.is_file():
                assert apk.read(prefix + 'enemies/' + e['sprite']) == path.read_bytes(), e['name']
    report = dict(totals=dict(totals), startingArea=starting, runtimeObjectGaps=gaps,
                  battleDex=dict(entries=len(enemies), noArtwork=no_art, missingReferencedArtwork=missing_art,
                                 releaseAssetsMatch=True),
                  limits=['All areas use original-disc asset checks, not a complete physical playthrough.',
                          'Live palette and actor checks cover E015; story replacements and object rotations remain runtime-dependent.',
                          'Three D143 credits and BattleDex artwork gaps are tracked separately.'])
    (output / 'report.json').write_text(json.dumps(report, indent=2) + '\n')
    print('PASS: original actor banks and GPU uploads for %d areas; %d extractable scripted models, %d runtime palette gaps.' %
          (len(areas), totals['packagedProps'], len(gaps)))


if __name__ == '__main__':
    main()
