"""Review original room images and trim transparent conditional layers."""
import json
from pathlib import Path
from PIL import Image, ImageDraw, ImageOps

root = Path('build/issues/bof3/rebuilt/maps')
catalog_path = root / 'rendering/catalog.json'
catalog = json.loads(catalog_path.read_text())
before = after = trimmed = 0
for area in catalog['areas']:
    for room in area['rooms']:
        kept = []
        for layer in room.get('layers', []):
            path = root / layer['file']
            with Image.open(path) as source:
                image = source.convert('RGBA')
                before += image.width * image.height
                box = image.getchannel('A').getbbox()
                if box is None:
                    continue
                layer['x'] = layer.get('x', 0) + box[0]
                layer['y'] = layer.get('y', 0) + box[1]
                cropped = image.crop(box)
                after += cropped.width * cropped.height
                cropped.save(path, 'WEBP', lossless=True, method=3, exact=True)
                with Image.open(path) as decoded:
                    assert cropped.tobytes() == decoded.convert('RGBA').tobytes()
                kept.append(layer)
                trimmed += 1
        room['layers'] = kept
catalog_path.write_text(json.dumps(catalog, separators=(',', ':')) + '\n')
ids = [0, 7, 8, 16, 20, 29, 33, 40, 42, 54, 60, 87, 100, 145, 152, 195]
sheet = Image.new('RGB', (1200, 1200), (2, 7, 17))
draw = ImageDraw.Draw(sheet)
for i, identifier in enumerate(ids):
    area = next(a for a in catalog['areas'] if a['id'] == identifier)
    room = max(area['rooms'], key=lambda r: r['width'] * r['height'])
    with Image.open(root / room['file']) as source:
        image = ImageOps.contain(source.convert('RGBA'), (280, 260))
        x, y = i % 4 * 300 + (300-image.width)//2, i // 4 * 300 + 28
        sheet.paste(image, (x, y), image)
    draw.text((i % 4 * 300 + 10, i // 4 * 300 + 8), 'AREA ' + str(identifier), fill='white')
sheet.save(root.parent.parent / 'map-review.png')
party = json.loads((root / 'rendering/sprites/party/catalog.json').read_text())
sheet = Image.new('RGB', (8*120, 9*120), (2, 7, 17))
draw = ImageDraw.Draw(sheet)
for i, (key, pose) in enumerate(party.items()):
    with Image.open(root / pose['file']) as source:
        image = source.convert('RGBA')
        image = ImageOps.contain(image, (100, 92))
        x, y = i % 8 * 120 + (120-image.width)//2, i // 8 * 120 + 24
        sheet.paste(image, (x, y), image)
    draw.text((i % 8*120+4, i//8*120+4), key, fill='white')
sheet.save(root.parent.parent / 'field-party-review.png')
report = dict(layers=trimmed, decodedPixelsBefore=before, decodedPixelsAfter=after, losslessVerified=True)
(root.parent.parent / 'layer-audit.json').write_text(json.dumps(report, indent=2)+'\n')
print(report)
