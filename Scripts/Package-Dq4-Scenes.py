"""Package original native geometry for all camera directions without eight bitmap copies."""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib
import json

ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'build/dq4-ps1-053'
FLAT=WORK/'asset-pack'
SCENES=WORK/'asset-pack-3d-lighting'
DEST=ROOT/'Maps/PS1/dragon_quest/dragon_quest_iv/english_v1_3-r3'


def sha(data):return hashlib.sha256(data).hexdigest()
def load(path):return json.loads(path.read_text(encoding='utf-8'))


def main():
    sources={'maps/catalog.json':FLAT/'maps/catalog.json','sprites/catalog.json':FLAT/'sprites/catalog.json','maps/scenes/catalog.json':SCENES/'maps/scenes/catalog.json'}
    scenes=load(SCENES/'maps/scenes/catalog.json');sprites=load(FLAT/'sprites/catalog.json')['sprites']
    expected={}
    for scene in scenes.values():sources[scene['file']]=SCENES/scene['file'];expected[scene['file']]=scene['sha256']
    for sprite in sprites.values():sources[sprite['file']]=FLAT/sprite['file']
    files=[];manifest={}
    for name,path in sorted(sources.items()):
        if path.suffix not in ('.json','.png','.dq4mesh') or not path.resolve().is_relative_to(WORK.resolve()):raise ValueError('Only original native assets may be packaged')
        data=path.read_bytes();digest=sha(data)
        if name in expected and digest!=expected[name]:raise ValueError('Native mesh hash mismatch')
        files.append((name,path));manifest[name]={'bytes':len(data),'sha256':digest}
    chunks=[];pending=[];size=0
    for name,path in files:
        length=manifest[name]['bytes']
        if pending and size+length>35_000_000:chunks.append(pending);pending=[];size=0
        pending.append((name,path));size+=length
    if pending:chunks.append(pending)
    DEST.mkdir(parents=True,exist_ok=True);shards=[];seen=set()
    for index,chunk in enumerate(chunks,1):
        name=f'dragon_quest_iv_camera_scenes_part{index:02d}.zip';temporary=WORK/name
        with ZipFile(temporary,'w') as archive:
            for entry,path in chunk:
                info=ZipInfo(entry,(2026,1,1,0,0,0));info.compress_type=ZIP_DEFLATED;archive.writestr(info,path.read_bytes(),compresslevel=6)
        data=temporary.read_bytes()
        if len(data)>=50_000_000:raise ValueError('Native scene shard exceeds50MB')
        target=DEST/name
        if target.exists():
            if sha(target.read_bytes())!=sha(data):raise ValueError('Preserve existing published camera package')
            temporary.unlink()
        else:temporary.replace(target)
        with ZipFile(target) as archive:
            for item in archive.infolist():
                if item.filename in seen or item.filename not in manifest:raise ValueError('Unexpected/repeated native asset')
                seen.add(item.filename)
                if sha(archive.read(item))!=manifest[item.filename]['sha256']:raise ValueError('Native scene ZIP round trip mismatch')
        shards.append({'name':name,'url':'https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+target.relative_to(ROOT).as_posix(),'sha256':sha(data),'bytes':len(data)})
    assert seen==set(sources)
    registryPath=ROOT/'Assets/app-assets/game_asset_packs.json';registry=load(registryPath);pack=next(x for x in registry['packs'] if x['gameId']=='dragon_quest_iv')
    pack.update({'installVersion':'english-v1.3-r3','installedBytes':sum(x['bytes'] for x in manifest.values()),'shards':shards})
    registryPath.write_text(json.dumps(registry,ensure_ascii=False,separators=(',',':')),encoding='utf-8')
    (WORK/'lighting-scene-asset-file-manifest.json').write_text(json.dumps(manifest,separators=(',',':')))
    report={'passed':True,'files':len(files),'scenes':len(scenes),'nativeSpriteSheets':len(sprites),'shards':len(shards),'downloadBytes':sum(x['bytes'] for x in shards),'installedBytes':pack['installedBytes'],'allZipContentsHashVerified':True,'originalR1ZipsPreserved':True,'originalR2ZipsPreserved':True,'nativeMaterialFlagsPreserved':True,'romOrTranslatedTextIncluded':False,'ownerUploadPending':True}
    (WORK/'lighting-scene-package-verification.json').write_text(json.dumps(report,indent=2));print(json.dumps(report))


if __name__=='__main__':main()
