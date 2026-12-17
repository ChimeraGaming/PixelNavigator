"""Read Crown Beta 1 v9 item balls from the original local ROM.

Crown keeps FireRed object positions and flags in the map headers, but the
scripts that actually run come from its own per-map override table. Item IDs
and names come from Crown's item table, not stock FireRed.
"""

import hashlib
import json
import re
import struct
import sys
from pathlib import Path


ROM_MD5 = "2f344190e3c288fea360fa3e13f2c614"
GROUP_TABLE = 0x711468
GROUP_SIZES = [5, 124, 60, 68, 4, 6, 10, 12, 6, 8, 20, 10, 8, 2, 10, 4, 2, 2, 2, 1, 2, 2,
               2, 3, 2, 3, 2, 1, 1, 1, 1, 7, 5, 5, 8, 8, 5, 5, 1, 1, 1, 2, 1]
OVERRIDES = 0x127B198
OVERRIDE_SLOTS = 124
ITEMS = 0x1BC6DD0
ITEM_SIZE = 68
ITEM_BALL = 92
ITEM_COUNT = 132
OUT = Path("Assets/app-assets/games/pokemon_crown/items/map_items.json")

# lock; setvar 0x8000 item; setvar 0x8001 count; removeobject LASTTALKED; call; setflag
BALL = re.compile(rb"\x6a\x16\x00\x80(..)\x16\x01\x80(..)\x53\x0f\x80\x04(....)\x29(..)", re.S)
CHARS = {0: " ", 0x1B: "é", 0xAD: ".", 0xAE: "-", 0xB4: "'", 0xB8: ","}
CHARS.update({0xA1 + n: str(n) for n in range(10)})
CHARS.update({0xBB + n: chr(65 + n) for n in range(26)})
CHARS.update({0xD5 + n: chr(97 + n) for n in range(26)})

rom = Path(sys.argv[1]).read_bytes()
if hashlib.md5(rom).hexdigest() != ROM_MD5:
    raise SystemExit("Expected Pokemon Crown Beta 1 v9")


def u16(at):
    return struct.unpack_from("<H", rom, at)[0]


def u32(at):
    return struct.unpack_from("<I", rom, at)[0]


def offset(pointer):
    value = pointer - 0x08000000
    return value if 0 <= value < len(rom) else None


def item_name(item):
    at = offset(u32(ITEMS + item * ITEM_SIZE + 8))
    if at is None:
        raise ValueError(f"Item {item} has no name")
    text = ""
    while rom[at] != 0xFF:
        if rom[at] not in CHARS:
            raise ValueError(f"Item {item} uses an unmapped character")
        text += CHARS[rom[at]]
        at += 1
    return text


def overrides(group, number):
    table = offset(u32(OVERRIDES + (group * OVERRIDE_SLOTS + number) * 16))
    found = {}
    if table is None or table < 0x1000000:
        return found
    for at in range(table, table + 256 * 16, 16):
        if rom[at:at + 16] == bytes(16):
            break
        if u16(at):
            found[u16(at)] = u32(at + 8)
    return found


confirmed = {}
for group, size in enumerate(GROUP_SIZES):
    headers = offset(u32(GROUP_TABLE + group * 4))
    for number in range(size):
        header = offset(u32(headers + number * 4))
        layout, events = offset(u32(header)), offset(u32(header + 4))
        table = overrides(group, number)
        objects = offset(u32(events + 4))
        balls = []
        if objects is None or not table:
            continue
        for at in range(objects, objects + rom[events] * 24, 24):
            local = rom[at]
            if u16(at + 1) != ITEM_BALL or local not in table:
                continue
            script = offset(table[local])
            match = BALL.match(rom, script) if script is not None else None
            if not match:
                continue
            item = struct.unpack("<H", match[1])[0]
            if not 0 < item <= ITEM_COUNT:
                raise ValueError(f"Item {item} is outside Crown's item table")
            balls.append({"kind": "pickup", "localId": local, "x": struct.unpack_from("<h", rom, at + 4)[0],
                          "y": struct.unpack_from("<h", rom, at + 6)[0], "itemId": item, "name": item_name(item),
                          "flag": struct.unpack("<H", match[4])[0], "hiddenId": -1})
        if balls:
            confirmed[f"{layout:x}:{events:x}"] = balls

# Older entries used stock FireRed item numbers (TMs above 296, berries above 132)
# that do not exist in Crown's 132-item table, so only confirmed balls are kept.
OUT.write_text(json.dumps(confirmed, separators=(",", ":")) + "\n", encoding="utf-8")
print(f"{sum(len(b) for b in confirmed.values())} confirmed item balls on {len(confirmed)} maps")
