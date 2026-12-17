"""Restore Crown's wild encounter table from the supported ROM."""

import hashlib
import json
import shutil
import struct
import zipfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_crown.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_crown/beta1-v9/pokemon_crown_maps_vbeta1-v9.zip"
APP_ENCOUNTERS = ROOT / "Assets/app-assets/games/pokemon_crown/encounters/wild_encounters.json"
WORK = ROOT / "build/pokemon-qol-20261010"
ROM_MD5 = "2f344190e3c288fea360fa3e13f2c614"
HEADER_START = 0x3C9CB8
HEADER_END = 0x3CA6F4
WEIGHTS = (
    (20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1),
    (60, 30, 5, 4, 1),
    (60, 30, 5, 4, 1),
    (70, 30, 60, 20, 20, 40, 40, 15, 4, 1),
)
METHODS = ("land", "water", "rockSmash", "fishing")


def offset(pointer, rom):
    at = pointer - 0x08000000
    if not 0 < at < len(rom):
        raise ValueError(f"Invalid native pointer {pointer:08x}")
    return at


def encounters(rom, at):
    result = {}
    for kind, pointer in enumerate(struct.unpack_from("<IIII", rom, at + 4)):
        if not pointer or kind == 2:
            continue
        info = offset(pointer, rom)
        rate, entries = struct.unpack_from("<BxxxI", rom, info)
        if not 0 < rate <= 100:
            raise ValueError(f"Invalid encounter rate at {at:08x}")
        entry_at = offset(entries, rom)
        rows = {}
        for slot, chance in enumerate(WEIGHTS[kind]):
            low, high, species = struct.unpack_from("<BBH", rom, entry_at + slot * 4)
            if not 0 < low <= high <= 100 or not species:
                raise ValueError(f"Invalid encounter slot at {at:08x}")
            row = rows.setdefault(species, {"species": species, "minLevel": low,
                                            "maxLevel": high, "chance": 0})
            row["minLevel"] = min(row["minLevel"], low)
            row["maxLevel"] = max(row["maxLevel"], high)
            row["chance"] = min(100, row["chance"] + chance)
        result[METHODS[kind]] = list(rows.values())
    return result


def main():
    WORK.mkdir(parents=True, exist_ok=True)
    rom = ROM.read_bytes()
    if hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("Expected Crown Beta 1 v9 ROM")
    backup = WORK / "crown-map-before-encounters.zip"
    source = backup if backup.exists() else PACKAGE
    with zipfile.ZipFile(source) as archive:
        contents = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    original = {entry.filename: data for entry, data in contents}
    if json.loads(original["encounters/wild_encounters.json"]):
        raise ValueError("Expected empty Crown encounter data")
    species_ids = {entry["id"] for entry in json.loads(original["battle_dex/species.json"])}
    headers = {}
    counts = Counter()
    for at in range(HEADER_START, HEADER_END + 1, 20):
        group, number, pad = struct.unpack_from("<BBH", rom, at)
        if pad != 0:
            raise ValueError(f"Unexpected native header at {at:08x}")
        key = f"{group}:{number}"
        counts[key] += 1
        headers.setdefault(key, at)
    if sum(counts.values()) != 132 or counts["3:19"] != 1:
        raise ValueError("Native Crown table has changed")
    tables = {}
    skipped = {}
    for key, at in headers.items():
        if counts[key] != 1:
            skipped[key] = "multiple native variants"
            continue
        result = encounters(rom, at)
        ids = {row["species"] for rows in result.values() for row in rows}
        if ids - species_ids:
            skipped[key] = f"missing Dex IDs {sorted(ids - species_ids)}"
            continue
        if result:
            tables[key] = result
    if len(tables) < 120 or {row["species"] for row in tables["3:19"]["land"]} != {16, 19}:
        raise ValueError("Crown encounter recovery failed validation")
    replacement = json.dumps(tables, ensure_ascii=False, separators=(",", ":")).encode()
    if not backup.exists():
        shutil.copy2(PACKAGE, backup)
    staged = PACKAGE.with_suffix(".updated.zip")
    with zipfile.ZipFile(staged, "w") as archive:
        for entry, data in contents:
            archive.writestr(entry, replacement if entry.filename == "encounters/wild_encounters.json" else data)
    with zipfile.ZipFile(staged) as archive:
        if archive.testzip() is not None:
            raise ValueError("Updated Crown package failed CRC check")
        for name, data in original.items():
            if name != "encounters/wild_encounters.json" and archive.read(name) != data:
                raise ValueError(f"Unrelated archive entry changed: {name}")
    staged.replace(PACKAGE)
    APP_ENCOUNTERS.write_bytes(replacement)
    proof = {"romMd5": ROM_MD5, "nativeTable": HEADER_START,
             "recoveredMaps": len(tables), "skipped": skipped,
             "map3:19LandSpecies": [row["species"] for row in tables["3:19"]["land"]],
             "packageSha256": hashlib.sha256(PACKAGE.read_bytes()).hexdigest()}
    (WORK / "crown-encounters.json").write_text(json.dumps(proof, indent=2) + "\n")
    print(json.dumps(proof, indent=2))


if __name__ == "__main__":
    main()
