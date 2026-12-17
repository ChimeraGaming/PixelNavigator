"""Extract original Unbound 2.1.1.1 menu graphics and text from the supplied ROM.

The optional read-only native captures verify graphics identity and supply only
static tile placement. Party names, statistics, icons and summary values are
never copied into the templates. Native menus remain independent of the game.
"""
import argparse
import hashlib
import json
import struct
from pathlib import Path
from importlib.machinery import SourceFileLoader
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
CHARS = dict(SourceFileLoader('unbound_text', str(ROOT / 'Scripts/Extract-Unbound-Localization.py')).load_module().CHARS)
CHARS.update({0x34: '<LV>', 0x53: '<PK>', 0x54: '<MN>', 0x59: '<NO>', 0x79: '↑', 0x7A: '↓', 0x7B: '←', 0x7C: '→', 0xEF: '▶', 0xFE: '\n'})
for _code in range(0xF7):
    CHARS.setdefault(_code, '<%02X>' % _code)
ROM_MD5 = '9cad8e771940e7f7094d13911552cef0'


def u16(data, offset=0):
    return struct.unpack_from('<H', data, offset)[0]


def u32(data, offset=0):
    return struct.unpack_from('<I', data, offset)[0]


def ptr(rom, offset):
    result = u32(rom, offset) - 0x08000000
    if not 0 <= result < len(rom):
        raise ValueError('Native pointer outside supplied ROM')
    return result


def decompress(data, at, marker=0x10):
    if data[at] != marker:
        raise ValueError('Expected original LZ77 graphics')
    length = int.from_bytes(data[at + 1:at + 4], 'little')
    if not 0 < length <= 0x20000:
        raise ValueError('Unexpected original graphics length')
    output, cursor = bytearray(), at + 4
    while len(output) < length:
        flags = data[cursor]
        cursor += 1
        for bit in range(7, -1, -1):
            if len(output) >= length:
                break
            if flags & (1 << bit):
                first, second = data[cursor:cursor + 2]
                cursor += 2
                count = (first >> 4) + 3
                distance = ((first & 15) << 8 | second) + 1
                if distance > len(output):
                    raise ValueError('Invalid original graphics back-reference')
                for _ in range(min(count, length - len(output))):
                    output.append(output[-distance])
            else:
                output.append(data[cursor])
                cursor += 1
    return bytes(output)


def colors(data, transparent=True):
    return [((v & 31) * 255 // 31, ((v >> 5) & 31) * 255 // 31,
             ((v >> 10) & 31) * 255 // 31, 0 if transparent and i % 16 == 0 else 255)
            for i, v in enumerate(struct.unpack('<' + 'H' * (len(data) // 2), data))]


def pixel(data, tile, x, y):
    return (data[tile * 32 + y * 4 + x // 2] >> ((x & 1) * 4)) & 15


def sprite(data, palette, width, height, offset=0):
    result = Image.new('RGBA', (width, height))
    for y in range(height):
        for x in range(width):
            tile = offset + (y // 8) * (width // 8) + x // 8
            result.putpixel((x, y), palette[pixel(data, tile, x & 7, y & 7)])
    return result


def tiled(data, tilemap, palette, width=240, height=160, stride=32, maximum=None):
    result = Image.new('RGBA', (width, height))
    for y in range(height):
        for x in range(width):
            entry = u16(tilemap, ((y // 8) * stride + x // 8) * 2)
            tile = entry & 1023
            if tile * 32 >= len(data) or maximum is not None and tile >= maximum:
                continue
            px = (x & 7) ^ (7 if entry & 1024 else 0)
            py = (y & 7) ^ (7 if entry & 2048 else 0)
            result.putpixel((x, y), palette[(entry >> 12) * 16 + pixel(data, tile, px, py)])
    return result


def decode(data):
    result = []
    cursor = 0
    while cursor < len(data):
        value = data[cursor]
        cursor += 1
        if value == 0xFF:
            return ''.join(result)
        if value == 0xF8:
            if cursor >= len(data) or data[cursor] > 12:
                raise ValueError('Unsupported original keypad icon')
            result.append('<KEY%d>' % data[cursor])
            cursor += 1
            continue
        if value not in CHARS:
            raise ValueError('Unsupported original text code %02x' % value)
        result.append(CHARS[value])
    raise ValueError('Unterminated original text')


def text(rom, offset, limit=1024):
    return decode(rom[offset:offset + limit])


class Capture:
    def __init__(self, path):
        self.path = path
        self.vram = (path / '0-vram.bin').read_bytes()
        self.palette = (path / '0-pal.bin').read_bytes()
        self.io = (path / '0-io.bin').read_bytes()
        if len(self.vram) != 98304 or len(self.palette) != 1024:
            raise ValueError('Incomplete original native menu capture')

    def map(self, bg):
        control = u16(self.io, 8 + bg * 2)
        base = ((control >> 8) & 31) * 2048
        return self.vram[base:base + 2048]

    def charbase(self, bg):
        return ((u16(self.io, 8 + bg * 2) >> 2) & 3) * 0x4000


def save(result, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    result.save(path)


def extract(rom, output, capture_root):
    digest = hashlib.md5(rom).hexdigest()
    if digest != ROM_MD5 or rom[0xA0:0xAC] != b'POKEMON FIRE':
        raise ValueError('These native layouts require the audited English Unbound 2.1.1.1 ROM')
    output.mkdir(parents=True, exist_ok=True)
    metadata = {'version': '2.1.1.1', 'romMd5': digest, 'width': 240, 'height': 160,
                'characters': {v: k for k, v in CHARS.items()}, 'sources': {}, 'limits': []}

    def original(at, length=None):
        data = decompress(rom, at)
        if length is not None and len(data) != length:
            raise ValueError('Original graphics size changed at %x' % at)
        metadata['sources'][hex(at)] = {'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}
        return data

    def capture(kind):
        path = capture_root / ('native-' + kind) / ('audit-unbound-' + kind)
        settled = capture_root.parent / 'pokemon_unbound' / ('native-' + kind + '-settled-memory') / ('pn-memory-pokemon_unbound-native-' + kind + '-settled')
        if settled.is_dir():
            path = settled
        current = ROOT / 'build/unbound-completion' / ('unbound-' + kind + '-native')
        if current.is_dir():
            path = current
        return Capture(path) if path.is_dir() else None

    # The ROM font maps native raw values 0,1,2,3 to background,
    # foreground, shadow, transparent. Preserve all pixels and native widths.
    for name, glyphs, widths, stride in [('normal', 0x1F3100, 0x1FB100, 64), ('small', 0x1EAF00, 0x1EEF00, 32)]:
        (output / ('font_' + name + '.bin')).write_bytes(rom[glyphs:glyphs + 512 * stride])
        (output / ('width_' + name + '.bin')).write_bytes(rom[widths:widths + 512])
        metadata['sources'][name + 'Font'] = {'glyphOffset': hex(glyphs), 'widthOffset': hex(widths), 'glyphBytes': stride}
    keypad = rom[0x1EA700:0x1EAF00]
    (output / 'keypad_sheet.bin').write_bytes(keypad)
    metadata['keypadIcons'] = [{'tile': u16(rom, 0x1EA6CC + n * 4),
                               'width': rom[0x1EA6CE + n * 4], 'height': rom[0x1EA6CF + n * 4]}
                              for n in range(13)]
    metadata['sources']['keypadIcons'] = {'graphicsOffset': '0x1EA700', 'tableOffset': '0x1EA6CC', 'rowTiles': 16}
    # The nine original native text-window tiles are contiguous ROM graphics.
    # They are shared by the actual game's context menus and message windows.
    frame_tiles = rom[0x470D6C:0x470D6C + 288]
    frame_pal = rom[0x47190C:0x47190C + 32]
    save(sprite(frame_tiles, colors(frame_pal), 24, 24), output / 'window_frame.png')
    save(sprite(rom[0x471A4C:0x471A4C + 288], colors(rom[0x471E4C:0x471E4C + 32]), 24, 24), output / 'plain_frame.png')
    for name, tile in [('held_item', 0), ('held_mail', 1)]:
        save(sprite(rom[0x45A3AC:0x45A3EC], colors(rom[0x45A3EC:0x45A40C]), 8, 8, tile), output / (name + '.png'))
    status_tiles, status_pal = original(0xE82EA0, 1024), original(0xE830A4, 32)
    for n, label in enumerate(['poison', 'paralysis', 'sleep', 'freeze', 'burn', 'pokerus', 'faint']):
        save(sprite(status_tiles, colors(status_pal), 32, 8, n * 4), output / 'status' / (label + '.png'))
    metadata['sources']['heldItem'] = {'offset': '0x45A3AC', 'paletteOffset': '0x45A3EC', 'bytes': 64}
    metadata['sources']['statusIcons'] = {'offset': '0xE82EA0', 'paletteOffset': '0xE830A4', 'count': 7}
    metadata['sources']['windowFrame'] = {'offset': '0x470D6C', 'bytes': 288, 'paletteOffset': '0x47190C'}
    for frame in range(10):
        gfx, pal = ptr(rom, 0x471E8C + frame * 8), ptr(rom, 0x471E90 + frame * 8)
        save(sprite(rom[gfx:gfx + 288], colors(rom[pal:pal + 32]), 24, 24), output / 'frames' / (str(frame) + '.png'))

    bag_tiles = original(0xEF1B68, 1984)
    bag_map = original(0xEF1DF0, 1280)
    bag_pal = original(0xEF1F28, 96)
    bag = capture('bag')
    if bag:
        assert bag.vram[0xC000:0xC7C0] == bag_tiles
        assert bag.vram[0xF000:0xF500] == bag_map
        assert bag.palette[:96] == bag_pal
        metadata['sources']['bagCapture'] = 'ROM tiles, map and palette match captured native data byte for byte'
    save(tiled(bag_tiles, bag_map, colors(bag_pal, False)), output / 'bag_background.png')
    sheet = original(0xEF283C, 8192)
    sheet_pal = original(0xEF2F44, 32)
    if bag:
        assert bag.vram[0x10000:0x12000] == sheet
        assert bag.palette[0x200:0x220] == sheet_pal
    for frame in range(4):
        save(sprite(sheet, colors(sheet_pal), 64, 64, frame * 64), output / ('bag_' + str(frame) + '.png'))
    metadata['bagFrames'] = {'Items': 2, 'Key Items': 3, 'Poké Balls': 1}
    metadata['bagPockets'] = ['Items', 'Key Items', 'Poké Balls']
    if bag:
        metadata['bagTextColors'] = [list(c) for c in colors(bag.palette[480:512])]
        # START Sort is already part of the original background tile sheet.
        arrow = original(0x463328, 256)
        assert bag.vram[0x12400:0x12480] == arrow[:128]
        assert bag.palette[640:672] == rom[0x463308:0x463328]
        save(sprite(arrow, colors(rom[0x463308:0x463328]), 16, 16).transpose(Image.Transpose.FLIP_LEFT_RIGHT), output / 'bag_arrow.png')
        quantity_arrow = sprite(arrow[128:], colors(rom[0x463308:0x463328]), 16, 16)
        save(quantity_arrow, output / 'quantity_up.png')
        save(quantity_arrow.transpose(Image.Transpose.FLIP_TOP_BOTTOM), output / 'quantity_down.png')

    item_base = ptr(rom, 0x1C8)
    item_icons = 0x25A554
    items, unsupported = {}, []
    for identifier in range(1, 729):
        row = item_base + identifier * 44
        if not 0 < u16(rom, row + 14) <= 728:
            continue
        try:
            name_pointer = u32(rom, row) - 0x08000000
            name = text(rom, name_pointer, 64) if 0 <= name_pointer < len(rom) else decode(rom[row:row + 14])
            description = text(rom, ptr(rom, row + 20))
            if not name or name == '????????':
                continue
            data = {'name': name, 'description': description, 'pocket': rom[row + 26],
                    'nativeId': u16(rom, row + 14), 'importance': rom[row + 24],
                    'fieldHandler': hex(u32(rom, row + 28)), 'useType': rom[row + 27], 'tmNumber': rom[row + 25] if rom[row + 26] == 4 else 0}
            graphic = ptr(rom, item_icons + identifier * 8)
            palette = ptr(rom, item_icons + identifier * 8 + 4)
            icon = decompress(rom, graphic)
            # This original palette has a decimal 10 type marker. The native
            # stream length and back-references are otherwise regular LZ77.
            pal = decompress(rom, palette, 0x0A if palette == 0x236990 else 0x10)
            if len(icon) != 288 or len(pal) != 32:
                raise ValueError('Unexpected original item icon dimensions')
            save(sprite(icon, colors(pal), 24, 24), output / 'items' / (str(identifier) + '.png'))
            data.update(iconGraphics=hex(graphic), iconPalette=hex(palette))
            items[str(identifier)] = data
        except (ValueError, IndexError) as problem:
            unsupported.append({'id': identifier, 'reason': str(problem)})
    metadata['items'] = items
    metadata['unsupportedItems'] = unsupported
    tm_moves = [u16(rom, 0x1A42B2A + n * 2) for n in range(128)]
    assert tm_moves[0] == 264 and tm_moves[50] == 395 and tm_moves[127] == 392
    for item in items.values():
        name = item['name']
        if item['tmNumber']:
            item['move'] = tm_moves[item['tmNumber'] - 1]
    metadata['sources']['tmMoves'] = {'table': '0x1A42B2A', 'tmCount': 120, 'hmCount': 8}
    learnsets = ptr(rom, 0x43C68)
    metadata['tmCompatibility'] = {str(n): list(rom[learnsets + n * 16:learnsets + (n + 1) * 16]) for n in range(1, 1046)}
    metadata['sources']['tmCompatibility'] = {'table': hex(learnsets), 'stride': 16, 'nativeRoutine': '0x9F36A0'}
    assert items['86']['name'] == 'Repel'
    assert items['86']['description'] == 'Prevents weak wild Pokémon from\nappearing for 100 steps.'
    if bag:
        repel = decompress(rom, int(items['86']['iconGraphics'], 16))
        assert all(bag.vram[0x12100 + n * 128:0x12100 + n * 128 + 96] == repel[n * 96:n * 96 + 96] for n in range(3))
        assert bag.palette[0x240:0x260] == decompress(rom, int(items['86']['iconPalette'], 16))

    # Per-species icon frames and front/shiny palettes use the native header
    # tables. Names use internal species IDs, matching the game's RAM records.
    front_base, icon_base = ptr(rom, 0x128), ptr(rom, 0x138)
    pal_base, shiny_base = ptr(rom, 0x130), ptr(rom, 0x134)
    icon_indices, icon_pals = ptr(rom, 0x13C), ptr(rom, 0x140)
    tm_capture = capture('tm')
    if tm_capture:
        metadata['tmIconPalette'] = list(tm_capture.palette[608:640])
    species_names, unavailable, frame_counts = {}, [], {}
    for identifier in range(1, 1046):
        try:
            species_names[str(identifier)] = decode(rom[ptr(rom, 0x144) + identifier * 11:ptr(rom, 0x144) + (identifier + 1) * 11])
            graphics = decompress(rom, ptr(rom, front_base + identifier * 8))
            frames = len(graphics) // 2048
            if len(graphics) % 2048 or not 1 <= frames <= 4:
                raise ValueError('Unexpected original front sprite size')
            frame_counts[str(identifier)] = frames
            for sub, table in [('front', pal_base), ('front_shiny', shiny_base)]:
                pal = decompress(rom, ptr(rom, table + identifier * 8))
                if len(pal) != frames * 32:
                    raise ValueError('Unexpected original front palette size')
                for frame in range(frames):
                    image = sprite(graphics[frame * 2048:(frame + 1) * 2048], colors(pal[frame * 32:(frame + 1) * 32]), 64, 64)
                    save(image, output / sub / (str(identifier) + ('' if frame == 0 else '-' + str(frame)) + '.png'))
            icon = ptr(rom, icon_base + identifier * 4)
            index = rom[icon_indices + identifier]
            pal = rom[ptr(rom, icon_pals + index * 8):ptr(rom, icon_pals + index * 8) + 32]
            for frame in range(2):
                save(sprite(rom[icon:icon + 1024], colors(pal), 32, 32, frame * 16), output / 'icons' / (str(identifier) + '-' + str(frame) + '.png'))
                if tm_capture:
                    save(sprite(rom[icon:icon + 1024], colors(tm_capture.palette[608:640]), 32, 32, frame * 16), output / 'tm_icons' / (str(identifier) + '-' + str(frame) + '.png'))
        except (ValueError, IndexError) as problem:
            unavailable.append({'id': identifier, 'reason': str(problem)})
    metadata['speciesNames'] = species_names
    metadata['unsupportedSpecies'] = unavailable
    metadata['frontFrameCounts'] = frame_counts
    national = {str(n): u16(rom, 0x1A41FEA + n * 2) for n in range(1, 1046)}
    assert national['398'] == 374 and national['820'] == 712
    metadata['nationalNumbers'] = national
    metadata['sources']['nationalNumbers'] = {'offset': '0x1A41FEA', 'stride': 2}
    locations = {str(n): text(rom, ptr(rom, 0x3F1CAC + (n - 88) * 4)) for n in range(88, 197)}
    assert locations['133'] == 'Shadow Base'
    metadata['locations'] = locations
    metadata['sources']['locations'] = {'offset': '0x3F1CAC', 'firstId': 88, 'lastId': 196, 'stride': 4}

    ability_base, ability_desc = ptr(rom, 0x1C0), ptr(rom, 0x1C4)
    abilities = {}
    for n in range(1, 293):
        try:
            name = decode(rom[ability_base + n * 17:ability_base + (n + 1) * 17])
            if not name or name == '-':
                continue
            description = text(rom, ptr(rom, ability_desc + n * 4))
            abilities[str(n)] = {'name': name, 'description': description}
        except (ValueError, IndexError):
            continue
    metadata['abilities'] = abilities
    assert abilities['29']['name'] == 'Clear Body'
    assert abilities['29']['description'] == 'Prevents stat reduction.'
    # Native move names and move attributes are independently extracted from
    # the audited ROM. Descriptions are supplied only after table validation.
    moves_base, moves_attr = ptr(rom, 0x148), ptr(rom, 0x1CC)
    moves = {}
    for n in range(1, 826):
        try:
            name = decode(rom[moves_base + n * 13:moves_base + (n + 1) * 13])
            if name and name != '-':
                row = moves_attr + n * 12
                moves[str(n)] = {'name': name, 'power': rom[row + 1], 'type': rom[row + 2],
                                 'accuracy': rom[row + 3], 'pp': rom[row + 4], 'category': rom[row + 10],
                                 'description': text(rom, ptr(rom, 0x99F190 + n * 4))}
        except ValueError:
            continue
    metadata['moves'] = moves
    metadata['sources']['moveDescriptions'] = {'table': '0x99F190', 'indexedBy': 'native move ID'}

    # The live snapshots supply static tile placement only. Every rendered
    # pixel comes from the original, verified ROM tile sheet. Any dynamic
    # character tile is removed before a template is written.
    party = capture('party')
    if party:
        party_tiles = original(0x8001D0, 2560)
        native_party_pal = original(0x800470, 512)
        native_party_colors = colors(native_party_pal)
        assert party.vram[:2528] == party_tiles[:2528]
        background = original(0x8008E0, 2048)
        assert party.map(1) == background
        pal = colors(party.palette[:512])
        save(tiled(party_tiles, background, pal), output / 'party_background.png')
        pane = rom[0x45A180:0x45A180 + 70]
        if list(pane[:14]) != [24, 25, 25, 25, 25, 48, 30, 30, 30, 30, 30, 30, 56, 26]:
            raise ValueError('Original Party pane layout changed')
        for filename, bank in [('party_selected.png', 3), ('party_unselected.png', 4)]:
            tilemap = struct.pack('<70H', *[n | (bank << 12) for n in pane])
            save(tiled(party_tiles, tilemap, pal, 112, 40, 14), output / filename)
        metadata['sources']['partyPane'] = {'offset': '0x45A180', 'bytes': 70, 'widthTiles': 14, 'heightTiles': 5}
        empty = rom[0x45A210:0x45A210 + 70]
        assert list(empty[:14]) == [13] + [14] * 12 + [15]
        tilemap = struct.pack('<70H', *[n | (4 << 12) for n in empty])
        save(tiled(party_tiles, tilemap, pal, 112, 40, 14), output / 'party_empty.png')
        metadata['sources']['partyEmptyPane'] = {'offset': '0x45A210', 'bytes': 70, 'widthTiles': 14, 'heightTiles': 5}
        metadata['partyPalette'] = [list(c) for c in pal]
        metadata['healthColors'] = [[list(native_party_colors[bank * 16 + n]) for n in (9, 10)] for bank in (3, 4, 5)]
        metadata['genderColors'] = [[list(native_party_colors[bank * 16 + n]) for n in (11, 12)] for bank in (3, 4)]
        metadata['partyStaticMap'] = list(struct.unpack('<1024H', party.map(0)))
        # Native Poké Ball selection sprites, verified in the ROM sheet.
        ball = original(0xE82BE8, 1024)
        assert party.vram[0x10040:0x10440] == ball
        for frame in range(2):
            save(sprite(ball, colors(party.palette[544:576]), 32, 32, frame * 16), output / ('party_ball_' + str(frame) + '.png'))
        for bank in range(16):
            metadata['sources']['partyPalette' + str(bank)] = {'captureSha256': hashlib.sha256(party.palette[bank * 32:bank * 32 + 32]).hexdigest()}
        metadata['partyReady'] = True
    else:
        metadata['limits'].append('Original Party static placement still needs a complete native capture')

    summary_tiles = original(0xE9A460, 16384)
    summary = capture('summary')
    if summary:
        pal = colors(summary.palette[:512])
        metadata['summaryTextColors'] = [[list(pal[bank * 16 + n]) for n in indices]
                                          for bank, indices in [(0, (1, 7)), (3, (1, 2)),
                                                                (6, (14, 10)), (6, (7, 10)), (6, (1, 10))]]
        type_palette = rom[0xB21264:0xB21264 + 32]
        assert summary.palette[192:224] == type_palette
        type_sheet = sprite(rom[0xB1EF64:0xB1EF64 + 6144], colors(type_palette), 128, 96)
        positions = [(64, 8), (96, 40), (64, 40), (64, 56), (0, 32), (96, 24),
                     (32, 48), (0, 48), (0, 64), (96, 72), (96, 8), (0, 16),
                     (32, 16), (64, 24), (96, 56), (32, 32), (64, 72), (32, 64)]
        for identifier, (x, y) in enumerate(positions):
            save(type_sheet.crop((x, y, x + 32, y + 12)), output / 'types' / (str(identifier) + '.png'))
        badge_table = ptr(rom, 0x107DAC)
        badge_width, badge_height, badge_tile = struct.unpack_from('<BBH', rom, badge_table + 24 * 4)
        badge_offset = 0xB1EE64 + badge_tile * 32
        save(sprite(rom[badge_offset:badge_offset + 1024], colors(type_palette), 128, 16).crop((0, 0, badge_width, badge_height)), output / 'types' / '23.png')
        metadata['sources']['fairyTypeBadge'] = {'table': hex(badge_table), 'index': 24, 'offset': hex(badge_offset), 'gameType': 23}
        metadata['sources']['typeBadges'] = {'offset': '0xB1EF64', 'paletteOffset': '0xB21264', 'width': 128, 'positions': positions}
        heart = original(0xAC9620, 160)
        heart_pal = rom[0xAC9664:0xAC9664 + 32]
        assert summary.vram[0x130E0:0x13180] == heart
        assert summary.palette[832:864] == heart_pal
        for frame in range(5):
            save(sprite(heart, colors(heart_pal), 8, 8, frame), output / 'friendship' / (str(frame) + '.png'))
        metadata['sources']['friendship'] = {'graphicsOffset': '0xAC9620', 'paletteOffset': '0xAC9664',
                                            'selectionRoutine': '0x9DA74C', 'minimum': 80,
                                            'ranges': [[80, 129, 4], [130, 179, 3], [180, 219, 2], [220, 254, 1], [255, 255, 0]]}
        for identifier in range(28):
            gfx = original(ptr(rom, 0xA6EEE0 + identifier * 8), 384)
            ball_pal = original(ptr(rom, 0xA6EE00 + identifier * 8), 32)
            for frame in range(3):
                save(sprite(gfx, colors(ball_pal), 16, 16, frame * 4), output / 'balls' / ('%d-%d.png' % (identifier, frame)))
            if identifier == 3:
                assert summary.vram[0x12F60:0x130E0] == gfx
                assert summary.palette[800:832] == ball_pal
        metadata['sources']['balls'] = {'graphicsTable': '0xA6EEE0', 'paletteTable': '0xA6EE00', 'count': 28,
                                       'ballFieldRoutine': '0x9C3B08', 'logicalGrowthOffset': 10}
        metadata['limits'].append('Dynamic front-form selection is still being verified')
    stats = capture('stats')
    if stats:
        hp_tiles, exp_tiles = original(0xE9B4B8, 384), original(0xE9B3F0, 384)
        assert stats.vram[0x12C60:0x12DE0] == hp_tiles
        assert stats.vram[0x12DE0:0x12F60] == exp_tiles
        exp_pal = rom[0xE9B578:0xE9B578 + 32]
        assert stats.palette[768:800] == exp_pal
        for state, at in enumerate((0x463A8C, 0x463AAC, 0x463ACC)):
            hp_pal = rom[at:at + 32]
            if state == 1:
                assert stats.palette[704:736] == hp_pal
            for tile in range(12):
                save(sprite(hp_tiles, colors(hp_pal), 8, 8, tile), output / 'summary_hp' / ('%d-%d.png' % (state, tile)))
        for tile in range(12):
            save(sprite(exp_tiles, colors(exp_pal), 8, 8, tile), output / 'summary_exp' / (str(tile) + '.png'))
        metadata['sources']['summaryBars'] = {'hpRoutine': '0x13A620', 'hpPartialRoutine': '0x13A76E',
                                             'expRoutine': '0x13A994', 'expPartialRoutine': '0x13AA86',
                                             'fullTilePixels': 8, 'hpSegments': 6, 'hpPartialScale': 6,
                                             'expSegments': 8, 'expPartialScale': 8, 'fractionScale': 4,
                                             'fullTileComparison': 'strictly greater than step'}
    for kind, label in [('summary', 'info'), ('stats', 'skills'), ('moves', 'moves'), ('move-detail', 'detail')]:
        state = capture(kind)
        if not state:
            metadata['limits'].append('Original summary ' + label + ' page has not been captured')
            continue
        assert state.vram[0x8000:0xC000] == summary_tiles
        pal = colors(state.palette[:512])
        image = Image.new('RGBA', (240, 160), pal[0][:3] + (255,))
        for bg in (3, 1, 2):
            # Info labels belong to BG2. Skills does not show that layer.
            if label == 'skills' and bg == 2 or label == 'moves' and bg == 1:
                continue
            image.alpha_composite(tiled(summary_tiles, state.map(bg), pal, maximum=512))
        save(image, output / ('summary_' + label + '.png'))
        metadata['summary' + label.title() + 'Ready'] = True
        metadata['summaryPalette'] = [list(c) for c in pal]
    for side, at in [('left', 0xE9B188), ('right', 0x463800)]:
        gfx = original(at, 2048)
        for frame in range(2):
            save(sprite(gfx[frame * 1024:(frame + 1) * 1024], colors(rom[0x463720:0x463740]), 64, 32), output / ('move_cursor_' + side + '_' + str(frame) + '.png'))
    for category in range(3):
        save(sprite(rom[0xAC9B20 + category * 192:0xAC9B20 + (category + 1) * 192], colors(rom[0xB21264:0xB21284]), 24, 16), output / ('category_' + str(category) + '.png'))
    for kind, tile_at, map_at, pal_at, pal_size in [('berry', 0xEF1868, 0xEF1A28, 0xEF1B30, 96), ('tm', 0xEF3234, 0xEF342C, 0xEF354C, 128)]:
        gfx, tilemap, pal = original(tile_at), original(map_at, 1280), original(pal_at, pal_size)
        state = capture(kind)
        if state:
            base, bg = (0xC000, 1) if kind == 'berry' else (0, 2)
            assert state.vram[base:base + len(gfx)] == gfx
            assert state.map(bg)[:1280] == tilemap
            assert state.palette[:pal_size] == pal
        save(tiled(gfx, tilemap, colors(pal, False), maximum=len(gfx) // 32), output / (kind + '_background.png'))
        metadata[kind + 'Ready'] = state is not None
    pouch, pouch_pal = original(0xEF2400, 2048), original(0xEF2814, 32)
    save(sprite(pouch, colors(pouch_pal), 64, 64), output / 'berry_pouch.png')
    (output / 'native.json').write_text(json.dumps(metadata, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    print('Extracted original Unbound menus: %d item records, %d species, %d unavailable items, %d unavailable species.' %
          (len(items), len(species_names), len(unsupported), len(unavailable)))
    for value in metadata['limits']:
        print('Pending: ' + value)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('rom', type=Path)
    parser.add_argument('--output', type=Path, default=ROOT / 'Assets/app-assets/games/pokemon_unbound/hud/native')
    parser.add_argument('--captures', type=Path, default=ROOT / 'build/live-audit-20261006/unbound')
    args = parser.parse_args()
    extract(args.rom.read_bytes(), args.output, args.captures)
