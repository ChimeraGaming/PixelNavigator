"""Extract FF2 native treasure placements and original contents from Dawn of Souls."""
from __future__ import annotations
import argparse
import hashlib
import json
import struct
import unicodedata
from pathlib import Path

ROM_SHA256 = "05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2"
MAP_TABLE = 0x24A2A8
MAP_COUNT = 393
MAP_STRIDE = 84
ENTITY_TABLE = 0x25322C
CHEST_TABLE = 0x25E1EC
CHEST_COUNT = 280
NAME_TABLE = 0x1A3E84
ITEM_COUNT = 196
GLOBAL_STATE_POINTER = 0x0200099C
CHEST_FLAGS_OFFSET = 0x42C
CHEST_FLAG_BYTES = 36


def pointer(rom: bytes, offset: int) -> int:
    address = struct.unpack_from("<I", rom, offset)[0]
    if not 0x08000000 <= address < 0x08000000 + len(rom):
        raise ValueError(f"Invalid FF2 ROM pointer at {offset:06X}")
    return address - 0x08000000


def collected(flags: bytes, chest_id: int) -> bool:
    """FF2 clears an available bit when a chest is collected."""
    if len(flags) != CHEST_FLAG_BYTES or not 0 <= chest_id < CHEST_COUNT:
        raise ValueError("Expected the 36-byte FF2 available-chest bank and a valid ID")
    return not bool(flags[chest_id >> 3] & (1 << (chest_id & 7)))


def item_name(rom: bytes, item_id: int) -> str:
    if not 0 <= item_id < ITEM_COUNT:
        raise ValueError(f"Invalid FF2 item ID: {item_id}")
    offset = pointer(rom, NAME_TABLE + item_id * 4)
    end = rom.index(0, offset, min(offset + 512, len(rom)))
    return unicodedata.normalize("NFKC", rom[offset:end].decode("cp932")).strip()


def contents(rom: bytes, chest_id: int) -> dict:
    if not 0 <= chest_id < CHEST_COUNT:
        raise ValueError("Invalid FF2 chest ID")
    kind, value = struct.unpack_from("<HH", rom, CHEST_TABLE + chest_id * 4)
    if kind not in (1, 2, 4):
        raise ValueError(f"Invalid FF2 reward kind: {kind}")
    result = {"contents": (value << 16) | kind, "nativeKind": kind}
    if kind == 1:
        result.update({"kind": "gil", "amount": value, "label": f"{value:,} Gil"})
    else:
        result.update({"kind": "item", "itemId": value, "label": item_name(rom, value),
                       "monsterEncounter": kind == 4})
        if kind == 4:
            # Native award handler 0x16D1B2 selects encounter 0..31 for the
            # original chests and 32..36 for the additional five bonus chests.
            result["encounterIndex"] = chest_id & 31 if chest_id <= 255 else chest_id - 243
    return result


def map_entities(rom: bytes, map_id: int) -> list[dict]:
    if not 0 <= map_id < MAP_COUNT:
        raise ValueError("Invalid FF2 map ID")
    entity_id = struct.unpack_from("<H", rom, MAP_TABLE + map_id * MAP_STRIDE + 0x50)[0]
    record = ENTITY_TABLE + entity_id * 8
    offset = pointer(rom, record)
    count = struct.unpack_from("<H", rom, record + 4)[0]
    if count > 512 or offset + count * 12 > len(rom):
        raise ValueError("Invalid FF2 map entity list")
    entities = []
    for index in range(count):
        at = offset + index * 12
        raw = rom[at:at + 12]
        if raw[0] not in (1, 2, 4):
            raise ValueError(f"Unknown FF2 map entity kind {raw[0]}")
        entities.append({"type": raw[0], "tileX": raw[2], "tileY": raw[3],
                         "subtype": struct.unpack_from("<H", raw, 4)[0],
                         "id": struct.unpack_from("<H", raw, 6)[0],
                         "argument": struct.unpack_from("<H", raw, 8)[0],
                         "romOffset": at, "raw": raw.hex()})
    return entities


def extract(rom: bytes) -> dict:
    if hashlib.sha256(rom).hexdigest() != ROM_SHA256:
        raise ValueError("This extractor requires the verified Mod of Balance 2.2 Enhanced ROM")
    areas = {}
    for map_id in range(MAP_COUNT):
        items = []
        for entity in map_entities(rom, map_id):
            if entity["type"] != 4:
                continue
            if entity["subtype"] != 1:
                raise ValueError("Unknown native FF2 treasure subtype")
            item = {"id": entity["id"], "x": entity["tileX"] * 16 + 8,
                    "y": entity["tileY"] * 16 + 8, "tileX": entity["tileX"],
                    "tileY": entity["tileY"], "romOffset": entity["romOffset"],
                    "source": "chest", "eventArgument": entity["argument"]}
            item.update(contents(rom, entity["id"]))
            items.append(item)
        areas[str(map_id)] = items
    placed = {item["id"] for area in areas.values() for item in area}
    return {"gamePart": 2, "romSha256": ROM_SHA256,
            "flagPointerAddress": GLOBAL_STATE_POINTER, "flagOffset": CHEST_FLAGS_OFFSET,
            "flagBytes": CHEST_FLAG_BYTES, "flagOrder": "lsb-first", "collectedWhen": 0,
            "closedTerrainId": 2, "openedTerrainId": 3,
            "maps": areas, "rewards": {str(i): contents(rom, i) for i in range(CHEST_COUNT)},
            "unplacedRewardIds": sorted(set(range(CHEST_COUNT)) - placed),
            "coverage": {"maps": MAP_COUNT, "nativeChestPlacements": sum(map(len, areas.values())),
                         "uniquePlacedChestIds": len(placed),
                         "hiddenItemScripts": "Separate scripted pickups and NPC rewards have not yet been mapped; no positions are inferred."}}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    catalog = extract(args.rom.read_bytes())
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(catalog, indent=2) + "\n", encoding="utf-8")
    print(f"Extracted {catalog['coverage']['nativeChestPlacements']} FF2 chest placements across {MAP_COUNT} maps")


if __name__ == "__main__":
    main()
