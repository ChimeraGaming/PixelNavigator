"""Extract Water Blue v1.4ml wild encounter slots from the verified ROM."""

import hashlib
import json
import struct
from collections import OrderedDict
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/azul_agua_beta1.4ml.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_water_blue/v1.4ml/pokemon_water_blue_maps_v1.4ml.zip"
SHA256 = "b1a3e543dfdbd41997e6ffd9c76fb1ed883a1b5c44a09e2e2dba2751bbde6877"
TABLE = 0x977F98
COUNT = 142
SLOTS = (12, 5, 5, 10)
WEIGHTS = ((20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1),
           (60, 30, 5, 4, 1), (60, 30, 5, 4, 1),
           (70, 30, 60, 20, 20, 40, 40, 15, 4, 1))
KINDS = ("land", "water", "rock_smash", "fishing")
SPECIES_NAMES = 0x2F78E3
NAME_CHARACTERS = {0xB4: "'", 0xB5: "♂", 0xB6: "♀"}


def species_name(rom, species):
    raw = rom[SPECIES_NAMES + (species - 1) * 11:SPECIES_NAMES + species * 11]
    raw = raw.split(b"\xff", 1)[0]
    name = "".join(chr(value - 0xBB + ord("A")) if 0xBB <= value <= 0xD4
                   else NAME_CHARACTERS.get(value, "") for value in raw)
    if not name or len(name) < len(raw):
        raise ValueError(f"Cannot decode Water Blue species {species}")
    return name.title()


def main():
    rom = ROM.read_bytes()
    if hashlib.sha256(rom).hexdigest() != SHA256:
        raise ValueError("Unsupported Water Blue ROM")

    def ptr(at):
        value = struct.unpack_from("<I", rom, at)[0] - 0x08000000
        if not 0 <= value < len(rom):
            raise ValueError(f"Invalid encounter pointer at {at:X}")
        return value

    catalog = {}
    for index in range(COUNT):
        at = TABLE + index * 20
        group, number = rom[at:at + 2]
        if group >= 44 or number >= 130:
            raise ValueError(f"Invalid encounter map at {at:X}")
        entry = catalog.setdefault(f"{group}:{number}", {})
        for slot, kind in enumerate(KINDS):
            address = struct.unpack_from("<I", rom, at + 4 + slot * 4)[0]
            if not 0x08000000 <= address < 0x08000000 + len(rom):
                continue
            info = ptr(at + 4 + slot * 4)
            data = ptr(info + 4)
            merged = OrderedDict()
            for position in range(SLOTS[slot]):
                minimum, maximum, species = struct.unpack_from("<BBH", rom, data + position * 4)
                if species == 0 or minimum > maximum or maximum > 100 or species > 2000:
                    break
                if species not in merged:
                    merged[species] = {"species": species, "minLevel": minimum,
                                       "maxLevel": maximum, "chance": 0}
                row = merged[species]
                row["minLevel"] = min(row["minLevel"], minimum)
                row["maxLevel"] = max(row["maxLevel"], maximum)
                row["chance"] += WEIGHTS[slot][position]
            if merged:
                rows = list(merged.values())
                if kind == "fishing":
                    total = sum(row["chance"] for row in rows)
                    scaled = [row["chance"] * 100 for row in rows]
                    for row, weight in zip(rows, scaled):
                        row["chance"] = weight // total
                    remaining = 100 - sum(row["chance"] for row in rows)
                    order = sorted(range(len(rows)), key=lambda i: scaled[i] % total,
                                   reverse=True)
                    for i in order[:remaining]:
                        rows[i]["chance"] += 1
                entry[kind] = rows
    if rom[TABLE + COUNT * 20:TABLE + COUNT * 20 + 2] != b"\xff\xff":
        raise ValueError("Wild encounter table has no expected terminator")
    with ZipFile(PACKAGE) as archive:
        contents = {name: archive.read(name) for name in archive.namelist()}
    contents["battle_dex/wild_encounters.json"] = json.dumps(catalog, separators=(",", ":")).encode()
    species = sorted({entry["species"] for maps in catalog.values()
                      for slots in maps.values() for entry in slots})
    contents["battle_dex/species.json"] = json.dumps(
        [{"id": number, "name": species_name(rom, number)} for number in species],
        ensure_ascii=False, separators=(",", ":")).encode("utf-8")
    temporary = PACKAGE.with_suffix(".zip.tmp")
    with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        for name, content in contents.items():
            archive.writestr(name, content)
    with ZipFile(temporary) as archive:
        if archive.testzip() is not None:
            raise ValueError("Water Blue encounter package failed integrity check")
    temporary.replace(PACKAGE)
    manifest = ROOT / "Scripts/bundled-maps.json"
    groups = json.loads(manifest.read_text(encoding="utf-8-sig"))
    group = next(group for group in groups if group["game"] == "pokemon_water_blue")
    for name in ("battle_dex/wild_encounters.json", "battle_dex/species.json"):
        if name not in group["entries"]:
            group["entries"].append(name)
    manifest.write_text(json.dumps(groups, separators=(",", ":")), encoding="utf-8")
    print(f"Extracted {COUNT} Water Blue encounter records for {len(catalog)} maps")


if __name__ == "__main__":
    main()
