"""Read BN1 NPC programs and generate sprite replay cases for their reachable states."""
import argparse
import hashlib
import json
import re
import struct
import zlib
from pathlib import Path
from PIL import Image


def u32(data, at):
    return struct.unpack_from('<I', data, at)[0]


def unlz(data, at):
    assert data[at] == 16
    size = u32(data, at) >> 8
    at += 4
    out = bytearray()
    while len(out) < size:
        flags = data[at]
        at += 1
        for bit in range(7, -1, -1):
            if len(out) == size:
                break
            if flags & (1 << bit):
                a, b = data[at:at + 2]
                at += 2
                distance = ((a & 15) << 8) + b + 1
                for _ in range(min((a >> 4) + 3, size - len(out))):
                    out.append(out[-distance])
            else:
                out.append(data[at])
                at += 1
    return bytes(out)


def inventory(rom, reference):
    sources = sorted((reference / 'source/maps').rglob('*.S'))
    roots, lists, uses, pickups, entity_types = set(), set(), {}, [], set()
    for path in sources:
        text = path.read_text(encoding='utf-8')
        roots.update(int(m, 16) for m in re.findall(r'(?m)^(?:global_label )?NPC_(8[0-9A-Fa-f]{6})(?=:|\s*$)', text))
        lists.update(int(m, 16) for m in re.findall(r'(?m)^global_label NPCList_(8[0-9A-Fa-f]{6})\s*$', text))
        for line_no, line in enumerate(text.splitlines(), 1):
            match = re.search(r'a_create_([bgp]md)\s+(.+)', line)
            if match:
                values = [v.strip() for v in match[2].split(',')]
                pickups.append({'file': str(path.relative_to(reference)), 'line': line_no,
                                'kind': match[1], 'position': values[:3], 'flag': values[3]})
            match = re.search(r'\bentity\s+(\w+)\s*,\s*(\w+)', line)
            if match:
                entity_types.add((match[1], match[2]))
    for pointer in lists:
        count = 0
        while u32(rom, pointer - 0x08000000 + count * 4) != 255:
            roots.add(u32(rom, pointer - 0x08000000 + count * 4))
            count += 1
            assert count <= 16, f'NPC list exceeds native slots: {pointer:x}'
    # Branch both ways at every native story/item conditional. No story branch is pruned.
    lengths = {0: 1, 1: 1, 2: 5, 3: 1, 4: 7, 5: 7, 6: 3, 7: 3, 8: 1, 9: 1,
               10: 2, 11: 2, 12: 4, 13: 1, 14: 1, 15: 2, 16: 2, 17: 3, 18: 1,
               19: 1, 20: 7, 21: 4, 22: 2, 23: 2, 24: 2, 25: 1, 26: 1, 27: 1,
               28: 5, 29: 2, 30: 2, 31: 1, 32: 1, 33: 1, 34: 1, 35: 1, 36: 3}
    visited, flags, opcodes = set(), set(), set()
    stack = list(roots)
    while stack:
        pointer = stack.pop()
        if pointer in visited:
            continue
        at = pointer - 0x08000000
        assert 0 <= at < len(rom), f'NPC command outside ROM: {pointer:x}'
        opcode = rom[at]
        assert opcode in lengths, f'Unknown NPC command {opcode:x} at {pointer:x}'
        visited.add(pointer)
        opcodes.add(opcode)
        if opcode in (23, 36):
            sprite = rom[at + 1] if opcode == 23 else struct.unpack_from('<H', rom, at + 1)[0]
            uses.setdefault(sprite, []).append(pointer)
        if opcode in (4, 5, 6, 7):
            flags.add(struct.unpack_from('<H', rom, at + 1)[0])
        if opcode in (0, 1, 3):
            continue
        if opcode == 2:
            stack.append(u32(rom, at + 1))
        elif opcode in (4, 5):
            stack.extend((u32(rom, at + 3), pointer + 7))
        else:
            stack.append(pointer + lengths[opcode])
    return {'source_files': len(sources), 'npc_lists': len(lists), 'npc_programs': len(roots), 'commands': len(visited),
            'conditional_flags': len(flags), 'opcodes': sorted(opcodes), 'npc_sprites': sorted(uses),
            'mystery_data_definitions': pickups, 'map_entity_types': sorted(entity_types),
            'npc_roots': sorted(roots), 'command_addresses': sorted(visited)}


def story_states(rom, roots):
    states = []
    lengths = [1, 1, 5, 1, 7, 7, 3, 3, 1, 1, 2, 2, 4, 1, 1, 2, 2, 3, 1, 1, 7, 4, 2, 2, 2, 1, 1, 1, 5, 2, 2, 1, 1, 1, 1, 1, 3]
    for root in roots:
        # Sprite, animation, palette, native entity flags, shadow flags, exclusions and position.
        initial = (-1, 0, 0, 1, 5, 0, 0, 0, 0)
        stack, seen = [(root, initial)], set()
        while stack:
            pointer, state = stack.pop()
            if (pointer, state) in seen:
                continue
            seen.add((pointer, state))
            at, current = pointer - 0x08000000, list(state)
            op = rom[at]
            if op in (0, 3, 16, 17, 21):
                if op == 3:
                    current[3] = 0
                states.append([root, pointer] + current)
            if op in (0, 3):
                continue
            if op == 2:
                stack.append((u32(rom, at + 1), state))
                continue
            if op in (4, 5):
                stack.extend(((u32(rom, at + 3), state), (pointer + 7, state)))
                continue
            if op in (8, 9):
                current[3] = 3 if op == 8 else 1
            elif op == 15:
                current[2] = rom[at + 1]
            elif op == 20:
                current[6:9] = struct.unpack_from('<hhh', rom, at + 1)
            elif op == 22:
                current[1] = rom[at + 1]
            elif op in (23, 36):
                current[0] = rom[at + 1] if op == 23 else struct.unpack_from('<H', rom, at + 1)[0]
            elif op == 28:
                current[5] = u32(rom, at + 1)
            elif op == 29:
                current[5] |= 0x80000000 >> rom[at + 1]
            elif op == 30:
                current[5] &= ~(0x80000000 >> rom[at + 1])
            elif op == 33:
                current[4] |= 8
            elif op == 34:
                current[4] = (current[4] | 4) & ~8
            elif op == 35:
                current[4] &= ~4
            stack.append((pointer + lengths[op], tuple(current)))
        assert len(seen) < 100000, f'Unbounded NPC program audit: {root:x}'
    return states


def pickup_templates(rom, reference, report):
    flag_text = (reference / 'include/constants/flag.inc').read_text(encoding='utf-8')
    flags = {name: int(value, 0) for name, value in re.findall(r'\.set\s+(\w+),\s+(0x[0-9a-fA-F]+|\d+)', flag_text)}
    used, cases = set(), []
    commands = set(report['command_addresses'])
    lengths = [1, 1, 5, 1, 7, 7, 3, 3, 1, 1, 2, 2, 4, 1, 1, 2, 2, 3, 1, 1, 7, 4, 2, 2, 2, 1, 1, 1, 5, 2, 2, 1, 1, 1, 1, 1, 3]
    for pickup in report['mystery_data_definitions']:
        flag = flags[pickup['flag']] if pickup['flag'] in flags else int(pickup['flag'], 0)
        palette = {'bmd': 0, 'gmd': 1, 'pmd': 2}[pickup['kind']]
        xyz = tuple(int(v) for v in pickup['position'])
        prefix = b'\x04' + struct.pack('<H', flag)
        suffix = b'\x17\xe3\x0f' + bytes([palette]) + b'\x14' + struct.pack('<hhh', *xyz)
        pattern = re.escape(prefix) + b'.{4}' + re.escape(b'\x08\x13\x18') + b'.' + re.escape(suffix)
        candidates = [m.start() for m in re.finditer(pattern, rom, re.DOTALL)
                      if m.start() + 0x08000000 in commands and m.start() not in used]
        assert candidates, f'Pickup definition missing from native ROM: {pickup}'
        start = candidates[0]
        used.add(start)
        destroyed = u32(rom, start + 3) - 0x08000000
        assert rom[destroyed] == 3
        at, shadow = start + 7, 5
        while rom[at] != 16:
            op = rom[at]
            if op == 33:
                shadow |= 8
            elif op == 35:
                shadow &= ~4
            at += lengths[op]
            assert at < destroyed
        conditional = at + 2
        assert rom[conditional] == 5 and struct.unpack_from('<H', rom, conditional + 1)[0] == flag
        loop = u32(rom, conditional + 3) - 0x08000000
        assert (loop == at or (loop == at - 2 and rom[loop:at] == b'\x21\x23')) and conditional + 7 == destroyed
        # The actual native macro skips collected pickups and destroys them immediately after collection.
        cases.append([start + 0x08000000, at + 0x08000000, destroyed + 0x08000000, flag, palette, *xyz, shadow])
    assert len(cases) == 204 and len(used) == 204
    return cases


def archive(rom, sprite):
    pointer = u32(rom, 0x12690 + sprite * 4)
    offset = pointer & 0xffffff
    if pointer & 0x80000000:
        return unlz(rom, offset)[4:]
    # All uncompressed native archives use offsets relative to their header + 4.
    return rom[offset:]


def expected(data, frame, objects, palette, exclude, shadow):
    widths = ((8, 16, 32, 64), (16, 32, 32, 64), (8, 8, 16, 32))
    heights = ((8, 16, 32, 64), (8, 8, 16, 32), (16, 32, 32, 64))
    pieces = []
    for n in range(32):
        obj = data[objects + n * 5:objects + n * 5 + 5]
        if obj[0] == 255:
            break
        if exclude & (0x80000000 >> n) or (n == 0 and shadow == 1):
            continue
        tile, x, y, attr, shape = obj
        assert shape & 3 < 3
        w, h = widths[shape & 3][attr & 3], heights[shape & 3][attr & 3]
        pieces.append((tile, x if x < 128 else x - 256, y if y < 128 else y - 256, w, h, attr))
    if not pieces:
        return None
    left, top = min(p[1] for p in pieces), min(p[2] for p in pieces)
    right, bottom = max(p[1] + p[3] for p in pieces), max(p[2] + p[4] for p in pieces)
    image = Image.new('RGBA', (right - left, bottom - top))
    pixels = image.load()
    tiles, colors = 4 + u32(data, frame), 4 + u32(data, frame + 4)
    for tile, px, py, width, height, attr in pieces:
        for y in range(height):
            sy = height - 1 - y if attr & 128 else y
            for x in range(width):
                sx = width - 1 - x if attr & 64 else x
                value = data[tiles + 4 + (tile + sy // 8 * (width // 8) + sx // 8) * 32 + sy % 8 * 4 + sx % 8 // 2]
                index = (value >> (sx % 2 * 4)) & 15
                if index:
                    color = struct.unpack_from('<H', data, colors + 4 + palette * 32 + index * 2)[0]
                    pixels[px - left + x, py - top + y] = tuple(((color >> shift) & 31) * 255 // 31 for shift in (0, 5, 10)) + (255,)
    return left, top, right, bottom, image


def sprite_cases(rom, ids):
    cases, counts = [], {'archives': len(ids), 'frames': 0, 'subframes': 0, 'blank_cases': 0}
    for sprite in sorted(ids):
        data = archive(rom, sprite)
        frame_count = data[3]
        assert frame_count > 0, f'Empty sprite archive: {sprite}'
        for animation in range(frame_count):
            frame = 4 + u32(data, 4 + animation * 4)
            step = 0
            while True:
                sub_table = 4 + u32(data, frame + 8)
                object_table = 4 + u32(data, frame + 12)
                first_sub = sub_table + u32(data, sub_table)
                sub_count = (first_sub - sub_table) // 4
                palettes = u32(data, 4 + u32(data, frame + 4)) // 32
                assert 0 < sub_count <= 256 and 0 < palettes <= 256, (sprite, animation, sub_count, palettes)
                counts['frames'] += 1
                for sub in range(sub_count):
                    at = sub_table + u32(data, sub_table + sub * 4)
                    mini = 0
                    while True:
                        objects = object_table + u32(data, object_table + data[at] * 4)
                        counts['subframes'] += 1
                        for palette in range(palettes):
                            # Every native frame, mini-animation step and palette; shadow states and four flips.
                            for shadow, exclude in ((9, 0), (1, 0)):
                                original = expected(data, frame, objects, palette, exclude, shadow)
                                for flip in range(4):
                                    row = [sprite, animation, step, sub, mini, palette, shadow, flip, exclude]
                                    if original is None:
                                        cases.append(row + [0, 0, 0, 0, 0])
                                        counts['blank_cases'] += 1
                                        continue
                                    left, top, right, bottom, image = original
                                    if flip & 1:
                                        image = image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
                                        left = -right
                                    if flip & 2:
                                        image = image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
                                        top = -bottom
                                    rgba = image.tobytes()
                                    argb = bytearray(len(rgba))
                                    argb[0::4], argb[1::4], argb[2::4], argb[3::4] = rgba[3::4], rgba[0::4], rgba[1::4], rgba[2::4]
                                    cases.append(row + [left, top, image.width, image.height, zlib.crc32(argb)])
                        if data[at + 2] & 128:
                            break
                        at += 3
                        mini += 1
                        assert mini < 256
                if data[frame + 18] & 128:
                    break
                frame += 20
                step += 1
                assert step < 256
        print(f'Sprite {sprite}: {frame_count} original animations audited', flush=True)
    counts['cases'] = len(cases)
    return cases, counts


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('rom', type=Path)
    parser.add_argument('reference', type=Path)
    parser.add_argument('output', type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    report = inventory(rom, args.reference)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    print(f"Audited {report['npc_programs']} native NPC programs, {report['commands']} commands, "
          f"{len(report['npc_sprites'])} sprite types and {len(report['mystery_data_definitions'])} pickup definitions.")
    print('NPC sprite IDs:', report['npc_sprites'])
    print('Other entity types:', report['map_entity_types'])
    # Include every original map-object table entry and world-effect graphics, not just characters.
    map_objects = {struct.unpack_from('<H', rom, 0x7b5f8 + n * 12)[0] for n in range(79)}
    named_world = {int(v) for v in re.findall(r'\.set SP_Overworld_\w+, (\d+)',
                   (args.reference / 'include/constants/sprite.inc').read_text(encoding='utf-8'))}
    # The world effects also allocate traffic/portal/particle sprites dynamically.
    # Audit their entire shared object range, including entries without descriptive constant names.
    ids = set(report['npc_sprites']) | map_objects | named_world | {13, 18, 138} | set(range(208, 292))
    cases, counts = sprite_cases(rom, ids)
    report['sprite_audit'] = counts
    report['audited_sprite_ids'] = sorted(ids)
    report['rom_sha256'] = hashlib.sha256(rom).hexdigest()
    args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    args.output.with_name('sprite-cases.json').write_text(json.dumps(cases, separators=(',', ':')) + '\n', encoding='utf-8')
    snapshots = story_states(rom, report['npc_roots'])
    cached = {}
    for state in snapshots:
        sprite, animation, palette, flags, shadow, exclude = state[2:8]
        original = None
        if sprite >= 0 and flags & 2:
            key = sprite, animation, palette, exclude, shadow & 12
            if key not in cached:
                data = archive(rom, sprite)
                assert animation < data[3], f'NPC program requests invalid animation: {state}'
                frame = 4 + u32(data, 4 + animation * 4)
                subs, lists = 4 + u32(data, frame + 8), 4 + u32(data, frame + 12)
                at = subs + u32(data, subs)
                objects = lists + u32(data, lists + data[at] * 4)
                # A mini-animation's first entry selects an additional source palette bank.
                bank = data[objects + 4] >> 4
                original = expected(data, frame, objects, palette + bank, exclude, 9 if shadow & 12 else 1)
                cached[key] = (original, bank)
            original, bank = cached[key]
        else:
            bank = 0
        state.append(bank)
        if original is None:
            state.extend([0, 0, 0, 0, 0])
        else:
            left, top, right, bottom, image = original
            rgba = image.tobytes()
            argb = bytearray(len(rgba))
            argb[0::4], argb[1::4], argb[2::4], argb[3::4] = rgba[3::4], rgba[0::4], rgba[1::4], rgba[2::4]
            state.extend([left, top, image.width, image.height, zlib.crc32(argb)])
    report['npc_render_states'] = len(snapshots)
    report['npc_render_states_note'] = 'All reachable visual states at native wait/move/destroy boundaries, branching both ways without story-flag constraints; movement coordinates use authored starting positions.'
    args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    args.output.with_name('story-states.json').write_text(json.dumps(snapshots, separators=(',', ':')) + '\n', encoding='utf-8')
    pickups = pickup_templates(rom, args.reference, report)
    report['verified_native_pickup_templates'] = len(pickups)
    args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    args.output.with_name('pickup-cases.json').write_text(json.dumps(pickups, separators=(',', ':')) + '\n', encoding='utf-8')
    print('Full native sprite audit:', counts)
    print('Native NPC visual/story states:', len(snapshots))
    print('Native pickup creation/collection programs:', len(pickups))


if __name__ == '__main__':
    main()
