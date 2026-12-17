"""Add Crystal Awakening's native evolution links to its existing map package."""

import hashlib
import json
import re
import shutil
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "build/crystal-awakening-reference/pokezelda-main"
ROM = ROOT / "build/issues/crystal-game.gbc"
PACKAGE = ROOT / "Maps/GBC/pokemon/pokemon_crystal_awakening/v1.2.8/pokemon_crystal_awakening_maps_v1.2.8.zip"
WORK = ROOT / "build/pokemon-qol-20261010"


def parse_evolutions():
    symbols = re.findall(r"^\s*const (\w+)", (SOURCE / "constants/pokemon_constants.asm").read_text(), re.M)[:251]
    assert len(symbols) == len(set(symbols)) == 251
    species = {symbol: number for number, symbol in enumerate(symbols, 1)}
    text = (SOURCE / "data/pokemon/evos_attacks.asm").read_text()
    sections = re.split(r"^(\w+)EvosAttacks:\s*$", text, flags=re.M)
    found = {}
    for name, body in zip(sections[1::2], sections[2::2]):
        links = []
        for line in body.splitlines():
            line = line.partition(";")[0].strip()
            if re.match(r"^db\s+0\s*$", line):
                break
            match = re.match(r"^db\s+(EVOLVE_\w+)\s*,\s*(.+)$", line)
            if not match:
                continue
            method = match[1]
            fields = [part.strip() for part in match[2].split(",")]
            target = fields[-1]
            assert target in species, (name, line)
            if method == "EVOLVE_LEVEL":
                label, parameter = "Level", fields[0]
            elif method == "EVOLVE_ITEM":
                label, parameter = "Item", fields[0].replace("_", " ").title()
            elif method == "EVOLVE_TRADE":
                label, parameter = "Trade", "" if fields[0] == "-1" else fields[0].replace("_", " ").title()
            elif method == "EVOLVE_HAPPINESS":
                label = "Friendship"
                parameter = {"TR_ANYTIME": "Any time", "TR_MORNDAY": "Day", "TR_NITE": "Night"}[fields[0]]
            elif method == "EVOLVE_STAT":
                label = "Level"
                comparison = {"ATK_GT_DEF": "Attack > Defense", "ATK_LT_DEF": "Attack < Defense", "ATK_EQ_DEF": "Attack = Defense"}[fields[1]]
                parameter = f"{fields[0]}, {comparison}"
            else:
                raise ValueError((name, line))
            links.append((species[target], label, parameter))
        found[name.upper().replace("_", "")] = links
    assert {symbol.replace("_", "") for symbol in symbols} == set(found)
    return symbols, found


def main():
    WORK.mkdir(parents=True, exist_ok=True)
    prior_proof = json.loads((ROOT / "build/checklist-work-20261007/crystal-dex-extraction-proof.json").read_text())
    rom_md5 = hashlib.md5(ROM.read_bytes()).hexdigest()
    assert rom_md5 == prior_proof["romMd5"], "Crystal ROM differs from the previously verified native Dex source"
    symbols, found = parse_evolutions()
    with zipfile.ZipFile(PACKAGE) as archive:
        entries = [(info, archive.read(info.filename)) for info in archive.infolist()]
    original = dict((info.filename, data) for info, data in entries)
    records = json.loads(original["battle_dex/species.json"])
    by_id = {record["id"]: record for record in records}
    assert len(by_id) == 251 and set(by_id) == set(range(1, 252))
    link_count = 0
    for number, symbol in enumerate(symbols, 1):
        links = []
        for target, method, parameter in found[symbol.replace("_", "")]:
            links.append({"number": by_id[target]["nationalDex"], "name": by_id[target]["name"],
                          "method": method, "parameter": parameter})
        by_id[number]["evolutions"] = links
        link_count += len(links)
    assert link_count > 100
    replacement = json.dumps(records, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
    backup = WORK / "crystal-map-before-evolutions.zip"
    if not backup.exists():
        shutil.copy2(PACKAGE, backup)
    updated = PACKAGE.with_suffix(".updated.zip")
    with zipfile.ZipFile(updated, "w") as archive:
        for info, data in entries:
            archive.writestr(info, replacement if info.filename == "battle_dex/species.json" else data)
    with zipfile.ZipFile(updated) as archive:
        assert archive.testzip() is None
        assert json.loads(archive.read("battle_dex/species.json"))[0]["evolutions"][0]["name"] == "Ivysaur"
        for name, data in original.items():
            if name != "battle_dex/species.json":
                assert archive.read(name) == data, name
    updated.replace(PACKAGE)
    report = {"romMd5": rom_md5, "nativeSpecies": len(records), "nativeEvolutionLinks": link_count,
              "packageSha256": hashlib.sha256(PACKAGE.read_bytes()).hexdigest()}
    (WORK / "crystal-evolutions.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
