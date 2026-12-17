"""Register and package original native FFIV Advance map/sprite data."""
from pathlib import Path
import hashlib
import json
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
ROOT=Path(__file__).resolve().parents[1]
STAGE=ROOT/"build/ff4-advance/atlas-research/stage"
GAME="final_fantasy_iv_advance"
RELATIVE="Maps/GBA/final_fantasy/final_fantasy_iv_advance/usa-ra/final_fantasy_iv_advance_maps_usa_ra.zip"
catalog=json.loads((STAGE/"maps/catalog.json").read_bytes())
assert catalog["schema"]==1 and len(catalog["maps"])==499
assert catalog["romSha256"]=="fdc7a48c4cf22746bf13c9a953d92d92f73e76218d0173495d4692c3d6c91abd"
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
pack={"gameId":GAME,"displayName":"Final Fantasy IV Advance","version":"USA / Bit Improvement 1.0a", "installVersion":"usa-ra-r"+str(revision),"installedBytes":sum(f.stat().st_size for f in files),"shards":[{"name":target.name,"url":"https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/"+registry["branch"]+"/"+RELATIVE,"bytes":target.stat().st_size,"sha256":digest}]}
registry["packs"]=[p for p in registry["packs"] if p["gameId"]!=GAME]+[pack]
p.write_text(json.dumps(registry,ensure_ascii=False,separators=(",",":")),encoding="utf-8")
p=ROOT/"Scripts/bundled-maps.json";groups=json.loads(p.read_bytes());groups=[g for g in groups if g["game"]!=GAME]+[{"game":GAME,"archives":[RELATIVE],"entries":[f.relative_to(STAGE).as_posix() for f in files]}];p.write_text(json.dumps(groups,ensure_ascii=False,separators=(",",":")),encoding="utf-8")
for name in ("on-demand-map-packs.json","download-only-game-packs.json"):
    p=ROOT/"Scripts"/name;values=sorted(set(json.loads(p.read_bytes()))|{GAME});p.write_text(json.dumps(values,separators=(",",":")),encoding="utf-8")
print(f"Packaged {len(files)} native assets, {target.stat().st_size:,} bytes, SHA256 {digest}")
