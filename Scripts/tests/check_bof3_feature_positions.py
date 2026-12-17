"""Check asymmetric native feature coordinates against the reported Area 008 pond."""
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np

project = Path(__file__).resolve().parents[2]


def load(name, file):
    spec = importlib.util.spec_from_file_location(name, project / 'Scripts' / file)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


maps = load('maps', 'Extract-Bof3-Maps.py')
disc = load('disc', 'Inspect-Bof3-Disc.py').Disc(project / 'build/issues/bof3/game.bin')
files = json.loads((project / 'build/issues/bof3/files.json').read_text())
source = next(row for row in files if Path(row['name']).stem == 'AREA008')
parts = maps.gpu.chunks(disc.read(source['lba'], source['size']))
model = next(data for address, flags, data in parts if address == 0x80104000)
vram = maps.materials(parts)
features = maps.features(model, vram)
at = maps.half(model, 36) * 4
end = maps.half(model, 42) * 4
verified = water = 0
while at < end:
    row, col, size, kind = model[at:at + 4]
    if not size:
        break
    stop = at + size * 4
    record = at + 4
    while record < stop:
        condition, words, typ = struct.unpack_from('<HBB', model, record)
        if not words:
            break
        if typ == 0:
            for offset in range(record + 4, record + words * 4, 20):
                # Native feature X=(col-128)*128 + signedX*2, Y likewise;
                # terrain's first corner is cell*128 - 0x4040. Normalize /8.
                expected = np.array([(col * 16 + 8 + x / 4, -z / 8,
                                      row * 16 + 8 + y / 4)
                                     for z, y, x in (struct.unpack_from('<hbb', model, offset + i * 4)
                                                     for i in range(4))])
                if np.linalg.norm(np.cross(expected[1] - expected[0], expected[2] - expected[0])) < .001:
                    continue
                match = next((p for p in features if p[5:8] == (row, col, condition)
                              and np.array_equal(p[0], expected)), None)
                assert match is not None, (row, col, expected.tolist())
                verified += 1
                texture = maps.word(model, offset + 16)
                if texture == 0xf680b100:
                    assert np.allclose(expected[:, 1], 28)
                    assert expected[:, 0].min() >= 38 * 16 and expected[:, 0].max() <= 48 * 16
                    assert expected[:, 2].min() >= 44 * 16 and expected[:, 2].max() <= 54 * 16
                    water += 1
        record += words * 4
    at = stop
disc.stream.close()
assert water == 8, water
print(f'PASS: {verified} original quads match native feature coordinates; {water} pond surfaces have original heights and placement.')
