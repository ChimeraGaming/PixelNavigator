"""Register and package original native FFV Advance map/sprite data."""
from pathlib import Path
import hashlib
import json
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
ROOT=Path(__file__).resolve().parents[1]
STAGE=ROOT/"build/ff5-advance/atlas-research/stage"
GAME="final_fantasy_v_advance"
RELATIVE="Maps/GBA/final_fantasy/final_fantasy_v_advance/usa-ians-balance/final_fantasy_v_advance_maps_usa_ians_balance.zip"
catalog=json.loads((STAGE/"maps/catalog.json").read_bytes())
assert catalog["schema"]==1 and catalog["game"]==GAME and len(catalog["maps"])==547
assert catalog["sourceRom"]["sha256"]=="9395195c3b4dc171b23e73647b09a9912c7bc29f582c08076a3cc95046004a63"
files=sorted(file for file in STAGE.rglob("*") if file.is_file())
for file in files:
    name=file.relative_to(STAGE).as_posix()
    if file.suffix not in (".webp",".png",".bin",".json",".4bpp",".bgr555"):
        raise ValueError("Unexpected non-asset file: "+name)
    if name.split("/")[0] not in ("maps","worlds","tilesets","native","sprites"):
        raise ValueError("Unexpected asset root: "+name)
target=ROOT/RELATIVE;target.parent.mkdir(parents=True,exist_ok=True)
with ZipFile(target,"w") as archive:
    for file in files:
        info=ZipInfo(file.relative_to(STAGE).as_posix(),(2026,1,1,0,0,0));info.compress_type=ZIP_DEFLATED
        archive.writestr(info,file.read_bytes(),compresslevel=6)
digest=hashlib.sha256(target.read_bytes()).hexdigest()
p=ROOT/"Assets/app-assets/game_asset_packs.json";registry=json.loads(p.read_bytes());old=next((p for p in registry["packs"] if p["gameId"]==GAME),None)
revision=1
if old:
    revision=int(old["installVersion"].rsplit("-r",1)[1])+(old["shards"][0]["sha256"]!=digest)
pack={"gameId":GAME,"displayName":"Final Fantasy V Advance","version":"USA / Ian's Balance Hack 1.21 + Treasure Table Fix", "installVersion":"usa-ians-r"+str(revision),"installedBytes":sum(f.stat().st_size for f in files),"shards":[{"name":target.name,"url":"https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/"+registry["branch"]+"/"+RELATIVE,"bytes":target.stat().st_size,"sha256":digest}]}
registry["packs"]=[p for p in registry["packs"] if p["gameId"]!=GAME]+[pack]
p.write_text(json.dumps(registry,ensure_ascii=False,separators=(",",":")),encoding="utf-8")
p=ROOT/"Scripts/bundled-maps.json";groups=json.loads(p.read_bytes());groups=[g for g in groups if g["game"]!=GAME]+[{"game":GAME,"archives":[RELATIVE],"entries":[f.relative_to(STAGE).as_posix() for f in files]}];p.write_text(json.dumps(groups,ensure_ascii=False,separators=(",",":")),encoding="utf-8")
for name in ("on-demand-map-packs.json","download-only-game-packs.json"):
    p=ROOT/"Scripts"/name;values=sorted(set(json.loads(p.read_bytes()))|{GAME});p.write_text(json.dumps(values,separators=(",",":")),encoding="utf-8")
print(f"Packaged {len(files)} native assets, {target.stat().st_size:,} bytes, SHA256 {digest}")
