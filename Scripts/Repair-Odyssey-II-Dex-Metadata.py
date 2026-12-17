"""Repair standard Odyssey II Dex metadata using the bundled National Dex."""

import json
import os
import shutil
from pathlib import Path
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[1]
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_odyssey_ii_demo/v0.1.2/pokemon_odyssey_ii_demo_maps_v0.1.2.zip"
NATIONAL = ROOT / "Assets/app-assets/dex/national_dex.json"
BACKUP = ROOT / "build/odyssey-ii-metadata-original.zip"
SPECIES = "battle_dex/species.json"
FIELDS = ("category", "height", "weight", "description")


def main():
    national = {
        entry["nationalDex"]: entry
        for entry in json.loads(NATIONAL.read_text(encoding="utf-8"))
    }
    with ZipFile(PACKAGE) as archive:
        species = json.loads(archive.read(SPECIES))
        if len(species) != 1151:
            raise ValueError("Unexpected Odyssey II species catalog")
        matched = 0
        changed = 0
        for entry in species:
            reference = national.get(entry.get("nationalDex"))
            if reference is None or entry.get("name", "").casefold() != reference["name"].casefold():
                continue
            matched += 1
            if any(entry.get(field) != reference.get(field) for field in FIELDS):
                for field in FIELDS:
                    entry[field] = reference[field]
                changed += 1
        if matched < 1000:
            raise ValueError("Too few standard species match the National Dex")
        if changed == 0:
            print(f"Odyssey II Dex metadata already repaired for {matched} standard species")
            return
        BACKUP.parent.mkdir(parents=True, exist_ok=True)
        if not BACKUP.exists():
            shutil.copy2(PACKAGE, BACKUP)
        temporary = PACKAGE.with_suffix(".tmp")
        try:
            with ZipFile(temporary, "w") as output:
                for info in archive.infolist():
                    data = archive.read(info.filename)
                    if info.filename == SPECIES:
                        data = json.dumps(species, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
                    output.writestr(info, data)
                output.comment = archive.comment
        except BaseException:
            temporary.unlink(missing_ok=True)
            raise
    os.replace(temporary, PACKAGE)
    print(f"Repaired {changed} Odyssey II species entries; matched {matched} standard species")


if __name__ == "__main__":
    main()
