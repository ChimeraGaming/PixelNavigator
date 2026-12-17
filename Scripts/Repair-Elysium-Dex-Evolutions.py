"""Repair Elysium Part B Mega Dex entries using its own ROM and catalog."""

import argparse
import hashlib
import json
from collections import defaultdict
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED


ROOT = Path(__file__).resolve().parents[1]
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_elysium_part_b/v2.5.0/pokemon_elysium.zip"
ROM = ROOT / "build/gba-party-comparisons/roms/pokemon_elysium_part_b.gba"
ROM_MD5 = "fdec9ab03f8c165872ad22ba2277fce2"
BASE_STATS_TABLE = 0x9EA560
BASE_STATS_STRIDE = 28
SPECIES = "battle_dex/species.json"
REPORT = "battle_dex/extraction_report.json"

MEGA_FORMS = {
    "Venusaur": "M.Venusaur",
    "Blastoise": "M.Blast/se",
    "Alakazam": "M.Alakazam",
    "Pinsir": "M.Pinsir",
    "Gyarados": "M.Gyarados",
    "Garchomp": "M.Garchomp",
    "Ampharos": "M.Ampharos",
    "Scizor": "M.Scizor",
    "Heracross": "M.Her/ross",
    "Houndoom": "M.Houndoom",
    "Sceptile": "M.Sceptile",
    "Blaziken": "M.Blaziken",
    "Swampert": "M.Swampert",
    "Manectric": "M.Mane/ric",
    "Absol": "M.Absol",
    "Banette": "M.Banette",
    "Gardevoir": "M.Gar/voir",
    "Salamence": "M.Salam/ce",
}

MEGA_BASES = {
    "M.Blaziken": "Blaziken", "M.Swampert": "Swampert",
    "M.Houndoom": "Houndoom", "M.Sceptile": "Sceptile",
    "M.Absol": "Absol", "M.Garchomp": "Garchomp",
    "M.Gar/voir": "Gardevoir", "M.Pinsir": "Pinsir",
    "M.Gyarados": "Gyarados", "M.Gengar": "Gengar",
    "M.Salam/ce": "Salamence", "M.Met/ross": "Metagross",
    "M.Blast/se": "Blastoise", "M.Mane/ric": "Manectric",
    "M.Steelix": "Steelix", "M.Aero/tyl": "Aerodactyl",
    "M.Medicham": "Medicham", "M.Sharpedo": "Sharpedo",
    "M.Pidgeot": "Pidgeot", "M.Beedrill": "Beedrill",
    "M.Kang/han": "Kangaskhan", "M.Glalie": "Glalie",
    "M.Aggron": "Aggron", "M.Altaria": "Altaria",
    "M.Tyran/ar": "Tyranitar", "M.Alakazam": "Alakazam",
    "M.Diancie": "Diancie", "M.Rayquaza": "Rayquaza",
    "M.Banette": "Banette", "M.Venusaur": "Venusaur",
    "M.Her/ross": "Heracross", "M.Scizor": "Scizor",
    "M.Ampharos": "Ampharos", "M.Latios": "Latios",
    "M.Latias": "Latias",
}

# Names for ability IDs used by Mega forms. Each ID agrees with ordinary
# species that have the same native ID in this ROM and a named standard entry.
ABILITY_NAMES = {
    3: "Speed Boost", 5: "Sturdy", 8: "Sand Veil", 9: "Static",
    15: "Insomnia", 18: "Flash Fire", 22: "Intimidate",
    24: "Rough Skin", 26: "Levitate", 28: "Synchronize",
    29: "Clear Body", 30: "Natural Cure", 31: "Lightning Rod",
    32: "Serene Grace", 33: "Swift Swim", 36: "Trace",
    39: "Inner Focus", 45: "Sand Stream", 46: "Pressure",
    47: "Thick Fat", 48: "Early Bird", 51: "Keen Eye",
    52: "Hyper Cutter", 62: "Guts", 67: "Torrent",
    68: "Swarm", 69: "Rock Head", 74: "Pure Power",
    77: "Air Lock",
}


def audit(species):
    by_name = defaultdict(list)
    for entry in species:
        by_name[entry["name"].casefold()].append(entry)
    links = 0
    for entry in species:
        for evolution in entry.get("evolutions", []):
            targets = by_name.get(evolution["name"].casefold(), [])
            if len(targets) != 1 or evolution["number"] != targets[0]["nationalDex"]:
                raise ValueError(f"Unresolved evolution: {entry['name']} -> {evolution['name']}")
            links += 1
    return links


def repair(package, rom_path):
    rom = rom_path.read_bytes()
    if len(rom) != 0x1000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError("This repair requires the verified Elysium Part B v2.5.0 ROM")
    with ZipFile(package) as source:
        species = json.loads(source.read(SPECIES))
        report = json.loads(source.read(REPORT))
        if report.get("gameId") != "pokemon_elysium_part_b" or len(species) != 515:
            raise ValueError("Unexpected Elysium Part B package")
        by_name = {entry["name"]: entry for entry in species}
        if any(sum(entry["name"] == name for entry in species) != 1 for name in MEGA_FORMS.values()):
            raise ValueError("Mega form name does not identify one species")
        if {entry["name"] for entry in species if entry["name"].startswith("M.")} != set(MEGA_BASES):
            raise ValueError("Mega form catalog differs from this verified profile")
        for entry in species:
            row = rom[BASE_STATS_TABLE + entry["id"] * BASE_STATS_STRIDE:
                      BASE_STATS_TABLE + (entry["id"] + 1) * BASE_STATS_STRIDE]
            if list(row[6:8]) != [entry["type1"], entry["type2"]]:
                raise ValueError(f"ROM species table differs at {entry['name']}")

        seen = set()
        links_changed = 0
        metadata_changed = 0
        for form_name, base_name in MEGA_BASES.items():
            target = by_name[form_name]
            base = by_name[base_name]
            row = rom[BASE_STATS_TABLE + target["id"] * BASE_STATS_STRIDE:
                      BASE_STATS_TABLE + (target["id"] + 1) * BASE_STATS_STRIDE]
            if not all(row[:6]):
                raise ValueError(f"Mega form has incomplete ROM stats: {form_name}")
            native_stats = dict(zip(
                ("hp", "attack", "defense", "speed", "spAttack", "spDefense"), row[:6]
            ))
            ability_ids = [value for value in row[22:24] if value]
            if any(value not in ABILITY_NAMES for value in ability_ids):
                raise ValueError(f"Mega form has an unknown ROM ability: {form_name}")
            abilities = list(dict.fromkeys(ABILITY_NAMES[value] for value in ability_ids))
            category = base["category"] if target["category"] == "UNKNOWN" else target["category"]
            description = (base["description"]
                           if target["description"].startswith("This is a newly discovered")
                           else target["description"])
            if (target["nationalDex"] != base["nationalDex"]
                    or target.get("baseStats") != native_stats
                    or target.get("abilities") != abilities
                    or target["category"] != category
                    or target["description"] != description):
                target["nationalDex"] = base["nationalDex"]
                target["baseStats"] = native_stats
                target["abilities"] = abilities
                target["category"] = category
                target["description"] = description
                metadata_changed += 1
        for entry in species:
            for evolution in entry.get("evolutions", []):
                if evolution.get("parameter") != "MEGAEVOLITE":
                    continue
                source_name = entry["name"]
                if source_name not in MEGA_FORMS or source_name in seen:
                    raise ValueError(f"Unexpected Mega Evolution source: {source_name}")
                seen.add(source_name)
                target = by_name[MEGA_FORMS[source_name]]
                if evolution["name"] != target["name"] or evolution["number"] != target["nationalDex"]:
                    evolution["name"] = target["name"]
                    evolution["number"] = target["nationalDex"]
                    links_changed += 1
        if seen != set(MEGA_FORMS):
            raise ValueError(f"Missing Mega Evolution sources: {set(MEGA_FORMS) - seen}")
        link_count = audit(species)
        if link_count != 194:
            raise ValueError(f"Unexpected evolution link count: {link_count}")
        repair_report = {
            "megaLinksChecked": len(MEGA_FORMS),
            "megaLinksCorrected": len(MEGA_FORMS),
            "megaMetadataCorrected": len(MEGA_BASES),
            "totalEvolutionLinksVerified": link_count,
            "targetRule": "species name and catalog National Dex number",
            "romMd5": ROM_MD5,
            "nativeBaseStatsTable": BASE_STATS_TABLE,
            "nativeBaseStatsStride": BASE_STATS_STRIDE,
            "romTypePairsVerified": len(species),
            "nativeAbilityIdFields": [22, 23],
            "formTextFallback": "original ROM base-species category and description",
        }
        if not links_changed and not metadata_changed and report.get("evolutionRepair") == repair_report:
            print("Elysium Part B evolutions already verified")
            return
        report["evolutionRepair"] = repair_report
        replacements = {
            SPECIES: json.dumps(species, ensure_ascii=False, separators=(",", ":")).encode("utf-8"),
            REPORT: json.dumps(report, ensure_ascii=False, indent=2).encode("utf-8"),
        }
        temporary = package.with_suffix(".zip.tmp")
        with ZipFile(temporary, "w", ZIP_DEFLATED, compresslevel=6) as output:
            for info in source.infolist():
                output.writestr(info, replacements.get(info.filename, source.read(info.filename)))

    with ZipFile(package) as original, ZipFile(temporary) as result:
        if result.testzip() is not None:
            raise ValueError("Repaired package failed ZIP verification")
        for name in original.namelist():
            if name not in replacements and original.read(name) != result.read(name):
                raise ValueError(f"Unrelated package entry changed: {name}")
        audit(json.loads(result.read(SPECIES)))
    temporary.replace(package)
    print(f"Updated {links_changed} Mega links and {metadata_changed} Mega entries; verified {link_count} links")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--package", type=Path, default=PACKAGE)
    parser.add_argument("--rom", type=Path, default=ROM)
    args = parser.parse_args()
    repair(args.package, args.rom)


if __name__ == "__main__":
    main()
