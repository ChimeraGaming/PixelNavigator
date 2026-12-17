"""Validate rebuilt layouts against original terrain uploads and captured arenas."""
import argparse
import collections
import hashlib
import importlib.util
import json
import struct
import zipfile
from pathlib import Path
import numpy as np
from PIL import Image

spec = importlib.util.spec_from_file_location('rebuild', Path(__file__).with_name('Rebuild-Bof4-Maps.py'))
rebuild = importlib.util.module_from_spec(spec)
spec.loader.exec_module(rebuild)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', type=Path, default=Path('build/issues/bof4'))
    args = parser.parse_args()
    root = args.root
    maps = root / 'rebuilt' / 'maps'
    catalog = json.loads((maps / 'catalog.json').read_text())
    assert catalog['mapCount'] == len(catalog['maps']) == 1006
    assert len({e['key'] for e in catalog['maps']}) == 1006
    dependent = []
    for e in catalog['maps']:
        path = maps / e['file']
        assert hashlib.sha256(path.read_bytes()).hexdigest() == e['pngSha256'], e['key']
        with Image.open(path) as image:
            image.verify()
        with Image.open(path) as image:
            assert image.size == (e['width'], e['height']), e['key']
            assert image.getbbox(), e['key']
        if e['runtimeDependent']: dependent.append(e['key'])
        else:
            assert e['playerOffsetY'] == 0 and e['renderScale'] > 0, e['key']
    assert dependent == ['D143:0', 'D143:1', 'D143:2']
    entries = {e['key']: e for e in catalog['maps']}
    assert not catalog['projection']['nativeYAxisDown']
    assert set(entries['M033:0']['layerOrder']) == {0, 1}
    assert set(entries['M033:1']['layerOrder']) == {0, 1}
    assert set(entries['S001:0']['layerOrder']) == {0, 1}
    assert set(entries['S001:2']['layerOrder']) == {2, 3}
    actor_paths = list((maps / 'actors').glob('*.bin'))
    assert len(actor_paths) == 372
    prop_total = 0
    for path in actor_paths:
        data = path.read_bytes()
        assert data[:4] == b'BOF2', path
        offset = 4
        banks = []
        for _ in range(3):
            length, = struct.unpack_from('<I', data, offset)
            offset += 4
            banks.append(data[offset:offset+length])
            offset += length
        animation, palette, metadata = banks
        assert animation and len(palette) >= 512 and len(metadata) >= 4, path
        models, = struct.unpack_from('<I', metadata)
        assert len(metadata) >= 4 + models * 8, path
        for model in range(models):
            palette_index, = struct.unpack_from('<H', metadata, 6 + model * 8)
            palette_index &= 255
            assert (palette_index + 1) * 32 <= len(palette), (path, model)
        uploads, = struct.unpack_from('<I', data, offset)
        offset += 4
        assert 0 < uploads <= 64, path
        for _ in range(uploads):
            address, length = struct.unpack_from('<II', data, offset)
            offset += 8 + length
            assert ((address >> 8) & 255) and (length % 2048 == 0 or (address == 0x1e080200 and length == 1)), path
        assert data[offset:offset+4] == b'PRP1', path
        props, = struct.unpack_from('<I', data, offset+4)
        offset += 8
        prop_ids = set()
        for _ in range(props):
            model, x, y, scale, margin, size = struct.unpack_from('<I4fI', data, offset)
            offset += 24
            assert model not in prop_ids and scale > 0 and margin == 24 and size > 0, path
            prop_ids.add(model)
            import io
            with Image.open(io.BytesIO(data[offset:offset+size])) as image:
                assert image.getbbox(), (path, model)
            with Image.open(io.BytesIO(data[offset:offset+size])) as image:
                image.verify()
            offset += size
        if path.stem == 'E015': assert prop_ids == {5, 6}
        prop_total += props
        assert offset == len(data), path
    arenas = json.loads((maps / 'battle/catalog.json').read_text())['arenas']
    assert len(arenas) == 163
    groups = collections.defaultdict(set)
    for e in arenas:
        path = maps / e['file']
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        assert digest == e['pngSha256']
        groups[e['signature']].add(digest)
    assert all(len(images) == 1 for images in groups.values()), 'Ambiguous arena signatures'
    for capture, expected in [('current-battle-ram.bin', 'battle/arena_001.png'), ('battle-ram.bin', 'battle/arena_091.png')]:
        ram = (root / capture).read_bytes()
        signature = rebuild.signature(ram[0x69800:0x6a800], ram[0x36400:0x36800])
        matches = [e for e in arenas if e['signature'] == signature]
        assert matches and any(e['file'] == expected for e in matches), capture
    # Native world upload matches the captured GPU words without color substitution.
    parts = rebuild.terrain.chunks((root / 'AREAE005.EMI').read_bytes())
    address, flag, texture = next(p for p in parts if p[1] == 3 and len(p[2]) == 327680)
    decoded = rebuild.terrain.untile(texture, (address >> 8) & 255)
    vram = np.frombuffer((root / 'vram.bin').read_bytes(), dtype='<u2').reshape(512, 1024)
    x, y = (address >> 24) * 32, ((address >> 16) & 255) * 32
    assert np.array_equal(decoded, vram[y:y+decoded.shape[0], x:x+decoded.shape[1]])
    paths = set()
    for package in sorted((root / 'rebuilt-zips').glob('*.zip')):
        with zipfile.ZipFile(package) as z:
            assert z.testzip() is None
            assert not paths.intersection(z.namelist()), 'Duplicate package paths'
            paths.update(z.namelist())
    assert all('maps/' + e['file'] in paths for e in catalog['maps'])
    assert all('maps/' + e['file'] in paths for e in arenas)
    assert 'maps/world/terrain.png' in paths and 'maps/world/terrain.json' in paths
    assert all('maps/actors/' + p.name in paths for p in actor_paths)
    print('PASS: 1003 rebuilt layouts, linked structural layers, 372 native actor banks and palettes, %d scripted object models including both E015 boat sections, 3 retained credits, 163 arenas, captured arena selection, original world VRAM and all ZIP entries.' % prop_total)


if __name__ == '__main__': main()
