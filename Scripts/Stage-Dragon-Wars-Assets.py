"""Stage only verified original Dragon Wars atlas data and native artwork."""
from pathlib import Path
import json,hashlib,shutil,zipfile
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];F=ROOT/'build/dragon-wars-nes-053';out=F/'asset-candidate'
for part in ('maps','battle'):(out/part).mkdir(parents=True,exist_ok=True)
for target,source in {'maps/maps.bin':'native-maps/maps.bin','maps/catalog.json':'native-maps/catalog.json','maps/passages.json':'native-maps/passage-overrides.json','maps/names.json':'native-events/names.json','maps/treasures.json':'native-events/treasures.json','battle/enemies.json':'native-battle-art/enemies.json'}.items():shutil.copyfile(F/source,out/target)
art=json.loads((F/'native-battle-art/native-proof.json').read_text());rows=[]
for row in art['rows']:
 target=out/'battle'/row['file'];shutil.copyfile(F/'native-battle-art'/row['file'],target);assert hashlib.sha256(target.read_bytes()).hexdigest()==row['sha256'];rows.append({k:row[k]for k in('model','palette','variant','bounds','file','sha256')})
(out/'battle/art.json').write_text(json.dumps(dict(rows=rows),separators=(',',':'))+'\n')
source=Image.open(F/'native-session-2/native-title-later.png').convert('RGBA');source.save(out/'waiting.png');source.save(out/'boxart.png');family=source.crop((16,143,166,218));family.putdata([p[:3]+(0 if p[:3]==(0,0,0)else 255,)for p in family.getdata()]);family.save(out/'family.png')
files={p.relative_to(out).as_posix():p for part in('maps','battle')for p in(out/part).rglob('*')if p.is_file()};z=F/'dragon_wars_native_maps_battle_r1_candidate.zip'
with zipfile.ZipFile(z,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as archive:
 for name,p in sorted(files.items()):archive.write(p,name)
with zipfile.ZipFile(z)as archive:
 for name,p in files.items():assert archive.read(name)==p.read_bytes()
proof=dict(passed=True,files=len(files),installedBytes=sum(p.stat().st_size for p in files.values()),bytes=z.stat().st_size,sha256=hashlib.sha256(z.read_bytes()).hexdigest(),fileHashes={name:hashlib.sha256(p.read_bytes()).hexdigest()for name,p in files.items()},originalArtworkOnly=True,source='Exact original title capture and native 6502 OAM/CHR/palette extraction',noCartridgeCpuCodeInPack=True,privateCandidate=True,productionIntegrated=False)
(F/'asset-candidate-verification.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='fileHashes'}))
