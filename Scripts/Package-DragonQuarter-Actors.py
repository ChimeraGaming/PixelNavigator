"""Add original actor renders to an existing Dragon Quarter map package."""

import argparse
import json
import pathlib
import zipfile


def package(base_path, actor_path, output_path):
    if output_path.resolve() in (base_path.resolve(), actor_path.resolve()):
        raise ValueError("Output must be a separate staging file")
    with zipfile.ZipFile(base_path) as base, zipfile.ZipFile(actor_path) as actors:
        catalog = json.loads(actors.read("maps/actors/catalog.json"))
        if not catalog or len({entry["pointer"] for entry in catalog}) != len(catalog):
            raise ValueError("Missing or duplicate actor model pointers")
        wanted = {entry[view] for entry in catalog for view in ("threeDimensional", "topdown")}
        if not wanted.issubset(actors.namelist()):
            raise ValueError("Missing actor sprite images")
        base_names = {item.filename for item in base.infolist() if not item.is_dir()
                      and not item.filename.startswith("maps/actors/")}
        actor_names = {item.filename for item in actors.infolist() if not item.is_dir()}
        if base_names & actor_names:
            raise ValueError("Actor files collide with room map files")
        output_path.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(output_path, "w") as output:
            for source in (base, actors):
                for item in source.infolist():
                    if item.is_dir() or (source is base and item.filename.startswith("maps/actors/")):
                        continue
                    output.writestr(item, source.read(item))
    print(f"Packaged {len(catalog)} actor models with {len(base_names)} room map files")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("base", type=pathlib.Path)
    parser.add_argument("actors", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    args = parser.parse_args()
    package(args.base, args.actors, args.output)


if __name__ == "__main__":
    main()
