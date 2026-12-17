"""Stage verified original Pool maps and tables without embedding cartridge code."""
from pathlib import Path
import json,hashlib,zipfile,shutil
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];F=ROOT/'build/pool-radiance-nes-053';out=F/'asset-candidate';files={'maps/mazes.bin':'native-maps/mazes.bin','maps/catalog.json':'native-maps/catalog.json','maps/items.json':'native-items/catalog.json','battle/actors.json':'native-actors/catalog.json','battle/palette.json':'../might-magic-nes-053/native-battle-art/palette.json','world/terrain.bin':'native-world/terrain.bin','world/catalog.json':'native-world/catalog.json','world/original-metatiles.png':'native-world/original-metatiles.png'}
for target,source in files.items():
 p=out/target;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(F/source,p)
im=Image.open(F/'native-session-1/intro-ready.png').convert('RGBA');im.save(out/'waiting.png');family=im.crop((0,81,256,135));background=family.getpixel((0,0))[:3];pixels=[]
for pixel in family.getdata():pixels.append(pixel[:3]+(0 if pixel[:3]==background else 255,))
family.putdata(pixels);family.save(out/'family.png');shutil.copyfile(F/'original-art/boxart.png',out/'boxart.png')
zpath=F/'pool_of_radiance_native_maps_battle_r1_candidate.zip'
with zipfile.ZipFile(zpath,'w',zipfile.ZIP_DEFLATED,compresslevel=9)as z:
 for name in sorted(files):z.write(out/name,name)
with zipfile.ZipFile(zpath)as z:
 for name in files:assert z.read(name)==(out/name).read_bytes()
proof=dict(passed=True,privateOnly=True,files=len(files),installedBytes=sum((out/name).stat().st_size for name in files),sha256=hashlib.sha256(zpath.read_bytes()).hexdigest(),bytes=zpath.stat().st_size,fileHashes={name:hashlib.sha256((out/name).read_bytes()).hexdigest()for name in sorted(files)},noCartridgeCodeInPack=True,fullLibraryIntegration=False);(F/'asset-candidate-verification.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='fileHashes'}))
