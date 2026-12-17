"""Extract Clover's original menu layers from confirmed live GBA captures."""
from pathlib import Path
import json
from importlib.machinery import SourceFileLoader
from render_gba_menu_capture import background, colors, objects, word


ROOT = Path(__file__).resolve().parents[1]
CAPTURES = ROOT / 'build/live-audit-20261006/pokemon_clover'
OUTPUT = ROOT / 'Assets/app-assets/games/pokemon_clover/hud/native'


def layers(name):
    folder = CAPTURES / (name + '-memory') / ('pn-memory-pokemon_clover-' + name)
    io = (folder / '0-io.bin').read_bytes()
    vram = (folder / '0-vram.bin').read_bytes()
    palette = (folder / '0-pal.bin').read_bytes()
    oam = (folder / '0-oam.bin').read_bytes()
    back = colors(palette)
    sprite = colors(palette, 512)
    return ([background(vram, back, word(io, 8 + index * 2), 0, 0)
             for index in (0, 1)], objects(vram, oam, sprite))


def main():
    OUTPUT.mkdir(parents=True, exist_ok=True)
    bag, bag_objects = layers('native-bag-confirmed')
    bag[1].save(OUTPUT / 'bag_background.png')
    bag_objects[1].crop((10, 35, 70, 99)).save(OUTPUT / 'bag_sprite.png')
    bag_objects[1].crop((10, 35, 70, 99)).save(OUTPUT / 'bag_sprite_items.png')
    balls, balls_objects = layers('native-balls-current')
    balls_objects[1].crop((10, 35, 70, 99)).save(OUTPUT / 'bag_sprite_balls.png')
    balls[0].crop((0, 0, 84, 28)).save(OUTPUT / 'bag_title_balls.png')
    key, key_objects = layers('native-key-closed')
    key_objects[1].crop((10, 35, 70, 99)).save(OUTPUT / 'bag_sprite_key_open.png')
    key[0].crop((0, 0, 84, 28)).save(OUTPUT / 'bag_title_key.png')
    key_objects[0].crop((0, 64, 10, 80)).save(OUTPUT / 'bag_arrow_left.png')
    bag_objects[0].crop((70, 64, 80, 80)).save(OUTPUT / 'bag_arrow_right.png')
    berry_folder = CAPTURES / 'native-berry-pouch-open-memory/pn-memory-pokemon_clover-native-berry-pouch-open'
    berry_io = (berry_folder / '0-io.bin').read_bytes()
    berry_vram = (berry_folder / '0-vram.bin').read_bytes()
    berry_palette = (berry_folder / '0-pal.bin').read_bytes()
    berry_colors = colors(berry_palette)
    background(berry_vram, berry_colors, word(berry_io, 10), 0, 0).save(OUTPUT / 'berry_background.png')
    background(berry_vram, berry_colors, word(berry_io, 12), 0, 0).save(OUTPUT / 'berry_title.png')
    berry_objects = objects(berry_vram, (berry_folder / '0-oam.bin').read_bytes(), colors(berry_palette, 512))
    berry_objects[1].crop((10, 35, 70, 99)).save(OUTPUT / 'berry_sprite.png')
    key_action_folder = CAPTURES / 'native-berry-pouch-memory/pn-memory-pokemon_clover-native-berry-pouch'
    key_action_io = (key_action_folder / '0-io.bin').read_bytes()
    key_action_vram = (key_action_folder / '0-vram.bin').read_bytes()
    key_action_colors = colors((key_action_folder / '0-pal.bin').read_bytes())
    key_action = background(key_action_vram, key_action_colors, word(key_action_io, 8), 0, 0)
    key_frame = key_action.crop((170, 98, 240, 160))
    key_frame.paste((255, 255, 255, 255), (7, 6, 65, 57))
    key_frame.save(OUTPUT / 'bag_key_action_frame.png')
    key_prompt = key_action.crop((42, 114, 170, 160))
    key_prompt.paste((255, 255, 255, 255), (5, 5, 123, 41))
    key_prompt.save(OUTPUT / 'bag_key_action_prompt.png')
    bag_objects[1].crop((8, 124, 36, 156)).save(OUTPUT / 'bag_back.png')
    bag[0].crop((29, 6, 81, 21)).save(OUTPUT / 'bag_items_text.png')
    bag[0].crop((88, 6, 141, 21)).save(OUTPUT / 'bag_cancel_text.png')
    bag[0].crop((39, 132, 92, 147)).save(OUTPUT / 'bag_close_text.png')
    rom = (ROOT / 'build/gba-party-comparisons/roms/pokemon_clover.gba').read_bytes()
    font = rom[0x1F3100:0x1FB100]
    widths = rom[0x1FB100:0x1FB300]
    if len(font) != 32768 or len(widths) != 512:
        raise ValueError('Clover native font table is unavailable')
    (OUTPUT / 'font_normal.bin').write_bytes(font)
    (OUTPUT / 'width_normal.bin').write_bytes(widths)
    (OUTPUT / 'font_small.bin').write_bytes(rom[0x1EAF00:0x1EEF00])
    (OUTPUT / 'width_small.bin').write_bytes(rom[0x1EEF00:0x1EF100])
    symbols = SourceFileLoader('clover_text', str(ROOT / 'Scripts/Extract-Unbound-Localization.py')).load_module().CHARS
    characters = {value: key for key, value in symbols.items()}
    characters.update({' ': 0xFB, '▶': 0xEF, '\n': 0xFE})
    (OUTPUT / 'font_map.json').write_text(json.dumps(characters, ensure_ascii=False), encoding='utf-8')
    party, party_objects = layers('native-party')
    party[1].save(OUTPUT / 'party_background.png')
    overlay = party[0]
    # Remove the captured member's name, HP and Cancel text. The original
    # border and all five empty slot outlines remain in the transparent layer.
    for bounds in ((12, 31, 82, 71), (202, 137, 238, 154)):
        overlay.paste((0, 0, 0, 0), bounds)
    overlay.save(OUTPUT / 'party_frames.png')
    party_objects[1].crop((0, 18, 30, 64)).save(OUTPUT / 'party_icon_sample.png')
    party_objects[2].crop((183, 137, 204, 158)).save(OUTPUT / 'party_cancel_ball.png')
    action_folder = CAPTURES / 'native-summary-memory/pn-memory-pokemon_clover-native-summary'
    action_io = (action_folder / '0-io.bin').read_bytes()
    action_vram = (action_folder / '0-vram.bin').read_bytes()
    action_palette = colors((action_folder / '0-pal.bin').read_bytes())
    action_layer = background(action_vram, action_palette, word(action_io, 12), 0, 0)
    action = action_layer.crop((145, 96, 240, 160))
    action.paste((255, 255, 255, 255), (8, 7, 91, 56))
    action.save(OUTPUT / 'party_action_frame.png')
    action_layer.crop((2, 130, 144, 160)).save(OUTPUT / 'party_action_prompt.png')

    # Summary captures are read-only snapshots of Clover's own three pages.
    # Keep the original page frames and labels, but remove the captured party
    # member's name so every page can show the live selected member.
    for page, layer in (('info', 2), ('skills', 1), ('moves', 2)):
        folder = ROOT / ('build/clover-summary-current' if page == 'info'
                         else 'build/clover-summary-' + page)
        io = (folder / '0-io.bin').read_bytes()
        vram = (folder / '0-vram.bin').read_bytes()
        palette = (folder / '0-pal.bin').read_bytes()
        back = colors(palette)
        base = background(vram, back, word(io, 8 + 3 * 2), 0, 0)
        overlay = background(vram, back, word(io, 8 + layer * 2), 0, 0)
        overlay.paste((0, 0, 0, 0), (0, 16, 120, 33))
        base.alpha_composite(overlay)
        if page == 'info':
            heading = background(vram, back, word(io, 8 + 1 * 2), 0, 0)
            base.alpha_composite(heading.crop((0, 0, 240, 16)), (0, 0))
        base.save(OUTPUT / ('summary_' + page + '_base.png'))
        if page == 'info':
            sprite = objects(vram, (folder / '0-oam.bin').read_bytes(),
                             colors(palette, 512))[0]
            sprite.crop((90, 72, 106, 88)).save(OUTPUT / 'summary_ball.png')
            sprite.crop((102, 30, 116, 46)).save(OUTPUT / 'summary_shiny.png')
            info_text = background(vram, back, word(io, 8), 0, 0)
            info_text.crop((165, 48, 200, 60)).save(OUTPUT / 'summary_water_type.png')

    moves_base = int.from_bytes(rom[0x148:0x14c], 'little') - 0x08000000
    attributes_base = int.from_bytes(rom[0x1cc:0x1d0], 'little') - 0x08000000
    move_names = {}
    move_types = {}
    for number in range(1, 600):
        data = rom[moves_base + number * 13:moves_base + (number + 1) * 13]
        if len(data) < 13:
            break
        try:
            name = ''.join(symbols[byte] for byte in data[:data.index(0xff)])
        except (ValueError, KeyError):
            continue
        if name and name != '-':
            move_names[str(number)] = name
            move_types[str(number)] = rom[attributes_base + number * 12 + 2]
    (OUTPUT / 'moves.json').write_text(json.dumps(move_names, ensure_ascii=False), encoding='utf-8')
    (OUTPUT / 'move_types.json').write_text(json.dumps(move_types), encoding='utf-8')
    ability_base = 0x93a1c0
    if rom[ability_base + 67 * 13:ability_base + 67 * 13 + 7] != bytes(
            [0xce, 0xe3, 0xe6, 0xe6, 0xd9, 0xe2, 0xe8]):
        raise ValueError('Clover ability names do not match the audited ROM')
    abilities = {}
    for number in range(1, 256):
        data = rom[ability_base + number * 13:ability_base + (number + 1) * 13]
        try:
            name = ''.join(symbols[byte] for byte in data[:data.index(0xff)])
        except (ValueError, KeyError):
            continue
        if name and name != '-':
            abilities[str(number)] = name
    (OUTPUT / 'abilities.json').write_text(json.dumps(abilities, ensure_ascii=False), encoding='utf-8')


if __name__ == '__main__':
    main()
