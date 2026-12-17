"""Recover supported Gen 3 hack encounter tables from their exact ROM builds.

Only tables whose map IDs, slots and species match the packaged Dex are emitted.
Ambiguous duplicate maps and nonstandard native records remain unpopulated.
"""

import hashlib
import json
import shutil
import struct
import sys
import zipfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / "build/pokemon-qol-20261010"
TARGET = "battle_dex/wild_encounters.json"
CONFIG = {
    "pokemon_dreamstone_mysteries": {
        "rom_md5": "9accb8a1e8cec1c263575679aa0de502",
        "package": "Maps/GBA/pokemon/pokemon_dreamstone_mysteries/provided-build/pokemon_dreamstone_mysteries_maps_vprovided-build.zip",
        "start": 0x100247C,
        "end": 0x1003034,
        "minimum": 110,
    },
    "pokemon_emerald_seaglass": {
        "rom_md5": "fe5f3a1995ca8bb26c68b5f74360d798",
        "package": "Maps/GBA/pokemon/pokemon_emerald_seaglass/v3.0/pokemon_emerald_seaglass_maps_v3.0.zip",
        "start": 0xA4E8B8,
        "end": 0xA4F4A0,
        "minimum": 110,
    },
}
WEIGHTS = (
    (20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1),
    (60, 30, 5, 4, 1),
    (60, 30, 5, 4, 1),
    (70, 30, 60, 20, 20, 40, 40, 15, 4, 1),
)
METHODS = ("land", "water", "rockSmash", "fishing")


def pointer(rom, value):
    offset = value - 0x08000000
    if not 0 < offset < len(rom) - 64:
        raise ValueError(f"invalid native pointer {value:08x}")
    return offset


def native_record(rom, at):
    group, number, pad = struct.unpack_from("<BBH", rom, at)
    if pad or group > 100 or number > 200:
        raise ValueError("invalid map key")
    result = {}
    for kind, value in enumerate(struct.unpack_from("<IIII", rom, at + 4)):
        if not value:
            continue
        info = pointer(rom, value)
        rate, entries = struct.unpack_from("<BxxxI", rom, info)
        if kind == 3 and rate == 0:
            continue
        if not 0 < rate <= 100:
            raise ValueError("invalid encounter rate")
        data_at = pointer(rom, entries)
        species_rows = {}
        for slot, chance in enumerate(WEIGHTS[kind]):
            low, high, species = struct.unpack_from("<BBH", rom, data_at + slot * 4)
            if not 0 < low <= high <= 100 or not species:
                raise ValueError("invalid encounter slot")
            row = species_rows.setdefault(species, {"species": species, "minLevel": low,
                                                     "maxLevel": high, "chance": 0})
            row["minLevel"] = min(row["minLevel"], low)
            row["maxLevel"] = max(row["maxLevel"], high)
            row["chance"] = min(100, row["chance"] + chance)
        result[METHODS[kind]] = list(species_rows.values())
    if not result:
        raise ValueError("no encounter methods")
    return f"{group}:{number}", result


def recover(game):
    config = CONFIG[game]
    rom = (ROOT / "build/gba-party-comparisons/roms" / f"{game}.gba").read_bytes()
    if hashlib.md5(rom).hexdigest() != config["rom_md5"]:
        raise ValueError(f"{game}: unexpected ROM")
    package = ROOT / config["package"]
    WORK.mkdir(parents=True, exist_ok=True)
    backup = WORK / f"{game}-before-encounters.zip"
    with zipfile.ZipFile(backup if backup.exists() else package) as archive:
        contents = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
    original = {entry.filename: data for entry, data in contents}
    if json.loads(original[TARGET]):
        raise ValueError(f"{game}: expected empty packaged table")
    species_ids = {item["id"] for item in json.loads(original["battle_dex/species.json"])}
    candidates = []
    rejected = {}
    for at in range(config["start"], config["end"] + 1, 24):
        try:
            candidates.append(native_record(rom, at))
        except ValueError as error:
            rejected[f"{at:08x}"] = str(error)
    counts = Counter(key for key, _ in candidates)
    tables = {}
    for key, result in candidates:
        if counts[key] != 1:
            rejected[key] = "multiple native variants"
            continue
        missing = {row["species"] for rows in result.values() for row in rows} - species_ids
        if missing:
            rejected[key] = f"missing Dex IDs {sorted(missing)}"
            continue
        tables[key] = result
    if len(tables) < config["minimum"]:
        raise ValueError(f"{game}: only {len(tables)} unambiguous tables")
    if game == "pokemon_emerald_seaglass" and "0:16" not in tables:
        raise ValueError("Seaglass Route 101 land encounters were not recovered")
    replacement = json.dumps(tables, ensure_ascii=False, separators=(",", ":")).encode()
    if not backup.exists():
        shutil.copy2(package, backup)
    staged = package.with_suffix(".updated.zip")
    with zipfile.ZipFile(staged, "w") as archive:
        for entry, data in contents:
            archive.writestr(entry, replacement if entry.filename == TARGET else data)
    with zipfile.ZipFile(staged) as archive:
        if archive.testzip() is not None:
            raise ValueError(f"{game}: packaged CRC failed")
        for name, data in original.items():
            if name != TARGET and archive.read(name) != data:
                raise ValueError(f"{game}: unrelated entry changed: {name}")
    staged.replace(package)
    proof = {"game": game, "romMd5": config["rom_md5"], "recoveredMaps": len(tables),
             "rejected": rejected, "packageSha256": hashlib.sha256(package.read_bytes()).hexdigest()}
    (WORK / f"{game}-encounters.json").write_text(json.dumps(proof, indent=2) + "\n")
    print(json.dumps({"game": game, "recoveredMaps": len(tables),
                      "rejectedRecords": len(rejected), "packageSha256": proof["packageSha256"]}))


if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in CONFIG:
        raise SystemExit(f"Usage: {sys.argv[0]} ({'|'.join(CONFIG)})")
    recover(sys.argv[1])
