"""Audit original FF2 treasure metadata and execute its native bit helpers in isolation."""
import argparse
import importlib.util
import json
import struct
import sys
from pathlib import Path

spec = importlib.util.spec_from_file_location("ff2_items", Path(__file__).with_name("Extract-DawnOfSoulsFF2Items.py"))
items = importlib.util.module_from_spec(spec)
spec.loader.exec_module(items)
parser = argparse.ArgumentParser()
parser.add_argument("rom", type=Path)
parser.add_argument("--ewram", type=Path)
parser.add_argument("--pylibs", type=Path)
parser.add_argument("--report", type=Path)
parser.add_argument("--layers", type=Path, help="Native-transformed normal-map layer files")
parser.add_argument("--art", type=Path, help="Original opaque per-placement FF2 chest art catalog")
args = parser.parse_args()
rom = args.rom.read_bytes()
catalog = items.extract(rom)
placements = [item for area in catalog["maps"].values() for item in area]
assert len(placements) == 258 and len({item["id"] for item in placements}) == 258
assert len(catalog["maps"]) == 393 and len(catalog["rewards"]) == 280
assert catalog["maps"]["12"] == []
assert [(x["id"], x["x"], x["y"], x["label"]) for x in catalog["maps"]["13"]] == [(16, 88, 216, "Potion")]
traps = [item for item in placements if item.get("monsterEncounter")]
assert len(traps) == 37 and {item["encounterIndex"] for item in traps} == set(range(37))
for item in placements:
    offset = item["romOffset"]
    kind, x, y = rom[offset], rom[offset + 2], rom[offset + 3]
    subtype, native_id = struct.unpack_from("<HH", rom, offset + 4)
    assert kind == 4 and subtype == 1 and native_id == item["id"]
    assert 0 <= x < 48 and 0 <= y < 48
    assert item["x"] == x * 16 + 8 and item["y"] == y * 16 + 8
    assert item["label"] and item["contents"] == struct.unpack_from("<I", rom, items.CHEST_TABLE + native_id * 4)[0]
for native_id in range(280):
    reward = items.contents(rom, native_id)
    assert reward["nativeKind"] in (1, 2, 4)
    assert reward["label"]
    flags = bytearray([255] * 36)
    assert not items.collected(flags, native_id)
    flags[native_id >> 3] &= ~(1 << (native_id & 7))
    assert items.collected(flags, native_id)
    assert all(not items.collected(flags, other) for other in range(280) if other != native_id)
report = {"mapCount": 393, "placedChests": 258, "rewardEntries": 280,
          "monsterChests": 37, "flagOrder": "lsb-first", "collectedBit": 0}
base = 0x02001F20
if args.ewram:
    ram = args.ewram.read_bytes()
    base = struct.unpack_from("<I", ram, 0x99C)[0]
    assert 0x02000000 <= base <= 0x02040000 - 0x13B0
    flags_at = base - 0x02000000 + items.CHEST_FLAGS_OFFSET
    flags = ram[flags_at:flags_at + 36]
    assert flags == bytes([255] * 36), "Fresh local FF2 capture unexpectedly has collected treasures"
    allocation = struct.unpack_from("<I", ram, 0x1F1C)[0] - 0x02000000
    field = struct.unpack_from("<I", ram, allocation + 16)[0] - 0x02000000
    descriptor = struct.unpack_from("<I", ram, field + 0x15630)[0] - 0x02000000
    map_id = struct.unpack_from("<H", ram, field + 0x14DB6)[0]
    assert struct.unpack_from("<H", ram, descriptor)[0] == map_id == 12
    entity_id = struct.unpack_from("<H", rom, items.MAP_TABLE + map_id * 84 + 0x50)[0]
    expected_pointer, expected_count = struct.unpack_from("<IH", rom, items.ENTITY_TABLE + entity_id * 8)
    assert struct.unpack_from("<I", ram, field + 0xB984)[0] == expected_pointer
    assert struct.unpack_from("<H", ram, descriptor + 0x1E)[0] == expected_count == 2
    report["capture"] = {"globalStateAddress": base, "chestFlagsAddress": base + 0x42C,
                          "mapId": map_id, "matchedEntityCount": expected_count}
paths = [args.pylibs] if args.pylibs else [
    Path(__file__).resolve().parents[1] / "Tools/pylibs"]
for path in paths:
    if path and path.exists():
        sys.path.insert(0, str(path))
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_SP, UC_ARM_REG_LR
machine = Uc(UC_ARCH_ARM, UC_MODE_THUMB)
machine.mem_map(0x08000000, len(rom));machine.mem_write(0x08000000, rom)
machine.mem_map(0x02000000, 0x40000);machine.mem_map(0x03000000, 0x10000)
def native(function, native_id, value=0, limit=1000):
    for register, data in ((UC_ARM_REG_R0, base), (UC_ARM_REG_R1, native_id),
                           (UC_ARM_REG_R2, value), (UC_ARM_REG_SP, 0x03007E00), (UC_ARM_REG_LR, 0x03007F01)):
        machine.reg_write(register, data)
    machine.emu_start(function | 1, 0x03007F00, count=limit)
    return machine.reg_read(UC_ARM_REG_R0)
for native_id in range(280):
    machine.mem_write(base + 0x42C, bytes([255] * 72))
    assert native(0x0814E894, native_id) == 1
    assert native(0x0814D4F0, native_id, 0) == 1
    assert native(0x0814E894, native_id) == 0
    expected = bytearray([255] * 36);expected[native_id >> 3] &= ~(1 << (native_id & 7))
    assert machine.mem_read(base + 0x42C, 36) == expected
    assert machine.mem_read(base + 0x450, 36) == expected
    assert native(0x0814E894, (native_id + 1) % 280) == 1
    assert items.collected(bytes(machine.mem_read(base + 0x42C, 36)), native_id)
report["nativeThumbIdsChecked"] = 280
if args.ewram:
    machine.mem_write(0x02000000, ram)
    global_offset = base - 0x02000000
    game_address = struct.unpack_from("<I", ram, global_offset + 0x139C)[0]
    game_offset = game_address - 0x02000000
    field_address = struct.unpack_from("<I", ram, game_offset + 0xC4)[0]
    assert field_address == 0x02000000 + field
    def query(x, y):
        for register, data in ((UC_ARM_REG_R0, x), (UC_ARM_REG_R1, y), (UC_ARM_REG_R2, 4),
                               (UC_ARM_REG_SP, 0x03007E00), (UC_ARM_REG_LR, 0x03007F01)):
            machine.reg_write(register, data)
        machine.emu_start(0x080DF0DD, 0x03007F00, count=20000)
        return machine.reg_read(UC_ARM_REG_R0)
    checked = 0
    logical_updates = 0
    for map_id in range(items.MAP_COUNT):
        entity_id = struct.unpack_from("<H", rom, items.MAP_TABLE + map_id * 84 + 0x50)[0]
        entity_pointer, entity_count = struct.unpack_from("<IH", rom, items.ENTITY_TABLE + entity_id * 8)
        machine.mem_write(game_address + 0xB2, struct.pack("<H", entity_count))
        machine.mem_write(field_address + 0xB984, struct.pack("<I", entity_pointer))
        for item in catalog["maps"][str(map_id)]:
            assert query(item["tileX"], item["tileY"]) == 0x08000000 + item["romOffset"]
            checked += 1
        assert query(47, 47) == 0
        baseline = bytearray(48 * 48 * 2)
        for item in catalog["maps"][str(map_id)]:
            struct.pack_into("<H", baseline, (item["tileY"] * 48 + item["tileX"]) * 2, 2)
        machine.mem_write(game_address + 0x9C, b"\x00")
        for item in catalog["maps"][str(map_id)]:
            machine.mem_write(field_address + 0x4D70, bytes(baseline))
            machine.mem_write(base + 0x42C, bytes([255] * 36))
            assert native(0x080D5EA8, 0, limit=30000) == 1
            assert machine.mem_read(field_address + 0x4D70, len(baseline)) == baseline
            native(0x0814D4F0, item["id"], 0)
            assert native(0x080D5EA8, 0, limit=30000) == 1
            expected = bytearray(baseline)
            struct.pack_into("<H", expected, (item["tileY"] * 48 + item["tileX"]) * 2, 3)
            assert machine.mem_read(field_address + 0x4D70, len(baseline)) == expected
            logical_updates += 1
    assert checked == 258
    report["nativeLookupPlacementsChecked"] = checked
    assert logical_updates == 258
    report["nativeIndependentLogicalOpenedTilesChecked"] = logical_updates
if args.layers:
    terrain_count = 0
    for map_id in range(1, items.MAP_COUNT):
        tiles = struct.unpack("<2304H", (args.layers / f"ff2_{map_id:03d}-layer0.bin").read_bytes())
        terrain = {(index % 48, index // 48) for index, tile in enumerate(tiles) if tile == 2}
        placed = {(value["tileX"], value["tileY"]) for value in catalog["maps"][str(map_id)]}
        assert terrain == placed, f"Native chest terrain differs from action records on map{map_id}"
        terrain_count += len(terrain)
    assert terrain_count == 258 and not catalog["maps"]["0"]
    report["nativeTerrainChestTilesChecked"] = terrain_count
    report["normalTerrainMapsChecked"] = 392
if args.art:
    from PIL import Image
    art = json.loads(args.art.read_text(encoding="utf-8"))["maps"]
    for map_id, placed in catalog["maps"].items():
        for value in placed:
            pair = art[map_id][str(value["id"])]
            images = []
            for frame in ("closed", "opened"):
                info = pair[frame]
                assert (info["width"], info["height"], info["offsetX"], info["offsetY"]) == (16, 16, -8, -8)
                image = Image.open(args.art.parent / info["file"]).convert("RGBA")
                assert image.size == (16, 16) and image.getchannel("A").getextrema() == (255, 255)
                images.append(image)
            assert images[0].tobytes() != images[1].tobytes(), f"Opened terrain frame did not change chest{value['id']}"
            if args.layers:
                terrain = Image.open(args.layers / f"ff2_{int(map_id):03d}.png").convert("RGBA")
                x, y = value["tileX"] * 16, value["tileY"] * 16
                assert images[0].tobytes() == terrain.crop((x, y, x + 16, y + 16)).tobytes(), f"Closed patch differs from native terrain on map{map_id} chest{value['id']}"
    report["nativeOpaqueChestPatchesChecked"] = 258
if args.report:
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
print("PASS: FF2 393 descriptors, 258 original chest placements, 280 rewards/labels and 37 monster encounters")
print("PASS: FF2 native Thumb getter/setter for all 280 IDs, exact independent available-bit and encounter-bit changes")
if args.ewram:
    print("PASS: fresh offline FF2 global-state pointer, native map12 identity, all258 native lookups and independent native2->3 chest updates")
if args.layers:
    print("PASS: all 258 closed chest terrain tiles match action placements across 392 native-transformed normal maps")
if args.art:
    print("PASS: all 258 original closed/open opaque chest patch pairs and terrain-center anchors")
print("Scope: isolated ROM/captured-RAM audits only; no device, live game or original file writes")
