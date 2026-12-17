"""Read Crown Beta 1 v9 map transitions from the original local ROM."""

import json
import struct
import sys
import zipfile
from pathlib import Path


ROM = Path(sys.argv[1])
PACK = Path("Maps/GBA/pokemon/pokemon_crown/beta1-v9/pokemon_crown_maps_vbeta1-v9.zip")
HEADERS = Path("Assets/app-assets/games/pokemon_crown/catalog/map_headers.json")
OUT = Path("Assets/app-assets/games/pokemon_crown/catalog/map_exits.json")
rom = ROM.read_bytes()
header_set = {entry["headerOffset"] for entry in json.loads(HEADERS.read_text())}


def u8(at):
    return rom[at]


def u16(at):
    return struct.unpack_from("<H", rom, at)[0]


def u32(at):
    return struct.unpack_from("<I", rom, at)[0]


def s32(at):
    return struct.unpack_from("<i", rom, at)[0]


def offset(at):
    pointer = u32(at)
    value = pointer - 0x08000000
    return value if 0 <= value < len(rom) else None


group_table = 0x711468
groups = []
for group in range(43):
    start = offset(group_table + group * 4)
    if start is None:
        continue
    later = [offset(group_table + next_group * 4) for next_group in range(group + 1, 43)]
    later = [entry for entry in later if entry is not None and start < entry <= start + 1024]
    limit = min(later) if later else min(start + 1024, len(rom))
    headers = []
    for at in range(start, limit, 4):
        header = offset(at)
        if header not in header_set:
            break
        headers.append(header)
    groups.append((group, headers))

with zipfile.ZipFile(PACK) as archive:
    images = set(archive.namelist())

maps = {}
for group, headers in groups:
    for number, header in enumerate(headers):
        layout = offset(header)
        events = offset(header + 4)
        if layout is None or events is None:
            continue
        image = f"maps/layout_{layout:x}.png"
        if image not in images:
            continue
        width, height = u32(layout), u32(layout + 4)
        if not (0 < width < 2048 and 0 < height < 2048):
            continue
        entry = {"layout": f"{layout:x}", "width": width, "height": height, "warps": [], "connections": []}
        warp_count = u8(events + 1)
        warps = offset(events + 8)
        if warps is not None and warp_count < 128:
            for at in range(warps, warps + warp_count * 8, 8):
                x, y = u16(at), u16(at + 2)
                dest_number, dest_group = u8(at + 6), u8(at + 7)
                if x < width and y < height:
                    entry["warps"].append({"x": x, "y": y, "target": f"{dest_group}:{dest_number}"})
        connections = offset(header + 12)
        if connections is not None:
            count = u32(connections)
            links = offset(connections + 4)
            if links is not None and count < 32:
                for at in range(links, links + count * 12, 12):
                    direction, shift = u32(at), s32(at + 4)
                    dest_group, dest_number = u8(at + 8), u8(at + 9)
                    if direction in (1, 2, 3, 4):
                        entry["connections"].append({"direction": direction, "shift": shift, "target": f"{dest_group}:{dest_number}"})
        maps[f"{group}:{number}"] = entry

valid = set(maps)
for entry in maps.values():
    entry["warps"] = [warp for warp in entry["warps"] if warp["target"] in valid or warp["target"] == "127:127"]
    entry["connections"] = [link for link in entry["connections"] if link["target"] in valid]
OUT.write_text(json.dumps({"maps": maps}, separators=(",", ":")) + "\n", encoding="utf-8")
print(f"{len(maps)} maps, {sum(len(e['warps']) for e in maps.values())} warps, "
      f"{sum(len(e['connections']) for e in maps.values())} connections")
