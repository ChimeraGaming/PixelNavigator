"""Package additive original world terrain while preserving delivered camera shards."""
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
import hashlib
import json

ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'build/dq4-ps1-053'
SOURCE=WORK/'world-atlas/outputs'
DEST=ROOT/'Maps/PS1/dragon_quest/dragon_quest_iv/english_v1_3-r4'
NAME='dragon_quest_iv_world_atlas.zip'

def sha(data):return hashlib.sha256(data).hexdigest()
def load(path):return json.loads(path.read_text(encoding='utf-8'))
def save(path,value):path.write_text(json.dumps(value,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')

def main():
    registry_path=ROOT/'Assets/app-assets/game_asset_packs.json'
    registry=load(registry_path)
    pack=next(x for x in registry['packs'] if x['gameId']=='dragon_quest_iv')
    if pack['installVersion'] not in ('english-v1.3-r3','english-v1.3-r4'):raise ValueError('Unexpected DQ4 base revision')
    base=load(WORK/'lighting-scene-asset-file-manifest.json')
    fragment=load(SOURCE/'maps/world/catalog.json')
    fields=load(WORK/'asset-pack/maps/catalog.json')['fields']
    scenes=load(WORK/'asset-pack-3d-lighting/maps/scenes/catalog.json')
    sprites=load(WORK/'asset-pack/sprites/catalog.json')['sprites']
    if set(fields)&set(fragment['fields']) or set(scenes)&set(fragment['scenes']) or set(sprites)&set(fragment.get('sprites',{})):raise ValueError('World fragment duplicates a base catalog key')
    if len(fragment['fields'])!=9 or len(fragment['scenes'])!=3:raise ValueError('Expected all verified world modules')
    sources={'maps/world/catalog.json':SOURCE/'maps/world/catalog.json'}
    for entry in fragment['scenes'].values():
        path=entry['file']
        if not path.startswith('maps/scenes/world-') or not path.endswith('.dq4mesh') or '..' in path or not entry['world']:raise ValueError('Invalid original world scene')
        data=(SOURCE/path).read_bytes()
        if len(data)!=entry['bytes'] or sha(data)!=entry['sha256']:raise ValueError('World source mesh mismatch')
        sources[path]=SOURCE/path
    for key,entry in fragment['fields'].items():
        if not key.startswith('world:') or entry['geometry'] not in fragment['scenes']:raise ValueError('Unknown world alias')
    if set(base)&set(sources):raise ValueError('World shard replaces an existing asset')
    temporary=WORK/'world-atlas'/NAME
    manifest={}
    with ZipFile(temporary,'w') as archive:
        for name,path in sorted(sources.items()):
            if not path.resolve().is_relative_to(SOURCE.resolve()):raise ValueError('World source outside staging')
            data=path.read_bytes();manifest[name]={'bytes':len(data),'sha256':sha(data)}
            info=ZipInfo(name,(2026,1,1,0,0,0));info.compress_type=ZIP_DEFLATED
            archive.writestr(info,data,compresslevel=6)
    payload=temporary.read_bytes();DEST.mkdir(parents=True,exist_ok=True);target=DEST/NAME
    if target.exists():
        if sha(target.read_bytes())!=sha(payload):raise ValueError('Preserve previous world ZIP')
        temporary.unlink()
    else:temporary.replace(target)
    with ZipFile(target) as archive:
        if set(archive.namelist())!=set(manifest):raise ValueError('World ZIP contents mismatch')
        for name,expected in manifest.items():
            data=archive.read(name)
            if len(data)!=expected['bytes'] or sha(data)!=expected['sha256']:raise ValueError('World ZIP roundtrip mismatch')
    old_shards=[x for x in pack['shards'] if x['name']!=NAME]
    if len(old_shards)!=10:raise ValueError('Expected ten preserved camera shards')
    for shard in old_shards:
        path=ROOT/'Maps/PS1/dragon_quest/dragon_quest_iv/english_v1_3-r3'/shard['name']
        if path.stat().st_size!=shard['bytes'] or sha(path.read_bytes())!=shard['sha256']:raise ValueError('Existing camera shard changed')
    combined=dict(base,**manifest)
    shard={'name':NAME,'url':'https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+target.relative_to(ROOT).as_posix(),'sha256':sha(payload),'bytes':len(payload)}
    pack.update(installVersion='english-v1.3-r4',installedBytes=sum(x['bytes'] for x in combined.values()),shards=old_shards+[shard])
    save(registry_path,registry)
    save(WORK/'world-atlas/world-asset-file-manifest.json',combined)
    report={'passed':True,'files':len(combined),'newFiles':len(manifest),'shards':len(pack['shards']),'newShard':shard,'downloadBytes':sum(x['bytes'] for x in pack['shards']),'installedBytes':pack['installedBytes'],'originalR1R2R3ZipsPreserved':True,'allZipContentsHashVerified':True,'baseCatalogPathsPreserved':True,'worldModules':sorted(fragment['fields']),'nativeSceneCount':len(fragment['scenes']),'romOrTranslatedDialogueIncluded':False,'ownerUploadPending':True}
    save(WORK/'world-atlas/world-package-verification.json',report)
    print(json.dumps(report))

if __name__=='__main__':main()
