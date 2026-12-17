"""Summarize encounter tables and native Dex links for supported Pokemon packages."""

import json
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parents[2]
groups = {group["game"]: group for group in json.loads((root / "Scripts/bundled-maps.json").read_text())}
inventory = root / "build/audit-inventory/pokemon-device-inventory.json"
if inventory.exists():
    games = [profile["id"] for profile in json.loads(inventory.read_text())["profiles"]]
else:
    games = sorted({name for name in groups if name.startswith("pokemon_") or name == "mariomon"}
                   | {folder.name for folder in (root / "Assets/app-assets/games").iterdir()
                      if folder.is_dir() and (folder.name.startswith("pokemon_") or folder.name == "mariomon")})


def package_data(game):
    data = {}
    folder = root / "Assets/app-assets/games" / game
    if folder.exists():
        for path in folder.rglob("*.json"):
            data[path.relative_to(folder).as_posix()] = path.read_bytes()
    group = groups.get(game)
    if group:
        pending = {entry for entry in group["entries"] if entry.endswith(".json")}
        for name in group["archives"]:
            with zipfile.ZipFile(root / name) as archive:
                for entry in sorted(pending.intersection(archive.namelist())):
                    data[entry] = archive.read(entry)
                    pending.remove(entry)
    return data


def encounter_ids(value, crystal=False):
    ids = []
    def visit(item):
        if isinstance(item, dict):
            species = item.get("id") if crystal and "level" in item else item.get("species")
            if isinstance(species, int):
                ids.append(species)
            for child in item.values():
                visit(child)
        elif isinstance(item, list):
            for child in item:
                visit(child)
    visit(value)
    return ids


report = {}
for game in games:
    data = package_data(game)
    encounters = []
    ids = []
    for path, raw in data.items():
        if path.endswith("wild_encounters.json") or path == "maps/encounters.json":
            value = json.loads(raw)
            found = encounter_ids(value, path == "maps/encounters.json")
            encounters.append((path, len(raw), len(found), sorted(set(found))))
            ids.extend(found)
    raw_species = data.get("battle_dex/species.json")
    catalog = json.loads(raw_species) if raw_species else []
    catalog_ids = {entry["id"] for entry in catalog if isinstance(entry, dict) and isinstance(entry.get("id"), int)}
    missing = sorted(set(ids) - catalog_ids)
    report[game] = {"encounterFiles": [{"path": p, "bytes": n, "slots": count}
                                       for p, n, count, _ in encounters],
                    "encounterSpecies": sorted(set(ids)), "catalogSpecies": len(catalog_ids),
                    "missingCatalogSpecies": missing}
    summary = ", ".join(f"{p}:{n}B/{count} slots" for p, n, count, _ in encounters) or "none"
    print(f"{game}\tencounters={summary}\tspecies={len(catalog_ids)}\tmissing={len(missing)} {missing[:10]}")

output = root / "build/pokemon-qol-20261010/asset-coverage.json"
output.parent.mkdir(parents=True, exist_ok=True)
output.write_text(json.dumps(report, indent=2) + "\n")
