"""Extract authored BOF2 GBA field pickups from the verified Europe ROM.

The field interaction routine at ROM 0xE1A4 indexes a sparse area-offset table
at 0x35FFF4. Each payload has a count followed by four-byte tile records:
tile X, tile Y, item ID, event flag. The high bit of the last byte selects a
text event instead of an item, so those records are not pickup markers.
"""

import argparse
import hashlib
import json
import struct
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TABLE = 0x35FFF4
AREA_SLOTS = 512
PAYLOAD_START = 0x3603F6
PAYLOAD_END = 0x360766
SOURCE_HASHES = {
    "307798ca71bda7f6b313ff1c18880f22c5a81711",
    "757428a67be550cd749493b9077a2ea1e0ab9b55",
}
DEFAULT_ROM = ROOT / "build/bof2-enhanced/finished/Breath_of_Fire_II_Fresh_Fire_Sound_Europe.gba"
DEFAULT_OUTPUT = ROOT / "Assets/app-assets/games/breath_of_fire_ii_gba/items/catalog.json"


def components(tiles):
    """Keep separate objects with the same item and flag from merging."""
    remaining = set(tiles)
    while remaining:
        seed = min(remaining)
        remaining.remove(seed)
        group = {seed}
        pending = [seed]
        while pending:
            x, y = pending.pop()
            for neighbor in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                if neighbor in remaining:
                    remaining.remove(neighbor)
                    group.add(neighbor)
                    pending.append(neighbor)
        yield sorted(group, key=lambda p: (p[1], p[0]))


def extract(rom):
    digest = hashlib.sha1(rom).hexdigest()
    if digest not in SOURCE_HASHES:
        raise ValueError(f"Unverified BOF2 Europe ROM SHA-1: {digest}")
    areas = []
    raw_count = 0
    text_count = 0
    for area_id in range(AREA_SLOTS):
        offset = struct.unpack_from("<H", rom, TABLE + area_id * 2)[0]
        if offset == 0:
            continue
        pos = TABLE + offset
        if not PAYLOAD_START <= pos < PAYLOAD_END:
            raise ValueError(f"Area {area_id} points outside the item table: {pos:#x}")
        count = rom[pos]
        end = pos + 1 + 4 * count
        if end > PAYLOAD_END:
            raise ValueError(f"Area {area_id} item records exceed the table")
        by_item_flag = defaultdict(list)
        for index in range(count):
            x, y, item_id, flag = rom[pos + 1 + 4 * index:pos + 5 + 4 * index]
            raw_count += 1
            if flag & 0x80:
                text_count += 1
                continue
            by_item_flag[(item_id, flag)].append((x, y))
        pickups = []
        for (item_id, flag), tiles in sorted(by_item_flag.items(), key=lambda x: (x[0][1], x[0][0])):
            for group in components(tiles):
                left = min(x for x, _ in group)
                right = max(x for x, _ in group)
                top = min(y for _, y in group)
                bottom = max(y for _, y in group)
                width = right - left + 1
                height = bottom - top + 1
                if len(group) != width * height:
                    raise ValueError(f"Area {area_id} pickup {flag} has a nonrectangular tile footprint")
                pickup = {
                    "xTile": left,
                    "yTile": top,
                    "widthTiles": width,
                    "heightTiles": height,
                    "centerX": (left + width / 2) * 16,
                    "centerY": (top + height / 2) * 16,
                    "tiles": [[x, y] for x, y in group],
                    "itemId": item_id,
                    "flagIndex": flag,
                    "kind": "pickup",
                }
                # Verified with a before/after capture of this dresser in area 140.
                if (area_id, left, top, item_id, flag) == (140, 20, 20, 7, 8):
                    pickup["kind"] = "hidden"
                    pickup["name"] = "Pure"
                pickups.append(pickup)
        if pickups:
            pickups.sort(key=lambda p: (p["yTile"], p["xTile"], p["flagIndex"]))
            areas.append({"areaId": area_id, "pickups": pickups})
    if (raw_count, text_count, sum(len(a["pickups"]) for a in areas)) != (210, 111, 51):
        raise ValueError("Unexpected BOF2 field-item table count")
    pure = next(p for a in areas if a["areaId"] == 140 for p in a["pickups"] if p["flagIndex"] == 8)
    if pure["itemId"] != 7 or pure["tiles"] != [[20, 20], [21, 20]]:
        raise ValueError("The verified Pure dresser record changed")
    return {
        "formatVersion": 1,
        "sourceRomSha1": digest,
        "flagBaseAddress": "0x02006E34",
        "areas": areas,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", type=Path, default=DEFAULT_ROM)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    args = parser.parse_args()
    catalog = extract(args.rom.read_bytes())
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(catalog, separators=(",", ":"), ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Wrote {sum(len(a['pickups']) for a in catalog['areas'])} pickups "
          f"in {len(catalog['areas'])} areas to {args.output}")


if __name__ == "__main__":
    main()
