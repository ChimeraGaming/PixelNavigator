"""Recover wild encounter tables from the exact TRE Johto ROM release."""

import hashlib
import json
import struct
from collections import defaultdict
import os
from pathlib import Path
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[1]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_maps_johto-2025-04-30.zip")
SPECIES_PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
                   "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_game_assets_part01.zip")
ENTRY = "battle_dex/wild_encounters.json"
HEADER_START = 0xC2AA94
HEADER_COUNT = 443
WEIGHTS = ((20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1),
           (60, 30, 5, 4, 1), (60, 30, 5, 4, 1),
           (70, 30, 60, 20, 20, 40, 40, 15, 4, 1))
METHODS = ("land", "water", "rockSmash", "fishing")


def offset(rom, value):
    result = value - 0x08000000
    if not 0 < result < len(rom) - 64:
        raise ValueError(f"Invalid ROM pointer {value:08x}")
    return result


def method_rows(rom, info_pointer, weights, species_ids, fishing):
    info = offset(rom, info_pointer)
    rate, slots_pointer = struct.unpack_from("<BxxxI", rom, info)
    if rate == 0:
        return []
    if not 0 < rate <= 100:
        raise ValueError(f"Invalid wild encounter rate {rate}")
    slots = offset(rom, slots_pointer)
    merged = {}
    for index, weight in enumerate(weights):
        minimum, maximum, species = struct.unpack_from("<BBH", rom, slots + index * 4)
        if species == 0:
            continue
        if species not in species_ids or not 0 < minimum <= maximum <= 100:
            raise ValueError(f"Invalid wild slot {species} L{minimum}-{maximum}")
        row = merged.setdefault(species, {"species": species,
                                         "minLevel": minimum, "maxLevel": maximum,
                                         "chance": 0})
        row["minLevel"] = min(row["minLevel"], minimum)
        row["maxLevel"] = max(row["maxLevel"], maximum)
        row["chance"] += weight
    rows = list(merged.values())
    if fishing and rows:
        # The native table concatenates three rods, with 100 weight each.
        total = sum(row["chance"] for row in rows)
        numerators = [row["chance"] * 100 for row in rows]
        for row, numerator in zip(rows, numerators):
            row["chance"] = max(1, numerator // total)
        remainder = 100 - sum(row["chance"] for row in rows)
        order = sorted(range(len(rows)),
                       key=lambda index: numerators[index] % total, reverse=True)
        for index in order[:max(0, remainder)]:
            rows[index]["chance"] += 1
        while remainder < 0:
            index = max((i for i, row in enumerate(rows) if row["chance"] > 1),
                        key=lambda i: rows[i]["chance"])
            rows[index]["chance"] -= 1
            remainder += 1
    return rows


def extract(rom, map_keys, species_ids):
    end = HEADER_START + HEADER_COUNT * 20
    if rom[end:end + 4] != b"\xff\xff\0\0":
        raise ValueError("TRE wild header table terminator moved")
    variants = defaultdict(lambda: defaultdict(list))
    for index in range(HEADER_COUNT):
        at = HEADER_START + index * 20
        group, number, padding = struct.unpack_from("<BBH", rom, at)
        key = f"{group}:{number}"
        if padding or key not in map_keys:
            raise ValueError(f"Invalid TRE wild map header {index}: {key}")
        for method, weights, pointer in zip(
                METHODS, WEIGHTS, struct.unpack_from("<4I", rom, at + 4)):
            if pointer == 0:
                continue
            rows = method_rows(rom, pointer, weights, species_ids, method == "fishing")
            if rows:
                variants[key][method].append(rows)
    result = {}
    ambiguous = []
    for key, methods in variants.items():
        resolved = {}
        for method, alternatives in methods.items():
            distinct = {json.dumps(rows, sort_keys=True) for rows in alternatives}
            if len(distinct) > 1:
                ambiguous.append(f"{key}/{method}")
                continue
            resolved[method] = alternatives[0]
        if resolved:
            result[key] = resolved
    if len(result) < 370 or set(ambiguous) != {"51:106/land", "2:27/fishing"}:
        raise ValueError(f"Unexpected TRE wild encounter coverage: {len(result)} maps, {ambiguous}")
    if not any(row["species"] == 161 for rows in result.values()
               for method in rows.values() for row in method):
        raise ValueError("Sentret is missing from the native encounter table")
    return result, ambiguous


def main():
    with ZipFile(ROM_ARCHIVE) as archive:
        rom = archive.read(ROM_NAME)
    if hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("Supplied TRE Johto ROM does not match this release")
    with ZipFile(PACKAGE) as archive:
        originals = [(entry, archive.read(entry.filename)) for entry in archive.infolist()]
        map_keys = set(json.loads(archive.read("battle_dex/map_dimensions.json")))
    with ZipFile(SPECIES_PACKAGE) as archive:
        species_ids = {row["id"] for row in json.loads(archive.read("battle_dex/species.json"))}
    result, ambiguous = extract(rom, map_keys, species_ids)
    payload = json.dumps(result, separators=(",", ":")).encode()
    staged = PACKAGE.with_suffix(".updated.zip")
    from zipfile import ZIP_DEFLATED
    with ZipFile(staged, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        for entry, data in originals:
            if entry.filename != ENTRY:
                archive.writestr(entry, data)
        archive.writestr(ENTRY, payload)
    with ZipFile(staged) as archive:
        if archive.testzip() is not None:
            raise ValueError("Updated TRE map archive has a bad CRC")
        for entry, data in originals:
            if entry.filename != ENTRY and archive.read(entry.filename) != data:
                raise ValueError(f"Unrelated TRE map asset changed: {entry.filename}")
    staged.replace(PACKAGE)
    manifest = ROOT / "Scripts/bundled-maps.json"
    existing = manifest.read_text(encoding="utf-8")
    groups = json.loads(existing)
    if existing != json.dumps(groups, separators=(",", ":")) + "\n":
        raise ValueError("Bundled map manifest format changed")
    game = next(group for group in groups
                if group["game"] == "pokemon_team_rocket_edition_dragonsden")
    if ENTRY not in game["entries"]:
        game["entries"].append(ENTRY)
        manifest.write_text(json.dumps(groups, separators=(",", ":")) + "\n",
                            encoding="utf-8")
    print(f"Recovered {len(result)} maps, "
          f"{sum(map(len, result.values()))} encounter methods; "
          f"left {', '.join(ambiguous)} unassigned because they have ROM variants")


if __name__ == "__main__":
    main()
