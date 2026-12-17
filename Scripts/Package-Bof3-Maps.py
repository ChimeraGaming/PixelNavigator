"""Validate rendering references and package original map assets in small ZIP shards."""
import hashlib,json,re,zipfile,os,time
from pathlib import Path

root=Path('build/issues/bof3/rebuilt/maps')
render=root/'rendering'
catalog=json.loads((render/'catalog.json').read_text())
assert len(catalog['areas'])==200
files={'maps/rendering/catalog.json':render/'catalog.json','maps/rendering/markers.json':render/'markers.json'}
for area in catalog['areas']:
    identifier=area['id'];grid=render/f'{identifier:03}.bin'
    assert grid.stat().st_size==8+area['cols']*area['rows']*7
    files['maps/'+grid.relative_to(root).as_posix()]=grid
    geometry=render/f'geometry/{identifier:03}.bin'
    assert geometry.is_file(),geometry
    files['maps/'+geometry.relative_to(root).as_posix()]=geometry
    for room in area['rooms']:
        for item in [room]+room.get('layers',[]):
            file=root/item['file'];assert file.is_file(),file
            files['maps/'+item['file']]=file
    sprite=render/f'sprites/{identifier:03}.json'
    files['maps/'+sprite.relative_to(root).as_posix()]=sprite
    for pose in json.loads(sprite.read_text()).values():
        file=root/pose['file'];assert file.is_file(),file
        files['maps/'+pose['file']]=file
party=render/'sprites/party/catalog.json'
files['maps/'+party.relative_to(root).as_posix()]=party
for pose in json.loads(party.read_text()).values():
    file=root/pose['file'];assert file.is_file(),file
    files['maps/'+pose['file']]=file
destination=Path('Maps/PS1/breath_of_fire/breath_of_fire_iii/usa')
groups=[];group=[];size=0
for name,path in sorted(files.items()):
    if group and size+path.stat().st_size>44*1024*1024:
        groups.append(group);group=[];size=0
    group.append((name,path));size+=path.stat().st_size
if group:groups.append(group)
shards=[]
for i,group in enumerate(groups,2):
    path=destination/f'breath_of_fire_iii_maps_usa_part{i:02}.zip'
    staged=Path('build/issues/bof3')/path.name
    with zipfile.ZipFile(staged,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=6,allowZip64=False) as archive:
        for name,source in group:archive.write(source,name)
    with zipfile.ZipFile(staged) as archive:
        assert archive.testzip() is None
        for name,source in group:assert hashlib.sha256(archive.read(name)).digest()==hashlib.sha256(source.read_bytes()).digest()
    for attempt in range(5):
        try:os.replace(staged,path);break
        except OSError:
            if attempt==4:raise
            time.sleep(1)
    assert path.stat().st_size<50*1024*1024
    shards.append(dict(path=path.as_posix(),bytes=path.stat().st_size,sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
registry=Path('Scripts/bundled-maps.json');bundles=json.loads(registry.read_text(encoding='utf-8-sig'))
bundle=next(b for b in bundles if b['game']=='breath_of_fire_iii')
bundle['archives']=bundle['archives'][:1]+[s['path'] for s in shards]
bundle['entries']=[e for e in bundle['entries'] if not e.startswith('maps/rendering/')]+sorted(files)
registry.write_text(json.dumps(bundles,indent=2)+'\n')
report=dict(areas=200,rooms=sum(len(a['rooms']) for a in catalog['areas']),files=len(files),installedBytes=sum(p.stat().st_size for p in files.values()),shards=shards,verified=True)
Path('build/issues/bof3/package-audit.json').write_text(json.dumps(report,indent=2)+'\n')
assets=Path('Assets/app-assets/games/breath_of_fire_iii/battle_dex');enemies=json.loads((assets/'enemies.json').read_text())
native=json.loads(Path('build/issues/bof3/native-enemies.json').read_text())
normalize=lambda s:re.sub('[^a-z0-9]+','_',s.lower()).strip('_')
compact=lambda s:re.sub('[^a-z0-9]','',s.lower())
known={e['key']:e for e in enemies['enemies']}
for name in native:
    key=normalize(name)
    if key in known:continue
    source=next(e for e in enemies['enemies'] if compact(e['key'])==compact(name))
    alias=dict(source,key=key);enemies['enemies'].append(alias);known[key]=alias
(assets/'enemies.json').write_text(json.dumps(enemies,indent=2)+'\n')
missing=[]
for name in native:
    entry=known[normalize(name)];sprite=assets/'enemies'/entry['sprite']
    if not entry['sprite'] or not sprite.is_file():missing.append(name)
assert not missing,missing
Path('build/issues/bof3/enemy-catalog-audit.json').write_text(json.dumps(dict(nativeNames=len(native),missingEntries=[],unresolvedSprites=[],verifiedAssetReferences=True),indent=2)+'\n')
print(report)
