"""Extract Crystal Awakening 1.2.8 maps from the user's ROM, without modifying it."""
import argparse
import hashlib
import json
import re
import struct
from pathlib import Path
from PIL import Image


def pointer(bank, address):
    if not 0x4000 <= address < 0x8000:
        raise ValueError(f"Invalid banked pointer {bank:02x}:{address:04x}")
    return bank * 0x4000 + address - 0x4000


def decompress(rom, position):
    output = bytearray()
    while True:
        control = rom[position]
        position += 1
        if control == 255:
            return bytes(output)
        command, count = control >> 5, (control & 31) + 1
        if command == 7:
            command = (control >> 2) & 7
            count = ((control & 3) << 8 | rom[position]) + 1
            position += 1
        if command == 0:
            output.extend(rom[position:position + count])
            position += count
        elif command == 1:
            output.extend([rom[position]] * count)
            position += 1
        elif command == 2:
            a, b = rom[position:position + 2]
            position += 2
            output.extend(a if i % 2 == 0 else b for i in range(count))
        elif command == 3:
            output.extend(bytes(count))
        elif command in (4, 5, 6):
            address = rom[position]
            position += 1
            if address & 128:
                address = len(output) - (address & 127) - 1
            else:
                address = address << 8 | rom[position]
                position += 1
            for i in range(count):
                value = output[address - i if command == 6 else address + i]
                if command == 5:
                    value = int(f"{value:08b}"[::-1], 2)
                output.append(value)
        else:
            raise ValueError("Invalid LZ command")
        if len(output) > 32768:
            raise ValueError("Invalid LZ size")


def palettes(path):
    result = []
    for line in path.read_text().splitlines():
        if "RGB" not in line:
            continue
        numbers = [int(n) for n in re.findall(r"\d+", line.split("RGB", 1)[1].split(";", 1)[0])]
        result.extend(tuple(channel * 255 // 31 for channel in numbers[i:i+3]) for i in range(0, len(numbers), 3))
    return result


def events(rom, bank, address):
    at = pointer(bank, address) + 2
    count = rom[at]
    at += 1
    warps = []
    for _ in range(count):
        y, x, destination, group, number = rom[at:at+5]
        warps.append({"x": x, "y": y, "group": group, "number": number, "warp": destination})
        at += 5
    count = rom[at]
    at += 1 + count * 8
    count = rom[at]
    at += 1
    items = []
    for _ in range(count):
        y, x, kind, script = struct.unpack_from("<BBBH", rom, at)
        if kind == 7:
            flag, item = struct.unpack_from("<HB", rom, pointer(bank, script))
            items.append({"x": x, "y": y, "flag": flag, "item": item, "hidden": True})
        at += 5
    count = rom[at]
    at += 1
    objects = []
    for index in range(count):
        sprite, y, x, movement, radius, hour, time, color, sight, script, flag = struct.unpack_from("<9BHH", rom, at)
        objects.append({"index": index+1, "sprite": sprite, "x": x-4, "y": y-4,
                        "movement": movement, "palette": color >> 4, "hour": hour, "time": time, "flag": flag})
        if color & 15 == 1:
            item, quantity = rom[pointer(bank, script):pointer(bank, script)+2]
            items.append({"x": x-4, "y": y-4, "flag": flag, "item": item, "quantity": quantity, "hidden": False})
        at += 13
    return warps, items, objects


def map_connections(source):
    """Read the cartridge's authored outdoor joins and their block offsets."""
    ids = {}
    group = number = 0
    for line in (source / "constants/map_constants.asm").read_text().splitlines():
        if re.match(r"\s*newgroup\s+\w+", line):
            group += 1
            number = 0
        entry = re.match(r"\s*map_const\s+(\w+),", line)
        if entry:
            number += 1
            ids[entry[1]] = f"{group}:{number}"
    result = {}
    current = None
    for line in (source / "data/maps/attributes.asm").read_text().splitlines():
        header = re.match(r"\s*map_attributes\s+\w+,\s*(\w+),", line)
        if header:
            current = ids[header[1]]
            continue
        edge = re.match(r"\s*connection\s+(north|south|west|east),\s*\w+,\s*(\w+),\s*(-?\d+)\s*(?:;.*)?$", line)
        if edge and current:
            result.setdefault(current, []).append({"direction": edge[1], "target": ids[edge[2]], "offset": int(edge[3])})
    return result


def extract_sprites(rom, source, output):
    definitions = (source / "gfx/sprites.asm").read_text()
    files = dict(re.findall(r'(\w+)::\s*INCBIN "([^\"]+\.2bpp)"', definitions))
    entries = re.findall(r'^\s*overworld_sprite (\w+), (\d+), (\w+), PAL_OW_(\w+)',
                         (source / "data/sprites/sprites.asm").read_text(), re.M)
    palette_ids = {name: n for n, name in enumerate("RED BLUE GREEN BROWN PINK SILVER TREE ROCK".split())}
    colors = palettes(source / "gfx/overworld/npc_sprites.pal")
    (output / "overworld").mkdir(exist_ok=True)
    metadata = {}
    sprite_table = None
    for sprite, (label, count, kind, color) in enumerate(entries, 1):
        path = source / files[label].replace(".2bpp", ".png")
        original = Image.open(path).convert("L")
        raw = bytearray()
        for ty in range(original.height // 8):
            for tx in range(original.width // 8):
                for y in range(8):
                    values = [3 - original.getpixel((tx*8+x, ty*8+y)) // 85 for x in range(8)]
                    raw.extend((sum((v & 1) << (7-x) for x, v in enumerate(values)),
                                sum((v >> 1) << (7-x) for x, v in enumerate(values))))
        if sprite == 1:
            location = rom.find(raw)
            if location < 0:
                raise ValueError("Player sprite does not match the ROM")
            signature = struct.pack("<HBB", 0x4000 + location % 0x4000, int(count) * 16, location // 0x4000)
            candidates = [m.start() for m in re.finditer(re.escape(signature), rom)
                          if rom[m.start()+4:m.start()+6] == bytes((1, 0))]
            if len(candidates) != 1:
                raise ValueError("Cannot identify the original sprite table")
            sprite_table = candidates[0]
        gfxptr, size, gfxbank, sprite_type, sprite_palette = struct.unpack_from("<H4B", rom, sprite_table + (sprite-1)*6)
        length = size * (2 if sprite_type == 1 else 1)
        raw = rom[pointer(gfxbank, gfxptr):pointer(gfxbank, gfxptr) + length]
        if size not in (64, 128, 192) or sprite_palette > 7 or sprite_type not in (1, 2, 3):
            raise ValueError(f"Invalid native sprite {sprite}: {size}, {sprite_type}, {sprite_palette}")
        (output / f"overworld/{sprite}.2bpp").write_bytes(raw)
        metadata[str(sprite)] = {"palette": sprite_palette, "frames": len(raw) // 64, "type": sprite_type}
    (output / "overworld/sprites.json").write_text(json.dumps(metadata, separators=(",", ":")))
    (output / "overworld/palettes.json").write_text(json.dumps(colors))


def event_flags_address(source):
    constants = {"NUM_JOHTO_BADGES": 8, "NUM_KANTO_BADGES": 8, "NUM_TMS": 50, "NUM_HMS": 7,
                 "MAX_ITEMS": 20, "MAX_KEY_ITEMS": 25, "MAX_BALLS": 12, "MAX_PC_ITEMS": 50, "NUM_NPC_TRADES": 7}
    segment = (source / "wram.asm").read_text().split("wJohtoBadges::", 1)[1].split("wEventFlags::", 1)[0]
    address = 0xd857
    for line in segment.splitlines():
        match = re.search(r"\b(flag_array|ds|db|dw)\b(.*)", line.split(";", 1)[0])
        if match:
            command, expression = match.groups()
            size = eval(expression.strip(), {"__builtins__": {}}, constants) if expression.strip() else (2 if command == "dw" else 1)
            address += (size + 7) // 8 if command == "flag_array" else size
    return address


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("reference", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    rom, source, output = args.rom.read_bytes(), args.reference, args.output
    if len(rom) != 0x200000:
        raise ValueError("Expected the 2 MiB Awakening 1.2.8 ROM")
    definitions = (source / "data/maps/maps.asm").read_text()
    groups = [re.findall(r"^\s*map (\w+),", m.group(1), re.M)
              for m in re.finditer(r"^MapGroup_\w+:\s*(.*?)(?=^MapGroup_|\Z)", definitions, re.S | re.M)]
    table, tilesets = 0x94000, 0x4d37b
    group_pointers = struct.unpack_from("<26H", rom, table)
    expected = table + 52
    for names, address in zip(groups, group_pointers):
        if pointer(0x25, address) != expected:
            raise ValueError("Map group table does not match Awakening source")
        expected += len(names) * 9
    tile_names = re.findall(r"^\s*tileset Tileset(\w+)", (source / "data/tilesets.asm").read_text(), re.M)
    house = palettes(source / "gfx/tilesets/house.pal")
    base_palettes = palettes(source / "gfx/tilesets/bg_tiles.pal")
    special_palettes = {5: house, 6: house, 7: house, 20: house,
                        29: palettes(source / "gfx/tilesets/ice_path.pal"),
                        27: palettes(source / "gfx/tilesets/radio_tower.pal"),
                        13: palettes(source / "gfx/tilesets/mansion.pal"),
                        26: palettes(source / "gfx/tilesets/ruins_of_alph.pal"),
                        21: palettes(source / "gfx/tilesets/ruins_of_alph.pal"),
                        15: palettes(source / "gfx/tilesets/elite_four_room.pal")}
    output.mkdir(parents=True, exist_ok=True)
    (output / "maps").mkdir(exist_ok=True)
    (output / "tilesets").mkdir(exist_ok=True)
    decoded = {}
    gfx_definitions = (source / "gfx/tilesets.asm").read_text()
    for tile_id in sorted({rom[pointer(0x25, address) + n * 9 + 1]
                           for names, address in zip(groups, group_pointers) for n in range(len(names))}):
        at = tilesets + tile_id * 15
        bank, gfxptr, metabank, metaptr, collbank, collptr, animptr, unused, palptr = struct.unpack_from("<BHBHBHHHH", rom, at)
        gfx = decompress(rom, pointer(bank, gfxptr))
        meta_file = re.search(r"Tileset" + tile_names[tile_id] + r'Meta::\s*(?:Tileset\w+Meta::\s*)*INCBIN "([^"]+)"', gfx_definitions)
        if meta_file is None:
            raise ValueError(f"No source metatiles for {tile_id}")
        source_meta = (source / meta_file.group(1)).read_bytes()
        meta = rom[pointer(metabank, metaptr):pointer(metabank, metaptr) + len(source_meta)]
        if meta != source_meta:
            raise ValueError(f"ROM metatiles differ from source for {tile_id}")
        palmap = rom[pointer(0x13, palptr):pointer(0x13, palptr) + 128]
        if not 16 <= len(gfx) <= 4096 or len(gfx) % 16 or len(meta) % 16 or not 16 <= len(meta) <= 4096:
            raise ValueError(f"Invalid tileset {tile_id}: gfx={len(gfx)}, meta={len(meta)}")
        gfx = gfx.ljust(4096, b"\0")
        decoded[tile_id] = gfx, meta, palmap
        (output / f"tilesets/{tile_id}.gfx").write_bytes(gfx)
        (output / f"tilesets/{tile_id}.meta").write_bytes(meta)
        (output / f"tilesets/{tile_id}.palmap").write_bytes(palmap)
        (output / f"tilesets/{tile_id}.collision").write_bytes(rom[pointer(collbank, collptr):pointer(collbank, collptr)+len(meta)//4])
    maps = {}
    connections = map_connections(source)
    block_cache = {}
    for group, (names, address) in enumerate(zip(groups, group_pointers), 1):
        for number, name in enumerate(names, 1):
            header = pointer(0x25, address) + (number - 1) * 9
            bank, tileset, environment, attribute = struct.unpack_from("<BBBH", rom, header)
            attr = pointer(bank, attribute)
            border, height, width, blockbank, blockptr, scriptbank, scriptptr, eventptr, connections = struct.unpack_from("<BBBBHBHHB", rom, attr)
            if not 0 < width <= 128 or not 0 < height <= 128 or width * height > 8192:
                raise ValueError(f"Invalid map dimensions for {name}")
            blocks = rom[pointer(blockbank, blockptr):pointer(blockbank, blockptr) + width * height]
            gfx, meta, palmap = decoded[tileset]
            indexes = [8, 9, 10, 40, 12, 13, 14, 15] if environment in (1, 2) else [32, 33, 34, 35, 36, 37, 38, 7] if environment in (3, 6) else list(range(8, 16))
            colors = special_palettes.get(tileset, [c for index in indexes for c in base_palettes[index*4:index*4+4]])
            image = Image.new("RGB", (width * 32, height * 32))
            for by in range(height):
                for bx in range(width):
                    block = blocks[by * width + bx]
                    if block * 16 + 16 > len(meta):
                        raise ValueError(f"Missing block {block} for {name}")
                    cache_key = (tileset, environment, block)
                    if cache_key not in block_cache:
                        art = Image.new("RGB", (32, 32))
                        pixels = art.load()
                        for ty in range(4):
                            for tx in range(4):
                                tile = meta[block * 16 + ty * 4 + tx]
                                palette = (palmap[tile // 2] >> (4 if tile & 1 else 0)) & 15
                                # The engine clears the tile's high bit after looking up its palette.
                                gfx_index = (tile & 127) + (128 if palette & 8 else 0)
                                for y in range(8):
                                    low, high = gfx[gfx_index * 16 + y * 2:gfx_index * 16 + y * 2 + 2]
                                    for x in range(8):
                                        value = ((low >> (7 - x)) & 1) | (((high >> (7 - x)) & 1) << 1)
                                        pixels[tx * 8 + x, ty * 8 + y] = colors[(palette & 7) * 4 + value]
                        block_cache[cache_key] = art
                    image.paste(block_cache[cache_key], (bx*32, by*32))
            image.save(output / f"maps/map_{group}_{number}.png")
            warps, items, objects = events(rom, scriptbank, eventptr)
            maps[f"{group}:{number}"] = {"name": re.sub(r"(?<=[a-z])(?=[A-Z])", " ", name), "width": width,
                                      "height": height, "tileset": tileset, "environment": environment, "fishGroup": rom[header+8],
                                      "blocks": list(blocks), "eventBank": scriptbank, "eventPointer": eventptr,
                                      "attributeBank": bank, "attributePointer": attribute,
                                      "palettes": colors, "warps": warps, "connections": connections.get(f"{group}:{number}", []), "items": items, "objects": objects}
    extract_sprites(rom, source, output)
    (output / "maps/runtime.json").write_text(json.dumps({"schema": 2, "eventFlags": event_flags_address(source),
        "romSha256": hashlib.sha256(rom).hexdigest(), "paletteBank": 19, "objectStructs": 54486,
        "mapObjects": 55036, "mapBlocks": 51200, "enemyMon": 53766}))
    (output / "maps/map_names.json").write_text(json.dumps({key: value["name"] for key, value in maps.items()}, indent=2))
    (output / "maps/maps.json").write_text(json.dumps(maps, separators=(",", ":")))
    (output / "maps/header.bin").write_bytes(rom[0x100:0x150])
    names = re.findall(r'^\s*li "([^\"]+)"', (source / "data/items/names.asm").read_text(), re.M)
    (output / "maps/items.json").write_text(json.dumps({str(i): name.replace("#", "POKE").title() for i, name in enumerate(names, 1)}))
    print(f"Extracted {len(maps)} maps and {len(decoded)} tilesets from ROM SHA256 {hashlib.sha256(rom).hexdigest()}")


if __name__ == "__main__":
    main()
