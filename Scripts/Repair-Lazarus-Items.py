"""Repair Lazarus map pickup and hidden item names from the verified v2 ROM."""

import hashlib
import json
import struct
from importlib.machinery import SourceFileLoader
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_lazarus.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_lazarus/v2/pokemon_lazarus_maps_v2.zip"
ROM_MD5 = "65581ef54ca858242db11429f469295f"
MAP_GROUPS = 0xFAF098
ITEM_TABLE = 0x868548
ITEM_STRIDE = 80
ITEM_BALL_SCRIPT = 0x08348580


def word(rom, address):
    return struct.unpack_from("<I", rom, address)[0]


def pointer(rom, address):
    result = word(rom, address) - 0x08000000
    if not 0 <= result < len(rom):
        raise ValueError(f"Invalid Lazarus pointer at {address:X}")
    return result


def item_name(rom, identifier, chars):
    if not 0 < identifier < 900:
        return ""
    start = ITEM_TABLE + identifier * ITEM_STRIDE + 20
    end = rom.find(b"\xff", start, start + 32)
    if end < 0 or end == start:
        return ""
    encoded = rom[start:end]
    if any(value not in chars for value in encoded):
        return ""
    return " ".join("".join(chars[value] for value in encoded).split())


def objects(rom, group, number):
    header = pointer(rom, pointer(rom, MAP_GROUPS + group * 4) + number * 4)
    events = pointer(rom, header + 4)
    if rom[events] == 0:
        return {}
    base = pointer(rom, events + 4)
    records = {}
    for index in range(rom[events]):
        at = base + index * 24
        x, y = struct.unpack_from("<hh", rom, at + 4)
        flag = struct.unpack_from("<H", rom, at + 20)[0]
        identifier = struct.unpack_from("<H", rom, at + 14)[0]
        records[(x, y, flag)] = (identifier, word(rom, at + 16))
    return records


def main():
    rom = ROM.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("Unsupported Lazarus ROM")
    if pointer(rom, 0x1C8) != ITEM_TABLE:
        raise ValueError("Lazarus item table moved")
    chars = SourceFileLoader(
        "lazarus_item_text", str(ROOT / "Scripts/Extract-Unbound-Localization.py")
    ).load_module().CHARS
    with ZipFile(PACKAGE) as archive:
        items = json.loads(archive.read("battle_dex/map_items.json"))
        repaired_pickups = repaired_hidden = 0
        for key, entries in items.items():
            group, number = map(int, key.split(":"))
            templates = objects(rom, group, number)
            for item in entries:
                if item["kind"] == "pickup":
                    template = templates.get((item["x"], item["y"], item["flag"]))
                    if template is None:
                        raise ValueError(f"Missing pickup template at {key}: {item}")
                    identifier, script = template
                    if script == ITEM_BALL_SCRIPT and identifier > 0:
                        name = item_name(rom, identifier, chars)
                        if not name:
                            raise ValueError(f"Unknown pickup item {identifier} at {key}")
                        item["itemId"] = identifier
                        item["name"] = name
                        repaired_pickups += 1
                    elif identifier > 0:
                        name = item_name(rom, identifier, chars)
                        if name:
                            item["itemId"] = identifier
                            item["name"] = name
                            repaired_pickups += 1
                    else:
                        item["itemId"] = 0
                        item["name"] = ""
                elif item["kind"] == "hidden":
                    name = item_name(rom, item["itemId"], chars)
                    if not name:
                        raise ValueError(f"Unknown hidden item {item['itemId']} at {key}")
                    item["name"] = name
                    repaired_hidden += 1
        if items["0:57"][0]["name"] != "King's Rock":
            raise ValueError("Shown Lazarus pickup did not resolve to King's Rock")
        data = json.dumps(items, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
        replacement = PACKAGE.with_suffix(".zip.tmp")
        with ZipFile(replacement, "w", ZIP_DEFLATED, compresslevel=6) as output:
            for info in archive.infolist():
                output.writestr(info, data if info.filename == "battle_dex/map_items.json" else archive.read(info.filename))
    with ZipFile(replacement) as check:
        if check.testzip() is not None or json.loads(check.read("battle_dex/map_items.json")) != items:
            raise ValueError("Repacked Lazarus item data failed verification")
    replacement.replace(PACKAGE)
    print(f"Repaired {repaired_pickups} pickups and {repaired_hidden} hidden items")


if __name__ == "__main__":
    main()
