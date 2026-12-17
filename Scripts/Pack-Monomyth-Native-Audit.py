"""Package private native mGBA captures for the on-device production tracker replay."""
from pathlib import Path
import struct,json,hashlib,zipfile
ROOT=Path(__file__).resolve().parents[1];BASE=ROOT/'build/monomyth-053';EMU=BASE/'emulator';OUT=BASE/'state/monomyth-native-fixtures.zip'
rom=(BASE/'rom/monomyth_v1_0.gba').read_bytes();assert hashlib.sha256(rom).hexdigest()=='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'
cases=[('initial','newgame/menu','initial'),('opening','wake/opening-scene','field'),('next-room','stair-cross/next-room','field'),('mother','npc-close/npc-close','actor'),('outside','leave-center/town','field'),('starter','first-party/boot','party'),('battle','battle-start/battle-1','battle'),('battle-move','battle-start/battle-2','battle'),('party-menu','party-view/party','party'),('bag','bag-view/bag','bag'),('medicine','nonempty-bag/pocket-right-1','bag'),('pokeballs','nonempty-bag/pocket-right-2','bag')]
for frames in [2,10,26]:cases.append(('held-'+str(frames),'movement/held-right-'+str(frames).zfill(6),'held'))
manifest={'schema':1,'gameId':'pokemon_monomyth','sourceRomSha256':hashlib.sha256(rom).hexdigest(),'cases':[],'files':{}}
payload={'rom.bin':rom}
for name,stem,role in cases:
 src=EMU/stem
 if not src.with_name(src.name+'-ewram.bin').is_file():
  if name=='initial':src=EMU/'newgame/newgame'
  else:raise FileNotFoundError(src)
 files={}
 for region in ['ewram','iwram','io','palette','vram','oam']:
  raw=src.with_name(src.name+'-'+region+'.bin').read_bytes();dest='cases/'+name+'/'+region+'.bin';payload[dest]=raw;files[region]=dest
 for suffix in ['.png','.json']:
  path=src.with_suffix(suffix)
  if path.is_file():dest='cases/'+name+'/native'+suffix;payload[dest]=path.read_bytes();files[suffix[1:]]=dest
 ew=payload[files['ewram']];iw=payload[files['iwram']];s1=struct.unpack_from('<I',iw,0x1240)[0]-0x2000000
 expected={'inBattle':bool(ew[0x20601]&2),'partyCount':ew[0x25905]}
 if 0<=s1<=len(ew)-0x3c10:
  expected.update({'x':struct.unpack_from('<h',ew,s1+4)[0],'y':struct.unpack_from('<h',ew,s1+6)[0],'group':ew[s1+8],'map':ew[s1+9],'layout':struct.unpack_from('<H',ew,s1+0x36)[0]})
  expected['caught']=[n for n in range(1,362)if ew[s1+0x3827+(n-1)//8]&(1<<((n-1)&7))]
  expected['badges']=[bool(ew[s1+0x18c4+flag//8]&(1<<(flag&7)))for flag in range(0x887,0x88f)]
  desc=ew[0x3c18c:0x3c1cc];key=struct.unpack_from('<H',ew,struct.unpack_from('<I',iw,0x1244)[0]-0x2000000+0x40)[0];bag=[]
  for i in range(8):
   at,count=struct.unpack_from('<II',desc,i*8);at-=0x2000000
   if not(0<=at<len(ew) and 0<count<=1024 and at+count*4<=len(ew)):break
   bag.append([[struct.unpack_from('<H',ew,at+s*4)[0],struct.unpack_from('<H',ew,at+s*4+2)[0]^key]for s in range(count)if struct.unpack_from('<H',ew,at+s*4)[0]])
  if len(bag)==8:expected['bag']=bag
 if name in {'opening','next-room','mother'}:expected['screenOffset']={'opening':[48,-8],'next-room':[0,40],'mother':[0,-40]}[name]
 expected['heldKeys']=struct.unpack_from('<H',ew,0x20606)[0]
 expected['actors']=[]
 for i in range(16):
  at=0x38280+i*36
  if ew[at]&1:expected['actors'].append({'index':i,'invisible':bool(ew[at+1]&0x20),'offscreen':bool(ew[at+1]&0x40),'spriteId':ew[at+35],'player':bool(ew[at+2]&1),'graphics':struct.unpack_from('<H',ew,at+4)[0],'localId':ew[at+8],'x':struct.unpack_from('<h',ew,at+16)[0]-7,'y':struct.unpack_from('<h',ew,at+18)[0]-7})
 manifest['cases'].append({'id':name,'role':role,'files':files,'expected':expected,'source':str(src.relative_to(BASE)).replace('\\','/')})
for n in ['records.bin','expected.tsv','oracle.json']:payload['codec/'+n]=(BASE/'state/oracle'/n).read_bytes()
for n in ['colors.tsv','coats.bin','inputs.bin','outputs.bin','palettes.tsv','oracle.json']:payload['coats/'+n]=(BASE/'state/coat-oracle'/n).read_bytes()
for name,data in payload.items():manifest['files'][name]={'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
payload['manifest.json']=json.dumps(manifest,indent=2).encode()
with zipfile.ZipFile(OUT,'w',zipfile.ZIP_DEFLATED,compresslevel=6)as z:
 for name,data in sorted(payload.items()):z.writestr(name,data)
print(json.dumps({'zip':str(OUT),'bytes':OUT.stat().st_size,'sha256':hashlib.sha256(OUT.read_bytes()).hexdigest(),'cases':len(cases)},indent=2))
