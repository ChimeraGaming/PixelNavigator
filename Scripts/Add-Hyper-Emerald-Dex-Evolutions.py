"""Recover Hyper Emerald evolution links from the supported ROM's native table."""

import hashlib
import json
import shutil
import struct
import zipfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "build/hyper-menu-reference/hyper-emerald-v5.7-en-qol-v1.2.gba"
PACKAGE = ROOT / "Maps/GBA/pokemon/pokemon_hyper_emerald/v5.7-en-qol-1.2/pokemon_hyper_emerald_maps_v5.7-en-qol-1.2.zip"
WORK = ROOT / "build/pokemon-qol-20261010"
SLOTS = 5
SLOT_BYTES = 8
SPECIES_BYTES = SLOTS * SLOT_BYTES


def find_table(rom):
    first = struct.pack("<HHH", 4, 16, 2)
    second = struct.pack("<HHH", 4, 32, 3)
    fourth = struct.pack("<HHH", 4, 16, 5)
    candidates = []
    at = 0
    while (at := rom.find(first, at)) >= 0:
        if rom[at + SPECIES_BYTES:at + SPECIES_BYTES + 6] == second and \
                rom[at + SPECIES_BYTES * 3:at + SPECIES_BYTES * 3 + 6] == fourth:
            candidates.append(at - SPECIES_BYTES)
        at += 1
    assert len(candidates) == 1, candidates
    table = candidates[0]
    assert rom[table:table + SPECIES_BYTES] == bytes(SPECIES_BYTES)
    return table


def method_label(method, parameter):
    if method == 4:
        return "Level", str(parameter)
    if method in (1, 2, 3):
        return "Friendship", {1: "", 2: "Day", 3: "Night"}[method]
    if method in (5, 6):
        return "Trade", ""
    if method == 7:
        return "Item", ""
    if method == 15:
        return "Beauty", str(parameter)
    return "Special", ""


def main():
    WORK.mkdir(parents=True, exist_ok=True)
    rom = ROM.read_bytes()
    backup = WORK / "hyper-emerald-map-before-evolutions.zip"
    source = backup if backup.exists() else PACKAGE
    with zipfile.ZipFile(source) as archive:
        entries = [(info, archive.read(info.filename)) for info in archive.infolist()]
    original = dict((info.filename, data) for info, data in entries)
    report = json.loads(original["battle_dex/extraction_report.json"])
    rom_md5 = hashlib.md5(rom).hexdigest()
    assert rom_md5 == report["dexMetadataRepair"]["romMd5"]
    records = json.loads(original["battle_dex/species.json"])
    by_id = {record["id"]: record for record in records}
    assert len(by_id) == len(records) == 1196
    assert not any("evolutions" in record for record in records), "The authored catalog already has evolution data"
    table = find_table(rom)
    methods = Counter()
    omitted = []
    recovered = 0
    for source, record in by_id.items():
        links = []
        for slot in range(SLOTS):
            method, parameter, target, extra = struct.unpack_from(
                "<HHHH", rom, table + source * SPECIES_BYTES + slot * SLOT_BYTES)
            if method == 0:
                continue
            if method > 255 or extra != 0 or target not in by_id:
                omitted.append({"species": source, "slot": slot, "method": method,
                                "parameter": parameter, "target": target, "extra": extra})
                continue
            destination = by_id[target]
            number = destination.get("nationalDex") or destination.get("nativeDexNumber") or target
            label, condition = method_label(method, parameter)
            links.append({"number": number, "name": destination["name"],
                          "method": label, "parameter": condition})
            methods[method] += 1
            recovered += 1
        record["evolutions"] = links
    assert recovered > 600 and len(omitted) < 20, (recovered, omitted)
    replacement = json.dumps(records, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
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
    proof = {"romMd5": rom_md5, "nativeTableOffset": table, "nativeSpecies": len(records),
             "nativeEvolutionLinks": recovered, "methodCounts": dict(sorted(methods.items())),
             "unresolvedLinks": omitted, "packageSha256": hashlib.sha256(PACKAGE.read_bytes()).hexdigest()}
    (WORK / "hyper-emerald-evolutions.json").write_text(json.dumps(proof, indent=2) + "\n")
    print(json.dumps({key: proof[key] for key in ("romMd5", "nativeTableOffset", "nativeSpecies", "nativeEvolutionLinks", "unresolvedLinks")}, indent=2))


if __name__ == "__main__":
    main()
