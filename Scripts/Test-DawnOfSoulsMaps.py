"""Audit Dawn of Souls base maps against the ROM and an optional live RAM capture."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path

spec = importlib.util.spec_from_file_location("dawn", Path(__file__).with_name("Extract-DawnOfSoulsMaps.py"))
dawn = importlib.util.module_from_spec(spec)
spec.loader.exec_module(dawn)
parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("--ewram", type=Path)
parser.add_argument("--report", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
expected = "05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2"
assert hashlib.sha256(rom).hexdigest() == expected, "Unexpected Mod of Balance ROM"
report = {"romSha256": expected, "baseMapCount": dawn.MAP_COUNT, "maps": []}
for map_id in range(dawn.MAP_COUNT):
    offset = dawn.pointer(rom, dawn.MAP_RECORDS + map_id * dawn.MAP_RECORD_SIZE)
    raw = dawn.decompress(rom, offset)
    width, height = struct.unpack_from("<HH", raw, 4)
    assert len(raw) == ((8 + width * height * 2 + 3) & ~3)
    image = dawn.render_map(rom, map_id)
    assert image.size == (width * 16, height * 16)
    features = dawn.map_features(rom, map_id)
    report["maps"].append({"id": map_id, "width": width, "height": height,
                           "features": len(features), "layoutSha256": hashlib.sha256(raw).hexdigest()})
assert report["maps"][58]["width"] == 49 and report["maps"][58]["height"] == 38
assert report["maps"][0]["width"] == 255 and report["maps"][0]["height"] == 255
assert dawn.pointer(rom, dawn.MAP_RECORDS) != dawn.pointer(rom, dawn.MAP_RECORDS + 58 * 32)
for bad_id in (-1, dawn.MAP_COUNT):
    try:
        dawn.render_map(rom, bad_id)
    except ValueError:
        pass
    else:
        raise AssertionError("Out-of-range map ID accepted")
if args.ewram:
    ram = args.ewram.read_bytes()
    word = lambda offset: struct.unpack_from("<I", ram, offset)[0]
    root = word(0x1F1C) - 0x02000000 + 16
    scene = root + 0xBE0
    map_id = word(0x1F20)
    assert word(scene + 12) == map_id, "RAM map transition was incomplete"
    offset = dawn.pointer(rom, dawn.MAP_RECORDS + map_id * 32)
    assert word(scene + 20) == 0x08000000 + offset, "Native ROM layout pointer differs"
    decoded = dawn.decompress(rom, offset)
    live_offset = word(scene + 24) - 0x02000000
    assert ram[live_offset:live_offset + len(decoded)] == decoded, "ROM layout differs from native loaded map"
    actors = []
    for feature in dawn.map_features(rom, map_id):
        if feature["type"] != 2:
            continue
        slot = feature["slot"]
        actor = root + 0x90EC + slot * 0xAC
        flags = struct.unpack_from("<H", ram, actor + 0x88)[0]
        if not flags & 1:
            continue
        x, y = struct.unpack_from("<hh", ram, 0x1F44 + slot * 8)
        assert ram[actor] == feature["spriteId"], "Live actor sprite differs from native spawn record"
        actors.append({"slot": slot, "spriteId": ram[actor], "x": x, "y": y,
                       "flags": flags, "framePointer": word(actor + 0x1C)})
    report["live"] = {"mapId": map_id, "matchedLayoutBytes": len(decoded),
                      "player": list(struct.unpack_from("<hh", ram, 0x1F28)),
                      "actors": actors, "captureSha256": hashlib.sha256(ram).hexdigest()}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(f"PASS: {dawn.MAP_COUNT} base layouts, graphics bounds, feature lists and separate world/town records")
if "live" in report:
    print(f"PASS: live map {map_id}, {len(decoded)} identical layout bytes, {len(actors)} active NPC records")
