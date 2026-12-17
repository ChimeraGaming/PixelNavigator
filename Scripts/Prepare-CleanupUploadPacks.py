"""Package the seven bundled assets absent from the published map archives."""

import hashlib
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

ROOT = Path(__file__).resolve().parents[1]
APK = ROOT / "build/map-cleanup/before/PixelNavigator_0.5.2.apk"
EXPECTED_APK_SHA256 = "ed69e260fc0e76cceb1640605f61c98ae1b4406c1fbf45bd0130d8caceb7bfa4"
OUTPUT = ROOT / "build/map-cleanup-upload"
SPECS = (
    {
        "gameId": "breath_of_fire_ii_gba",
        "displayName": "Breath of Fire II",
        "version": "europe",
        "mapFolder": "breath_of_fire_ii",
        "folder": "Maps/GBA/breath_of_fire/breath_of_fire_ii/europe",
        "files": ("actors/pages.4bpp", "actors/poses.bin", "actors/tent_turtle.png",
                  "actors/world_icons.4bpp", "items/catalog.json"),
    },
    {
        "gameId": "mega_man_battle_network_2",
        "displayName": "Mega Man Battle Network 2",
        "version": "relocalized-v1.01",
        "folder": "Maps/GBA/mega_man/mega_man_battle_network_2/relocalized-v1.01",
        "files": ("security_cube.png",),
    },
    {
        "gameId": "mega_man_battle_network_5_team_colonel",
        "displayName": "Mega Man Battle Network 5: Team Colonel",
        "version": "usa",
        "folder": "Maps/GBA/mega_man/mega_man_battle_network_5_team_colonel/usa",
        "files": ("security_cube.png",),
    },
)


def digest(path):
    value = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            value.update(block)
    return value.hexdigest()


def main():
    if digest(APK) != EXPECTED_APK_SHA256:
        raise ValueError("The reference 0.5.2 APK changed; review the upload sources first")
    registry = json.loads((ROOT / "Assets/app-assets/game_asset_packs.json").read_bytes())
    base = "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/" + registry["branch"] + "/"
    additions = []
    uploads = []
    with ZipFile(APK) as apk:
        for spec in SPECS:
            game = spec["gameId"]
            folder = ROOT / spec["folder"]
            target = folder / (game + "_game_assets_part01.zip")
            payload = {}
            for name in spec["files"]:
                data = apk.read("assets/games/" + game + "/" + name)
                source = ROOT / "Assets/app-assets/games" / game / name
                if source.read_bytes() != data:
                    raise ValueError("Bundled file differs from maintained source: " + str(source))
                payload[name] = data
            original_paths = sorted(path for path in folder.glob("*.zip") if path != target)
            if not original_paths:
                raise ValueError("Missing original map packages for " + game)
            available = set()
            for path in original_paths:
                with ZipFile(path) as archive:
                    for item in archive.infolist():
                        if item.is_dir():
                            continue
                        if item.filename in available or item.filename in payload:
                            raise ValueError("Repeated downloadable asset: " + item.filename)
                        available.add(item.filename)
            OUTPUT.mkdir(parents=True, exist_ok=True)
            temporary = OUTPUT / (target.name + ".tmp")
            with ZipFile(temporary, "w") as archive:
                for name, data in sorted(payload.items()):
                    info = ZipInfo(name, (2026, 1, 1, 0, 0, 0))
                    info.compress_type = ZIP_DEFLATED
                    archive.writestr(info, data, compress_type=ZIP_DEFLATED, compresslevel=6)
            with ZipFile(temporary) as archive:
                if archive.testzip() is not None or set(archive.namelist()) != set(payload):
                    raise ValueError("Upload ZIP entry verification failed")
                for name, data in payload.items():
                    if archive.read(name) != data:
                        raise ValueError("Upload ZIP altered an app asset: " + name)
            if target.exists() and digest(target) != digest(temporary):
                raise ValueError("An existing upload package differs; preserve and review it first")
            if target.exists():
                temporary.unlink()
            else:
                temporary.replace(target)
            shards = []
            installed = 0
            for path in original_paths + [target]:
                with ZipFile(path) as archive:
                    installed += sum(item.file_size for item in archive.infolist() if not item.is_dir())
                shards.append({"name": path.name, "url": base + path.relative_to(ROOT).as_posix(),
                               "sha256": digest(path), "bytes": path.stat().st_size})
            pack = {"gameId": game, "displayName": spec["displayName"], "version": spec["version"],
                    "installVersion": spec["version"] + "-r1", "installedBytes": installed, "shards": shards}
            if "mapFolder" in spec:
                pack["mapFolder"] = spec["mapFolder"]
            additions.append(pack)
            upload = {"path": target.relative_to(ROOT).as_posix(), "bytes": target.stat().st_size,
                      "sha256": digest(target), "files": [
                          {"name": name, "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
                          for name, data in sorted(payload.items())]}
            uploads.append(upload)
            print(upload["path"], upload["bytes"], "bytes", len(payload), "verified app assets")
    (OUTPUT / "registry-additions.json").write_text(json.dumps(
        {"schema": registry["schema"], "branch": registry["branch"], "packs": additions}, indent=2) + "\n", encoding="utf-8")
    (OUTPUT / "verified-uploads.json").write_text(json.dumps(
        {"referenceApkSha256": EXPECTED_APK_SHA256, "uploads": uploads}, indent=2) + "\n", encoding="utf-8")
    print("Verified", len(uploads), "upload packages. Private catalog additions are under build/map-cleanup-upload.")


if __name__ == "__main__":
    main()
