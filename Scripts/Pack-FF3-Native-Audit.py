"""Bundle isolated native FFIII captures for the private Android rendering audit."""
from pathlib import Path
import hashlib,json,zipfile
root=Path(__file__).resolve().parents[1]
work=root/'build/ff3-nes-053'
source=work/'test-emulator'
gamezip=root/'Maps/NES/final_fantasy/final_fantasy_iii/chaos_rush_1_3/final_fantasy_iii_nes_maps_chaos_rush_1_3.zip'
selected=[
 ('cave-idle','cave-idle/idle-10',True,'field'),
 ('rock-before','rock-open/rock-open',True,'field'),
 ('passage-open','switch-open/switch-open',True,'field'),
 ('next-map','next-map/next-map',True,'field'),
 ('world','world/boot',True,'field'),
 ('ur-stable','ur-fixtures/ur-stable',True,'human'),
 ('ur-north','ur-fixtures/ur-north',True,'human'),
 ('ur-idle','ur-fixtures/ur-idle',True,'human'),
 ('chest-before','chest-open/chest-before',True,'field'),
 ('chest-after','chest-open/chest-after',False,'field'),
 ('chest-dismissed','chest-open/chest-dismissed',True,'field'),
 ('battle','fight/fight-29',False,'battle'),
 ('held-1','movement-playable/held-down-000070',False,'held'),
 ('held-2','movement-playable/held-down-000072',False,'held'),
 ('held-3','movement-playable/held-down-000074',False,'held'),
]
selected.extend(('world-phase-%02d'%n,'world-animation/frame-%02d'%n,True,'phase') for n in range(64))
sha=lambda data:hashlib.sha256(data).hexdigest()
with zipfile.ZipFile(gamezip) as z:
 files=[{'path':n.removeprefix('games/final_fantasy_iii_nes/'),'bytes':len(z.read(n)),'sha256':sha(z.read(n))} for n in z.namelist() if not n.endswith('/')]
manifest={'schema':1,'gameId':'final_fantasy_iii_nes',
 'sourceRomSha256':'2eb010382d1e6a0bceb57bae15f54f99658ed998cd1ba6026d575b968dc2c630',
 'retroAchievementsMd5':'14c569e7d65c8f8a2a967f6bbaa5a52c',
 'factory':{'sha256':sha(gamezip.read_bytes()),'bytes':gamezip.stat().st_size,'entryCount':len(files),'installedBytes':sum(x['bytes'] for x in files),'installVersion':json.loads((work/'atlas-pack-entry.json').read_text())['installVersion'],'files':files},
 'cases':[]}
target=work/'native-render-fixtures.zip'
with zipfile.ZipFile(target,'w',zipfile.ZIP_DEFLATED,compresslevel=9) as z:
 for name,relative,compare,role in selected:
  data={'id':name,'nativeCompare':compare,'role':role}
  for ext in ('ram.bin','sram.bin','png'):
   content=(source/(relative+'.'+ext)).read_bytes();nameinzip='fixtures/'+name+'.'+ext;z.writestr(nameinzip,content)
   data[ext]={'path':nameinzip,'sha256':sha(content),'bytes':len(content)}
  manifest['cases'].append(data)
 z.writestr('manifest.json',json.dumps(manifest,separators=(',',':')))
print(json.dumps({'zip':str(target),'sha256':sha(target.read_bytes()),'bytes':target.stat().st_size,'cases':len(selected),'factoryFiles':len(files)}))
(work/'native-render-fixture-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
