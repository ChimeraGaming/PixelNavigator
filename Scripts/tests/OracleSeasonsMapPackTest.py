"""Validate the source-derived Oracle of Seasons atlas and its seasonal assets."""

import json
from pathlib import Path
import unittest
import zipfile

from PIL import Image
import io


ROOT = Path(__file__).resolve().parents[2]
PACKAGE = ROOT / "Maps/GBC/zelda/oracle_of_seasons/usa/oracle_of_seasons_maps_usa.zip"


class OracleSeasonsMapPackTest(unittest.TestCase):
    def test_overworld_seasons_and_room_images(self):
        with zipfile.ZipFile(PACKAGE) as archive:
            catalog = json.loads(archive.read("maps/catalog.json"))
            names = set(archive.namelist())
            rooms = {(room["group"], room["room"]): room for room in catalog["rooms"]}
            for group in (0, 1, 2, 3):
                self.assertEqual(256, sum(key[0] == group for key in rooms))
            for season in range(4):
                image = Image.open(io.BytesIO(archive.read(f"maps/world_0_{season}.png")))
                self.assertEqual((2560, 2048), image.size)
            for room in catalog["rooms"]:
                self.assertIn(room["image"], names)
                self.assertEqual(len(room["seasonImages"]), 4 if room["group"] == 0 else 1)
                self.assertEqual(len(room["seasonLayouts"]), len(room["seasonImages"]))
                for image in room["seasonImages"]:
                    self.assertIn(image, names)

    def test_map_features_have_source_assets(self):
        with zipfile.ZipFile(PACKAGE) as archive:
            catalog = json.loads(archive.read("maps/catalog.json"))
            names = set(archive.namelist())
            self.assertGreaterEqual(len(catalog["placedActors"]), 1500)
            self.assertGreaterEqual(len(catalog["enemyPreviews"]), 250)
            self.assertGreaterEqual(len(catalog["chests"]), 100)
            self.assertGreaterEqual(sum(bool(chest.get("hidden")) for chest in catalog["chests"]), 20)
            self.assertEqual(6, len(catalog["seedTrees"]))
            self.assertGreaterEqual(len(catalog["dungeonFloors"]), 20)
            self.assertGreaterEqual(len(catalog["heartPlacements"]), 8)
            self.assertIn({"group": 0, "room": 0xd8, "x": 120, "y": 24},
                          catalog["heartPlacements"])
            self.assertGreaterEqual(len(catalog["bossHealth"]), 20)
            self.assertIn("maps/portal.png", names)
            for tree in catalog["seedTrees"]:
                self.assertIn(f"maps/seeds/{tree['type']}.png", names)
                self.assertIn(tree["season"], range(4))
            for frame in range(catalog["linkFrames"]):
                self.assertIn(f"maps/link_frame_{frame:03d}.png", names)

    def test_adjacent_interiors_share_only_their_building(self):
        with zipfile.ZipFile(PACKAGE) as archive:
            catalog = json.loads(archive.read("maps/catalog.json"))
            for group in (2, 3):
                floors = [floor for floor in catalog["dungeonFloors"]
                          if floor["group"] == group]
                house = next(floor for floor in floors
                             if any(room["room"] == 0x85 for room in floor["rooms"]))
                self.assertEqual({0x85, 0x86},
                                 {room["room"] for room in house["rooms"]})
                self.assertLessEqual(max(len(floor["rooms"]) for floor in floors), 10)

    def test_gnarled_root_entrance_has_closed_and_opened_art(self):
        with zipfile.ZipFile(PACKAGE) as archive:
            catalog = json.loads(archive.read("maps/catalog.json"))
            room = next(room for room in catalog["rooms"]
                        if room["group"] == 0 and room["room"] == 0x96)
            self.assertEqual(4, len(room["closedSeasonImages"]))
            for season, closed_path in enumerate(room["closedSeasonImages"]):
                self.assertEqual(f"maps/rooms/096_{season}_closed.png", closed_path)
                opened = Image.open(io.BytesIO(archive.read(room["seasonImages"][season])))
                closed = Image.open(io.BytesIO(archive.read(closed_path)))
                self.assertEqual((160, 128), closed.size)
                self.assertEqual(opened.getpixel((8, 8)), closed.getpixel((8, 8)))
                self.assertNotEqual(opened.crop((48, 32, 112, 80)).tobytes(),
                                    closed.crop((48, 32, 112, 80)).tobytes())


if __name__ == "__main__":
    unittest.main()
