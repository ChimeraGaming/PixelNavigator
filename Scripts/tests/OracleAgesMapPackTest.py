"""Validate the source-derived Oracle of Ages map package."""

import io
import json
import sys
import zipfile
from pathlib import Path

from PIL import Image


package = Path(sys.argv[1])
with zipfile.ZipFile(package) as archive:
    catalog = json.loads(archive.read("maps/catalog.json"))
    rooms = {(entry["group"], entry["room"]): entry for entry in catalog["rooms"]}
    assert len(rooms) == len(catalog["rooms"]) == 1508
    assert len(catalog["chests"]) == 131
    assert set(chest["item"] for chest in catalog["chests"]) <= set(catalog["itemIcons"])
    assert all(chest["name"] for chest in catalog["chests"])
    assert any(chest["name"] == "Green Holy Ring" for chest in catalog["chests"])
    assert any(chest["name"] == "Red Rupee (20)" for chest in catalog["chests"])
    assert catalog["exits"] == []
    for exit in catalog["exits"]:
        entry = rooms[(exit["group"], exit["room"])]
        assert 0 <= exit["x"] < entry["width"]
        assert 0 <= exit["y"] < entry["height"]
    for item in catalog["itemIcons"]:
        path = "maps/items/" + item.lower().replace(" ", "_") + ".png"
        with Image.open(io.BytesIO(archive.read(path))) as icon:
            assert icon.mode == "RGBA" and icon.size[1] == 16
            assert icon.getbbox() is not None
    assert catalog["linkFrames"] == 256
    assert len(catalog["linkOamAnchors"]) == 256
    for frame in range(256):
        with Image.open(io.BytesIO(archive.read(f"maps/link_frame_{frame:03d}.png"))) as image:
            assert image.size == (64, 64)
    worlds = {
        group: Image.open(io.BytesIO(archive.read(f"maps/world_{group}.png"))).convert("RGB")
        for group in (0, 1)
    }
    assert all(world.size == (2560, 2048) for world in worlds.values())
    with Image.open(io.BytesIO(archive.read("maps/sword_tiles.png"))) as swords:
        assert swords.size == (96, 16)
    with Image.open(io.BytesIO(archive.read("maps/portal.png"))) as portal:
        assert portal.mode == "RGBA" and portal.size == (16, 16)
        assert portal.getbbox() is not None
    assert "maps/portal_spot.png" not in archive.namelist()
    assert any(heart["group"] == 1 and heart["room"] == 0x86 and
               (heart["x"], heart["y"]) == (0x78, 0x28)
               for heart in catalog["heartPlacements"])
    assert any(heart["group"] == 4 and heart["room"] == 0x06 and
               (heart["x"], heart["y"]) == (0x48, 0x38)
               for heart in catalog["heartPlacements"])
    dungeon = next(floor for floor in catalog["dungeonFloors"]
                   if floor["dungeon"] == 0x0f and floor["group"] == 4)
    positions = {entry["room"]: (entry["column"], entry["row"])
                 for entry in dungeon["rooms"]}
    assert positions[0xe8] == (positions[0xe7][0] + 1, positions[0xe7][1])
    interiors = [floor for floor in catalog["dungeonFloors"]
                 if floor["group"] == 5 and floor["dungeon"] >= 0x100]
    interior_rooms = [entry["room"] for floor in interiors for entry in floor["rooms"]]
    assert len(interior_rooms) == len(set(interior_rooms))
    assert set(interior_rooms) == {room for room in range(0xb0, 0xf0)
                                   if (5, room) in rooms}
    assert {entry["room"] for floor in interiors for entry in floor["rooms"]
            if any(room["room"] == 0xed for room in floor["rooms"])} == {0xed}
    assert any({room["room"] for room in floor["rooms"]} ==
               {0xb0, 0xb1, 0xb2} for floor in interiors)
    assert any({room["room"] for room in floor["rooms"]} ==
               {0xb6, 0xb7, 0xbe, 0xbf} for floor in interiors)
    assert not any(floor["group"] == 5 and floor["dungeon"] == 0x0e
                   for floor in catalog["dungeonFloors"])
    with Image.open(io.BytesIO(archive.read("maps/room_palette_indices/038.png"))) as indices:
        assert indices.size == (160, 128)
        data = indices.tobytes()
        assert all(data[index] < 8 and data[index + 1] < 4
                   for index in range(0, len(data), 3))
    for (group, room), entry in rooms.items():
        assert len(bytes.fromhex(entry["layout"])) == (80 if group < 4 else 176)
        with Image.open(io.BytesIO(archive.read(entry["image"]))) as image:
            assert image.size == (entry["width"], entry["height"])
            assert image.size == ((160, 128) if group < 4 else (256, 176))
            if group in worlds:
                x, y = (room & 15) * 160, (room >> 4) * 128
                assert worlds[group].crop((x, y, x + 160, y + 128)).tobytes() == image.convert("RGB").tobytes()
    with Image.open(io.BytesIO(archive.read(
            f"maps/tilesets/{rooms[(0, 0x3a)]['tileset']:02x}.png"))) as sheet:
        assert sheet.size == (256, 256)
    for chest in catalog["chests"]:
        entry = rooms[(chest["group"], chest["room"])]
        assert 0 <= chest["x"] < entry["width"]
        assert 0 <= chest["y"] < entry["height"]
    assert len(catalog["placedActors"]) == 1493
    for actor in catalog["placedActors"]:
        assert actor["group"] in range(6)
        assert (actor["group"], actor["room"]) in rooms
        assert actor["kind"] in (1, 2)
        assert 0 <= actor["x"] < (256 if actor["group"] >= 4 else 160)
        assert 0 <= actor["y"] < (176 if actor["group"] >= 4 else 128)
        assert 0 <= actor["id"] < 256 and 0 <= actor["subId"] < 256
    assert next(chest for chest in catalog["chests"]
                if chest["group"] == 4 and chest["room"] == 8)["hidden"]
    assert sum(chest.get("hidden", False) for chest in catalog["chests"]) == 47
    assert len(catalog["actorIcons"]) >= 100
    assert 0xce in catalog["actorIcons"]
    for actor_id in catalog["actorIcons"]:
        with Image.open(io.BytesIO(archive.read(
                f"maps/actors/interaction_{actor_id:02x}.png"))) as icon:
            assert icon.mode == "RGBA" and icon.getbbox() is not None
            assert icon.width <= 48 and icon.height <= 48
    assert len(catalog["enemyIcons"]) >= 75
    enemy_icons = set(catalog["enemyIcons"])
    assert sum(actor["id"] in enemy_icons for actor in catalog["placedActors"]
               if actor["kind"] == 2) >= 580
    assert sum(actor["id"] in enemy_icons for actor in catalog["enemyPreviews"]) >= 240
    for actor_id in catalog["enemyIcons"]:
        with Image.open(io.BytesIO(archive.read(
                f"maps/actors/enemy_{actor_id:02x}.png"))) as icon:
            assert icon.mode == "RGBA" and icon.getbbox() is not None
            assert icon.width <= 64 and icon.height <= 64
    trees = catalog["seedTrees"]
    assert len(trees) == 10
    assert any(tree["group"] == 0 and tree["room"] == 0x78 and
               tree["name"] == "Ember Seeds" for tree in trees)
    for tree in trees:
        assert tree["group"] in (0, 1)
        assert (tree["group"], tree["room"]) in rooms
        assert 0 <= tree["type"] < 5
        with Image.open(io.BytesIO(archive.read(
                f"maps/seeds/{tree['type']}.png"))) as icon:
            assert icon.mode == "RGBA" and icon.size == (8, 16)
            assert icon.getbbox() is not None
    assert any(actor["group"] == 0 and actor["room"] == 0x2a and
               actor["id"] == 9 for actor in catalog["enemyPreviews"])
    assert catalog["bossHealth"]["112"] == 12

print(f"Validated {len(rooms)} room maps and {len(catalog['chests'])} chest positions.")
