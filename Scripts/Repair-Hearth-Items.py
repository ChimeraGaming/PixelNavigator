"""Repair Hearth item balls and hidden items from its verified ROM tables."""

import hashlib
import json
import struct
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_hearth.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_hearth/v0.1.22/pokemon_hearth_maps_v0.1.22.zip"
ROM_MD5 = "136ad124515896e9e219d7c1a2faa9ca"
ITEM_TABLE = 0x6FF700
ITEM_STRIDE = 44
MAP_GROUPS = 0xF80200
ITEM_BALL_SCRIPT = 0x0831C617


def word(rom, address):
    return struct.unpack_from("<I", rom, address)[0]


def pointer(rom, address):
    result = word(rom, address) - 0x08000000
    if not 0 <= result < len(rom):
        raise ValueError(f"Invalid Hearth pointer at {address:x}")
    return result


def name(rom, identifier):
    if not 0 < identifier < 1024:
        return ""
    address = ITEM_TABLE + identifier * ITEM_STRIDE + 20
    start = pointer(rom, address)
    end = rom.find(b"\xff", start, start + 40)
    if end < 0:
        raise ValueError(f"Unterminated item name for {identifier}")
    encoded = rom[start:end]
    from importlib.machinery import SourceFileLoader
    if not hasattr(name, "chars"):
        name.chars = SourceFileLoader("hearth_item_text", str(ROOT / "Scripts/Extract-Unbound-Localization.py")).load_module().CHARS
    if not encoded or any(value not in name.chars for value in encoded):
        raise ValueError(f"Invalid item name for {identifier}")
    return "".join(name.chars[value] for value in encoded).strip()


def item_balls(rom, group, number):
    header = pointer(rom, pointer(rom, MAP_GROUPS + group * 4) + number * 4)
    events = pointer(rom, header + 4)
    if rom[events] == 0:
        return {}
    objects = pointer(rom, events + 4)
    result = {}
    for index in range(rom[events]):
        address = objects + index * 24
        if word(rom, address + 16) != ITEM_BALL_SCRIPT:
            continue
        x, y = struct.unpack_from("<hh", rom, address + 4)
        identifier = struct.unpack_from("<H", rom, address + 14)[0]
        flag = struct.unpack_from("<H", rom, address + 20)[0]
        if 0 < identifier < 1024:
            result[(x, y, flag)] = identifier
    return result


def main():
    rom = ROM.read_bytes()
    if hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("Unsupported Hearth ROM")
    if struct.unpack_from("<I", rom, 0x1C8)[0] != ITEM_TABLE + 0x08000000:
        raise ValueError("Hearth item table moved")

    with ZipFile(PACKAGE) as archive:
        items = json.loads(archive.read("battle_dex/map_items.json"))
        repaired_hidden = 0
        repaired_field = 0
        for map_key, entries in items.items():
            group, number = map(int, map_key.split(":"))
            balls = item_balls(rom, group, number)
            for item in entries:
                if item["kind"] == "pickup":
                    identifier = balls.get((item["x"], item["y"], item["flag"]))
                    if identifier is None:
                        item["itemId"] = 0
                        item["name"] = ""
                        continue
                    item["itemId"] = identifier
                    item["name"] = name(rom, identifier)
                    repaired_field += 1
                elif item["kind"] == "hidden":
                    identifier = item["itemId"]
                    if not 0 < identifier < 1024:
                        item["name"] = ""
                        continue
                    item["name"] = name(rom, identifier)
                    repaired_hidden += 1
                else:
                    item["name"] = ""

        new_data = json.dumps(items, separators=(",", ":")).encode("utf-8")
        replacement = PACKAGE.with_suffix(".zip.tmp")
        with ZipFile(replacement, "w", ZIP_DEFLATED, compresslevel=6) as output:
            for info in archive.infolist():
                output.writestr(info, new_data if info.filename == "battle_dex/map_items.json" else archive.read(info.filename))
    with ZipFile(replacement) as check:
        if check.testzip() is not None:
            raise ValueError("Repacked Hearth map failed verification")
        if json.loads(check.read("battle_dex/map_items.json")) != items:
            raise ValueError("Repacked item data changed")
    replacement.replace(PACKAGE)
    print(f"Repaired {repaired_field} field items and {repaired_hidden} hidden item names")


if __name__ == "__main__":
    main()
