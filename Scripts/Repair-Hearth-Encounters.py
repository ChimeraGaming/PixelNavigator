"""Recover Hearth 0.1.22 wild encounters from its native ROM table."""

import hashlib
import json
import struct
import sys
import zipfile
from collections import defaultdict
from pathlib import Path

from importlib.machinery import SourceFileLoader

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_hearth.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_hearth/v0.1.22/pokemon_hearth_maps_v0.1.22.zip"
ENTRY = "battle_dex/wild_encounters.json"
TABLE = 0xE67F30
STRIDE = 0x90
COUNT = 160
MD5 = "136ad124515896e9e219d7c1a2faa9ca"


def main():
    parser = SourceFileLoader("gen3_encounters", str(ROOT / "Scripts/Recover-Gen3-Encounters.py")).load_module()
    rom = ROM.read_bytes()
    if hashlib.md5(rom).hexdigest() != MD5:
        raise ValueError("Unsupported Hearth ROM")
    if rom[TABLE + COUNT * STRIDE:TABLE + COUNT * STRIDE + 4] != bytes.fromhex("ff ff 00 00"):
        raise ValueError("Hearth encounter table terminator changed")

    with zipfile.ZipFile(PACKAGE) as archive:
        contents = [(item, archive.read(item.filename)) for item in archive.infolist()]
    original = {item.filename: data for item, data in contents}
    species = {item["id"] for item in json.loads(original["battle_dex/species.json"])}
    variants = defaultdict(list)
    for index in range(COUNT):
        address = TABLE + index * STRIDE
        group, number, padding = struct.unpack_from("<BBH", rom, address)
        if (group, number) == (255, 255):
            continue
        if padding:
            raise ValueError(f"Invalid native header at {address:X}")
        try:
            key, methods = parser.native_record(rom, address)
        except ValueError:
            continue
        found = {row["species"] for rows in methods.values() for row in rows}
        if found <= species:
            variants[key].append(methods)

    tables = {key: entries[0] for key, entries in variants.items()
              if all(value == entries[0] for value in entries)}
    if len(tables) < 100 or "12:0" not in tables:
        raise ValueError("Hearth native encounter coverage is incomplete")
    if {row["species"] for row in tables["12:0"]["land"]} != {1526, 595, 276, 1524}:
        raise ValueError("Current grass encounter species changed")

    replacement = json.dumps(tables, ensure_ascii=False, separators=(",", ":")).encode()
    if json.loads(original[ENTRY]) == tables:
        print(json.dumps({"maps": len(tables), "sha256": hashlib.sha256(PACKAGE.read_bytes()).hexdigest()}))
        return
    if json.loads(original[ENTRY]):
        raise ValueError("Unexpected existing Hearth encounter catalog")
    staged = PACKAGE.with_suffix(".updated.zip")
    with zipfile.ZipFile(staged, "w") as output:
        for item, data in contents:
            output.writestr(item, replacement if item.filename == ENTRY else data)
    with zipfile.ZipFile(staged) as output:
        if output.testzip() is not None:
            raise ValueError("Updated package failed CRC check")
        for name, data in original.items():
            if name != ENTRY and output.read(name) != data:
                raise ValueError(f"Unrelated package entry changed: {name}")
    staged.replace(PACKAGE)
    print(json.dumps({"maps": len(tables), "current": tables["12:0"],
                      "sha256": hashlib.sha256(PACKAGE.read_bytes()).hexdigest()}))


if __name__ == "__main__":
    main()
