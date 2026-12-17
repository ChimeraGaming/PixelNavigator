"""Verify staged Dawn of Souls file integrity and native map variants."""
import argparse
import hashlib
import json
import struct
from pathlib import Path
from PIL import Image

parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("stage", type=Path)
parser.add_argument("--base-stage", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
manifest = json.loads((args.stage / "atlas-manifest.json").read_text())
assert manifest["romSha256"] == hashlib.sha256(rom).hexdigest()
entries = json.loads((args.stage / "bundle-entries.json").read_text())
assert len(entries) == len(set(entries)) and set(entries) == set(manifest["files"]) | {"atlas-manifest.json"}
for filename, expected in manifest["files"].items():
    path = (args.stage / filename).resolve()
    assert path.is_relative_to(args.stage.resolve())
    assert hashlib.sha256(path.read_bytes()).hexdigest() == expected, filename
maps = json.loads((args.stage / "maps/catalog.json").read_text())["maps"]
assert len(maps) == 212 and maps["0"]["name"] == "World Map" and maps["58"]["name"] == "Cornelia"
assert maps["1"]["name"] == "Cavern of Earth B1" and maps["78"]["name"] == "Citadel of Trials 2F"
alternates = 0
for map_id, record in maps.items():
    mode = struct.unpack_from("<I", rom, 0x21F274 + int(map_id) * 32 + 8)[0]
    assert record["nativeMode"] == mode
    assert record["name"] and "\n" not in record["name"]
    base = Image.open(args.stage / "maps" / record["file"])
    assert base.size == (record["width"], record["height"])
    if mode == 1:
        alternate = Image.open(args.stage / "maps" / record["alternateFile"])
        assert alternate.size == base.size
        alternates += 1
    else:
        assert "alternateFile" not in record
assert alternates == 125
assert set(maps["0"]["variantFiles"]) == {"beforeBridge", "bridgeBuilt", "canalOpen"}
for file in maps["0"]["variantFiles"].values():
    assert Image.open(args.stage / "maps" / file).size == (4080, 4080)
foregrounds = set()
if any("foregroundFile" in record for record in maps.values()):
    for map_id, record in maps.items():
        references = [record["foregroundFile"]]
        assert ("alternateForegroundFile" in record) == (record["nativeMode"] == 1)
        if "alternateForegroundFile" in record:
            references.append(record["alternateForegroundFile"])
        if map_id == "0":
            assert set(record["variantForegroundFiles"]) == {"beforeBridge", "bridgeBuilt", "canalOpen"}
            references.extend(record["variantForegroundFiles"].values())
        else:
            assert "variantForegroundFiles" not in record
        for name in references:
            assert name.startswith("foreground/") and "maps/" + name in manifest["files"]
            with Image.open(args.stage / "maps" / name) as image:
                assert image.mode == "RGBA" and image.size == (record["width"], record["height"])
                image.verify()
            foregrounds.add("maps/" + name)
    assert len(foregrounds) == 339
if args.base_stage:
    old_entries = json.loads((args.base_stage / "bundle-entries.json").read_text())
    assert set(old_entries).issubset(entries)
    assert set(entries) - set(old_entries) == foregrounds
    changed = {name for name in old_entries
               if (args.stage / name).read_bytes() != (args.base_stage / name).read_bytes()}
    assert changed == {"maps/catalog.json", "atlas-manifest.json"}, changed
    old_maps = json.loads((args.base_stage / "maps/catalog.json").read_text())["maps"]
    fields = {"foregroundFile", "alternateForegroundFile", "variantForegroundFiles"}
    for map_id, record in maps.items():
        assert {key: value for key, value in record.items() if key not in fields} == old_maps[map_id]
    print(f"PASS: {len(old_entries) - len(changed)} old assets byte-identical; only map/atlas metadata changed; {len(foregrounds)} native foregrounds added")

doors = json.loads((args.stage / "doors/catalog.json").read_text())
assert sum(map(len, doors["maps"].values())) == 410 and len(doors["tilesets"]) == 41
items = json.loads((args.stage / "items/catalog.json").read_text())
assert items["romSha256"] == manifest["romSha256"]
sprites = json.loads((args.stage / "sprites/catalog.json").read_text())
assert len(sprites["sprites"]) == 200 and len(sprites["objects"]["chest"]["frames"]) == 4
print(f"PASS: {len(entries)} manifested assets, 212 native map names, 125 alternate terrain banks, 200 sprites, original chest frames and 410 authored doors")
