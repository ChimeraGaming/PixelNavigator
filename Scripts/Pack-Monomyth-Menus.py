"""Add native Monomyth menus while preserving the delivered map download URLs."""
import argparse
import hashlib
import json
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build/monomyth-native-menus-053"
PREFIX = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/"
GAME = "pokemon_monomyth"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def write(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf8")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--register", action="store_true")
    args = parser.parse_args()
    original = json.loads((ROOT / "build/monomyth-053/asset-package.json").read_bytes())
    if original["pack"]["installVersion"] != "v1.0-r2":
        raise ValueError("The preserved release's asset manifest changed")
    pack = dict(original["pack"])
    pack["shards"] = list(pack["shards"])
    expected = json.loads((ROOT / "build/monomyth-053/expected-files.json").read_bytes())
    for shard in pack["shards"]:
        if not shard["url"].startswith(PREFIX):
            raise ValueError("Unexpected original download URL")
        path = ROOT / shard["url"][len(PREFIX):]
        data = path.read_bytes()
        if len(data) != shard["bytes"] or digest(data) != shard["sha256"]:
            raise ValueError("A delivered map shard changed")
    stage = BUILD / "stage/games" / GAME
    files = {}
    for path in sorted(stage.rglob("*")):
        if not path.is_file():
            continue
        if path.is_symlink() or not path.resolve().is_relative_to(stage.resolve()):
            raise ValueError("Native menu asset escapes its staging folder")
        name = path.relative_to(stage).as_posix()
        allowed_override=name=="battle_dex/map_items.json"
        if not (name.startswith("hud/") or allowed_override) or name in expected and not allowed_override:
            raise ValueError("Unexpected native menu or item-metadata overlay: " + name)
        files[name] = path.read_bytes()
        if name.endswith(".json"):
            json.loads(files[name])
    if not {"hud/badges.png", "hud/native/bag/metadata.json", "hud/native/party/metadata.json"}.issubset(files):
        raise ValueError("Native Bag, Party and badge assets are incomplete")
    destination = ROOT / "Maps/GBA/pokemon/pokemon_monomyth/v1.0-r3"
    destination.mkdir(parents=True, exist_ok=True)
    target = destination / "pokemon_monomyth_native_menus_v1.0_r3.zip"
    # Preserve old releases and the strict no-duplicate download-entry check.
    # Only reissue a base shard when this update replaces an entry inside it.
    base_shards=[]
    for index,shard in enumerate(pack["shards"],1):
        original_path=ROOT/shard["url"][len(PREFIX):]
        with ZipFile(original_path) as source:
            replaced=set(source.namelist())&set(files)
            if not replaced:
                base_shards.append(shard);continue
            if replaced!={"battle_dex/map_items.json"}:
                raise ValueError("Unexpected replacement in a preserved base shard")
            revised=destination/("pokemon_monomyth_base_part%02d_v1.0_r3.zip"%index)
            with ZipFile(revised,"w",ZIP_DEFLATED,compresslevel=9) as archive:
                for entry in source.infolist():
                    if entry.filename not in replaced:
                        archive.writestr(entry,source.read(entry),compress_type=ZIP_DEFLATED,compresslevel=9)
        with ZipFile(revised) as archive:
            if archive.testzip() is not None:
                raise ValueError("Reissued base shard failed verification")
        base_shards.append({"name":revised.name,"url":PREFIX+revised.relative_to(ROOT).as_posix(),
                            "bytes":revised.stat().st_size,"sha256":digest(revised.read_bytes())})
    pack["shards"]=base_shards
    with ZipFile(target, "w", ZIP_DEFLATED, compresslevel=9) as archive:
        for name, data in files.items():
            entry = ZipInfo(name, (2026, 1, 1, 0, 0, 0))
            archive.writestr(entry, data, compress_type=ZIP_DEFLATED, compresslevel=9)
    with ZipFile(target) as archive:
        if archive.testzip() is not None or set(archive.namelist()) != set(files):
            raise ValueError("Native menu package verification failed")
        for name, data in files.items():
            if archive.read(name) != data:
                raise ValueError("Native menu asset differs after packaging")
            expected[name] = {"bytes": len(data), "sha256": digest(data)}
    relative = target.relative_to(ROOT).as_posix()
    pack["shards"].append({"name": target.name, "url": PREFIX + relative,
                            "bytes": target.stat().st_size, "sha256": digest(target.read_bytes())})
    pack["installVersion"] = "v1.0-r3"
    pack["installedBytes"] = sum(row["bytes"] for row in expected.values())
    write(BUILD / "expected-files.json", expected)
    write(BUILD / "asset-package.json", {"romSha256": original["romSha256"], "fileCount": len(expected), "pack": pack})
    if args.register:
        path = ROOT / "Assets/app-assets/game_asset_packs.json"
        registry = json.loads(path.read_bytes())
        registry["packs"] = [row for row in registry["packs"] if row["gameId"] != GAME] + [pack]
        write(path, registry)
        path = ROOT / "Scripts/bundled-maps.json"
        groups = json.loads(path.read_bytes())
        group = {"game": GAME, "archives": [row["url"][len(PREFIX):] for row in pack["shards"]], "entries": sorted(expected)}
        write(path, [row for row in groups if row["game"] != GAME] + [group])
    print(json.dumps({"files": len(expected), "newMenuFiles": len(files), "newDownloadBytes": target.stat().st_size,
                      "installedBytes": pack["installedBytes"], "originalShardFilesPreserved": 5, "registered": args.register}))


if __name__ == "__main__":
    main()
