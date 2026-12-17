"""Fill missing Eclat Pourpre shiny portraits without replacing ROM artwork."""

import io
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


ROOT = Path(__file__).resolve().parents[1]
TARGET = ROOT / "Maps/GBA/pokemon/pokemon_eclat_pourpre/v2.0.1/pokemon_eclat_pourpre_maps_v2.0.1.zip"
GAIA = ROOT / "Maps/GBA/pokemon/pokemon_gaia/v3.2/pokemon_gaia_maps_v3.2.zip"
ELITE_REDUX = ROOT / "Maps/GBA/pokemon/pokemon_elite_redux/v2.65-beta2/pokemon_elite_redux_maps_v2.65-beta2.zip"


def main():
    with ZipFile(TARGET) as current, ZipFile(GAIA) as gaia, ZipFile(ELITE_REDUX) as elite:
        species = json.loads(current.read("battle_dex/species.json"))
        current_names = set(current.namelist())
        gaia_names = set(gaia.namelist())
        elite_names = set(elite.namelist())
        replacements = {}
        for entry in species:
            target_name = f"battle_dex/shiny/{entry['id']}.png"
            if target_name in current_names:
                continue
            number = entry["nationalDex"]
            if number < 1:
                continue
            source_name = f"battle_dex/shiny/{number}.png"
            source = gaia if source_name in gaia_names else elite
            if source is elite and source_name not in elite_names:
                raise ValueError(f"Missing shiny portrait for {entry['name']} ({number})")
            replacements[target_name] = source.read(source_name)
        if any(f"battle_dex/shiny/{entry['id']}.png" not in current_names
               and f"battle_dex/shiny/{entry['id']}.png" not in replacements
               for entry in species):
            raise ValueError("Every named species must have a shiny portrait")
        if not replacements:
            print("All shiny portraits are already present")
            return
        output = io.BytesIO()
        with ZipFile(output, "w", ZIP_DEFLATED, compresslevel=7) as updated:
            for item in current.infolist():
                if item.filename not in replacements:
                    updated.writestr(item, current.read(item.filename))
            for name, artwork in replacements.items():
                updated.writestr(name, artwork)
    temporary = TARGET.with_suffix(".updated.zip")
    temporary.write_bytes(output.getvalue())
    with ZipFile(temporary) as check:
        for name in replacements:
            if check.read(name) != replacements[name]:
                raise ValueError(f"Could not verify {name}")
    temporary.replace(TARGET)
    print(f"Filled {len(replacements)} missing shiny portraits by National Dex species")


if __name__ == "__main__":
    main()
