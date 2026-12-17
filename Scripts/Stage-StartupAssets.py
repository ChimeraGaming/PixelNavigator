"""Keep immediate title-menu artwork while game maps are downloaded on demand."""
import json
from pathlib import Path
import shutil
import os
import stat
import time
import sys
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
staging = Path(sys.argv[1]).resolve()
if not staging.is_relative_to((ROOT / "build").resolve()):
    raise ValueError("Startup asset staging is restricted to build output")
def remove_readonly(function, path, error):
    if not isinstance(error, PermissionError):
        raise error
    if not Path(path).resolve().is_relative_to((staging / "assets/games").resolve()):
        raise ValueError("Game cleanup path escapes staging")
    os.chmod(path, stat.S_IWRITE | stat.S_IREAD)
    for attempt in range(5):
        try:
            function(path)
            return
        except PermissionError:
            if attempt == 4:
                raise
            time.sleep(.1)

games = staging / "assets/games"
if games.exists():
    for child in games.iterdir():
        if child.is_symlink() or not child.resolve().is_relative_to(games.resolve()):
            raise ValueError("Game staging path escapes build output")
        if child.is_dir():
            shutil.rmtree(child, onexc=remove_readonly)
        else:
            raise ValueError("Unexpected file in game staging")
game = "final_fantasy_i_ii_dawn_of_souls_mob22"
groups = json.loads((ROOT / "Scripts/bundled-maps.json").read_bytes())
group = next(item for item in groups if item["game"] == game)
kept = []
for relative in group["archives"]:
    with ZipFile(ROOT / relative) as archive:
        for entry in archive.infolist():
            if entry.is_dir() or not entry.filename.startswith("menu/"):
                continue
            if ".." in Path(entry.filename).parts or "\\" in entry.filename:
                raise ValueError("Unsafe title menu path")
            target = games / game / entry.filename
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(archive.read(entry))
            kept.append(entry.filename)
if len(kept) != 9 or len(set(kept)) != 9:
    raise ValueError("Expected nine original title menu assets")
print("Kept nine original title menu files; game maps, actors and items are download-only.")

with ZipFile(ROOT / "Maps/GBC/dragon_quest/dragon_warrior_i_ii/usa/dragon_warrior_i_ii_maps_usa.zip") as archive:
    for name in ("menu/select-1.png", "menu/select-2.png"):
        target = games / "dragon_warrior_i_ii" / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(archive.read(name))
print("Kept two original Dragon Warrior selection screens for immediate startup.")
