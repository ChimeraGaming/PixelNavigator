"""Package the native FFIII maps and sprite data for on-demand installation."""
from pathlib import Path
import hashlib,json,shutil,zipfile
ROOT=Path(__file__).resolve().parents[1];WORK=ROOT/'build/ff3-nes-053';stage=WORK/'atlas-stage';game=stage/'games/final_fantasy_iii_nes'
actors=WORK/'sprites-stage/games/final_fantasy_iii_nes/actors/actor-data.bin';assert actors.is_file()
(game/'actors').mkdir(exist_ok=True);shutil.copy2(actors,game/'actors/actor-data.bin')
(game/'README.txt').write_text('Final Fantasy III\n\nNative NES map data for the RetroAchievements-supported Chaos Rush 1.3 English translation.\n\nContains original cartridge layouts, background tiles, palettes, chest positions, and sprite data.\nThe app reads live CPU RAM without changing game memory or save files.\n512 native local-map records and 256 world-one combinations are preserved, including unused or duplicate native records.\nWorlds render only the visible tiles rather than allocating a full 4096 by 4096 bitmap.\nBackground water uses its original cartridge frame.\n\nGame: Square. Translation: Chaos Rush. Map format reference: everything8215.\nhttps://github.com/everything8215/ff3\nhttps://retroachievements.org/game/5553/hashes\n',encoding='utf8')
files=sorted(p for p in game.rglob('*') if p.is_file());dest=ROOT/'Maps/NES/final_fantasy/final_fantasy_iii/chaos_rush_1_3';dest.mkdir(parents=True,exist_ok=True);path=dest/'final_fantasy_iii_nes_maps_chaos_rush_1_3.zip'
with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED,compresslevel=9) as z:
 for p in files:
  info=zipfile.ZipInfo(p.relative_to(stage).as_posix(),(2026,10,31,0,0,0));info.compress_type=zipfile.ZIP_DEFLATED;info.external_attr=0o100644<<16;z.writestr(info,p.read_bytes())
with zipfile.ZipFile(path) as z:
 assert z.testzip() is None
 for p in files:assert z.read(p.relative_to(stage).as_posix())==p.read_bytes()
entry={'gameId':'final_fantasy_iii_nes','displayName':'Final Fantasy III','version':'Japan / Chaos Rush 1.3 English','installVersion':'chaos-rush-1.3-r1','installedBytes':sum(p.stat().st_size for p in files),'shards':[{'name':path.name,'url':'https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+path.relative_to(ROOT).as_posix(),'bytes':path.stat().st_size,'sha256':hashlib.sha256(path.read_bytes()).hexdigest()}]}
(WORK/'atlas-pack-entry.json').write_text(json.dumps(entry,indent=2));print(json.dumps(entry,indent=2));print('Verified',len(files),'files')
