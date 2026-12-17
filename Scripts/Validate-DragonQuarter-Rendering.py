"""Mark original room renders that contain too little visible scenery to use as maps."""

import argparse
import hashlib
import io
import json
import pathlib
import zipfile

import numpy as np
from PIL import Image


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    parser.add_argument("--collision", type=pathlib.Path)
    args = parser.parse_args()
    if args.source.resolve() == args.output.resolve():
        raise ValueError("Output must be a separate staging file")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    room_bounds = {}
    if args.collision:
        with zipfile.ZipFile(args.collision) as collision:
            for record in json.loads(collision.read("maps/catalog.json")):
                area = pathlib.PurePosixPath(record["source"]).stem
                bounds = record["bounds"]
                if area in room_bounds:
                    previous = room_bounds[area]
                    room_bounds[area] = [min(previous[0], bounds[0]), min(previous[1], bounds[1]),
                                         max(previous[2], bounds[2]), max(previous[3], bounds[3])]
                else:
                    room_bounds[area] = bounds
    with zipfile.ZipFile(args.source) as source:
        catalog = json.loads(source.read("maps/rendering/catalog.json"))
        unavailable = []
        unique_images = {}
        for area, metadata in catalog.items():
            data = source.read(f"maps/rendering/{area}.png")
            pixels = np.asarray(Image.open(io.BytesIO(data)).convert("RGB"))
            intensity = pixels.max(axis=2)
            coverage = float(np.mean(intensity > 35))
            detail = float(np.mean(intensity > 70))
            world = metadata.get("worldBounds")
            room = room_bounds.get(area)
            alignment = 1.0
            if world and room:
                x_overlap = max(0, min(world[2], room[2]) - max(world[0], room[0]))
                y_overlap = max(0, min(world[3], room[3]) - max(world[1], room[1]))
                alignment = min(x_overlap / max(1, room[2] - room[0]),
                                y_overlap / max(1, room[3] - room[1]))
            metadata["alignment"] = alignment
            metadata["usable"] = coverage >= .06 and detail >= .01 and alignment >= .25
            if metadata["usable"]:
                digest = hashlib.sha256(data).digest()
                metadata["image"] = unique_images.setdefault(digest, area)
            else:
                unavailable.append(area)
        stored_images = set(unique_images.values())
        with zipfile.ZipFile(args.output, "w") as output:
            for item in source.infolist():
                if item.filename == "maps/rendering/catalog.json":
                    output.writestr(item, json.dumps(catalog, separators=(",", ":")) + "\n")
                elif item.filename.startswith("maps/rendering/") and item.filename.endswith(".png"):
                    if pathlib.PurePosixPath(item.filename).stem in stored_images:
                        output.writestr(item, source.read(item))
                elif not item.is_dir():
                    output.writestr(item, source.read(item))
    print(f"Usable 3D renders: {len(catalog) - len(unavailable)}/{len(catalog)}")
    print(f"Distinct packaged 3D images: {len(stored_images)}")
    print("Collision map fallback:", ", ".join(unavailable))


if __name__ == "__main__":
    main()
