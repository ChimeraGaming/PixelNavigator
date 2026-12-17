"""Extract the native maps and placed objects from the supplied TRE Johto ROM."""

import argparse
import hashlib
import importlib.util
import io
import json
import struct
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


ROOT = Path(__file__).resolve().parents[1]
ROM_ARCHIVE = Path(os.environ.get("PIXELNAVIGATOR_ROM_DIR", ROOT / "build/inputs")) / 'TRE Johto Release April 30, 2025.zip'
ROM_NAME = "TRE Johto Release April 30, 2025.gba"
ROM_SHA256 = "560c746d5b9b123dae25879979a120a1985cbb032e329b336ddfac4e83b6a6b1"
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_maps_johto-2025-04-30.zip")
GROUP_TABLE = 0xA336F8
GROUP_COUNT = 57
LAST_GROUP_END = 0xA336F6
MAP_COUNT = 1404
ITEM_TABLE = 0xC8351C
ITEM_ROWS = 922
ITEM_BALL_GRAPHICS_ID = 59
DIRECTIONS = {1: "south", 2: "north", 3: "west", 4: "east",
              5: "dive", 6: "emerge"}

spec = importlib.util.spec_from_file_location("water_blue_maps", ROOT / "Scripts/Extract-WaterBlue-Maps.py")
maps = importlib.util.module_from_spec(spec)
spec.loader.exec_module(maps)
maps.GROUP_TABLE = GROUP_TABLE
maps.GROUP_COUNT = GROUP_COUNT
# TRE's Emerald-based engine uses 24-byte, three-layer metatiles with a
# 640-metatile primary tileset. These are Water Blue's rendering defaults.

text_spec = importlib.util.spec_from_file_location("native_text", ROOT / "Scripts/Extract-Unbound-Localization.py")
native_text = importlib.util.module_from_spec(text_spec)
text_spec.loader.exec_module(native_text)


def entries(rom):
    starts = [rom.ptr(GROUP_TABLE + group * 4) for group in range(GROUP_COUNT)]
    if starts[0] != 0xA32106 or starts[-1] != 0xA33652:
        raise ValueError("TRE map group pointers do not match this release")
    result = []
    for group, start in enumerate(starts):
        end = starts[group + 1] if group + 1 < GROUP_COUNT else LAST_GROUP_END
        if end <= start or (end - start) % 4:
            raise ValueError(f"Invalid map group {group}")
        for number in range((end - start) // 4):
            header = rom.ptr(start + number * 4)
            layout = rom.ptr(header)
            width, height = rom.u32(layout), rom.u32(layout + 4)
            if not 1 <= width <= 256 or not 1 <= height <= 256 or width * height > 20000:
                raise ValueError(f"Invalid map {group}:{number}")
            result.append((group, number, header, layout))
    if len(result) != MAP_COUNT:
        raise ValueError(f"Expected {MAP_COUNT} TRE maps, found {len(result)}")
    return result


def item_names(rom):
    result = {}
    for row in range(ITEM_ROWS):
        at = ITEM_TABLE + row * 44
        item_id = rom.u16(at + 14)
        if not item_id or item_id > 2000:
            continue
        try:
            name = native_text.decode(rom.data[at:at + 14])
        except ValueError:
            continue
        if name:
            result[item_id] = name
    if result.get(4) != "Master Ball" or result.get(101) != "Rare Candy":
        raise ValueError("TRE native item table did not match known entries")
    return result


def item_catalog(rom, catalog):
    names = item_names(rom)
    result = {}
    unresolved = 0
    for group, number, header, _ in catalog:
        events = rom.ptr(header + 4)
        collected = []
        object_count = rom.data[events]
        if object_count:
            start = rom.ptr(events + 4)
            for index in range(object_count):
                at = start + index * 24
                if rom.u16(at + 2) != ITEM_BALL_GRAPHICS_ID:
                    continue
                x, y = struct.unpack_from("<hh", rom.data, at + 4)
                try:
                    script = rom.ptr(at + 16)
                except ValueError:
                    script = None
                marker = (rom.data[script:script + 32].find(b"\x1a\x00\x80")
                          if script is not None else -1)
                item_id = rom.u16(script + marker + 3) if marker >= 0 else 0
                if not item_id:
                    unresolved += 1
                collected.append({
                    "kind": "pickup", "x": x, "y": y,
                    "itemId": item_id,
                    "name": names.get(item_id, f"Item #{item_id}" if item_id else "Item"),
                    "flag": rom.u16(at + 20),
                })
        hidden_count = rom.data[events + 3]
        if hidden_count:
            start = rom.ptr(events + 16)
            for index in range(hidden_count):
                at = start + index * 12
                if rom.data[at + 5] != 7:
                    continue
                x, y = struct.unpack_from("<HH", rom.data, at)
                raw = rom.u32(at + 8)
                item_id = raw & 0xffff
                collected.append({
                    "kind": "hidden", "x": x, "y": y,
                    "itemId": item_id,
                    "name": names.get(item_id, f"Item #{item_id}"),
                    "hiddenId": (raw >> 16) & 0xff,
                })
        if collected:
            result[f"{group}:{number}"] = collected
    print(f"Found {sum(map(len, result.values()))} placed items; "
          f"{unresolved} pickup scripts have no direct item ID", flush=True)
    return result


def connection_catalog(rom, catalog):
    available = {(group, number) for group, number, _, _ in catalog}
    result = {}
    for group, number, header, _ in catalog:
        try:
            record = rom.ptr(header + 12)
        except ValueError:
            continue
        count = rom.u32(record)
        if count > 16:
            raise ValueError(f"Invalid connection count in map {group}:{number}")
        if not count:
            continue
        start = rom.ptr(record + 4)
        links = []
        for index in range(count):
            at = start + index * 12
            direction = rom.u32(at)
            offset = struct.unpack_from("<i", rom.data, at + 4)[0]
            other_group, other_map = rom.data[at + 8], rom.data[at + 9]
            if direction not in DIRECTIONS or (other_group, other_map) not in available:
                raise ValueError(f"Invalid connection in map {group}:{number}")
            links.append({"direction": DIRECTIONS[direction], "offset": offset,
                          "group": other_group, "map": other_map})
        result[f"{group}:{number}"] = links
    if not any(link == {"direction": "east", "offset": 10, "group": 0, "map": 17}
               for link in result["0:0"]):
        raise ValueError("TRE Pallet Town's east connection did not match")
    if not any(link == {"direction": "west", "offset": -10, "group": 0, "map": 0}
               for link in result["0:17"]):
        raise ValueError("TRE reciprocal west connection did not match")
    return result


def warp_catalog(rom, catalog):
    available = {(group, number) for group, number, _, _ in catalog}
    result = {}
    dynamic = 0
    for group, number, header, _ in catalog:
        events = rom.ptr(header + 4)
        count = rom.data[events + 1]
        if not count:
            continue
        start = rom.ptr(events + 8)
        links = []
        for index in range(count):
            at = start + index * 8
            x, y = struct.unpack_from("<hh", rom.data, at)
            dest_warp, dest_map, dest_group = rom.data[at + 5:at + 8]
            if (dest_group, dest_map) == (127, 127):
                dynamic += 1
                links.append({"x": x, "y": y, "dynamic": True})
            elif (dest_group, dest_map) in available:
                links.append({"x": x, "y": y, "group": dest_group,
                              "map": dest_map, "warp": dest_warp})
            else:
                raise ValueError(f"Invalid warp target in map {group}:{number}")
        result[f"{group}:{number}"] = links
    print(f"Found {sum(map(len, result.values()))} warps; {dynamic} use dynamic return targets", flush=True)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview-dir", type=Path)
    args = parser.parse_args()
    with ZipFile(ROM_ARCHIVE) as source:
        data = source.read(ROM_NAME)
    if hashlib.sha256(data).hexdigest() != ROM_SHA256:
        raise ValueError("Supplied TRE Johto ROM does not match the verified release")
    rom = maps.Rom(data)
    catalog = entries(rom)
    objects = maps.object_catalog(rom, catalog)
    items = item_catalog(rom, catalog)
    connections = connection_catalog(rom, catalog)
    warps = warp_catalog(rom, catalog)
    dimensions = {f"{group}:{number}": [rom.u32(layout), rom.u32(layout + 4)]
                  for group, number, _, layout in catalog}
    cache = {}
    if args.preview_dir:
        args.preview_dir.mkdir(parents=True, exist_ok=True)
        for group, number in ((0, 0), (0, 1), (13, 0), (52, 0)):
            layout = next(row[3] for row in catalog if row[:2] == (group, number))
            maps.render_map(rom, layout, cache).save(args.preview_dir / f"map_{group}_{number}.png")
        print(f"Previewed {len(cache)} tileset pairs", flush=True)
        return
    encounter_spec = importlib.util.spec_from_file_location(
        "tre_encounters", ROOT / "Scripts/Extract-Team-Rocket-Dragonsden-Encounters.py")
    encounters = importlib.util.module_from_spec(encounter_spec)
    encounter_spec.loader.exec_module(encounters)
    with ZipFile(encounters.SPECIES_PACKAGE) as source:
        species_ids = {row["id"] for row in json.loads(source.read("battle_dex/species.json"))}
    wild, _ = encounters.extract(data, set(dimensions), species_ids)
    PACKAGE.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(PACKAGE, "w", ZIP_DEFLATED, compresslevel=7) as archive:
        archive.writestr("battle_dex/map_objects.json", json.dumps(objects, separators=(",", ":")))
        archive.writestr("battle_dex/map_items.json", json.dumps(items, ensure_ascii=False, separators=(",", ":")))
        archive.writestr("battle_dex/map_connections.json", json.dumps(connections, separators=(",", ":")))
        archive.writestr("battle_dex/map_warps.json", json.dumps(warps, separators=(",", ":")))
        archive.writestr("battle_dex/map_dimensions.json", json.dumps(dimensions, separators=(",", ":")))
        archive.writestr("battle_dex/wild_encounters.json", json.dumps(wild, separators=(",", ":")))
        for index, (group, number, _, layout) in enumerate(catalog, 1):
            picture = maps.render_map(rom, layout, cache)
            output = io.BytesIO()
            picture.save(output, format="PNG", optimize=True)
            archive.writestr(f"maps/map_{group}_{number}.png", output.getvalue())
            if index % 100 == 0:
                print(f"Rendered {index}/{MAP_COUNT} maps", flush=True)
    print(f"Extracted {len(catalog)} maps, {sum(map(len, objects.values()))} objects, "
          f"{sum(map(len, items.values()))} items, {len(cache)} tileset pairs", flush=True)


if __name__ == "__main__":
    main()
