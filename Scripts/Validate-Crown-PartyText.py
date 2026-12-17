"""Find the exact positions of Crown's native Party text in a captured frame."""
import json
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / 'Assets/app-assets/games/pokemon_crown/hud/native'
CAPTURE = ROOT / 'build/crown-party-now'
source = Image.open(CAPTURE / 'layer-1.png')
font = (ASSETS / 'font_normal.bin').read_bytes()
widths = (ASSETS / 'width_normal.bin').read_bytes()
small_font = (ASSETS / 'font_small.bin').read_bytes()
small_widths = (ASSETS / 'width_small.bin').read_bytes()
mapping = json.loads((ASSETS / 'font_map.json').read_text(encoding='utf-8'))


def text_image(value, foreground, shadow, small=False):
    advance = small_widths if small else widths
    data = small_font if small else font
    glyph_width = 8 if small else 16
    result = Image.new('RGBA', (sum(advance[mapping[c]] for c in value) + 16, 16))
    pixels = result.load()
    at = 0
    for letter in value:
        code = mapping[letter]
        for y in range(16):
            for x in range(glyph_width):
                offset = (code * 32 + (y // 8) * 16 + (y & 7) * 2) if small else (code * 64 + (y // 8 * 2 + x // 8) * 16 + (y & 7) * 2)
                row = data[offset] | data[offset + 1] << 8
                part = row >> ((7 - (x & 7)) * 2) & 3
                if part == 1:
                    pixels[at + x, y] = foreground + (255,)
                elif part == 2:
                    pixels[at + x, y] = shadow + (255,)
        at += advance[code]
    return result.crop((0, 0, at + 8, 16))


def find(value, area, colors):
    target = source.crop(area)
    best = None
    for front, back, small in colors:
        picture = text_image(value, front, back, small)
        for y in range(area[1] - 5, area[3] - 5):
            for x in range(area[0] - 5, area[2] - 5):
                trial = Image.new('RGBA', target.size)
                trial.alpha_composite(picture, (x - area[0], y - area[1]))
                errors = sum(a != b for a, b in zip(target.getdata(), trial.getdata()))
                if best is None or errors < best[0]:
                    best = (errors, x, y, front, back, small)
    print(ascii(value), best)


gray = ((98, 98, 98), (205, 205, 205), False)
bright = ((98, 98, 98), (255, 255, 255), False)
cyan = ((32, 205, 238), (205, 205, 205), False)
male = ((32, 205, 238), (98, 98, 98), False)
white = ((255, 255, 255), (98, 98, 98), False)
small_gray = ((98, 98, 98), (205, 205, 205), True)
small_bright = ((98, 98, 98), (255, 255, 255), True)
small_white = ((255, 255, 255), (98, 98, 98), True)
small_male = ((32, 205, 238), (98, 98, 98), True)
find('Totodile', (0, 0, 50, 17), [gray, bright, white])
find('♂', (48, 0, 61, 17), [cyan, male, ((32, 205, 238), (255, 255, 255), False)])
find('Lv', (64, 0, 73, 17), [gray, bright, white, small_gray, small_bright, small_white])
find('8', (72, 0, 85, 17), [gray, bright, white])
find('67/67', (35, 23, 73, 39), [gray, bright, white, small_gray, small_bright, small_white])
find('37', (146, 14, 163, 32), [gray])
find('32', (146, 30, 163, 48), [gray])
find('14', (146, 46, 163, 64), [gray])
find('Lv', (20, 74, 31, 90), [gray, bright, white, small_gray, small_bright, small_white])
find('8', (29, 74, 37, 90), [gray, bright, white, small_gray, small_bright, small_white])
find('♂', (37, 74, 48, 90), [cyan, male, small_male])
find('Choose a Pokémon', (0, 142, 100, 160), [((255, 255, 255), (0, 0, 0), False)])
target = source.crop((18, 72, 50, 91))
trial = Image.new('RGBA', target.size)
trial.alpha_composite(text_image('Lv8', (255, 255, 255), (98, 98, 98), True), (22 - 18, 74 - 72))
target.resize((320, 190), Image.Resampling.NEAREST).save(CAPTURE / 'slot-text-reference.png')
trial.resize((320, 190), Image.Resampling.NEAREST).save(CAPTURE / 'slot-text-trial.png')


def paste(frame, name, x, y):
    frame.alpha_composite(Image.open(ASSETS / name), (x, y))


frame = Image.open(ASSETS / 'party_background.png').copy()
paste(frame, 'party_selection_fill.png', -2, 70)
paste(frame, 'party_portrait_4.png', 175, 6)
paste(frame, 'party_icon_4.png', -2, 66)
paste(frame, 'party_selection_border.png', -2, 69)
paste(frame, 'party_hp_fill.png', 17, 18)
paste(frame, 'party_exp_fill.png', 17, 37)
paste(frame, 'party_slot_hp_fill.png', 22, 87)
paste(frame, 'party_level_label.png', 65, 0)
paste(frame, 'party_slot_level_label.png', 22, 74)
for value, x, y, front, back, small in (
        ('Totodile', 3, 3, white[0], white[1], False),
        ('♂', 53, 3, male[0], male[1], False),
        ('8', 73, 3, white[0], white[1], False),
        ('67/67', 40, 23, small_white[0], small_white[1], True),
        ('37', 148, 14, gray[0], gray[1], False),
        ('32', 148, 30, gray[0], gray[1], False),
        ('14', 148, 46, gray[0], gray[1], False),
        ('8', 30, 74, small_white[0], small_white[1], True),
        ('♂', 40, 74, small_male[0], small_male[1], True)):
    frame.alpha_composite(text_image(value, front, back, small), (x, y))
frame.save(CAPTURE / 'party-rebuilt.png')
reference = Image.open(CAPTURE / 'original-frame.png')
changes = sum(a != b for a, b in zip(frame.getdata(), reference.getdata()))
print('Rebuilt frame changed pixels:', changes)
