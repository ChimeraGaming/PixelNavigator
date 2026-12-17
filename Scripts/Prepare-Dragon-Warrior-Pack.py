"""Package extracted original art and register the combined two-game download."""
from pathlib import Path
import hashlib
import json
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
STAGE = ROOT / "build/dragon-warrior-i-ii/atlas"
GAME = "dragon_warrior_i_ii"
RELATIVE = "Maps/GBC/dragon_quest/dragon_warrior_i_ii/usa/dragon_warrior_i_ii_maps_usa.zip"
catalog = json.loads((STAGE / "maps/catalog.json").read_bytes())
assert len(catalog["maps"]) == 179 and len(catalog["sprites"]) == 292
files = sorted(file for file in STAGE.rglob("*") if file.is_file())
assert all(file.suffix in (".png", ".bin", ".json", ".2bpp") for file in files)
target = ROOT / RELATIVE
target.parent.mkdir(parents=True, exist_ok=True)
with ZipFile(target, "w") as archive:
    for file in files:
        info = ZipInfo(file.relative_to(STAGE).as_posix(), (2026, 1, 1, 0, 0, 0))
        info.compress_type = ZIP_DEFLATED
        archive.writestr(info, file.read_bytes(), compresslevel=6)
registry_path = ROOT / "Assets/app-assets/game_asset_packs.json"
registry = json.loads(registry_path.read_bytes())
previous = next((p for p in registry["packs"] if p["gameId"] == GAME), None)
digest = hashlib.sha256(target.read_bytes()).hexdigest()
revision = 1
if previous:
    revision = int(previous["installVersion"].rsplit("-r", 1)[1])
    if previous["shards"][0]["sha256"] != digest:
        revision += 1
pack = {"gameId": GAME, "displayName": "Dragon Warrior I & II", "version": "USA - SGB Enhanced",
        "installVersion": "usa-r" + str(revision), "installedBytes": sum(f.stat().st_size for f in files),
        "shards": [{"name": target.name, "url": "https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/" + registry["branch"] + "/" + RELATIVE,
                    "bytes": target.stat().st_size, "sha256": digest}]}
registry["packs"] = [p for p in registry["packs"] if p["gameId"] != GAME] + [pack]
registry_path.write_text(json.dumps(registry, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
p = ROOT / "Scripts/bundled-maps.json"
groups = json.loads(p.read_bytes())
groups = [p for p in groups if p["game"] != GAME]
groups.append({"game": GAME, "archives": [RELATIVE], "entries": [f.relative_to(STAGE).as_posix() for f in files]})
p.write_text(json.dumps(groups, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
for name in ("on-demand-map-packs.json", "download-only-game-packs.json"):
    p = ROOT / "Scripts" / name
    values = sorted(set(json.loads(p.read_bytes())) | {GAME})
    p.write_text(json.dumps(values, separators=(",", ":")), encoding="utf-8")
print(f"{target}: {len(files)} original asset files, {target.stat().st_size:,} bytes, SHA256 {digest}")
