"""Check TRE Johto wild encounters against the supplied ROM and game catalog."""

import hashlib
import importlib.util
import json
from pathlib import Path
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "Scripts/Extract-Team-Rocket-Dragonsden-Encounters.py"


def row(table, map_id, method, species):
    return next(entry for entry in table[map_id][method]
                if entry["species"] == species)


def main():
    spec = importlib.util.spec_from_file_location("tre_johto_encounters", SOURCE)
    extractor = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(extractor)
    with ZipFile(extractor.ROM_ARCHIVE) as archive:
        rom = archive.read(extractor.ROM_NAME)
    assert hashlib.sha256(rom).hexdigest() == extractor.ROM_SHA256
    with ZipFile(extractor.PACKAGE) as archive:
        assert archive.testzip() is None
        maps = set(json.loads(archive.read("battle_dex/map_dimensions.json")))
        packaged = json.loads(archive.read(extractor.ENTRY))
    with ZipFile(extractor.SPECIES_PACKAGE) as archive:
        species = {entry["id"]: entry["name"]
                   for entry in json.loads(archive.read("battle_dex/species.json"))}
    recovered, ambiguous = extractor.extract(rom, maps, set(species))
    assert packaged == recovered
    assert len(packaged) == 377
    assert sum(map(len, packaged.values())) == 640
    assert set(ambiguous) == {"51:106/land", "2:27/fishing"}
    assert "51:106" not in packaged
    assert "fishing" not in packaged["2:27"]
    assert set(packaged["2:17"]) == {"land", "water", "fishing"}
    assert row(packaged, "2:17", "land", 161) == {
        "species": 161, "minLevel": 2, "maxLevel": 4, "chance": 31}
    assert species[161] == "Sentret"
    assert species[16] == "Pidgey"
    assert row(packaged, "2:17", "land", 16)["chance"] == 30
    assert species[72] == "Tentacool"
    assert row(packaged, "2:17", "water", 72)["chance"] == 61
    assert species[129] == "Magikarp"
    assert row(packaged, "2:17", "fishing", 129)["chance"] == 40
    assert "fishing" in packaged["1:23"] and "land" in packaged["1:23"]
    assert row(packaged, "1:23", "land", 43)["chance"] == 25
    assert "fishing" in packaged["2:23"] and "water" in packaged["2:23"]
    for map_id, methods in packaged.items():
        assert map_id in maps
        for entries in methods.values():
            assert entries
            assert sum(entry["chance"] for entry in entries) == 100
            assert all(entry["chance"] > 0 for entry in entries)
            assert all(species.get(entry["species"]) for entry in entries)
    print("TRE Johto wild encounters: 377 maps, 640 unambiguous methods, "
          "Sentret/land/water/fishing fixtures and species IDs verified")


if __name__ == "__main__":
    main()
