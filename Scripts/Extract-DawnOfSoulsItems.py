"""Extract native FF1 chest placements, contents, labels and collection bit rules."""
from __future__ import annotations
import argparse
import hashlib
import importlib.util
import json
import struct
import unicodedata
from pathlib import Path

MAP_COUNT = 212
CHEST_TABLE = 0x217FB4
CHEST_COUNT = 256
CHEST_FLAGS_ADDRESS = 0x02002074
NAME_TABLES = (0x19E650, 0x19E80C, 0x19EA1C, 0x19ED28)
NAME_COUNTS = (38, 44, 65, 71)
ROM_SHA256 = "05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2"


def collected(flags: bytes, chest_id: int) -> bool:
    if not 0 <= chest_id < CHEST_COUNT or len(flags) != 32:
        raise ValueError("Expected 256 native chest flags and an ID from 0 to 255")
    return bool(flags[chest_id >> 3] & (1 << (chest_id & 7)))


def item_name(rom: bytes, kind: int, index: int) -> str:
    if not 0 <= kind <= 3 or not 0 <= index < NAME_COUNTS[kind]:
        raise ValueError(f"Invalid native item: {kind}/{index}")
    pointer = struct.unpack_from("<I", rom, NAME_TABLES[kind] + index * 12)[0]
    offset = pointer - 0x08000000
    if not 0 <= offset < len(rom):
        raise ValueError("Invalid native item name pointer")
    end = rom.index(0, offset, min(offset + 512, len(rom)))
    raw = rom[offset:end]
    # The first Shift-JIS glyph is a game-specific equipment/item icon.
    if len(raw) >= 2 and raw[0] == 0x87:
        raw = raw[2:]
    return unicodedata.normalize("NFKC", raw.decode("cp932")).strip()


def contents(rom: bytes, chest_id: int) -> dict:
    if not 0 <= chest_id < CHEST_COUNT:
        raise ValueError("Invalid native chest ID")
    value = struct.unpack_from("<I", rom, CHEST_TABLE + chest_id * 4)[0]
    return decode_contents(rom, value)


def decode_contents(rom: bytes, value: int) -> dict:
    if value & 0x80000000:
        kind, index = value & 255, (value >> 8) & 255
        return {"kind": "item", "itemType": kind, "itemId": index,
                "contents": value, "label": item_name(rom, kind, index)}
    return {"kind": "gil", "amount": value, "contents": value,
            "label": f"{value:,} Gil"}


def extract(rom: bytes) -> dict:
    if hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("This extractor requires the verified Mod of Balance 2.2 Enhanced ROM")
    spec = importlib.util.spec_from_file_location("dawn_maps", Path(__file__).with_name("Extract-DawnOfSoulsMaps.py"))
    maps = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(maps)
    areas = {}
    for map_id in range(MAP_COUNT):
        items = []
        for feature in maps.map_features(rom, map_id):
            if feature["type"] != 3:
                continue
            raw = bytes.fromhex(feature["raw"])
            _, chest_id, x, y = struct.unpack("<HHhh", raw)
            item = {"id": chest_id, "x": x * 16 + 8, "y": y * 16 + 8,
                    "tileX": x, "tileY": y, "source": "chest",
                    "romOffset": feature["romOffset"]}
            item.update(contents(rom, chest_id))
            items.append(item)
        areas[str(map_id)] = items
    soc_maps = {}
    for map_id in range(135, MAP_COUNT):
        record = 0x217E08 + map_id * 12
        count = rom[record + 2]
        if count > 16:
            raise ValueError("Soul of Chaos chest mask exceeds 16 bits")
        pointer = struct.unpack_from("<I", rom, record + 8)[0]
        if count and not 0x08000000 <= pointer < 0x08000000 + len(rom):
            raise ValueError("Invalid Soul of Chaos placement pointer")
        entries = []
        for ordinal in range(count):
            offset = pointer - 0x08000000 + ordinal * 4
            x, y, mode, reserved = rom[offset:offset + 4]
            if mode not in (0, 1) or reserved:
                raise ValueError("Invalid Soul of Chaos chest placement")
            entries.append({"id": 0x8000 | ordinal, "ordinal": ordinal,
                            "x": x * 16 + 8, "y": y * 16 + 8,
                            "mode": mode, "source": "soc", "romOffset": offset})
        soc_maps[str(map_id)] = entries
    soc_floors = {}
    for dungeon, (floor_count, capacity) in enumerate(zip((5, 10, 20, 40), (4, 5, 10, 10))):
        pointer = struct.unpack_from("<I", rom, 0x2187F8 + dungeon * 12 + 8)[0] - 0x08000000
        floors = []
        for floor in range(floor_count):
            data_pointer = struct.unpack_from("<I", rom, pointer + floor * 4)[0]
            if not data_pointer:
                floors.append([])
                continue
            offset = data_pointer - 0x08000000
            if not 0x21C3BC <= offset < offset + capacity * 4 <= 0x21CCE4:
                raise ValueError("Invalid Soul of Chaos contents bank")
            floors.append([decode_contents(rom, struct.unpack_from("<I", rom, offset + ordinal * 4)[0])
                           for ordinal in range(capacity)])
        soc_floors[str(dungeon)] = floors
    return {"romSha256": ROM_SHA256, "flagAddress": CHEST_FLAGS_ADDRESS,
            "flagBytes": 32, "flagOrder": "lsb-first",
            "chestClosedFrame": "085b9ec8", "chestOpenedFrame": "085b9ed2",
            "maps": areas, "socMaps": soc_maps, "socFloors": soc_floors,
            "coverage": {"nativeChestPlacements": sum(map(len, areas.values())),
                         "socChestPlacements": sum(map(len, soc_maps.values())),
                         "hiddenItemScripts": "Not yet verified; no inferred hidden item markers are included."}}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    result = extract(args.rom.read_bytes())
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(f"Extracted {result['coverage']['nativeChestPlacements']} native chest placements")


if __name__ == "__main__":
    main()
