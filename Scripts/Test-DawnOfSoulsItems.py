"""Check native FF1 chest extraction and collection flags against ROM and RAM."""
import argparse
import importlib.util
import struct
from pathlib import Path

spec = importlib.util.spec_from_file_location("items", Path(__file__).with_name("Extract-DawnOfSoulsItems.py"))
items = importlib.util.module_from_spec(spec)
spec.loader.exec_module(items)
parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("--ewram", type=Path)
args = parser.parse_args()
rom = args.rom.read_bytes()
catalog = items.extract(rom)
placements = [item for area in catalog["maps"].values() for item in area]
assert len(placements) == 253
assert len({item["id"] for item in placements}) == 243
assert catalog["maps"]["58"] == [], "Cornelia has no native chest placements"
assert [(x["id"], x["x"], x["y"], x["label"]) for x in catalog["maps"]["31"][:2]] == [
    (0, 200, 152, "Tent"), (1, 216, 152, "Potion")]
for item in placements:
    kind, chest_id, tile_x, tile_y = struct.unpack_from("<HHhh", rom, item["romOffset"])
    assert kind == 3 and chest_id == item["id"]
    assert item["x"] == tile_x * 16 + 8 and item["y"] == tile_y * 16 + 8
    assert item["contents"] == struct.unpack_from("<I", rom, items.CHEST_TABLE + chest_id * 4)[0]
    assert item["label"]
for chest_id in range(256):
    value = items.contents(rom, chest_id)
    if not value["label"]:
        assert value["contents"] == 0x80000000
        assert chest_id not in {item["id"] for item in placements}
    flags = bytearray(32)
    assert not items.collected(flags, chest_id)
    flags[chest_id >> 3] = 1 << (chest_id & 7)
    assert items.collected(flags, chest_id)
    assert all(not items.collected(flags, other) for other in range(256) if other != chest_id)
    flags[chest_id >> 3] = 0
    assert not items.collected(flags, chest_id)
soc_placements = [item for area in catalog["socMaps"].values() for item in area]
assert len(soc_placements) == 262
assert len(catalog["socMaps"]) == 77
assert [(x["id"], x["x"], x["y"], x["mode"]) for x in catalog["socMaps"]["136"]] == [
    (0x8000, 104, 232, 0), (0x8001, 184, 232, 0)]
reward_offsets = set()
for dungeon, (floor_count, capacity) in enumerate(zip((5, 10, 20, 40), (4, 5, 10, 10))):
    floors = catalog["socFloors"][str(dungeon)]
    assert len(floors) == floor_count
    table = struct.unpack_from("<I", rom, 0x2187F8 + dungeon * 12 + 8)[0] - 0x08000000
    for floor, rewards in enumerate(floors):
        pointer = struct.unpack_from("<I", rom, table + floor * 4)[0]
        assert len(rewards) == (capacity if pointer else 0)
        for ordinal, reward in enumerate(rewards):
            offset = pointer - 0x08000000 + ordinal * 4
            reward_offsets.add(offset)
            assert reward["contents"] == struct.unpack_from("<I", rom, offset)[0]
            assert reward["label"]
assert reward_offsets == set(range(0x21C3BC, 0x21CCE4, 4)), "SOC reward banks omit or duplicate native entries"
for item in soc_placements:
    x, y, mode, zero = rom[item["romOffset"]:item["romOffset"] + 4]
    assert item["x"] == x * 16 + 8 and item["y"] == y * 16 + 8
    assert mode == item["mode"] and zero == 0
if args.ewram:
    ram = args.ewram.read_bytes()
    flags = ram[items.CHEST_FLAGS_ADDRESS - 0x02000000:items.CHEST_FLAGS_ADDRESS - 0x02000000 + 32]
    assert len(flags) == 32
    for item in placements:
        assert items.collected(flags, item["id"]) == bool(flags[item["id"] >> 3] & (1 << (item["id"] & 7)))
print("PASS: 253 original placements, 256 ROM contents/labels, independent LSB-first collection bits, empty Cornelia chest list")
print("PASS: 262 Soul of Chaos placements, all 586 native rewards, 5/10/20/40 floor banks")
