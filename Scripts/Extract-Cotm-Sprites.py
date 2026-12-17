"""Decode original Circle of the Moon enemy frames from the USA ROM."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SIZES = [[(8, 8), (16, 16), (32, 32), (64, 64)],
         [(16, 8), (32, 8), (32, 16), (64, 32)],
         [(8, 16), (8, 32), (16, 32), (32, 64)]]
BOSSES = {68, 76, 84, 89, 95, 100, 101, 102, 103, 104}

def extract(rom, enemy):
    def u32(at): return struct.unpack_from('<I', rom, at)[0]
    def offset(value):
        at = value - 0x08000000
        if not 0 <= at < len(rom): raise ValueError('Invalid sprite pointer')
        return at
    palette = offset(u32(0xcdaa8 + enemy * 16))
    at = offset(u32(0xcdaa8 + enemy * 16 + 4))
    if rom[at] != 0x10: raise ValueError('Invalid compressed graphics')
    count = u32(at) >> 8
    at += 4
    pixels = bytearray()
    while len(pixels) < count:
        flags = rom[at]; at += 1
        for bit in range(7, -1, -1):
            if flags & (1 << bit):
                pair = rom[at] * 256 + rom[at + 1]; at += 2
                length, distance = (pair >> 12) + 3, (pair & 4095) + 1
                for _ in range(length): pixels.append(pixels[-distance])
            else:
                pixels.append(rom[at]); at += 1
            if len(pixels) >= count: break
    colors = []
    for i in range(16):
        color = struct.unpack_from('<H', rom, palette + i * 2)[0]
        colors.append(((color & 31) * 255 // 31, ((color >> 5) & 31) * 255 // 31,
                       ((color >> 10) & 31) * 255 // 31, 0 if i == 0 else 255))
    animations = offset(u32(0xcd400 + enemy * 12))
    frames = offset(u32(0xcd400 + enemy * 12 + 4))
    frame = struct.unpack_from('<H', rom, animations + 2)[0]
    pieces = []
    for index in range(64):
        x, y, tile, flags = struct.unpack_from('<hhHH', rom, frames + (frame + index) * 8)
        shape, size = (flags >> 14) & 3, (flags >> 6) & 3
        if shape >= 3: raise ValueError('Invalid sprite shape')
        width, height = SIZES[shape][size]
        image = Image.new('RGBA', (width, height))
        tile &= 0x3ff
        for py in range(height):
            for px in range(width):
                cell = tile + (py // 8) * (width // 8) + px // 8
                at = cell * 32 + (py % 8) * 4 + (px % 8) // 2
                if at >= count: raise ValueError('Frame uses a separate graphics bank')
                color = (pixels[at] >> ((px % 2) * 4)) & 15
                image.putpixel((px, py), colors[color])
        if flags & 0x10: image = image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        if flags & 0x20: image = image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
        pieces.append((x, y, image))
        if flags & 1: break
    else:
        raise ValueError('Unterminated sprite frame')
    left = min(x for x, y, image in pieces)
    top = min(y for x, y, image in pieces)
    right = max(x + image.width for x, y, image in pieces)
    bottom = max(y + image.height for x, y, image in pieces)
    if right - left > 512 or bottom - top > 512: raise ValueError('Invalid sprite bounds')
    result = Image.new('RGBA', (right - left, bottom - top))
    for x, y, image in pieces: result.alpha_composite(image, (x - left, y - top))
    if result.getbbox() is None: raise ValueError('Empty sprite')
    return result, left, top

def crop_sheet(path, box):
    sheet = Image.open(path).convert('RGBA')
    background = sheet.getpixel((sheet.width - 1, 0))
    result = sheet.crop(box)
    # These sheets use a flat extraction background. Preserve every other original pixel.
    for y in range(result.height):
        for x in range(result.width):
            if result.getpixel((x, y)) == background: result.putpixel((x, y), (0, 0, 0, 0))
    bounds = result.getbbox()
    if bounds is None: raise ValueError('Empty original sheet crop')
    return result.crop(bounds)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(); parser.add_argument('rom', type=Path); args = parser.parse_args()
    rom = args.rom.read_bytes()
    assert rom[0xa0:0xb0] == b'DRACULA AGB1AAME'
    target = ROOT / 'Assets/app-assets/games/castlevania_circle_of_the_moon/sprites'
    (target / 'enemies').mkdir(exist_ok=True)
    records, failures = {}, []
    for enemy in range(141):
        if enemy in BOSSES: continue
        try:
            image, left, top = extract(rom, enemy)
            image.save(target / f'enemies/{enemy:03d}.png')
            records[str(enemy)] = dict(x=left, y=top, source='rom')
        except ValueError as error:
            failures.append(dict(id=enemy, reason=str(error)))
    # Bosses allocate separate graphics banks and draw multiple controllers. Use the
    # preserved original full sprite where available instead of a particle frame.
    boss_crops = {
        68: ('cerberus.png', (0, 420, 143, 476)),
        76: ('necromancer.png', (55, 0, 100, 57)),
        84: ('iron-golem.png', (121, 35, 151, 86)),
        89: ('adramelech.png', (0, 0, 82, 69)),
        95: ('dragon-zombies.png', (0, 0, 80, 58)),
        100: ('death.png', (122, 0, 172, 80)),
        101: ('camilla.png', (0, 71, 101, 193)),
        102: ('hugh-baldwin.png', (77, 0, 103, 35)),
        103: ('dracula.gif', (0, 0, 32, 48)),
        104: ('dracula-2.gif', (0, 330, 127, 457)),
    }
    for enemy, (file, box) in boss_crops.items():
        image = crop_sheet(target / 'sheets' / file, box)
        image.save(target / f'enemies/{enemy:03d}.png')
        records[str(enemy)] = dict(x=-image.width / 2, y=-image.height, source='sheets/' + file, crop=box)
    (target / 'enemies.json').write_text(json.dumps(dict(romSha256=sha256(rom).hexdigest(),
            frames=records, missing=failures), indent=2))
    print(f'Extracted {len(records)} original representative enemy sprites; {len(failures)} separate-bank frames need their own loader')
    for failure in failures: print(failure)
