"""Package the verified original FF2 atlas assets in the shared Dawn of Souls bundle."""
from __future__ import annotations

import argparse
import copy
import hashlib
import json
import shutil
import struct
import zipfile
from pathlib import Path, PurePosixPath

GAME = "final_fantasy_i_ii_dawn_of_souls_mob22"
ROM_SHA = "05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2"
MANIFEST = "ff2-atlas-manifest.json"
ARCHIVE = "Maps/GBA/final_fantasy/final_fantasy_i_ii_dawn_of_souls/mod_of_balance_2_2_enhanced/final_fantasy_ii_maps_mob22_enhanced.zip"


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def read_catalog(path: Path, rom_sha: str) -> dict:
    value = json.loads(path.read_text(encoding="utf-8-sig"))
    if value.get("romSha256") != rom_sha:
        raise ValueError(f"ROM provenance differs: {path}")
    return value


def relative(name: str) -> str:
    path = PurePosixPath(name)
    if not name or "\\" in name or ":" in name or path.is_absolute() or any(p in ("", ".", "..") for p in path.parts):
        raise ValueError(f"Invalid asset path: {name}")
    return str(path)


def references(value):
    if isinstance(value, dict):
        for key, item in value.items():
            if key in ("file", "foregroundFile", "alternateFile") and isinstance(item, str) and item:
                yield relative(item)
            elif key == "variantFiles":
                if not isinstance(item, dict) or not all(isinstance(v, str) and v for v in item.values()):
                    raise ValueError("Invalid native image variant table")
                yield from (relative(v) for v in item.values())
            else:
                yield from references(item)
    elif isinstance(value, list):
        for item in value:
            yield from references(item)


def png_size(path: Path) -> tuple[int, int]:
    data = path.read_bytes()
    if data[:8] != b"\x89PNG\r\n\x1a\n" or data[12:16] != b"IHDR":
        raise ValueError(f"Invalid PNG asset: {path}")
    return struct.unpack_from(">II", data, 16)


def validate_frames(value, directory: Path):
    if isinstance(value, dict):
        if "file" in value and "width" in value and "height" in value:
            for name in set(references({k: value[k] for k in ("file", "variantFiles") if k in value})):
                if png_size(directory / name) != (value["width"], value["height"]):
                    raise ValueError(f"Native frame dimensions differ: {name}")
        for item in value.values():
            validate_frames(item, directory)
    elif isinstance(value, list):
        for item in value:
            validate_frames(item, directory)


def prepare(rom: Path, sources: dict[str, Path], destination: Path) -> tuple[list[str], dict]:
    rom_sha = sha(rom.read_bytes())
    if rom_sha != ROM_SHA:
        raise ValueError("The supplied ROM differs from the verified Mod of Balance2.2 Enhanced cartridge")
    catalog_paths = {key: source / ("ff2_art.json" if key == "art" else "catalog.json") for key, source in sources.items()}
    catalogs = {key: read_catalog(path, rom_sha) for key, path in catalog_paths.items()}
    normal, world, foreground = (catalogs[key] for key in ("normal", "world", "foreground"))
    sprites, items, art, doors = (catalogs[key] for key in ("sprites", "items", "art", "doors"))
    normal_ids = {str(n) for n in range(1, 393)}
    if set(normal["maps"]) != normal_ids or set(foreground["maps"]) != normal_ids or set(world["maps"]) != {"0"}:
        raise ValueError("Incomplete native terrain or foreground catalogs")
    if set(world["maps"]["0"]["variantFiles"]) != set(map(str, range(8))):
        raise ValueError("All eight native world profiles are required")
    if set(sprites["sprites"]) != set(map(str, range(110))):
        raise ValueError("Incomplete party/world-object sprite catalog")
    if any(destination.resolve() == source.resolve() or destination.resolve().is_relative_to(source.resolve()) for source in sources.values()):
        raise ValueError("Private staging must be separate from extraction sources")
    destination.mkdir(parents=True, exist_ok=True)
    entries = set()

    def save_json(name, value):
        name = relative(name)
        target = destination / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(json.dumps(value, indent=2) + "\n", encoding="utf-8")
        entries.add(name)

    def copy_image(source, filename, prefix, expected=None):
        filename = relative(filename)
        if not filename.endswith(".png"):
            raise ValueError("Only original PNG imagery is part of this runtime package")
        original = (source / filename).resolve()
        if not original.is_relative_to(source.resolve()) or not original.is_file():
            raise ValueError(f"Missing or external original image: {filename}")
        if expected and png_size(original) != expected:
            raise ValueError(f"Native map dimensions differ: {filename}")
        name = prefix + filename
        target = destination / name
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(original, target)
        entries.add(name)

    maps = {}
    for map_id in range(393):
        key = str(map_id)
        if map_id == 0:
            metadata = copy.deepcopy(world["maps"][key])
            for filename in set(references(metadata)):
                copy_image(sources["world"], filename, "maps/ff2/", (4096, 4096))
        else:
            metadata = copy.deepcopy(normal["maps"][key])
            metadata["file"] = f"ff2_{map_id:03d}.png"
            copy_image(sources["normal"], metadata["file"], "maps/ff2/", (768, 768))
            metadata.update(copy.deepcopy(foreground["maps"][key]))
            copy_image(sources["foreground"], metadata["foregroundFile"], "maps/ff2/", (768, 768))
        metadata["name"] = "Area " + key
        maps[key] = metadata
    save_json("maps/ff2/catalog.json", {"romSha256": rom_sha, "gamePart": 2, "maps": maps})

    for filename in set(references(sprites["sprites"])):
        copy_image(sources["sprites"], filename, "sprites/ff2/")
    validate_frames(sprites["sprites"], sources["sprites"])
    save_json("sprites/ff2/catalog.json", sprites)

    placements = sum(len(values) for values in items["maps"].values())
    if placements != 258 or sum(len(values) for values in art["maps"].values()) != placements:
        raise ValueError("Incomplete native chest placement/art coverage")
    for map_id, values in items["maps"].items():
        for value in values:
            pair = art["maps"][map_id][str(value["id"])]
            if set(pair) != {"closed", "opened"}:
                raise ValueError("A native chest state is missing")
    for filename in set(references(art["maps"])):
        copy_image(sources["art"], filename, "items/", (16, 16))
    validate_frames(art["maps"], sources["art"])
    save_json("items/ff2_catalog.json", items)
    save_json("items/ff2_art.json", art)

    door_count = sum(len(values) for values in doors["maps"].values())
    if door_count != 251:
        raise ValueError("Incomplete native door coverage")
    for filename in set(references(doors["maps"])):
        copy_image(sources["doors"], filename, "doors/ff2/")
    validate_frames(doors["maps"], sources["doors"])
    save_json("doors/ff2/catalog.json", doors)

    coverage = {"maps": 393, "normalMaps": 392, "worldProfiles": 8, "foregrounds": 392,
                "spriteCatalogEntries": 110, "spriteFrames": sum(len(s["frames"]) for s in sprites["sprites"].values()),
                "spriteImages": len(set(references(sprites["sprites"]))), "placedChests": placements,
                "chestFrames": len(set(references(art["maps"]))), "doors": door_count,
                "doorFrames": len(set(references(doors["maps"])))}
    ordered = sorted(entries)
    manifest = {"game": GAME, "gamePart": 2, "romSha256": rom_sha,
                "content": "Original FF2 terrain, native story profiles, foregrounds, sprites, chests and doors",
                "coverage": coverage,
                "sourceCatalogSha256": {key: sha(path.read_bytes()) for key, path in catalog_paths.items()},
                "files": {name: sha((destination / name).read_bytes()) for name in ordered}}
    save_json(MANIFEST, manifest)
    ordered = sorted(entries)
    # This build-only list is deliberately excluded from the public runtime ZIP.
    (destination / "bundle-entries.json").write_text(json.dumps(ordered, indent=2) + "\n", encoding="utf-8")
    return ordered, coverage


def validate_archive(archive: Path, expected_entries: list[str]) -> None:
    with zipfile.ZipFile(archive) as bundle:
        names = bundle.namelist()
        if len(names) != len(set(names)) or set(names) != set(expected_entries):
            raise ValueError("Duplicate or unexpected packaged assets")
        if bundle.testzip() is not None:
            raise ValueError("A packaged asset failed ZIP CRC verification")
        manifest = json.loads(bundle.read(MANIFEST))
        if manifest["romSha256"] != ROM_SHA:
            raise ValueError("Packaged source ROM provenance differs")
        if set(manifest["files"]) != set(names) - {MANIFEST}:
            raise ValueError("Per-file manifest coverage is incomplete")
        for name, digest in manifest["files"].items():
            if sha(bundle.read(name)) != digest:
                raise ValueError(f"Packaged hash differs: {name}")
        for catalog, prefix in [("maps/ff2/catalog.json", "maps/ff2/"),
                                ("sprites/ff2/catalog.json", "sprites/ff2/"),
                                ("items/ff2_art.json", "items/"),
                                ("doors/ff2/catalog.json", "doors/ff2/")]:
            for filename in references(json.loads(bundle.read(catalog))):
                if prefix + filename not in names:
                    raise ValueError(f"Unresolved packaged image: {catalog}: {filename}")
        allowed = ("maps/ff2/", "sprites/ff2/", "items/ff2_", "doors/ff2/")
        if any(name != MANIFEST and not name.startswith(allowed) for name in names):
            raise ValueError("Unexpected research or extraction artifact in runtime ZIP")
        if any(not name.endswith((".png", ".json")) for name in names):
            raise ValueError("Unexpected runtime asset type")


def register(manifest_path: Path, repository: Path, archive: Path, entries: list[str]):
    archive_name = archive.resolve().relative_to(repository.resolve()).as_posix()
    groups = json.loads(manifest_path.read_text(encoding="utf-8-sig"))
    old = copy.deepcopy(groups)
    matches = [group for group in groups if group.get("game") == GAME]
    if len(matches) != 1:
        raise ValueError("Expected exactly one shared FF1/FF2 game group")
    group = matches[0]
    prefixes = ("maps/ff2/", "sprites/ff2/", "items/ff2_", "doors/ff2/")
    existing = [name for name in group["entries"] if name != MANIFEST and not name.startswith(prefixes)]
    group["entries"] = existing + entries
    if len(group["entries"]) != len(set(group["entries"])):
        raise ValueError("Shared game manifest contains duplicate entries")
    if archive_name not in group["archives"]:
        group["archives"].append(archive_name)
    for before, after in zip(old, groups):
        if before.get("game") != GAME and before != after:
            raise ValueError("Unrelated bundled game changed")
    if not all(name in group["entries"] for name in existing):
        raise ValueError("Existing FF1 assets were removed")
    temporary = manifest_path.with_name(manifest_path.name + ".tmp")
    temporary.write_text(json.dumps(groups, separators=(",", ":"), ensure_ascii=False) + "\n", encoding="utf-8")
    temporary.replace(manifest_path)
    return len(group["archives"]), len(group["entries"])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("destination", type=Path)
    repository = Path(__file__).resolve().parents[1]
    defaults = {"normal": "ff2-probe/normal-terrain", "world": "ff2-probe/world-terrain", "sprites": "ff2-sprites-v2",
                "items": "ff2-items", "art": "ff2-item-art", "foreground": "ff2-foreground", "doors": "ff2-doors-v3"}
    for key, value in defaults.items():
        parser.add_argument("--" + key, type=Path, default=repository / "build" / value)
    parser.add_argument("--zip", dest="archive", type=Path, default=repository / ARCHIVE)
    parser.add_argument("--register", action="store_true")
    parser.add_argument("--bundled-manifest", type=Path, default=repository / "Scripts/bundled-maps.json")
    args = parser.parse_args()
    entries, coverage = prepare(args.rom, {key: getattr(args, key) for key in defaults}, args.destination)
    args.archive.parent.mkdir(parents=True, exist_ok=True)
    temporary = args.archive.with_name(args.archive.name + ".tmp")
    with zipfile.ZipFile(temporary, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as bundle:
        for name in entries:
            info = zipfile.ZipInfo(name, date_time=(2026, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            bundle.writestr(info, (args.destination / name).read_bytes())
    validate_archive(temporary, entries)
    temporary.replace(args.archive)
    result = {"archive": str(args.archive), "archiveSha256": sha(args.archive.read_bytes()),
              "entries": len(entries), "bytes": args.archive.stat().st_size, "coverage": coverage}
    if args.register:
        archives, total = register(args.bundled_manifest, repository, args.archive, entries)
        result.update(sharedArchives=archives, sharedEntries=total)
    (args.destination / "package-report.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
