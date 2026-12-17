"""Audit FF1 sprite coverage against native actor resources and captured frame pointers."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path

from PIL import Image

root = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("sprites", root / "Extract-DawnOfSoulsSprites.py")
sprites = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sprites)
parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("sprites", type=Path)
parser.add_argument("--ewram", type=Path)
parser.add_argument("--report", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
catalog = json.loads((args.sprites / "catalog.json").read_text())
assert catalog["romSha256"] == hashlib.sha256(rom).hexdigest()
assert set(catalog["sprites"]) == {str(n) for n in range(sprites.SPRITE_COUNT)}
frames = 0
for sprite_id in range(sprites.SPRITE_COUNT):
    shape, graphics, colors = sprites.sprite_resource(rom, sprite_id)
    expected = sprites.frame_offsets(rom, shape)
    record = catalog["sprites"][str(sprite_id)]
    assert set(record["frames"]) == {f"{offset + 0x08000000:08x}" for offset in expected}
    for address, frame in record["frames"].items():
        image = Image.open(args.sprites / frame["file"])
        assert image.mode == "RGBA" and image.size == (frame["width"], frame["height"])
        pieces = sprites.frame_pieces(rom, int(address, 16) - 0x08000000)
        if pieces:
            assert frame["offsetX"] == min(p["x"] for p in pieces)
            assert frame["offsetY"] == min(p["y"] for p in pieces)
            assert frame["width"] == max(p["x"] + p["width"] for p in pieces) - frame["offsetX"]
            assert frame["height"] == max(p["y"] + p["height"] for p in pieces) - frame["offsetY"]
        alpha_colors = image.getchannel("A").getcolors(3)
        assert alpha_colors is not None and {value for count, value in alpha_colors} <= {0, 255}
        frames += 1
chest = catalog["objects"]["chest"]
assert chest["shapeAddress"] == "085b9eb4" and len(chest["frames"]) == 4
assert chest["frames"]["085b9ec8"]["index"] == 0
assert chest["frames"]["085b9ed2"]["index"] == 1
for frame in chest["frames"].values():
    image = Image.open(args.sprites / frame["file"])
    assert image.size == (16, 16) and (frame["offsetX"], frame["offsetY"]) == (-8, -8)
spawn_count = 0
for map_id in range(sprites.maps.MAP_COUNT):
    for feature in sprites.maps.map_features(rom, map_id):
        if feature["type"] == 2:
            assert str(feature["spriteId"]) in catalog["sprites"]
            spawn_count += 1
report = {"romSha256": catalog["romSha256"], "sprites": sprites.SPRITE_COUNT,
          "frames": frames, "chestFrames": len(chest["frames"]), "coveredActorSpawns": spawn_count}
if args.ewram:
    ram = args.ewram.read_bytes()
    field = struct.unpack_from("<I", ram, 0x1F1C)[0] - 0x02000000 + 16
    actors = []
    for slot in range(38):
        actor = field + 0x90EC + slot * 0xAC
        flags = struct.unpack_from("<H", ram, actor + 0x88)[0]
        if not flags & 1:
            continue
        sprite_id = ram[actor]
        address = f"{struct.unpack_from('<I', ram, actor + 0x1C)[0]:08x}"
        assert address in catalog["sprites"][str(sprite_id)]["frames"], f"Missing live actor {slot} frame {address}"
        actors.append({"slot": slot, "spriteId": sprite_id, "frame": address})
    player = field + 0x9050
    player_id = ram[player]
    player_address = f"{struct.unpack_from('<I', ram, player + 0x1C)[0]:08x}"
    assert player_address in catalog["sprites"][str(player_id)]["frames"], "Missing live player frame"
    report["liveActors"] = actors
    report["livePlayer"] = {"spriteId": player_id, "frame": player_address}
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n")
print(f"PASS: {sprites.SPRITE_COUNT} field sprites, {frames} frame variants, {spawn_count} native actor spawns")
if args.ewram:
    print(f"PASS: all {len(actors)} active captured NPC frames and player {player_id}/{player_address}")
