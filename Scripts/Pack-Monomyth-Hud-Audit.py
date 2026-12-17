"""Package original private native six-party and Trainer Card data for device replay."""
from pathlib import Path
import hashlib,json,zipfile
ROOT=Path(__file__).resolve().parents[1];BASE=ROOT/'build/monomyth-native-menus-053';FACTORY=BASE/'hud-fixtures';OUT=FACTORY/'hud-fixtures.zip'
files={'rom.bin':ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba','six.bin':FACTORY/'six-party-ewram.bin','egg.bin':FACTORY/'six-party-with-egg-ewram.bin','records.bin':FACTORY/'six-party-records.bin','egg-record.bin':FACTORY/'native-egg-record.bin','expected.json':FACTORY/'six-party.json','badge-vram.bin':BASE/'badge-research/earned/all-badges-card-vram.bin','badge-palette.bin':BASE/'badge-research/earned/all-badges-card-palette.bin'}
for region in ['iwram','io','palette','vram','oam']:files[region+'.bin']=FACTORY/('six-party-'+region+'.bin')
manifest={'schema':1,'privateOnly':True,'sourceRomSha256':'9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db','files':{}}
with zipfile.ZipFile(OUT,'w',zipfile.ZIP_DEFLATED,compresslevel=6)as z:
 for name,path in files.items():
  raw=path.read_bytes();manifest['files'][name]={'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()};entry=zipfile.ZipInfo(name,(2026,1,1,0,0,0));entry.compress_type=zipfile.ZIP_DEFLATED;z.writestr(entry,raw)
 entry=zipfile.ZipInfo('manifest.json',(2026,1,1,0,0,0));entry.compress_type=zipfile.ZIP_DEFLATED;z.writestr(entry,json.dumps(manifest,indent=2).encode())
print(json.dumps({'file':str(OUT),'bytes':OUT.stat().st_size,'sha256':hashlib.sha256(OUT.read_bytes()).hexdigest(),'privateOnly':True},indent=2))
