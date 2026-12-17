"""Recover Elite Redux 2.65 Beta2 wild encounters from the verified ROM.

The game's wild header has six pointers instead of Emerald's four. Only
land, water, and fishing are exposed by the current companion surface.
"""

import argparse
import hashlib
import io
import json
import struct
from collections import Counter, defaultdict
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROM_MD5 = "5cfc389c1e6849dc7aa76093aa5c619e"
HEADER_START = 0xFB6ABC
HEADER_COUNT = 167
SPECIES_NAMES = 0x9C16C8
METHODS = ((0, "land", (20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1)),
           (1, "water", (60, 30, 5, 5)),
           (4, "fishing", (60, 40, 60, 20, 20, 40, 30, 15, 10, 5)))


def offset(pointer, rom):
    value = pointer - 0x08000000
    if not 0 <= value < len(rom):
        raise ValueError(f"Invalid ROM pointer: {pointer:#x}")
    return value


def species_name(rom, species):
    pointer = struct.unpack_from("<I", rom, SPECIES_NAMES + species * 4)[0]
    start = offset(pointer, rom)
    data = rom[start:start + 30].split(b"\xff", 1)[0]
    symbols = {0x1B: "é", 0xAD: ".", 0xB4: "'"}
    return "".join(chr(v - 0xBB + 65) if 0xBB <= v <= 0xD4
                   else chr(v - 0xD5 + 97) if 0xD5 <= v <= 0xEE
                   else " " if v == 0 else symbols.get(v, "?") for v in data).strip(), pointer


def recover(rom, archive):
    existing_species = json.loads(archive.read("battle_dex/species.json"))
    by_id = {entry["id"]: entry for entry in existing_species}
    name_pointers = {}
    for species in by_id:
        name_pointers.setdefault(species_name(rom, species)[1], species)

    all_rows = defaultdict(list)
    encountered_species = set()
    for index in range(HEADER_COUNT):
        group, number, pad, *pointers = struct.unpack_from("<BBHIIIIII", rom, HEADER_START + index * 28)
        if pad:
            raise ValueError(f"Unexpected wild header padding at {index}")
        methods = {}
        for pointer_index, label, chances in METHODS:
            pointer = pointers[pointer_index]
            if not pointer:
                continue
            rate, slots_pointer = struct.unpack_from("<BxxxI", rom, offset(pointer, rom))
            if not rate:
                continue
            if not 1 <= rate <= 100:
                raise ValueError(f"Invalid {label} encounter rate at {group}:{number}")
            slots_at = offset(slots_pointer, rom)
            combined = {}
            for slot, chance in enumerate(chances):
                minimum, maximum, species = struct.unpack_from("<BBH", rom, slots_at + slot * 4)
                if not 1 <= minimum <= maximum <= 100 or not species:
                    raise ValueError(f"Invalid {label} slot at {group}:{number}, {slot}")
                encountered_species.add(species)
                if species in combined:
                    item = combined[species]
                    item["minLevel"] = min(item["minLevel"], minimum)
                    item["maxLevel"] = max(item["maxLevel"], maximum)
                    item["chance"] += chance
                else:
                    combined[species] = {"species": species, "minLevel": minimum,
                                         "maxLevel": maximum, "chance": chance}
            methods[label] = list(combined.values())
        if methods:
            all_rows[f"{group}:{number}"].append(methods)

    encounters = {}
    ambiguous = []
    for key, variants in all_rows.items():
        distinct = {json.dumps(item, sort_keys=True) for item in variants}
        if len(distinct) > 1:
            ambiguous.append(key)
            continue
        encounters[key] = variants[0]

    for species in sorted(encountered_species - by_id.keys()):
        name, pointer = species_name(rom, species)
        if not name or "?" in name:
            raise ValueError(f"Could not decode species {species}")
        if species == 1582:
            name = "Zigzagoon (Galarian)"
        entry = {"id": species, "name": name, "category": "",
                 "height": 0, "weight": 0, "description": ""}
        if pointer in name_pointers:
            entry["nationalDex"] = name_pointers[pointer]
        existing_species.append(entry)
    for entry in existing_species:
        if entry["id"] == 1582:
            entry["name"] = "Zigzagoon (Galarian)"
            entry["nationalDex"] = 263
    existing_species.sort(key=lambda item: item["id"])

    route = encounters["0:16"]["land"]
    assert sum(item["chance"] for item in route) == 100
    assert {item["species"] for item in route} == {
        263, 261, 265, 77, 570, 540, 926, 438, 506, 744, 1582, 854}
    return encounters, existing_species, sorted(ambiguous)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", type=Path, required=True)
    parser.add_argument("--pack", type=Path, required=True)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    if hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("Elite Redux ROM does not match the supported build")
    with ZipFile(args.pack) as source:
        encounters, species, ambiguous = recover(rom, source)
        replacements = {
            "battle_dex/wild_encounters.json": json.dumps(encounters, separators=(",", ":")).encode(),
            "battle_dex/species.json": json.dumps(species, separators=(",", ":")).encode(),
        }
        temporary = args.pack.with_suffix(".zip.tmp")
        with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as target:
            for entry in source.infolist():
                target.writestr(entry, replacements.get(entry.filename, source.read(entry)))
    with ZipFile(temporary) as check:
        if check.testzip():
            raise ValueError("Updated ZIP did not pass integrity check")
        if json.loads(check.read("battle_dex/wild_encounters.json")) != encounters:
            raise ValueError("Encounter data changed while writing")
    temporary.replace(args.pack)
    print(json.dumps({"maps": len(encounters), "species": len(species),
                      "ambiguousMapsOmitted": ambiguous,
                      "route101Entries": len(encounters["0:16"]["land"])}, indent=2))


if __name__ == "__main__":
    main()
