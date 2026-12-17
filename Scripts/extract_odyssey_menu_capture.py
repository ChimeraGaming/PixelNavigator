"""Extract Odyssey menu layers and original font from captured game memory."""
from pathlib import Path
from importlib.machinery import SourceFileLoader
import json

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
CAPTURES = ROOT / 'build/live-audit-20261006/pokemon_odyssey'
OUTPUT = ROOT / 'Assets/app-assets/games/pokemon_odyssey/hud/native'
GBA = SourceFileLoader('gba_menu_capture', str(ROOT / 'Scripts/render_gba_menu_capture.py')).load_module()


def layers(name):
    folder = CAPTURES / (name + '-memory') / ('pn-memory-pokemon_odyssey-' + name)
    io = (folder / '0-io.bin').read_bytes()
    vram = (folder / '0-vram.bin').read_bytes()
    palette = (folder / '0-pal.bin').read_bytes()
    oam = (folder / '0-oam.bin').read_bytes()
    backgrounds = [GBA.background(vram, GBA.colors(palette), GBA.word(io, 8 + index * 2),
                                  GBA.word(io, 0x10 + index * 4), GBA.word(io, 0x12 + index * 4))
                   for index in (0, 1)]
    return backgrounds, GBA.objects(vram, oam, GBA.colors(palette, 512))


def blank_slot(source, box, blues):
    slot = source.crop(box).convert('RGBA')
    pixels = slot.load()
    allowed = set(blues)
    width, height = slot.size
    for y in range(3, height - 2):
        for x in range(5, width - 4):
            current = pixels[x, y]
            if current[3] == 0 or current in allowed:
                continue
            nearest = None
            distance = 100000
            for radius in range(1, 19):
                for dx, dy in ((-radius, 0), (radius, 0), (0, -radius), (0, radius)):
                    sx, sy = x + dx, y + dy
                    if 0 <= sx < width and 0 <= sy < height and pixels[sx, sy] in allowed:
                        cost = abs(dx) + abs(dy)
                        if cost < distance:
                            nearest, distance = pixels[sx, sy], cost
                if nearest is not None:
                    break
            if nearest is not None:
                pixels[x, y] = nearest
    for y in range(height - 3, height):
        for x in range(width):
            if pixels[x, y] not in allowed and not (pixels[x, y][1] > 220 and pixels[x, y][0] < 180):
                pixels[x, y] = (0, 0, 0, 0)
    return slot


def main():
    OUTPUT.mkdir(parents=True, exist_ok=True)
    (bag, bag_sprites) = layers('native-bag-confirmed')
    bag[1].save(OUTPUT / 'bag_background.png')
    bag_sprites[1].crop((15, 32, 62, 102)).save(OUTPUT / 'bag_sprite.png')
    bag_sprites[0].crop((70, 65, 79, 79)).save(OUTPUT / 'bag_arrow.png')
    bag_sprites[1].crop((15, 119, 24, 136)).save(OUTPUT / 'icon_medica.png')
    (party, party_sprites) = layers('native-party')
    party[1].save(OUTPUT / 'party_background.png')
    empty_slots = Image.new('RGBA', (240, 160))
    empty_slots.alpha_composite(party[0].crop((8, 36, 119, 129)), (8, 36))
    empty_slots.alpha_composite(party[0].crop((120, 46, 231, 129)), (120, 46))
    empty_slots.save(OUTPUT / 'party_empty_slots.png')
    selected_blues = [(16, 115, 164, 255), (8, 148, 238, 255), (8, 65, 106, 255),
                      (8, 41, 74, 255), (8, 123, 189, 255)]
    idle_blues = [(8, 41, 74, 255), (8, 74, 115, 255), (8, 106, 156, 255),
                  (8, 65, 106, 255)]
    blank_slot(party[0], (8, 0, 119, 35), selected_blues).save(OUTPUT / 'party_slot_selected.png')
    blank_slot(party[0], (120, 10, 231, 45), idle_blues).save(OUTPUT / 'party_slot_idle.png')
    party_sprites[1].crop((27, 3, 43, 22)).save(OUTPUT / 'icon_plusle.png')
    party_sprites[1].crop((135, 14, 151, 33)).save(OUTPUT / 'icon_minun.png')
    action_folder = CAPTURES / 'native-bag-memory/pn-memory-pokemon_odyssey-native-bag'
    action_io = (action_folder / '0-io.bin').read_bytes()
    action_vram = (action_folder / '0-vram.bin').read_bytes()
    action_palette = (action_folder / '0-pal.bin').read_bytes()
    action_layer = GBA.background(action_vram, GBA.colors(action_palette),
                                  GBA.word(action_io, 12), 0, 0)
    frame = action_layer.crop((145, 80, 240, 160))
    frame.paste((255, 255, 255, 255), (5, 7, 90, 76))
    frame.save(OUTPUT / 'party_action_frame.png')
    prompt = action_layer.crop((0, 130, 145, 160))
    prompt.paste((255, 255, 255, 255), (5, 5, 139, 25))
    prompt.save(OUTPUT / 'party_action_prompt.png')
    summary_folder = CAPTURES / 'native-summary-memory/pn-memory-pokemon_odyssey-native-summary'
    summary_io = (summary_folder / '0-io.bin').read_bytes()
    summary_vram = (summary_folder / '0-vram.bin').read_bytes()
    summary_palette = (summary_folder / '0-pal.bin').read_bytes()
    summary = Image.new('RGBA', (240, 160), GBA.colors(summary_palette)[0])
    for index in (3, 1, 2):
        layer = GBA.background(summary_vram, GBA.colors(summary_palette),
                               GBA.word(summary_io, 8 + index * 2),
                               GBA.word(summary_io, 0x10 + index * 4),
                               GBA.word(summary_io, 0x12 + index * 4))
        if index == 1:
            layer.paste((0, 0, 0, 0), (164, 18, 239, 40))
        summary.alpha_composite(layer)
    summary.save(OUTPUT / 'summary_background.png')
    for page in ('stats', 'moves', 'detail'):
        folder = ROOT / 'build' / ('odyssey-' + page + '-memory')
        io = (folder / '0-io.bin').read_bytes()
        vram = (folder / '0-vram.bin').read_bytes()
        palette = GBA.colors((folder / '0-pal.bin').read_bytes())
        background = Image.new('RGBA', (240, 160), palette[0])
        for index in (3, 2, 1):
            if not (GBA.word(io, 0) & (0x100 << index)):
                continue
            layer = GBA.background(vram, palette, GBA.word(io, 8 + index * 2),
                                   GBA.word(io, 0x10 + index * 4), GBA.word(io, 0x12 + index * 4))
            if index == 2:
                layer.paste((0, 0, 0, 0), (162, 17, 239, 40))
            background.alpha_composite(layer)
        background.save(OUTPUT / ('summary_' + page + '_base.png'))
        if page == 'moves':
            sprite = GBA.objects(vram, (folder / '0-oam.bin').read_bytes(),
                                 GBA.colors((folder / '0-pal.bin').read_bytes(), 512))[0]
            sprite.crop((183, 52, 225, 104)).save(OUTPUT / 'summary_plusle.png')
            sprite.crop((160, 45, 171, 56)).save(OUTPUT / 'summary_shiny_star.png')
            sprite.crop((225, 17, 240, 33)).save(OUTPUT / 'summary_ball.png')
    minun_folder = ROOT / 'build/odyssey-minun-memory'
    minun_sprite = GBA.objects((minun_folder / '0-vram.bin').read_bytes(),
                               (minun_folder / '0-oam.bin').read_bytes(),
                               GBA.colors((minun_folder / '0-pal.bin').read_bytes(), 512))[0]
    minun_sprite.crop((183, 52, 225, 104)).save(OUTPUT / 'summary_minun.png')
    rom = (ROOT / 'build/gba-party-comparisons/roms/pokemon_odyssey.gba').read_bytes()
    def text(raw):
        result = []
        for code in raw:
            if code == 255:
                break
            if code == 0:
                result.append(' ')
            elif 0xbb <= code <= 0xd4:
                result.append(chr(code - 0xbb + ord('A')))
            elif 0xd5 <= code <= 0xee:
                result.append(chr(code - 0xd5 + ord('a')))
            elif 0xa1 <= code <= 0xaa:
                result.append(chr(code - 0xa1 + ord('0')))
            elif code == 0xad:
                result.append('.')
            elif code == 0xae:
                result.append('-')
            else:
                return None
        return ''.join(result).strip() or None

    def description(pointer):
        offset = pointer - 0x08000000
        if offset < 0 or offset >= len(rom):
            return ''
        end = rom.find(b'\xff', offset, min(len(rom), offset + 256))
        if end < 0:
            return ''
        result = []
        for code in rom[offset:end]:
            if code == 0xfe:
                result.append('\n')
            elif code == 0:
                result.append(' ')
            elif 0xbb <= code <= 0xd4:
                result.append(chr(code - 0xbb + ord('A')))
            elif 0xd5 <= code <= 0xee:
                result.append(chr(code - 0xd5 + ord('a')))
            elif 0xa1 <= code <= 0xaa:
                result.append(chr(code - 0xa1 + ord('0')))
            elif code in (0xab, 0xac, 0xad, 0xae, 0xb4, 0xf0):
                result.append({0xab: '!', 0xac: '?', 0xad: '.', 0xae: '-', 0xb4: "'", 0xf0: ':'}[code])
            else:
                result.append(' ')
        return ''.join(result).strip()

    moves = {}
    for index in range(1, 600):
        name = text(rom[0x1109b00 + index * 13:0x1109b00 + (index + 1) * 13])
        if name:
            pointer = int.from_bytes(rom[0x129f300 + (index - 1) * 4:0x129f304 + (index - 1) * 4], 'little')
            row = rom[0x1377cc0 + index * 12:0x1377cc0 + (index + 1) * 12]
            moves[str(index)] = {'name': name, 'type': row[2], 'power': row[1],
                                 'accuracy': row[3], 'description': description(pointer)}
    abilities = {}
    for index in range(1, 200):
        name = text(rom[0x10b7e00 + index * 13:0x10b7e00 + (index + 1) * 13])
        if name:
            pointer = int.from_bytes(rom[0x10b8b10 + index * 4:0x10b8b14 + index * 4], 'little')
            abilities[str(index)] = {'name': name, 'description': description(pointer)}
    if moves['84']['name'] != 'Thundershock' or 'electric shock' not in moves['84']['description'] or moves['86']['name'] != 'Thunder Wave' or abilities['57']['name'] != 'Plus' or 'Minus' not in abilities['57']['description']:
        raise ValueError('Odyssey ROM name tables do not match the captured game')
    (OUTPUT / 'moves.json').write_text(json.dumps(moves, ensure_ascii=False), encoding='utf-8')
    (OUTPUT / 'abilities.json').write_text(json.dumps(abilities, ensure_ascii=False), encoding='utf-8')
    for name, start, length in (('font_normal.bin', 0x1ff300, 32768),
                                ('width_normal.bin', 0x207300, 512),
                                ('font_small.bin', 0x1eaf00, 16384),
                                ('width_small.bin', 0x1eef00, 512)):
        (OUTPUT / name).write_bytes(rom[start:start + length])
    clover = ROOT / 'Assets/app-assets/games/pokemon_clover/hud/native'
    for name in ('font_normal.bin', 'width_normal.bin', 'font_small.bin', 'width_small.bin'):
        if (OUTPUT / name).read_bytes() != (clover / name).read_bytes():
            raise ValueError('Odyssey native font differs from the identified cartridge font')
    symbols = json.loads((clover / 'font_map.json').read_text(encoding='utf-8'))
    (OUTPUT / 'font_map.json').write_text(json.dumps(symbols, ensure_ascii=False), encoding='utf-8')


if __name__ == '__main__':
    main()
