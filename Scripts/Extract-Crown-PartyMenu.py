"""Extract Crown's Party artwork from a read-only capture of its own menu."""
import struct
import shutil
from pathlib import Path
from PIL import Image
from render_gba_menu_capture import background, colors, objects, render, word

ROOT = Path(__file__).resolve().parents[1]
CAPTURE = ROOT / 'build/crown-party-now'
OUTPUT = ROOT / 'Assets/app-assets/games/pokemon_crown/hud/native'
BUNDLED = ROOT / 'Assets/app-assets/crown_party'
io = (CAPTURE / '0-io.bin').read_bytes()
vram = (CAPTURE / '0-vram.bin').read_bytes()
palette = (CAPTURE / '0-pal.bin').read_bytes()
oam = (CAPTURE / '0-oam.bin').read_bytes()


def layer(index):
    return background(vram, colors(palette), word(io, 8 + 2 * index),
                      word(io, 0x10 + 4 * index), word(io, 0x12 + 4 * index))


def sprite(index):
    data = bytearray(oam)
    for other in range(128):
        if other != index:
            struct.pack_into('<H', data, other * 8, 0x0200)
    # Put the full object on screen before cropping. Some Party objects are
    # intentionally positioned two pixels outside the visible GBA frame.
    a, b, c = struct.unpack_from('<HHH', data, index * 8)
    shape, size = (a >> 14) & 3, (b >> 14) & 3
    dimensions = (((8, 8), (16, 16), (32, 32), (64, 64)),
                  ((16, 8), (32, 8), (32, 16), (64, 32)),
                  ((8, 16), (8, 32), (16, 32), (32, 64)))
    width, height = dimensions[shape][size]
    struct.pack_into('<H', data, index * 8, a & 0xff00 | 16)
    struct.pack_into('<H', data, index * 8 + 2, b & 0xfe00 | 16)
    image = Image.new('RGBA', (240, 160))
    for part in reversed(objects(vram, bytes(data), colors(palette, 512))):
        image.alpha_composite(part)
    return image.crop((16, 16, 16 + width, 16 + height))


def main():
    if word(io, 0) & 0x1f07 != 0x1f00:
        raise ValueError('The capture is not the expected Crown Party screen')
    OUTPUT.mkdir(parents=True, exist_ok=True)
    base = Image.new('RGBA', (240, 160), colors(palette)[0])
    base.alpha_composite(layer(2))
    base.alpha_composite(layer(3))
    text = layer(1)
    base.alpha_composite(text.crop((0, 140, 240, 160)), (0, 140))
    base.alpha_composite(sprite(9), (121, -5))
    base.alpha_composite(sprite(5), (126, 60))
    base.save(OUTPUT / 'party_background.png', optimize=True)
    text.crop((65, 0, 73, 16)).save(OUTPUT / 'party_level_label.png', optimize=True)
    text.crop((22, 74, 30, 90)).save(OUTPUT / 'party_slot_level_label.png', optimize=True)
    for index, name in ((4, 'selection_border'), (11, 'selection_fill'),
                        (8, 'portrait_4')):
        sprite(index).save(OUTPUT / f'party_{name}.png', optimize=True)
    icon = sprite(10)
    # BG3 covers the icon's bottom row in the native composition.
    icon.paste((0, 0, 0, 0), (0, 27, icon.width, icon.height))
    icon.save(OUTPUT / 'party_icon_4.png', optimize=True)
    # The HP and EXP foregrounds are native GBA objects, not painted bars.
    for index, name in ((1, 'exp_fill'), (2, 'hp_fill'), (3, 'slot_hp_fill')):
        sprite(index).save(OUTPUT / f'party_{name}.png', optimize=True)
    BUNDLED.mkdir(parents=True, exist_ok=True)
    for artwork in OUTPUT.glob('party_*.png'):
        if artwork.name != 'party_message.png':
            shutil.copy2(artwork, BUNDLED / artwork.name)
    for name in ('font_normal.bin', 'width_normal.bin', 'font_small.bin',
                 'width_small.bin', 'font_map.json'):
        shutil.copy2(OUTPUT / name, BUNDLED / name)
    for piece in ('tl', 't', 'tr', 'l', 'c', 'r', 'bl', 'b', 'br'):
        shutil.copy2(OUTPUT / f'bag_menu_{piece}.png', BUNDLED / f'bag_menu_{piece}.png')
    action = render(CAPTURE / 'menu/pn-crown-party-menu')
    for row in range(3):
        overlay = Image.new('RGBA', (240, 160))
        overlay.alpha_composite(action.crop((160, 88, 240, 160)), (160, 88))
        overlay.alpha_composite(action.crop((0, 140, 240, 160)), (0, 140))
        if row:
            overlay.paste((255, 255, 255, 255), (169, 100, 175, 109))
            overlay.alpha_composite(action.crop((169, 100, 175, 109)), (169, 100 + row * 14))
        overlay.save(BUNDLED / f'party_action_{row}.png', optimize=True)
    summary = CAPTURE / 'summary/pn-crown-summary'
    summary_io = (summary / '0-io.bin').read_bytes()
    summary_vram = (summary / '0-vram.bin').read_bytes()
    summary_palette = (summary / '0-pal.bin').read_bytes()
    summary_oam = (summary / '0-oam.bin').read_bytes()
    summary_colors = colors(summary_palette)
    summary_base = Image.new('RGBA', (240, 160), summary_colors[0])
    for index in (3, 2, 1):
        summary_base.alpha_composite(background(
            summary_vram, summary_colors, word(summary_io, 8 + 2 * index),
            word(summary_io, 0x10 + 4 * index),
            word(summary_io, 0x12 + 4 * index)))
    summary_base.save(BUNDLED / 'party_summary_background.png', optimize=True)
    summary_sprites = objects(summary_vram, summary_oam, colors(summary_palette, 512))
    # The summary portrait, stars and type badge come directly from the game.
    summary_sprites[0].save(BUNDLED / 'party_summary_sprites.png', optimize=True)
    summary_sprites[1].save(BUNDLED / 'party_summary_overlay.png', optimize=True)
    for species, folder in ((97, 'summary-wooper'), (99, 'summary-natu')):
        capture = CAPTURE / folder
        sprites = objects((capture / '0-vram.bin').read_bytes(),
                          (capture / '0-oam.bin').read_bytes(),
                          colors((capture / '0-pal.bin').read_bytes(), 512))
        sprites[0].save(BUNDLED / f'party_summary_sprites_{species}.png', optimize=True)
    live = CAPTURE / 'live-current'
    globals()['vram'] = (live / '0-vram.bin').read_bytes()
    globals()['palette'] = (live / '0-pal.bin').read_bytes()
    globals()['oam'] = (live / '0-oam.bin').read_bytes()
    for index, species in ((12, 4), (13, 97), (14, 99)):
        icon = sprite(index)
        icon.paste((0, 0, 0, 0), (0, 27, icon.width, icon.height))
        icon.save(BUNDLED / f'party_icon_{species}.png', optimize=True)
    for name in ('hp_fill', 'slot_hp_fill'):
        green = Image.open(BUNDLED / f'party_{name}.png').convert('RGBA')
        yellow = green.copy()
        yellow.putdata([(255, 213, 98, alpha) if pixel[:3] == (82, 246, 82)
                        else pixel for pixel in green.getdata()
                        for alpha in (pixel[3],)])
        yellow.save(BUNDLED / f'party_{name}_yellow.png', optimize=True)
    reference = render(CAPTURE)
    if reference.size != (240, 160):
        raise ValueError('Invalid captured Party frame')
    print('Extracted original Crown Party layers and sprites to', OUTPUT)


if __name__ == '__main__':
    main()
