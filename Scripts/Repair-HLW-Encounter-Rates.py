"""Recover HLW encounter-rate ranges from its exact native ROM."""

import hashlib
import json
import struct
import zipfile
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_hlw.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_hlw/v0.3.19/pokemon_hlw_maps_v0.3.19.zip"
ROM_MD5 = "781e971b406c305ea07e13ed1e259c50"
ENTRY = "battle_dex/wild_encounters.json"
LAND_WEIGHTS = (20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1)
ROD_WEIGHTS = ((70, 30), (60, 20, 20), (40, 40, 15, 4, 1))
SCAN_START = 0x1000000
SCAN_END = 0x1100000
UNMATCHED_FISHING = {
    "0:23": {318},
    "0:27": {120},
    "0:28": {120},
    "0:12": {120},
}


def native_rows(rom, pointer, weight_groups):
    try:
        header = pointer - 0x08000000
        if not SCAN_START <= header < len(rom) - 56:
            return None
        rate, data_pointer = struct.unpack_from("<BxxxI", rom, header)
        if not 0 < rate <= 100:
            return None
        offset = data_pointer - 0x08000000
        slot_count = sum(len(group) for group in weight_groups)
        if not SCAN_START <= offset <= len(rom) - slot_count * 4:
            return None
        result = []
        slot = 0
        for weights in weight_groups:
            rows = defaultdict(int)
            for chance in weights:
                low, high, species = struct.unpack_from("<BBH", rom, offset + slot * 4)
                slot += 1
                if not 0 < low <= high <= 100 or not 0 < species < 2000:
                    return None
                rows[species] += chance
            result.append(dict(rows))
        return result
    except struct.error:
        return None


def native_records(rom, map_key):
    group, number = map(int, map_key.split(":"))
    needle = bytes((group, number, 0, 0))
    offset = SCAN_START
    while (offset := rom.find(needle, offset, SCAN_END)) >= 0:
        if offset + 20 <= len(rom):
            yield offset, struct.unpack_from("<4I", rom, offset + 4)
        offset += 1


def land_variants(rom, map_key, expected):
    variants = []
    for offset, pointers in native_records(rom, map_key):
        rows = native_rows(rom, pointers[0], (LAND_WEIGHTS,))
        if not rows or any(species not in expected or chance > expected[species]
                           for species, chance in rows[0].items()):
            continue
        variants.append(rows[0])
        for index in (1, 2, 3):
            at = offset + index * 20
            if rom[at:at + 4] != b"\0\0\0\0":
                break
            pointer = struct.unpack_from("<I", rom, at + 4)[0]
            rows = native_rows(rom, pointer, (LAND_WEIGHTS,))
            if not rows or any(species not in expected or chance > expected[species]
                               for species, chance in rows[0].items()):
                break
            variants.append(rows[0])
    maximum = {species: max(row.get(species, 0) for row in variants)
               for species in expected} if variants else {}
    if maximum != expected:
        raise ValueError(f"{map_key}: native land variants do not match packaged rates")
    return variants


def fishing_variants(rom, map_key, expected):
    matches = []
    invalid = UNMATCHED_FISHING.get(map_key, set())
    for _, pointers in native_records(rom, map_key):
        rows = native_rows(rom, pointers[3], ROD_WEIGHTS)
        if not rows:
            continue
        merged = {species: min(100, sum(row.get(species, 0) for row in rows))
                  for row in rows for species in row}
        if merged == expected or (invalid and set(merged) == set(expected) - invalid
                                  and all(expected[species] == chance
                                          for species, chance in merged.items())):
            matches.append(rows)
    return matches[0] if len(matches) == 1 else None


def apply_ranges(rows, variants, change_maximum):
    for row in rows:
        species = row["species"]
        rates = [variant.get(species, 0) for variant in variants]
        low, high = min(rates), max(rates)
        if change_maximum:
            row["chance"] = high
        elif row["chance"] != high:
            raise ValueError(f"species {species}: native maximum differs")
        row["minChance"] = low


def main():
    rom = ROM.read_bytes()
    if hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("unexpected HLW ROM")
    with zipfile.ZipFile(PACKAGE) as archive:
        contents = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    original = dict((entry.filename, data) for entry, data in contents)
    tables = json.loads(original[ENTRY])
    land_count = fishing_count = 0
    for map_key, methods in tables.items():
        land = methods.get("land", [])
        if sum(row["chance"] for row in land) > 100 and not all(
                "minChance" in row for row in land):
            expected = {row["species"]: row["chance"] for row in land}
            apply_ranges(land, land_variants(rom, map_key, expected), False)
            land_count += 1
        fishing = methods.get("fishing", [])
        if sum(row["chance"] for row in fishing) > 100 and not all(
                "minChance" in row for row in fishing):
            expected = {row["species"]: row["chance"] for row in fishing}
            variants = fishing_variants(rom, map_key, expected)
            if variants is None:
                raise ValueError(f"{map_key}: fishing rates do not match native ROM")
            species = {species for variant in variants for species in variant}
            if set(expected) != species:
                if set(expected) - species != UNMATCHED_FISHING.get(map_key):
                    raise ValueError(f"{map_key}: unexpected extra fishing species")
                methods["fishing"] = [row for row in fishing if row["species"] in species]
                fishing = methods["fishing"]
            apply_ranges(fishing, variants, True)
            fishing_count += 1

    verified_land = sum(1 for methods in tables.values()
                        if "land" in methods and sum(row["chance"] for row in methods["land"]) > 100
                        and all("minChance" in row for row in methods["land"]))
    verified_fishing = sum(1 for methods in tables.values()
                           if "fishing" in methods
                           and all("minChance" in row for row in methods["fishing"]))
    if verified_land != 13 or verified_fishing != 53:
        raise ValueError(f"unexpected verified counts: {verified_land} land, {verified_fishing} fishing")
    replacement = json.dumps(tables, ensure_ascii=False, separators=(",", ":")).encode()
    if replacement == original[ENTRY]:
        print("HLW encounter rates already verified")
        return
    staged = PACKAGE.with_suffix(".updated.zip")
    with zipfile.ZipFile(staged, "w") as archive:
        for entry, data in contents:
            archive.writestr(entry, replacement if entry.filename == ENTRY else data)
    with zipfile.ZipFile(staged) as archive:
        if archive.testzip() is not None:
            raise ValueError("HLW package CRC failed")
        for name, data in original.items():
            if name != ENTRY and archive.read(name) != data:
                raise ValueError(f"unrelated entry changed: {name}")
    staged.replace(PACKAGE)
    print(f"Repaired rates: {land_count} land maps, {fishing_count} fishing maps")
    print(f"Verified rates: {verified_land} land maps, {verified_fishing} fishing maps")


if __name__ == "__main__":
    main()
