"""Restore Mariomon encounter maps omitted from its packaged native table."""

import hashlib
import json
import shutil
import struct
import zipfile
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/gba-party-comparisons/roms/mariomon.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/mariomon/v1.5.1-anniversary/mariomon_maps_v1.5.1-anniversary.zip"
WORK = ROOT / "build/pokemon-qol-20261010"
ROM_MD5 = "0b1ea12c364366c69b0393e74bff864a"
HEADER_START = 0x7CBA10
HEADER_END = 0x7CCA8C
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
        rate, monster_pointer = struct.unpack_from("<BxxxI", rom, info)
        if not 0 < rate <= 100:
            raise ValueError(f"Invalid encounter rate at {at:08x}")
        monster_at = offset(monster_pointer, rom)
        rows = {}
        for slot, chance in enumerate(WEIGHTS[kind]):
            low, high, species = struct.unpack_from("<BBH", rom, monster_at + slot * 4)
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
        raise ValueError("Expected the supported Mariomon Anniversary ROM")
    backup = WORK / "mariomon-map-before-encounters.zip"
    source = backup if backup.exists() else PACKAGE
    with zipfile.ZipFile(source) as archive:
        contents = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    original = {entry.filename: data for entry, data in contents}
    tables = json.loads(original["battle_dex/wild_encounters.json"])
    species_ids = {entry["id"] for entry in json.loads(original["battle_dex/species.json"])}
    headers = defaultdict(list)
    for at in range(HEADER_START, HEADER_END + 1, 20):
        group, number, pad = struct.unpack_from("<BBH", rom, at)
        if pad != 0:
            raise ValueError(f"Unexpected native header at {at:08x}")
        headers[f"{group}:{number}"].append(at)
    if rom[HEADER_END + 20:HEADER_END + 22] != b"\xff\xff":
        raise ValueError("Native table lacks its end marker")
    matches = [key for key in tables if len(headers[key]) == 1
               and encounters(rom, headers[key][0]) == tables[key]]
    if len(matches) < 30:
        raise ValueError("Existing encounters do not match the native table")
    added = []
    for key, positions in headers.items():
        if key in tables or len(positions) != 1:
            continue
        try:
            result = encounters(rom, positions[0])
        except ValueError:
            continue
        ids = {row["species"] for rows in result.values() for row in rows}
        if result and ids <= species_ids:
            tables[key] = result
            added.append(key)
    if "4:0" not in added or not tables["4:0"].get("land"):
        raise ValueError("The current Mariomon map was not restored")
    replacement = json.dumps(tables, ensure_ascii=False, separators=(",", ":")).encode()
    if not backup.exists():
        shutil.copy2(PACKAGE, backup)
    staged = PACKAGE.with_suffix(".updated.zip")
    with zipfile.ZipFile(staged, "w") as archive:
        for entry, data in contents:
            archive.writestr(entry, replacement if entry.filename == "battle_dex/wild_encounters.json" else data)
    with zipfile.ZipFile(staged) as archive:
        if archive.testzip() is not None:
            raise ValueError("Updated map archive failed CRC check")
        for name, data in original.items():
            if name != "battle_dex/wild_encounters.json" and archive.read(name) != data:
                raise ValueError(f"Unrelated archive entry changed: {name}")
    staged.replace(PACKAGE)
    proof = {"romMd5": ROM_MD5, "nativeTable": HEADER_START,
             "verifiedExistingMaps": len(matches), "addedMaps": added,
             "map4:0LandSpecies": [row["species"] for row in tables["4:0"]["land"]],
             "packageSha256": hashlib.sha256(PACKAGE.read_bytes()).hexdigest()}
    (WORK / "mariomon-encounters.json").write_text(json.dumps(proof, indent=2) + "\n")
    print(json.dumps(proof, indent=2))


if __name__ == "__main__":
    main()
