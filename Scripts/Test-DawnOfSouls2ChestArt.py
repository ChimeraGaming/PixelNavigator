"""Verify FF2 chest patches cover every placement and overwrite old chest pixels."""
import argparse
import json
from pathlib import Path
from PIL import Image, ImageChops

parser = argparse.ArgumentParser()
parser.add_argument("items", type=Path)
parser.add_argument("art", type=Path)
args = parser.parse_args()
items = json.loads(args.items.read_text())
art = json.loads((args.art / "ff2_art.json").read_text())
assert art["romSha256"] == items["romSha256"] and art["opaque"]
count = 0
for map_id, placements in items["maps"].items():
    for item in placements:
        pair = art["maps"][map_id][str(item["id"])]
        images = []
        for state in ("closed", "opened"):
            frame = pair[state]
            assert (frame["offsetX"], frame["offsetY"], frame["width"], frame["height"]) == (-8, -8, 16, 16)
            path = (args.art / frame["file"]).resolve()
            assert path.is_relative_to(args.art.resolve())
            image = Image.open(path)
            assert image.mode == "RGBA" and image.size == (16, 16)
            assert image.getchannel("A").getextrema() == (255, 255)
            images.append(image.convert("RGB"))
        assert ImageChops.difference(*images).getbbox(), f"Chest {map_id}/{item['id']} has no visible state change"
        count += 1
assert count == 258 and art["coverage"]["baseCropMatches"] == count
assert art["coverage"]["distinctStatePairs"] == count
print(f"PASS: {count} original closed/open pairs, {count * 2} opaque replacement patches, complete item coverage")
