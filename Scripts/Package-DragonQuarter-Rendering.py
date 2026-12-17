"""Add original room renderings to the existing Dragon Quarter map package."""

import argparse
import json
import pathlib
import zipfile


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("collision", type=pathlib.Path)
    parser.add_argument("rendering", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    parser.add_argument("--topdown", type=pathlib.Path)
    args = parser.parse_args()
    if args.output.resolve() in (args.collision.resolve(), args.rendering.resolve()):
        raise ValueError("Output must be a separate staging file")
    with zipfile.ZipFile(args.collision) as base, zipfile.ZipFile(args.rendering) as scenes:
        collision_catalog = json.loads(base.read("maps/catalog.json"))
        scene_catalog = json.loads(scenes.read("maps/rendering/catalog.json"))
        expected = {pathlib.PurePosixPath(entry["source"]).stem for entry in collision_catalog}
        missing = expected - set(scene_catalog)
        if missing:
            raise ValueError(f"Missing original renderings: {sorted(missing)}")
        images = {f"maps/rendering/{view.get('image', area)}.png"
                  for area, metadata in scene_catalog.items() if metadata.get("usable", True)
                  for view in metadata.get("views", [metadata]) if view.get("usable", True)}
        missing_images = images - set(scenes.namelist())
        if missing_images:
            raise ValueError(f"Missing usable rendering images: {sorted(missing_images)}")
        overhead = zipfile.ZipFile(args.topdown) if args.topdown else None
        try:
            if overhead:
                overhead_catalog = json.loads(overhead.read("maps/topdown/catalog.json"))
                missing = {entry["key"] for entry in collision_catalog} - set(overhead_catalog)
                if missing:
                    raise ValueError(f"Missing overhead map records: {sorted(missing)}")
                overhead_images = {f"maps/topdown/{key}.png" for key, metadata in overhead_catalog.items()
                                   if metadata.get("usable")}
                missing_images = overhead_images - set(overhead.namelist())
                if missing_images:
                    raise ValueError(f"Missing overhead map images: {sorted(missing_images)}")
            args.output.parent.mkdir(parents=True, exist_ok=True)
            with zipfile.ZipFile(args.output, "w") as output:
                for source in (base, scenes) + ((overhead,) if overhead else ()):
                    for item in source.infolist():
                        if item.is_dir() or (source is base and
                                             (item.filename.startswith("maps/rendering/") or
                                              (overhead and item.filename.startswith("maps/topdown/")))):
                            continue
                        output.writestr(item, source.read(item))
        finally:
            if overhead:
                overhead.close()
    print(f"Packaged {len(collision_catalog)} collision maps and {len(images)} distinct room renderings")


if __name__ == "__main__":
    main()
