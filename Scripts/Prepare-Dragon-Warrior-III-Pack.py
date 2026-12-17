"""Package and register original Dragon Warrior III map data for download."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
import argparse
import hashlib
import json

ROOT = Path(__file__).resolve().parents[1]
GAME = "dragon_warrior_iii"
parser = argparse.ArgumentParser()
parser.add_argument("--variant", required=True)
parser.add_argument("--version", required=True)
parser.add_argument("--rom-sha256", required=True)
args = parser.parse_args()
assert args.variant and all(c in "abcdefghijklmnopqrstuvwxyz0123456789-" for c in args.variant)
assert len(args.rom_sha256) == 64 and all(c in "0123456789abcdef" for c in args.rom_sha256)
stage = ROOT / "build/dragon-warrior-iii/atlas-research/stage"
catalog = json.loads((stage / "maps/catalog.json").read_bytes())
assert catalog["schema"] == 1 and catalog["game"] == GAME
assert catalog["sourceRom"]["sha256"] == args.rom_sha256
maps = catalog["maps"]
assert maps and len({m["key"] for m in maps}) == len(maps)
files = sorted(p for p in stage.rglob("*") if p.is_file())
for file in files:
    name = file.relative_to(stage).as_posix()
    assert file.suffix in (".webp", ".png", ".bin", ".json", ".4bpp", ".bgr555"), name
    assert PurePosixPath(name).parts[0] in ("maps", "worlds", "tilesets", "native", "sprites"), name
relative = f"Maps/GBC/dragon_quest/{GAME}/{args.variant}/{GAME}_maps_{args.variant.replace('-', '_')}.zip"
target = ROOT / relative
target.parent.mkdir(parents=True, exist_ok=True)
with ZipFile(target, "w") as archive:
    for file in files:
        info = ZipInfo(file.relative_to(stage).as_posix(), (2026, 1, 1, 0, 0, 0))
        info.compress_type = ZIP_DEFLATED
        archive.writestr(info, file.read_bytes(), compresslevel=6)
with ZipFile(target) as archive:
    assert archive.testzip() is None
    assert set(archive.namelist()) == {p.relative_to(stage).as_posix() for p in files}
digest = hashlib.sha256(target.read_bytes()).hexdigest()
p = ROOT / "Assets/app-assets/game_asset_packs.json"
registry = json.loads(p.read_bytes())
old = next((pack for pack in registry["packs"] if pack["gameId"] == GAME), None)
revision = 1 if not old else int(old["installVersion"].rsplit("-r", 1)[1]) + int(old["shards"][0]["sha256"] != digest)
pack = {"gameId": GAME, "displayName": "Dragon Warrior III", "version": args.version,
        "installVersion": args.variant + "-r" + str(revision), "installedBytes": sum(p.stat().st_size for p in files),
        "shards": [{"name": target.name, "url": "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/" + registry["branch"] + "/" + relative,
                    "bytes": target.stat().st_size, "sha256": digest}]}
registry["packs"] = [pack for pack in registry["packs"] if pack["gameId"] != GAME] + [pack]
p.write_text(json.dumps(registry, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
p = ROOT / "Scripts/bundled-maps.json"
groups = [group for group in json.loads(p.read_bytes()) if group["game"] != GAME]
groups.append({"game": GAME, "archives": [relative], "entries": [p.relative_to(stage).as_posix() for p in files]})
p.write_text(json.dumps(groups, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
for name in ("on-demand-map-packs.json", "download-only-game-packs.json"):
    p = ROOT / "Scripts" / name
    p.write_text(json.dumps(sorted(set(json.loads(p.read_bytes())) | {GAME}), separators=(",", ":")), encoding="utf-8")
print(f"Packaged {len(maps)} maps and {len(files)} files, {target.stat().st_size:,} bytes, SHA256 {digest}")
