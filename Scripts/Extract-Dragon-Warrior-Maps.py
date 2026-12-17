"""Extract original Dragon Warrior I & II USA maps, palettes and character graphics."""
import argparse
import hashlib
import json
from pathlib import Path
from PIL import Image

ROM_SHA256 = "3996cbfb2f133a48f58a0d81420362caceaa3e348704d496ba6cbff0eb47139f"
GAME = "dragon_warrior_i_ii"


def address(bank, pointer):
    if not 0 < bank < 128 or not 0x4000 <= pointer < 0x8000:
        raise ValueError("Invalid cartridge pointer")
    return bank * 0x4000 + pointer - 0x4000


def word(data, at):
    return int.from_bytes(data[at:at + 2], "little")


def graphics(rom, bank, pointer):
    pos = address(bank, pointer)
    size, marker = word(rom, pos), rom[pos + 2]
    pos += 3
    result = bytearray()
    while len(result) < size:
        value = rom[pos]
        pos += 1
        if value != marker:
            result.append(value)
            continue
        low, token = rom[pos:pos + 2]
        pos += 2
        source = low | (token & 240) << 4
        count = (token & 15) + 4
        if count == 19:
            count += rom[pos]
            pos += 1
        if source >= size:
            source -= 4096
        for _ in range(count):
            if len(result) == size:
                break
            if source >= len(result):
                raise ValueError("Invalid graphics back reference")
            result.append(result[source] if source >= 0 else 0)
            source += 1
    return bytes(result)


def local_maps(rom):
    result = []
    for group in range(1, 54):
        at = 0x3a9d + group * 3
        table, bank = word(rom, at), rom[at + 2]
        limit, cursor, variant = 0x8000, table, 0
        while cursor + 3 <= limit:
            at = address(bank, cursor)
            pointer, source_bank = word(rom, at), rom[at + 2]
            if source_bank == bank and pointer >= cursor + 3:
                limit = min(limit, pointer)
            header = rom[address(source_bank, pointer):address(source_bank, pointer) + 11]
            width, height = header[:2]
            if not 0 < width < 16 or not 0 < height < 16:
                raise ValueError("Invalid native map dimensions")
            result.append({"key": f"local-{group:02x}-{variant:02x}", "group": group, "variant": variant,
                           "bank": source_bank, "header": pointer, "width": width * 16, "height": height * 16,
                           "graphicsBank": header[4], "graphicsPointer": word(header, 2),
                           "metatiles": word(header, 5), "attributes": word(header, 7),
                           "palette": word(header, 9), "chunks": pointer + 11})
            cursor += 3
            variant += 1
            if variant > 40:
                raise ValueError("Unbounded map definition table")
        if cursor != limit:
            raise ValueError("Native map table boundary differs")
    if len(result) != 175:
        raise ValueError("Unexpected local map count")
    return result


def colors(raw):
    return [tuple(((word(raw, index) >> shift) & 31) * 8 for shift in (0, 5, 10))
            for index in range(0, len(raw), 2)]


def metatiles(rom, row, decoded):
    bank = row["bank"]
    ids = rom[address(bank, row["metatiles"]):address(bank, row["metatiles"]) + 1024]
    attrs = rom[address(bank, row["attributes"]):address(bank, row["attributes"]) + 1024]
    palette_raw = bytearray(rom[address(bank, row["palette"]):address(bank, row["palette"]) + 64])
    if row.get("worldPatch"):
        palette_raw[24:32] = rom[address(0x4e, 0x66e8):address(0x4e, 0x66e8) + 8]
    palette = colors(palette_raw)
    tiles = []
    dynamic = {}
    for meta in range(256):
        image = Image.new("RGBA", (16, 16))
        unknown = []
        for q in range(4):
            tile, attr = ids[meta * 4 + q], attrs[meta * 4 + q]
            if attr & 8:
                raise ValueError("Unexpected background VRAM bank")
            if tile * 16 + 16 > len(decoded):
                unknown.append({"quadrant": q, "tile": tile, "attributes": attr})
                continue
            pixels = []
            for y in range(8):
                yy = 7 - y if attr & 64 else y
                lo, hi = decoded[tile * 16 + yy * 2:tile * 16 + yy * 2 + 2]
                for x in range(8):
                    xx = x if attr & 32 else 7 - x
                    index = (lo >> xx & 1) | (hi >> xx & 1) << 1
                    pixels.append((*palette[(attr & 7) * 4 + index], 255))
            quad = Image.new("RGBA", (8, 8))
            quad.putdata(pixels)
            image.paste(quad, ((q & 1) * 8, (q >> 1) * 8))
        tiles.append(image)
        if unknown:
            dynamic[str(meta)] = unknown
    return tiles, dynamic


def cells(rom, row):
    width, height, bank = row["width"], row["height"], row["bank"]
    result = bytearray(width * height)
    if row["group"] == 0:
        for y in range(height):
            for x in range(width):
                if row["part"] == 1:
                    source_bank = 0x41
                    pos = (y // 16 * 8 + x // 16) * 256 + y % 16 * 16 + x % 16
                else:
                    source_bank = 0x42 + y // 64
                    pos = ((y % 64) // 16 * 16 + x // 16) * 256 + y % 16 * 16 + x % 16
                result[y * width + x] = rom[source_bank * 0x4000 + pos] if x or y else 7
        return bytes(result)
    table = address(bank, row["chunks"])
    for cy in range(height // 16):
        for cx in range(width // 16):
            ptr = word(rom, table + (cy * (width // 16) + cx) * 2)
            data = rom[address(bank, ptr):address(bank, ptr) + 256]
            for y in range(16):
                start = (cy * 16 + y) * width + cx * 16
                result[start:start + 16] = data[y * 16:y * 16 + 16]
    return bytes(result)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("--stage", type=Path, required=True)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Unsupported cartridge revision")
    stage = args.stage.resolve()
    root = Path(__file__).resolve().parents[1]
    if not stage.is_relative_to((root / "build").resolve()):
        raise ValueError("Extraction staging must be under build")
    for folder in ("maps", "tiles", "sprites"):
        (stage / folder).mkdir(parents=True, exist_ok=True)
    maps = local_maps(rom)
    maps += [
        {"key": "world-1", "name": "Alefgard", "group": 0, "part": 1, "variant": 0, "bank": 0x4e,
         "width": 128, "height": 128, "graphicsBank": 0x4e, "graphicsPointer": 0x4001,
         "metatiles": 0x4ea8, "attributes": 0x5aa8, "palette": 0x66a8},
        {"key": "world-2-0", "name": "World Map", "group": 0, "part": 2, "variant": 0, "bank": 0x4e,
         "width": 256, "height": 256, "graphicsBank": 0x4e, "graphicsPointer": 0x46a3,
         "metatiles": 0x56a8, "attributes": 0x62a8, "palette": 0x66a8},
        {"key": "world-2-1", "name": "World Map", "group": 0, "part": 2, "variant": 1, "bank": 0x4e,
         "width": 256, "height": 256, "graphicsBank": 0x4e, "graphicsPointer": 0x46a3,
         "metatiles": 0x52a8, "attributes": 0x5ea8, "palette": 0x66a8},
    ]
    alternate = dict(maps[-3])
    alternate.update(key="world-1-1", variant=1, worldPatch=True)
    maps.append(alternate)
    decoded = {}
    tile_sheets = {}
    for row in maps:
        source = row["graphicsBank"], row["graphicsPointer"]
        if source not in decoded:
            decoded[source] = graphics(rom, *source)
        raw_graphics = decoded[source]
        if row.get("worldPatch"):
            raw_graphics = bytearray(raw_graphics)
            raw_graphics[0x2a0:0x2c0] = graphics(rom, 0x4e, 0x4e85)
        tiles, dynamic = metatiles(rom, row, raw_graphics)
        sheet = Image.new("RGBA", (256, 256))
        for i, tile in enumerate(tiles):
            sheet.paste(tile, ((i & 15) * 16, (i >> 4) * 16))
        sheet_hash = hashlib.sha256(sheet.tobytes()).hexdigest()[:20]
        sheet_name = "tiles/" + sheet_hash + ".png"
        if sheet_name not in tile_sheets:
            sheet.save(stage / sheet_name)
            tile_sheets[sheet_name] = True
        layout = cells(rom, row)
        image = Image.new("RGBA", (row["width"] * 16, row["height"] * 16))
        missing = []
        for i, tile in enumerate(layout):
            x, y = i % row["width"], i // row["width"]
            image.paste(tiles[tile], (x * 16, y * 16))
            if str(tile) in dynamic:
                for item in dynamic[str(tile)]:
                    missing.append({"x": x, "y": y, **item})
        if row["group"] != 0:
            width, height = row["width"], row["height"]
            edges = {layout[x] for x in range(width)} | {layout[(height - 1) * width + x] for x in range(width)}
            edges |= {layout[y * width] for y in range(height)} | {layout[y * width + width - 1] for y in range(height)}
            void = {tile for tile in edges if len(set(tiles[tile].getdata())) == 1}
            remaining = {i for i, tile in enumerate(layout) if tile not in void}
            regions = []
            while remaining:
                first = min(remaining); remaining.remove(first); queue = [first]; points = []
                while queue:
                    pos = queue.pop(); x, y = pos % width, pos // width; points.append((x, y))
                    for xx, yy in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                        target = yy * width + xx
                        if 0 <= xx < width and 0 <= yy < height and target in remaining:
                            remaining.remove(target); queue.append(target)
                if len(points) >= 4:
                    left, top = min(x for x, y in points), min(y for x, y in points)
                    right, bottom = max(x for x, y in points), max(y for x, y in points)
                    regions.append([left * 16, top * 16, (right - left + 1) * 16, (bottom - top + 1) * 16])
            row["regions"] = regions
        row["image"] = "maps/" + row["key"] + ".png"
        row["tileSheet"] = sheet_name
        row["layout"] = "maps/" + row["key"] + ".bin"
        row["dynamicQuads"] = missing
        image.save(stage / row["image"])
        (stage / row["layout"]).write_bytes(layout)
        print(row["key"], row["width"], row["height"], "dynamic quads", len(missing), flush=True)
    sprite_data = bytearray()
    sprites = []
    for character in range(73):
        ptr = word(rom, 0x81a7 + character * 2)
        palette_ptr = word(rom, 0x853f + character * 2)
        for direction in range(4):
            at = address(2, ptr) + direction * 3
            source, bank = word(rom, at), rom[at + 2]
            at = address(bank, source)
            size = word(rom, at)
            raw = rom[at + 2:at + 2 + size]
            descriptor = rom[address(2, palette_ptr) + direction]
            palette_id, palette_count = descriptor & 31, descriptor >> 5
            at = 0x84fa + palette_id * 3
            pp, pb = word(rom, at), rom[at + 2]
            valid_palette = 0 < pb < 128 and 0x4000 <= pp < 0x8000 and palette_count > 0
            palette = rom[address(pb, pp):address(pb, pp) + palette_count * 8] if valid_palette else b""
            sprites.append({"character": character, "direction": direction, "offset": len(sprite_data),
                            "bytes": size, "normal": size == 128 and valid_palette, "palette": list(palette),
                            "sourceBank": bank, "source": source})
            sprite_data.extend(raw)
    (stage / "sprites/characters.2bpp").write_bytes(sprite_data)
    catalog = {"schema": 1, "game": GAME, "romSha256": ROM_SHA256, "romHeader": list(rom[0x100:0x150]),
               "parts": [{"id": 1, "name": "Dragon Warrior I"}, {"id": 2, "name": "Dragon Warrior II"}],
               "tileSize": 16, "maps": maps, "sprites": sprites}
    menu = stage / "menu"
    menu.mkdir(exist_ok=True)
    for part, original in ((1, "selector-00-none.png"), (2, "dw2-start-00-down.png")):
        Image.open(root / "build/dragon-warrior-i-ii" / original).save(menu / f"select-{part}.png")
    (stage / "maps/catalog.json").write_text(json.dumps(catalog, separators=(",", ":")) + "\n", encoding="utf-8")
    print(f"Extracted {len(maps)} map variants, {len(tile_sheets)} native tile sheets, {len(sprites)} character directions")


if __name__ == "__main__":
    main()
