"""Build and check a Swords and Serpents asset candidate without adding a profile."""
from pathlib import Path
import json,hashlib,zipfile,shutil
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];F=ROOT/'build/swords-serpents-nes-053';out=F/'asset-candidate';out.mkdir(exist_ok=True);files={'maps/mazes.bin':F/'native-maps/mazes.bin','maps/catalog.json':F/'native-maps/catalog.json','maps/events.json':F/'native-events/catalog.json','maps/items.json':F/'native-item-lock-source.json','battle/enemies.json':F/'native-enemy-source.json','battle/art.json':F/'native-battle-art/native-proof.json'}
art=json.loads((F/'native-battle-art/native-proof.json').read_text())
for row in art['rows']:files['battle/'+row['file']]=F/'native-battle-art'/row['file']
for name,source in files.items():p=out/name;p.parent.mkdir(exist_ok=True,parents=True);shutil.copyfile(source,p)
zpath=F/'swords_and_serpents_native_maps_battle_r1_candidate.zip'
with zipfile.ZipFile(zpath,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as z:
 for name,source in sorted(files.items()):z.write(source,name)
with zipfile.ZipFile(zpath)as z:
 assert len(z.namelist())==41 and z.testzip()is None
 for name,source in files.items():assert z.read(name)==source.read_bytes()
# Native title artwork and original rectangular box are kept at their original aspect ratios.
im=Image.open(F/'native-session-2/native-title.png').convert('RGBA');im.crop((46,30,210,125)).save(out/'family-native.png');im.save(out/'waiting.png');
from collections import deque
family=Image.open(out/'family-native.png').convert('RGBA');w,h=family.size;q=deque([(x,0)for x in range(w)]+[(x,h-1)for x in range(w)]+[(0,y)for y in range(h)]+[(w-1,y)for y in range(h)]);seen=set()
while q:
 x,y=q.popleft()
 if not(0<=x<w and 0<=y<h)or(x,y)in seen:continue
 seen.add((x,y))
 if family.getpixel((x,y))[:3]!=(0,0,0):continue
 family.putpixel((x,y),(0,0,0,0));q.extend([(x-1,y),(x+1,y),(x,y-1),(x,y+1)])
family.crop(family.getbbox()).save(out/'family.png');shutil.copyfile(F/'original-art/boxart.png',out/'boxart.png')
proof=dict(passed=True,privateCandidateOnly=True,profileRegistered=False,apkDelivered=False,files=len(files),installedBytes=sum(s.stat().st_size for s in files.values()),zipBytes=zpath.stat().st_size,zipSha256=hashlib.sha256(zpath.read_bytes()).hexdigest(),fileHashes={n:hashlib.sha256(s.read_bytes()).hexdigest()for n,s in files.items()},remaining=['Both actual Thor displays','Artwork fit and all themes','Production integration and native download installation','No release until full pair coverage'])
(F/'asset-candidate-verification.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='fileHashes'}))
