"""Verify download hashes, map coverage and the APK's small startup-only bundle."""
import hashlib
import json
from pathlib import Path, PurePosixPath
import sys
import zipfile

root = Path(__file__).resolve().parents[1]
registry_bytes = (root / "Assets/app-assets/game_asset_packs.json").read_bytes()
registry = json.loads(registry_bytes)
packs = {pack["gameId"]: pack for pack in registry["packs"]}
groups = {group["game"]: group for group in json.loads((root / "Scripts/bundled-maps.json").read_bytes())}
on_demand = json.loads((root / "Scripts/on-demand-map-packs.json").read_bytes())
base_url = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/" + registry["branch"] + "/"
if len(packs) != len(registry["packs"]) or set(on_demand) != set(packs):
    raise SystemExit("Download catalog and on-demand game list differ")

with zipfile.ZipFile(sys.argv[1]) as apk:
    if apk.read("assets/game_asset_packs.json") != registry_bytes:
        raise SystemExit("The APK does not include the current map-pack registry")
    nes = packs.get("final_fantasy_iii_nes")
    if nes is not None:
        source = root / nes["shards"][0]["url"][len(base_url):]
        bundled = apk.read("assets/shared/final_fantasy_iii_nes/native.zip")
        if bundled != source.read_bytes() or len(bundled) > 1024 * 1024:
            raise SystemExit("NES first-launch map fallback differs or exceeds 1 MB")
        for relative in ("shared/nes_box_art/final_fantasy_iii_nes.png", "shared/final_fantasy_iii_nes/waiting.png"):
            if apk.read("assets/" + relative) != (root / "Assets/app-assets" / relative).read_bytes():
                raise SystemExit("Supplied NES artwork changed: " + relative)
    for part in (1, 2):
        supplied = f"shared/dragon_warrior/title_logo_{part}.png"
        if apk.read("assets/" + supplied) != (root / "Assets/app-assets" / supplied).read_bytes():
            raise SystemExit("Supplied Dragon Warrior logo changed: " + supplied)
    supplied = "shared/final_fantasy_iv_advance/waiting.png"
    if apk.read("assets/" + supplied) != (root / "Assets/app-assets" / supplied).read_bytes():
        raise SystemExit("Supplied FFIV waiting artwork changed")
    for game in ("dragon_warrior_iii", "final_fantasy_v_advance", "final_fantasy_vi_advance", "final_fantasy_i_ii_dawn_of_souls_mob22"):
        supplied = "shared/" + game + "/waiting.png"
        if apk.read("assets/" + supplied) != (root / "Assets/app-assets" / supplied).read_bytes():
            raise SystemExit("Supplied waiting artwork changed: " + game)
    startup = {}
    dawn_game = "final_fantasy_i_ii_dawn_of_souls_mob22"
    for relative in groups[dawn_game]["archives"]:
        with zipfile.ZipFile(root / relative) as archive:
            for name in archive.namelist():
                if name.startswith("menu/") and not name.endswith("/"):
                    startup["assets/games/" + dawn_game + "/" + name] = archive.read(name)
    if len(startup) != 9:
        raise SystemExit("Expected nine native title menu assets")
    with zipfile.ZipFile(root / "Maps/GBC/dragon_quest/dragon_warrior_i_ii/usa/dragon_warrior_i_ii_maps_usa.zip") as archive:
        for name in ("menu/select-1.png", "menu/select-2.png"):
            startup["assets/games/dragon_warrior_i_ii/" + name] = archive.read(name)
    embedded = {name for name in apk.namelist() if name.startswith("assets/games/") and not name.endswith("/")}
    if embedded != set(startup):
        raise SystemExit("APK must contain only startup game art; unexpected/missing: " + repr(sorted(embedded ^ set(startup))[:10]))
    for name, expected in startup.items():
        if apk.read(name) != expected:
            raise SystemExit("Native startup art changed: " + name)
    for game in on_demand:
        pack = packs[game]
        entries = set()
        installed = 0
        for shard in pack["shards"]:
            if not shard["url"].startswith(base_url):
                raise SystemExit("Unexpected map ZIP URL: " + shard["url"])
            path = (root / shard["url"][len(base_url):]).resolve()
            if not path.is_relative_to((root / "Maps").resolve()):
                raise SystemExit("Map ZIP is outside Maps")
            digest = hashlib.sha256()
            with path.open("rb") as stream:
                for block in iter(lambda: stream.read(1024 * 1024), b""):
                    digest.update(block)
            if path.stat().st_size != shard["bytes"] or digest.hexdigest() != shard["sha256"]:
                raise SystemExit("Download size/SHA256 differs for " + str(path))
            with zipfile.ZipFile(path) as archive:
                current = set()
                for item in archive.infolist():
                    name = item.filename
                    if name.startswith("/") or "\\" in name or ".." in PurePosixPath(name).parts:
                        raise SystemExit("Unsafe download entry: " + name)
                    if item.is_dir():
                        continue
                    if name in current or name in entries:
                        raise SystemExit("Duplicate download entry for " + game + ": " + name)
                    current.add(name)
                    installed += item.file_size
                entries.update(current)
        if installed != pack["installedBytes"]:
            raise SystemExit("Installed size differs for " + game)
        missing = set(groups[game]["entries"]) - entries if game in groups else set()
        if missing:
            raise SystemExit("Missing downloadable maps for " + game + ": " + repr(sorted(missing)[:3]))
        print(f"{game}: {len(entries)} verified downloadable game asset entries")
    print("Verified all download sizes/hashes and eleven exact startup-only assets.")
