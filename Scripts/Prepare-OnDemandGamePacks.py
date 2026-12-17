"""Put game-specific APK assets into versioned public download packages."""

import hashlib
import json
import sys
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ROOT = Path(__file__).resolve().parents[1]
MAPS = ROOT / "Maps"
STAGED_GAMES = Path(sys.argv[1]).resolve()
assert STAGED_GAMES.is_relative_to((ROOT / "build").resolve())
REGISTRY = ROOT / "Assets/app-assets/game_asset_packs.json"
BUNDLES = ROOT / "Scripts/bundled-maps.json"
MAX_PART_BYTES = 35_000_000
NEW_PACKS = {
    "castlevania_aria_of_sorrow": ("Castlevania: Aria of Sorrow", "USA Rev 0"),
    "castlevania_circle_of_the_moon": ("Castlevania: Circle of the Moon", "USA"),
    "castlevania_harmony_of_dissonance": ("Castlevania: Harmony of Dissonance", "USA Rev 0"),
    "dragon_ball_z_legacy_of_goku_ii": ("Dragon Ball Z: The Legacy of Goku II", "USA"),
    "mega_man_battle_network": ("Mega Man Battle Network 1", "USA"),
    "metroid_classic_nes": ("Classic NES Series: Metroid", "USA / Europe Rev 0"),
    "metroid_fusion": ("Metroid Fusion", "USA"),
    "metroid_zero_mission": ("Metroid: Zero Mission", "USA Rev 0"),
    "pokemon_wishes_of_tomorrow": ("Pokémon Wishes of Tomorrow", "v1.2.5"),
}


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def generated(name, game):
    return name.startswith(game + "_game_assets_part") and name.endswith(".zip")


def build_part(target, files):
    temporary = ROOT / "build/game-pack-temp" / target.name
    temporary.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(temporary, "w", allowZip64=True) as archive:
        for name, source in files:
            info = ZipInfo(name, (2026, 1, 1, 0, 0, 0))
            info.compress_type = ZIP_DEFLATED
            archive.writestr(info, source.read_bytes(), compress_type=ZIP_DEFLATED, compresslevel=6)
    if temporary.stat().st_size >= 50_000_000:
        raise ValueError("Game asset part exceeds 50 MB: " + str(target))
    if not target.is_file() or sha256(target) != sha256(temporary):
        target.parent.mkdir(parents=True, exist_ok=True)
        temporary.replace(target)
    else:
        temporary.unlink()


def main():
    registry = json.loads(REGISTRY.read_text(encoding="utf-8"))
    base = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/" + registry["branch"] + "/"
    packs = {pack["gameId"]: pack for pack in registry["packs"]}
    groups = {item["game"]: item for item in json.loads(BUNDLES.read_text(encoding="utf-8"))}

    for game, (title, version) in NEW_PACKS.items():
        if game in packs:
            continue
        group = groups[game]
        pack = {
            "gameId": game,
            "displayName": title,
            "version": version,
            "installedBytes": 0,
            "shards": [
                {"name": Path(relative).name, "url": base + relative, "sha256": "", "bytes": 0}
                for relative in group["archives"]
            ],
        }
        registry["packs"].append(pack)
        packs[game] = pack

    all_games = set(packs)
    staged = {folder.name: folder for folder in STAGED_GAMES.iterdir() if folder.is_dir()}
    unknown = set(staged) - all_games - {"breath_of_fire_ii_gba", "mega_man_battle_network_2", "mega_man_battle_network_3_blue",
                                         "mega_man_battle_network_4_red_sun", "mega_man_battle_network_5_team_colonel",
                                         "mega_man_battle_network_6_cybeast_gregar", "super_mario_bros_deluxe", "zelda_oracle_of_ages", "zelda_oracle_of_seasons", "zelda_a_link_to_the_past_gba", "final_fantasy_i_ii_dawn_of_souls_mob22"}
    if unknown:
        raise ValueError("Game assets have no download pack: " + ", ".join(sorted(unknown)))

    preserved = set(json.loads((ROOT / "Scripts/download-only-game-packs.json").read_text(encoding="utf-8")))
    for game, pack in packs.items():
        if game in preserved:
            available = set()
            for shard in pack["shards"]:
                if not shard["url"].startswith(base):
                    raise ValueError("Unexpected download URL: " + shard["url"])
                path = ROOT / shard["url"][len(base):]
                if not path.resolve().is_relative_to(MAPS.resolve()):
                    raise ValueError("ZIP outside Maps: " + str(path))
                if path.stat().st_size != shard["bytes"] or sha256(path) != shard["sha256"]:
                    raise ValueError("Published package changed: " + str(path))
                with ZipFile(path) as archive:
                    names = {entry.filename for entry in archive.infolist() if not entry.is_dir()}
                    if available.intersection(names):
                        raise ValueError("Repeated downloadable asset for " + game)
                    available.update(names)
            print(f"{game}: preserved {len(available)} entries in published ZIPs")
            continue
        if game == "pokemon_team_rocket_edition_dragonsden":
            if len(pack["shards"]) != 4:
                raise ValueError("TRE Johto requires its map and three native art packages")
            available = set()
            for shard in pack["shards"]:
                if not shard["url"].startswith(base):
                    raise ValueError("Unexpected TRE Johto download URL: " + shard["url"])
                path = ROOT / shard["url"][len(base):]
                if not path.resolve().is_relative_to(MAPS.resolve()):
                    raise ValueError("TRE Johto ZIP outside Maps: " + str(path))
                with ZipFile(path) as archive:
                    overlap = available.intersection(archive.namelist())
                    if overlap:
                        raise ValueError("Repeated TRE Johto asset: " + next(iter(overlap)))
                    available.update(archive.namelist())
            print(f"{game}: preserved {len(available)} ROM-native entries in four ZIP parts")
            continue
        old_generated = [item for item in pack["shards"] if generated(item["name"], game)]
        old_by_name = {item["name"]: item for item in old_generated}
        pack["shards"] = [item for item in pack["shards"] if not generated(item["name"], game)]
        available = set()
        for shard in pack["shards"]:
            relative = shard["url"][len(base):]
            if not shard["url"].startswith(base):
                raise ValueError("Unexpected download URL: " + shard["url"])
            path = ROOT / relative
            if not path.resolve().is_relative_to(MAPS.resolve()):
                raise ValueError("ZIP outside Maps: " + relative)
            with ZipFile(path) as archive:
                overlap = available.intersection(archive.namelist())
                if overlap:
                    raise ValueError("Repeated game asset: " + game + " " + next(iter(overlap)))
                available.update(archive.namelist())

        folder = staged.get(game)
        files = [] if folder is None else sorted(
            ((file.relative_to(folder).as_posix(), file) for file in folder.rglob("*") if file.is_file()),
            key=lambda item: item[0],
        )
        missing = [(name, file) for name, file in files if name not in available]
        folder_path = (ROOT / pack["shards"][0]["url"][len(base):]).parent
        if not folder_path.resolve().is_relative_to(MAPS.resolve()):
            raise ValueError("Game ZIP folder outside Maps: " + game)
        parts = []
        pending = []
        pending_bytes = 0
        for name, file in missing:
            if pending and pending_bytes + file.stat().st_size > MAX_PART_BYTES:
                parts.append(pending)
                pending, pending_bytes = [], 0
            pending.append((name, file))
            pending_bytes += file.stat().st_size
        if pending:
            parts.append(pending)
        created = set()
        for index, entries in enumerate(parts, 1):
            name = f"{game}_game_assets_part{index:02d}.zip"
            target = folder_path / name
            build_part(target, entries)
            relative = target.relative_to(ROOT).as_posix()
            pack["shards"].append(old_by_name.get(name, {"name": name, "url": base + relative, "sha256": "", "bytes": 0}))
            created.add(name)
        for obsolete in old_generated:
            if obsolete["name"] in created:
                continue
            path = ROOT / obsolete["url"][len(base):]
            if path.resolve().is_relative_to(MAPS.resolve()) and generated(path.name, game) and path.is_file():
                path.unlink()
        print(f"{game}: {len(available)} existing entries, {len(missing)} new entries, {len(parts)} new ZIP parts")

    REGISTRY.write_text(json.dumps(registry, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    (ROOT / "Scripts/on-demand-map-packs.json").write_text(
        json.dumps(sorted(all_games), separators=(",", ":")), encoding="utf-8"
    )


if __name__ == "__main__":
    main()
