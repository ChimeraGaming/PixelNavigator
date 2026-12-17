"""Add reward and encounter data checked by running the game's handlers."""
from pathlib import Path
import json,hashlib,zipfile
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-nes-053';proof=json.loads((P/'native-rewards-proof.json').read_text());assert proof['passed'] and proof['liveRamWrites']==0
old=P/'native-maps';stage=P/'native-maps-r2';stage.mkdir(exist_ok=True);data=(old/'mazes.bin').read_bytes();assert hashlib.sha256(data).hexdigest()=='b4ab0f3d5053d09d526fc64bff9a571b74b1819d00baba0cd701ebe33305666d'
c=json.loads((old/'catalog.json').read_text());assert c['version']==1;c['version']=2;c['items']=[]
for r in proof['rewards']:
 assert any(e['type']==r['type'] and e['x']==r['x'] and e['y']==r['y'] and e['parameters'][1]==r['itemId'] for e in c['levels'][r['level']-1]['special'])
 if not any(i['id']==r['itemId'] for i in c['items']):c['items'].append(dict(id=r['itemId'],name=r['originalName'].replace(chr(30),' of '),originalNameBytes=r['originalNameBytes']))
c['enemies']=[dict(id=e['enemyId'],name=e['originalIdentifiedName']) for e in proof['fixedEncounters']]
(stage/'mazes.bin').write_bytes(data);(stage/'catalog.json').write_text(json.dumps(c,separators=(',',':'))+'\n')
folder=ROOT/'Maps/NES/wizardry/wizardry_proving_grounds/usa-r2';folder.mkdir(parents=True,exist_ok=True);zpath=folder/'wizardry_proving_grounds_native_items_r2.zip'
assert not zpath.exists(),'Preserve existing versioned packages'
with zipfile.ZipFile(zpath,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as z:
 for n in ['mazes.bin','catalog.json']:z.write(stage/n,'maps/'+n)
with zipfile.ZipFile(zpath)as z:
 for n in ['mazes.bin','catalog.json']:assert z.read('maps/'+n)==(stage/n).read_bytes()
p=ROOT/'Assets/app-assets/game_asset_packs.json';packs=json.loads(p.read_text());pack=next(i for i in packs['packs']if i['gameId']=='wizardry_proving_grounds_nes');assert pack['installVersion']=='usa-r1';pack['installVersion']='usa-r2';pack['installedBytes']=sum((stage/n).stat().st_size for n in ['mazes.bin','catalog.json']);pack['shards']=[dict(name=zpath.name,url='https://raw.githubusercontent.com/ChimeraGaming/PixelNavigator/main/'+zpath.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(zpath.read_bytes()).hexdigest(),bytes=zpath.stat().st_size)];p.write_text(json.dumps(packs,separators=(',',':'))+'\n')
expected={f'maps/{n}':hashlib.sha256((stage/n).read_bytes()).hexdigest() for n in ['mazes.bin','catalog.json']};(P/'expected-files-r2.json').write_text(json.dumps(expected))
(P/'native-map-enrichment-r2.json').write_text(json.dumps(dict(passed=True,rewards=6,fixedEncounters=1,mazeBytesUnchanged=True,package=pack,remoteMapDownloadVerified=False,originalGlyph1e='Original CHR bank4 tile1e reads of; native-font-page4.png',nativeItemProof='native-rewards-proof.json'),indent=2)+'\n');print(json.dumps(pack))
