"""Check that every referenced Dragon Quarter map image is packaged in the APK."""

import argparse
import json
from pathlib import Path
import zipfile


PREFIX = "assets/games/breath_of_fire_dragon_quarter/"


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("apk")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    registry = json.loads((root / "Assets/app-assets/game_asset_packs.json").read_text(encoding="utf-8"))
    pack = next(item for item in registry["packs"] if item["gameId"] == "breath_of_fire_dragon_quarter")
    base_url = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/" + registry["branch"] + "/"
    entries = {}
    for shard in pack["shards"]:
        path = root / shard["url"].removeprefix(base_url)
        with zipfile.ZipFile(path) as archive:
            for entry in archive.infolist():
                if entry.filename in entries:
                    raise SystemExit("Duplicate Dragon Quarter map entry: " + entry.filename)
                entries[entry.filename] = (path, entry.filename)

    def read(name):
        path, entry_name = entries[name]
        with zipfile.ZipFile(path) as archive:
            return archive.read(entry_name)

    rooms = json.loads(read("maps/catalog.json"))
    renderings = json.loads(read("maps/rendering/catalog.json"))
    topdowns = json.loads(read("maps/topdown/catalog.json"))
    actors = json.loads(read("maps/actors/catalog.json"))
    required = {"maps/collision/" + room["key"] + ".png" for room in rooms}
    for area, metadata in renderings.items():
        if not metadata.get("usable", True):
            continue
        for view in metadata.get("views", [metadata]):
            if view.get("usable", True):
                required.add("maps/rendering/" + view.get("image", area) + ".png")
    for key, metadata in topdowns.items():
        if metadata.get("usable", False):
            required.add("maps/topdown/" + key + ".png")
    for actor in actors:
        required.add(actor["threeDimensional"])
        required.add(actor["topdown"])
    missing = sorted(required - entries.keys())
    if missing:
        raise SystemExit("Missing Dragon Quarter map pack assets: " + ", ".join(missing))
    with zipfile.ZipFile(args.apk) as apk:
        embedded = [name for name in apk.namelist() if name.startswith(PREFIX + "maps/")]
        if embedded:
            raise SystemExit(f"Dragon Quarter still has {len(embedded)} embedded maps in the APK")
    print(f"Verified {len(required)} Dragon Quarter map and actor images in downloadable ZIPs.")


if __name__ == "__main__":
    main()
