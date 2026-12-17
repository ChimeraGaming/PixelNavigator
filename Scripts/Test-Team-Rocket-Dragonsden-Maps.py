"""Check the supplied TRE Johto map pack against native layout/transition examples."""

import json
import struct
from pathlib import Path
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[1]
PACKAGE = (ROOT / "Maps/GBA/pokemon/pokemon_team_rocket_edition_dragonsden/"
           "johto-2025-04-30/pokemon_team_rocket_edition_dragonsden_maps_johto-2025-04-30.zip")


def main():
    with ZipFile(PACKAGE) as archive:
        assert archive.testzip() is None, "TRE package CRC failure"
        names = set(archive.namelist())
        dimensions = json.loads(archive.read("battle_dex/map_dimensions.json"))
        connections = json.loads(archive.read("battle_dex/map_connections.json"))
        warps = json.loads(archive.read("battle_dex/map_warps.json"))
        objects = json.loads(archive.read("battle_dex/map_objects.json"))
        assert len(dimensions) == 1404
        assert len(names) == 1410
        assert "battle_dex/wild_encounters.json" in names
        for map_id, expected in dimensions.items():
            group, number = map_id.split(":")
            picture = archive.read(f"maps/map_{group}_{number}.png")
            assert picture[:8] == b"\x89PNG\r\n\x1a\n"
            width, height = struct.unpack_from(">II", picture, 16)
            assert (width, height) == (expected[0] * 16, expected[1] * 16), map_id

        assert {"direction": "east", "offset": 10, "group": 0, "map": 17} in connections["0:0"]
        assert {"direction": "west", "offset": -10, "group": 0, "map": 0} in connections["0:17"]
        assert {"direction": "east", "offset": 1, "group": 56, "map": 25} in connections["56:6"]
        assert not any(edge["direction"] == "west" and edge["group"] == 56
                       and edge["map"] == 6 for edge in connections.get("56:25", []))
        assert any(warp.get("group") == 34 and warp.get("map") == 24
                   for warp in warps["34:58"])
        assert not [edge for edge in connections.get("34:58", [])
                    if edge["direction"] in ("north", "south", "east", "west")], \
            "Recruit room must use normal single-map fit"
        assert any(edge["direction"] in ("north", "south", "east", "west")
                   for edge in connections["0:0"]), "Outdoor atlas seam missing"
        safe_balls = [obj for rows in objects.values() for obj in rows
                      if obj["graphicsId"] == 59 and obj["flag"] > 0]
        assert len(safe_balls) >= 800, "Flag-backed native item balls missing"
        assert all(len({obj["localId"] for obj in rows}) == len(rows)
                   for rows in objects.values()), "Actor local IDs must be unique per map"
        fixed_actor_art = {obj["graphicsId"] for rows in objects.values() for obj in rows
                           if obj["movementType"] in (0, 7, 8, 9, 10)
                           and 0 <= obj["graphicsId"] < 542 and obj["graphicsId"] != 59}
    art = PACKAGE.with_name("pokemon_team_rocket_edition_dragonsden_game_assets_part02.zip")
    with ZipFile(art) as archive:
        sprite = archive.read("objects/sprites/59.png")
        assert sprite[:8] == b"\x89PNG\r\n\x1a\n"
        missing = {graphics for graphics in fixed_actor_art
                   if f"objects/sprites/{graphics}.png" not in archive.namelist()}
        assert not missing, f"Fixed actors lack native sprite art: {sorted(missing)[:10]}"
    print("TRE Johto: 1,404 maps, connected seams, isolated recruit room, and "
          f"{len(safe_balls)} flag-backed native item balls verified")


if __name__ == "__main__":
    main()
