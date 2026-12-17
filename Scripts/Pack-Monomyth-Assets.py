"""Combine the exact Monomyth map and menu assets into verified download shards."""
import argparse
import hashlib
import json
import zipfile
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build/monomyth-053"
GAME = "pokemon_monomyth"
VERSION = "v1.0-r2"
ROM_SHA = "9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db"
LIMIT = 24 * 1024 * 1024
DEST = ROOT / "Maps/GBA/pokemon/pokemon_monomyth/v1.0"


def write_json(path, value, pretty=False):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2 if pretty else None,
                               separators=None if pretty else (",", ":")) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--register", action="store_true")
    args = parser.parse_args()
    assert hashlib.sha256((BUILD / "rom/monomyth_v1_0.gba").read_bytes()).hexdigest() == ROM_SHA
    files = {}
    for part in ("atlas", "dex", "state"):
        folder = BUILD / part / "stage/games" / GAME
        if part == "state" and not folder.exists():
            continue
        assert folder.is_dir(), folder
        paths = sorted(path for path in folder.rglob("*") if path.is_file())
        assert paths, folder
        for path in paths:
            name = path.relative_to(folder).as_posix()
            assert not path.is_symlink() and path.resolve().is_relative_to(folder.resolve())
            assert ".." not in PurePosixPath(name).parts and "\\" not in name
            data = path.read_bytes()
            if name.endswith(".json"):
                json.loads(data)
            previous = files.get(name)
            if previous is not None and previous != data:
                raise ValueError("Conflicting native assets: " + name)
            files[name] = data
    assert any(name.startswith("maps/") and name.endswith(".png") for name in files)
    assert any(name.startswith("battle_dex/") for name in files)
    DEST.mkdir(parents=True, exist_ok=True)
    assert DEST.resolve().is_relative_to((ROOT / "Maps/GBA/pokemon/pokemon_monomyth").resolve())
    archives = []
    archive = None
    try:
        for name, data in sorted(files.items()):
            if archive is None:
                target = DEST / (GAME + "_game_assets_v1.0_part%02d.zip" % (len(archives) + 1))
                archive = zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED, compresslevel=9)
                archives.append(target)
            entry = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
            entry.compress_type = zipfile.ZIP_DEFLATED
            archive.writestr(entry, data, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
            if archive.fp.tell() >= LIMIT:
                archive.close()
                archive = None
    finally:
        if archive is not None:
            archive.close()
    # Only old shards produced by this exact game/version build are superseded.
    for old in DEST.glob(GAME + "_game_assets_v1.0_part*.zip"):
        if old not in archives:
            assert old.parent.resolve() == DEST.resolve()
            old.unlink()
    shards = []
    for archive in archives:
        assert archive.stat().st_size < 100 * 1024 * 1024
        relative = archive.relative_to(ROOT).as_posix()
        with zipfile.ZipFile(archive) as packed:
            assert packed.testzip() is None
        shards.append({"name": archive.name,
                       "url": "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/" + relative,
                       "sha256": hashlib.sha256(archive.read_bytes()).hexdigest(),
                       "bytes": archive.stat().st_size})
    pack = {"gameId": GAME, "displayName": "Pokémon Monomyth", "version": "v1.0",
            "installVersion": VERSION, "installedBytes": sum(map(len, files.values())), "shards": shards}
    expected = {name: {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
                for name, data in sorted(files.items())}
    write_json(BUILD / "expected-files.json", expected)
    write_json(BUILD / "asset-package.json", {"romSha256": ROM_SHA, "fileCount": len(files), "pack": pack}, True)
    if args.register:
        registry_path = ROOT / "Assets/app-assets/game_asset_packs.json"
        registry = json.loads(registry_path.read_bytes())
        registry["packs"] = [item for item in registry["packs"] if item["gameId"] != GAME] + [pack]
        write_json(registry_path, registry)
        demand_path = ROOT / "Scripts/on-demand-map-packs.json"
        demand = json.loads(demand_path.read_bytes())
        write_json(demand_path, sorted(set(demand) | {GAME}))
        groups_path = ROOT / "Scripts/bundled-maps.json"
        groups = json.loads(groups_path.read_bytes())
        group = {"game": GAME, "archives": [path.relative_to(ROOT).as_posix() for path in archives],
                 "entries": sorted(files)}
        write_json(groups_path, [item for item in groups if item["game"] != GAME] + [group])
    print(json.dumps({"files": len(files), "installedBytes": pack["installedBytes"],
                      "downloadBytes": sum(shard["bytes"] for shard in shards), "shards": len(shards),
                      "registered": args.register}, indent=2))


if __name__ == "__main__":
    main()
