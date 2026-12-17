"""Prepare FF1 original terrain and sprite assets, and optionally write a map ZIP."""
from __future__ import annotations

import argparse
import copy
import hashlib
import importlib.util
import json
import shutil
import struct
import unicodedata
import zipfile
from pathlib import Path, PurePosixPath


def module(name: str, filename: str):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(filename))
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


maps = module("dawn_maps", "Extract-DawnOfSoulsMaps.py")
sprites = module("dawn_sprites", "Extract-DawnOfSoulsSprites.py")
variants = module("dawn_variants", "Extract-DawnOfSoulsTerrainVariants.py")
doors = module("dawn_doors", "Extract-DawnOfSoulsDoors.py")
items = module("dawn_items", "Extract-DawnOfSoulsItems.py")


def native_map_name(data: bytes, map_id: int) -> str:
    record = maps.MAP_RECORDS + map_id * maps.MAP_RECORD_SIZE
    address = struct.unpack_from("<I", data, record + 16)[0]
    offset = maps.pointer(data, record + (16 if address else 12))
    end = data.index(0, offset)
    if end - offset > 512:
        raise ValueError("Unterminated native map name")
    value = unicodedata.normalize("NFKC", data[offset:end].decode("cp932"))
    return " ".join(value.split())


def prepare(rom: Path, maps_source: Path, sprites_source: Path, destination: Path) -> list[str]:
    data = rom.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    terrain = json.loads((maps_source / "catalog.json").read_text())
    actors = json.loads((sprites_source / "catalog.json").read_text())
    if terrain["romSha256"] != sha or actors["romSha256"] != sha:
        raise ValueError("Terrain and sprites must match the supplied ROM")
    if set(terrain["maps"]) != {str(n) for n in range(maps.MAP_COUNT)}:
        raise ValueError("Base terrain catalog is incomplete")
    if set(actors["sprites"]) != {str(n) for n in range(sprites.SPRITE_COUNT)}:
        raise ValueError("Field sprite catalog is incomplete")
    if destination.resolve() in (maps_source.resolve(), sprites_source.resolve()):
        raise ValueError("Staging destination must differ from extraction sources")
    entries = []
    (destination / "maps").mkdir(parents=True, exist_ok=True)
    for map_id, entry in terrain["maps"].items():
        filename = entry["file"]
        if Path(filename).name != filename:
            raise ValueError("Unexpected terrain file path")
        shutil.copy2(maps_source / filename, destination / "maps" / filename)
        entries.append("maps/" + filename)
        mode = struct.unpack_from("<I", data, maps.MAP_RECORDS + int(map_id) * maps.MAP_RECORD_SIZE + 8)[0]
        entry["nativeMode"] = mode
        entry["name"] = native_map_name(data, int(map_id))
        if mode == 1:
            alternate = f"ff1_{int(map_id):03d}_alternate.png"
            maps.render_map(data, int(map_id), True).save(destination / "maps" / alternate)
            entry["alternateFile"] = alternate
            entries.append("maps/" + alternate)
    world = variants.extract(data, destination / "maps")
    terrain["maps"]["0"]["variantFiles"] = world["variantFiles"]
    entries.extend("maps/" + file for file in world["variantFiles"].values())
    (destination / "maps/catalog.json").write_text(json.dumps(terrain, indent=2) + "\n")
    entries.append("maps/catalog.json")
    (destination / "sprites").mkdir(exist_ok=True)
    for sprite in list(actors["sprites"].values()) + list(actors.get("objects", {}).values()):
        for frame in sprite["frames"].values():
            filename = frame["file"]
            target = (destination / "sprites" / filename).resolve()
            if not target.is_relative_to((destination / "sprites").resolve()):
                raise ValueError("Unexpected sprite file path")
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(sprites_source / filename, target)
            entries.append("sprites/" + filename)
    (destination / "sprites/catalog.json").write_text(json.dumps(actors, indent=2) + "\n")
    entries.append("sprites/catalog.json")
    door_catalog = doors.extract(data, destination / "doors")
    entries.append("doors/catalog.json")
    for resource in door_catalog["tilesets"].values():
        entries.extend("doors/" + frame["file"] for frame in resource["frames"].values())
    item_catalog = items.extract(data)
    (destination / "items").mkdir(exist_ok=True)
    (destination / "items/catalog.json").write_text(json.dumps(item_catalog, indent=2) + "\n")
    entries.append("items/catalog.json")
    entries = sorted(set(entries))
    manifest = {"game": "final_fantasy_i_ii_dawn_of_souls_mob22", "romSha256": sha,
                "content": "FF1 original terrain, story variants, doors, field sprites and native item records",
                "files": {entry: hashlib.sha256((destination / entry).read_bytes()).hexdigest() for entry in entries}}
    (destination / "atlas-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    entries.append("atlas-manifest.json")
    return entries


GAME = "final_fantasy_i_ii_dawn_of_souls_mob22"


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def safe_file(root: Path, name: str) -> Path:
    relative = PurePosixPath(name)
    if (not name or "\\" in name or ":" in name or relative.is_absolute()
            or relative.as_posix() != name or any(part in (".", "..") for part in relative.parts)):
        raise ValueError(f"Unexpected asset path: {name}")
    result = (root / name).resolve()
    if not result.is_relative_to(root.resolve()):
        raise ValueError(f"Asset path escapes its source: {name}")
    return result


def augment_foreground(rom: Path, base: Path, foreground: Path, destination: Path,
                       base_archive: Path | None = None) -> tuple[list[str], dict]:
    """Copy a verified stage and add original foregrounds without regenerating old artwork."""
    from PIL import Image
    sha = digest(rom)
    if sha != items.ROM_SHA256:
        raise ValueError("Foreground packaging requires the verified Mod of Balance ROM")
    manifest = json.loads((base / "atlas-manifest.json").read_text(encoding="utf-8"))
    entries = json.loads((base / "bundle-entries.json").read_text(encoding="utf-8"))
    if (manifest["game"] != GAME or manifest["romSha256"] != sha
            or len(entries) != len(set(entries))
            or set(entries) != set(manifest["files"]) | {"atlas-manifest.json"}):
        raise ValueError("Base stage identity or entry manifest is invalid")
    old_hashes = {}
    for name in entries:
        old_hashes[name] = digest(safe_file(base, name))
        if name != "atlas-manifest.json" and old_hashes[name] != manifest["files"][name]:
            raise ValueError(f"Base stage asset differs from its manifest: {name}")
    archive_sha = None
    if base_archive is not None:
        archive_sha = digest(base_archive)
        with zipfile.ZipFile(base_archive) as archive:
            names = archive.namelist()
            if len(names) != len(set(names)) or set(names) != set(entries):
                raise ValueError("Base archive and stage entries differ")
            for name in entries:
                if hashlib.sha256(archive.read(name)).hexdigest() != old_hashes[name]:
                    raise ValueError(f"Base archive differs from verified stage: {name}")
    terrain = json.loads((base / "maps/catalog.json").read_text(encoding="utf-8"))
    source = json.loads((foreground / "catalog.json").read_text(encoding="utf-8"))
    expected_maps = {str(index) for index in range(maps.MAP_COUNT)}
    if (terrain["romSha256"] != sha or source["romSha256"] != sha or source["gamePart"] != 1
            or source["nativePriority"] != 1 or set(terrain["maps"]) != expected_maps
            or set(source["maps"]) != expected_maps):
        raise ValueError("Foregrounds and complete native base map catalog must match the ROM")
    copied = {}
    merged = copy.deepcopy(terrain)
    for map_id, metadata in source["maps"].items():
        original = terrain["maps"][map_id]
        if not set(metadata).issubset({"foregroundFile", "alternateForegroundFile", "variantForegroundFiles"}):
            raise ValueError(f"Unexpected foreground metadata on map {map_id}")
        references = [metadata["foregroundFile"]]
        if ("alternateForegroundFile" in metadata) != ("alternateFile" in original):
            raise ValueError(f"Alternate foreground coverage differs on map {map_id}")
        if "alternateForegroundFile" in metadata:
            references.append(metadata["alternateForegroundFile"])
        profiles = metadata.get("variantForegroundFiles")
        if map_id == "0":
            if profiles is None or set(profiles) != {"beforeBridge", "bridgeBuilt", "canalOpen"}:
                raise ValueError("World foreground story profiles are incomplete")
            references.extend(profiles.values())
        elif profiles is not None:
            raise ValueError("Only the world map has story foreground profiles")
        for filename in references:
            if not filename.startswith("foreground/") or not filename.endswith(".png"):
                raise ValueError(f"Unexpected native foreground file: {filename}")
            name = "maps/" + filename
            if name in old_hashes:
                raise ValueError(f"Foreground would replace an old asset: {name}")
            path = safe_file(foreground, filename)
            with Image.open(path) as image:
                if image.mode != "RGBA" or image.size != (original["width"], original["height"]):
                    raise ValueError(f"Foreground image format or dimensions differ: {filename}")
                image.verify()
            copied[name] = path
        merged["maps"][map_id].update(copy.deepcopy(metadata))
    if len(copied) != 339:
        raise ValueError(f"Expected 339 native foreground images, found {len(copied)}")
    for source_path in (base, foreground):
        if (destination.resolve().is_relative_to(source_path.resolve())
                or source_path.resolve().is_relative_to(destination.resolve())):
            raise ValueError("New stage must be separate from its source folders")
    if destination.exists() and any(destination.iterdir()):
        raise ValueError("New foreground stage must be empty")
    destination.mkdir(parents=True, exist_ok=True)
    for name in entries:
        target = safe_file(destination, name)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(base / name, target)
    for name, path in copied.items():
        target = safe_file(destination, name)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(path, target)
    (destination / "maps/catalog.json").write_text(json.dumps(merged, indent=2) + "\n", encoding="utf-8")
    added = sorted(copied)
    all_files = sorted((set(entries) | set(added)) - {"atlas-manifest.json"})
    updated = copy.deepcopy(manifest)
    updated["content"] = "FF1 original terrain, story variants, native foregrounds, doors, field sprites and item records"
    updated["foregroundCatalogSha256"] = digest(foreground / "catalog.json")
    updated["files"] = {name: digest(destination / name) for name in all_files}
    (destination / "atlas-manifest.json").write_text(json.dumps(updated, indent=2) + "\n", encoding="utf-8")
    changed = sorted(name for name in entries if digest(destination / name) != old_hashes[name])
    if set(changed) != {"maps/catalog.json", "atlas-manifest.json"}:
        raise ValueError(f"Unexpected changed old assets: {changed}")
    result = all_files + ["atlas-manifest.json"]
    report = {"romSha256": sha, "baseArchiveSha256": archive_sha,
              "baseManifestSha256": old_hashes["atlas-manifest.json"],
              "foregroundCatalogSha256": updated["foregroundCatalogSha256"],
              "baseEntries": len(entries), "finalEntries": len(result),
              "unchangedOldAssets": len(entries) - len(changed), "changedOldAssets": changed,
              "addedForegroundImages": len(added)}
    return result, report


def augment_title(rom: Path, base: Path, title: Path, destination: Path) -> tuple[list[str], dict]:
    sha = digest(rom)
    manifest = json.loads((base / "atlas-manifest.json").read_text())
    entries = json.loads((base / "bundle-entries.json").read_text())
    catalog = json.loads((title / "catalog.json").read_text())
    if manifest["romSha256"] != sha or catalog["romSha256"] != sha:
        raise ValueError("Title and atlas must use the supplied original ROM")
    if set(catalog["selections"]) != {"0", "1", "2"} or len(catalog["files"]) != 8:
        raise ValueError("Original title choices are incomplete")
    if destination.exists() and any(destination.iterdir()):
        raise ValueError("New title stage must be empty")
    if destination.resolve().is_relative_to(base.resolve()) or base.resolve().is_relative_to(destination.resolve()):
        raise ValueError("Title stage must be separate from its source")
    for name in entries:
        source = safe_file(base, name)
        if name != "atlas-manifest.json" and digest(source) != manifest["files"][name]:
            raise ValueError("Base asset differs: " + name)
        target = safe_file(destination, name)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, target)
    added = {"menu/catalog.json"}
    for name, sha256 in catalog["files"].items():
        if digest(safe_file(title, name)) != sha256:
            raise ValueError("Title artwork differs: " + name)
        added.add("menu/" + name)
    for name in added:
        target = safe_file(destination, name)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(safe_file(title, name.removeprefix("menu/")), target)
    result = sorted(set(entries) | added)
    manifest["files"] = {name: digest(destination / name) for name in result if name != "atlas-manifest.json"}
    manifest["content"] += "; original shared title-selection artwork"
    (destination / "atlas-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return result, {"baseEntries": len(entries), "finalEntries": len(result), "addedTitleAssets": len(added),
                    "unchangedOldAssets": len(entries)-1, "changedOldAssets": ["atlas-manifest.json"]}


def write_archive(destination: Path, entries: list[str], archive: Path) -> None:
    archive.parent.mkdir(parents=True, exist_ok=True)
    temporary = archive.with_name(archive.name + ".foreground.tmp")
    with zipfile.ZipFile(temporary, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as output:
        for entry in entries:
            info = zipfile.ZipInfo(entry, date_time=(2026, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            output.writestr(info, safe_file(destination, entry).read_bytes())
    temporary.replace(archive)


def update_bundled_manifest(path: Path, archive: Path, added: set[str] | None = None) -> dict:
    """Replace only this game's JSON span, preserving all unrelated groups byte for byte."""
    text = path.read_bytes().decode("utf-8")
    decoder = json.JSONDecoder()
    position = 1 if text.startswith("\ufeff") else 0
    while text[position].isspace():
        position += 1
    if text[position] != "[":
        raise ValueError("Bundled map manifest must be a JSON array")
    position += 1
    found = []
    while True:
        while text[position].isspace() or text[position] == ",":
            position += 1
        if text[position] == "]":
            break
        value, end = decoder.raw_decode(text, position)
        if value.get("game") == GAME:
            found.append((position, end, value))
        position = end
    if len(found) != 1:
        raise ValueError("Expected exactly one Dawn of Souls bundled group")
    start, end, group = found[0]
    project = Path(__file__).resolve().parents[1]
    paths = [safe_file(project, name) for name in group["archives"]]
    if archive.resolve() not in paths:
        raise ValueError("Updated archive is not in the Dawn of Souls bundled group")
    union = set()
    archive_hashes = {}
    for name, source in zip(group["archives"], paths):
        archive_hashes[name] = digest(source)
        with zipfile.ZipFile(source) as source_zip:
            names = source_zip.namelist()
            if len(names) != len(set(names)) or union.intersection(names):
                raise ValueError("Dawn of Souls archive entries overlap or repeat")
            for filename in names:
                safe_file(project, filename)
            union.update(names)
    previous = set(group["entries"])
    if not previous.issubset(union) or (added is not None and union - previous and union - previous != added):
        raise ValueError("Bundled union changed beyond the added native foregrounds")
    updated = copy.deepcopy(group)
    updated["entries"] = sorted(union)
    replacement = json.dumps(updated, separators=(",", ":"))
    output = text[:start] + replacement + text[end:]
    if json.loads(output.lstrip("\ufeff")) != [updated if value.get("game") == GAME else value for value in json.loads(text.lstrip("\ufeff"))]:
        raise ValueError("Unexpected unrelated bundled group change")
    if output != text:
        temporary = path.with_name(path.name + ".ff1-foreground.tmp")
        temporary.write_bytes(output.encode("utf-8"))
        temporary.replace(path)
    return {"oldEntries": len(previous), "newEntries": len(union),
            "addedEntries": len(union - previous), "unrelatedGroupsByteIdentical": True,
            "archiveSha256": archive_hashes}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", type=Path)
    parser.add_argument("maps", type=Path, nargs="?")
    parser.add_argument("sprites", type=Path, nargs="?")
    parser.add_argument("destination", type=Path, nargs="?")
    parser.add_argument("--base-stage", type=Path)
    parser.add_argument("--base-archive", type=Path)
    parser.add_argument("--foreground", type=Path)
    parser.add_argument("--title", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--zip", dest="archive", type=Path)
    parser.add_argument("--bundled-manifest", type=Path)
    args = parser.parse_args()
    if args.bundled_manifest and not args.archive:
        parser.error("--bundled-manifest requires --zip")
    report = None
    if args.base_stage:
        if args.maps or args.sprites or args.destination or bool(args.foreground) == bool(args.title) or not args.output:
            parser.error("Use ROM --base-stage BASE --foreground FOREGROUND --output NEW_STAGE")
        destination = args.output
        if args.title:
            entries, report = augment_title(args.rom, args.base_stage, args.title, destination)
        else:
            entries, report = augment_foreground(args.rom, args.base_stage, args.foreground, destination, args.base_archive)
    else:
        if not all((args.maps, args.sprites, args.destination)) or args.output or args.foreground or args.title or args.base_archive:
            parser.error("Use ROM MAPS SPRITES DESTINATION, or the separate --base-stage mode")
        destination = args.destination
        entries = prepare(args.rom, args.maps, args.sprites, destination)
    (destination / "bundle-entries.json").write_text(json.dumps(entries, indent=2) + "\n", encoding="utf-8")
    if args.archive:
        write_archive(destination, entries, args.archive)
        print(f"Wrote {args.archive}")
    if args.bundled_manifest:
        added = set(entries) - set(json.loads((args.base_stage / "bundle-entries.json").read_text())) if args.base_stage else None
        bundled = update_bundled_manifest(args.bundled_manifest, args.archive, added)
        if report is not None:
            report["bundled"] = bundled
    if report is not None:
        (destination / ("title-package-audit.json" if args.title else "foreground-package-audit.json")).write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
        print(json.dumps(report))
    print(f"Prepared {len(entries)} FF1 original asset files")


if __name__ == "__main__":
    main()
