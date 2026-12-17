"""Compare installed checklist menu captures with actual native game references."""
from pathlib import Path
import hashlib
import json
import numpy as np
from PIL import Image
import argparse

parser = argparse.ArgumentParser()
parser.add_argument('--build', default='v10')
parser.add_argument('--toss', action='store_true')
args = parser.parse_args()

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / 'build/checklist-work-20261007/pokemon_crystal_awakening'
OUT = GAME / ('pixel-comparison-' + args.build + ('-toss' if args.toss else ''))
OUT.mkdir(exist_ok=True)
xx, yy = np.arange(160) + .5, np.arange(144) + .5
nx, ny = np.floor(20 + xx * 7.5).astype(int), np.floor(yy * 7.5).astype(int)
controls = [(0, 194, 79, 426), (78, 193, 161, 257), (0, 457, 229, 699), (0, 733, 158, 895),
            (1159, 194, 1240, 427), (998, 461, 1240, 703), (1157, 733, 1240, 794), (1080, 831, 1240, 899)]
valid = np.ones((144, 160), dtype=bool)
for left, top, right, bottom in controls:
    valid &= ~((nx[None, :] >= left) & (nx[None, :] < right) & (ny[:, None] >= top) & (ny[:, None] < bottom))
references = {'bag-berry': 'native-bag-berry', 'bag-berry-actions': 'native-bag-berry-actions',
              'bag-balls': 'native-bag-balls', 'bag-key': 'native-bag-key', 'bag-tm': 'native-bag-tm',
              'party-actions': 'native-party-actions-berry-in-bag', 'held-menu': 'native-held-menu-berry-in-bag'}
if args.toss:
    references = {'bag-toss-quantity': 'native-toss-quantity-verified',
                  'bag-toss-confirm': 'native-toss-confirm-verified',
                  'bag-toss-result': 'native-toss-result-verified'}
records = []
for page, reference in references.items():
    native_path = GAME / (reference + '.png')
    native_image = Image.open(native_path)
    assert native_image.size == (1240, 1080)
    native = np.asarray(native_image.convert('RGB'))[ny[:, None], nx[None, :]]
    mask = valid.copy()
    if page.startswith('bag'):
        mask[16:24, 56:64] = False  # Native pack cursor flashes while its submenu is open.
    else:
        mask[:24, :24] = False  # Party icon pose and vertical hop depend on animation phase.
    for display in ('top', 'bottom'):
        path = GAME / ('companion-' + page + '-' + display + '-' + args.build + '.png')
        source = Image.open(path)
        assert source.size == ((1920, 1080) if display == 'top' else (1240, 1080))
        assert source.info.get('icc_profile') == native_image.info.get('icc_profile')
        x, y, scale = (614.5, 87, 827 / 144) if display == 'top' else (154, 125, 837 / 144)
        image = np.asarray(source.convert('RGB'))
        actual = image[np.floor(y + yy * scale).astype(int)[:, None], np.floor(x + xx * scale).astype(int)[None, :]]
        differences = np.any(np.abs(native.astype(int) - actual.astype(int)) > 2, axis=2) & mask
        points = np.argwhere(differences)
        Image.fromarray(actual).save(OUT / (page + '-' + display + '-160.png'))
        Image.fromarray(native).save(OUT / (page + '-native-160.png'))
        Image.fromarray(np.repeat(np.where(differences[..., None], 255, 0).astype('uint8'), 3, axis=2)).save(OUT / (page + '-' + display + '-difference.png'))
        record = {'page': page, 'display': display, 'native': native_path.relative_to(ROOT).as_posix(),
                  'companion': path.relative_to(ROOT).as_posix(), 'companionSha256': hashlib.sha256(path.read_bytes()).hexdigest(),
                  'comparedPixels': int(mask.sum()), 'differentPixels': int(differences.sum()),
                  'bounds': [int(points[:, 1].min()), int(points[:, 0].min()), int(points[:, 1].max()) + 1, int(points[:, 0].max()) + 1] if len(points) else None}
        records.append(record)
        print(json.dumps({key: record[key] for key in ('page', 'display', 'differentPixels', 'bounds')}))
(OUT / 'measurements.json').write_text(json.dumps({'scope': 'Visible static pixels in named captured states only; native controls, pack cursor animation and party icon animation are excluded.',
                                                 'fullParityEstablished': False, 'records': records}, indent=2) + '\n')
if any(record['differentPixels'] for record in records):
    raise SystemExit('Captured menu pixels differ; see measurements.json.')
