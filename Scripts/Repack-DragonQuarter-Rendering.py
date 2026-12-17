"""Split Dragon Quarter rendering maps into ZIPs small enough for web uploads."""

import hashlib
import json
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_STORED


ROOT = Path(__file__).resolve().parents[1]
FOLDER = ROOT / "Maps/PS2/breath_of_fire/breath_of_fire_dragon_quarter/usa"
STEM = "breath_of_fire_dragon_quarter_rendering_usa"
PART_NAMES = [f"{STEM}_part{index:02d}.zip" for index in range(1, 5)]
MAX_PART_BYTES = 25_000_000


def digest(data):
    return hashlib.sha256(data).digest()


def main():
    sources = sorted(FOLDER.glob(STEM + "_part*.zip"))
    original = FOLDER / (STEM + ".zip")
    if original.is_file():
        sources.append(original)
    if not sources:
        raise FileNotFoundError("Dragon Quarter rendering ZIPs are missing")

    if len(sources) == 4 and [path.name for path in sources] == PART_NAMES:
        for path in sources:
            assert path.stat().st_size < MAX_PART_BYTES, path
            with ZipFile(path) as archive:
                assert archive.testzip() is None, path
        print("Dragon Quarter rendering parts are already below 25 MB.")
        return

    entries = {}
    for path in sources:
        with ZipFile(path) as archive:
            assert archive.testzip() is None, path
            for info in archive.infolist():
                if info.is_dir():
                    continue
                if info.filename in entries:
                    raise ValueError("Repeated rendering asset: " + info.filename)
                entries[info.filename] = archive.read(info)

    groups = [[] for _ in PART_NAMES]
    sizes = [0] * len(groups)
    for name, data in sorted(entries.items(), key=lambda item: (-len(item[1]), item[0])):
        index = min(range(len(groups)), key=lambda item: sizes[item])
        groups[index].append((name, data))
        sizes[index] += len(data)

    temp_folder = ROOT / "build/game-pack-temp/dragon-quarter-rendering"
    temp_folder.mkdir(parents=True, exist_ok=True)
    expected = {name: digest(data) for name, data in entries.items()}
    actual = {}
    for part_name, group in zip(PART_NAMES, groups):
        path = temp_folder / part_name
        with ZipFile(path, "w", allowZip64=True) as output:
            for name, data in sorted(group):
                info = ZipInfo(name, (2026, 1, 1, 0, 0, 0))
                info.compress_type = ZIP_STORED
                output.writestr(info, data)
        if path.stat().st_size >= MAX_PART_BYTES:
            raise ValueError("Rendering ZIP is too large for upload: " + str(path))
        with ZipFile(path) as archive:
            assert archive.testzip() is None, path
            for name in archive.namelist():
                if name in actual:
                    raise ValueError("Repeated output asset: " + name)
                actual[name] = digest(archive.read(name))
    if actual != expected:
        raise ValueError("Rendering ZIP content changed during the split")

    registry_path = ROOT / "Assets/app-assets/game_asset_packs.json"
    registry = json.loads(registry_path.read_text(encoding="utf-8"))
    pack = next(item for item in registry["packs"] if item["gameId"] == "breath_of_fire_dragon_quarter")
    old_shards = [item for item in pack["shards"] if item["name"] in {path.name for path in sources}]
    if len(old_shards) != len(sources):
        raise ValueError("The rendering ZIP registry does not match the source files")
    position = pack["shards"].index(old_shards[0])
    base_url = old_shards[0]["url"].rsplit("/", 1)[0] + "/"
    new_shards = [
        {"name": name, "url": base_url + name, "sha256": "", "bytes": 0}
        for name in PART_NAMES
    ]
    pack["shards"] = [item for item in pack["shards"] if item not in old_shards]
    pack["shards"][position:position] = new_shards

    bundles_path = ROOT / "Scripts/bundled-maps.json"
    bundles = json.loads(bundles_path.read_text(encoding="utf-8"))
    group = next(item for item in bundles if item["game"] == "breath_of_fire_dragon_quarter")
    old_paths = [item for item in group["archives"] if Path(item).name in {path.name for path in sources}]
    if old_paths:
        position = group["archives"].index(old_paths[0])
        group["archives"] = [item for item in group["archives"] if item not in old_paths]
        relative_folder = FOLDER.relative_to(ROOT).as_posix()
        group["archives"][position:position] = [relative_folder + "/" + name for name in PART_NAMES]

    backup = ROOT / "build/backups/dragon-quarter-rendering-50mb"
    backup.mkdir(parents=True, exist_ok=True)
    for path in sources:
        path.replace(backup / path.name)
    for name in PART_NAMES:
        (temp_folder / name).replace(FOLDER / name)
    registry_path.write_text(json.dumps(registry, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    if old_paths:
        bundles_path.write_text(json.dumps(bundles, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"Split {len(entries)} Dragon Quarter rendering assets into four ZIPs below 25 MB each.")


if __name__ == "__main__":
    main()
