"""Keep overhead maps with enough original floor geometry to be useful."""

import argparse
import io
import json
import pathlib
import zipfile

from PIL import Image


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=pathlib.Path)
    parser.add_argument("output", type=pathlib.Path)
    args = parser.parse_args()
    if args.source.resolve() == args.output.resolve():
        raise ValueError("Output must be separate from source")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(args.source) as source:
        catalog = json.loads(source.read("maps/topdown/catalog.json"))
        usable = set()
        for key, metadata in catalog.items():
            metadata["usable"] = metadata.get("coverage", 0) >= .20
            if metadata["usable"]:
                usable.add(key)
                with Image.open(io.BytesIO(source.read(f"maps/topdown/{key}.png"))) as image:
                    metadata["rotated"] = image.height > image.width * 1.1
                    metadata["width"] = image.height if metadata["rotated"] else image.width
                    metadata["height"] = image.width if metadata["rotated"] else image.height
        with zipfile.ZipFile(args.output, "w") as output:
            for item in source.infolist():
                if item.filename == "maps/topdown/catalog.json":
                    output.writestr(item, json.dumps(catalog, separators=(",", ":")) + "\n")
                elif pathlib.PurePosixPath(item.filename).stem in usable:
                    key = pathlib.PurePosixPath(item.filename).stem
                    if catalog[key]["rotated"]:
                        with Image.open(io.BytesIO(source.read(item))) as image:
                            rotated = image.transpose(Image.Transpose.ROTATE_270)
                            data = io.BytesIO()
                            rotated.save(data, format="PNG", optimize=True)
                            output.writestr(item, data.getvalue())
                    else:
                        output.writestr(item, source.read(item))
    print(f"Usable overhead maps: {len(usable)}/{len(catalog)}")


if __name__ == "__main__":
    main()
