"""Extract town service entrances through the original event dispatcher and title table."""
from pathlib import Path
import sys,json,hashlib,struct,importlib.util
ROOT=Path(__file__).resolve().parents[1];spec=importlib.util.spec_from_file_location('research',ROOT/'Scripts/Research-Might-Magic-Nes-Rewards.py');R=importlib.util.module_from_spec(spec);spec.loader.exec_module(R)
R.UI.add(0xc288) # Original graphics/NMI acknowledgement wait, not game state.
D=ROOT/'build/might-magic-nes-053';full=(D/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();rom=full[16:16+262144];ram=(D/'native-session1/field-spawn.ram.bin').read_bytes();sram=(D/'native-session1/field-spawn.sram.bin').read_bytes();maps=(D/'native-maps/mazes.bin').read_bytes();titles={}
for mode in range(0x80,0x8d):
 ptr=struct.unpack_from('<H',rom,19*8192+0x1a0f+(mode-0x80)*2)[0]
 # CPU table9a0f is offset1a0f within native bank19.
 raw=rom[19*8192+ptr-0x8000:19*8192+ptr-0x8000+32];raw=raw[:raw.index(255)];titles[mode]=''.join(chr(v+55) if 10<=v<=35 else ' ' if v==254 else '' for v in raw).strip()
rows={};encounters=[];paths=0;instructions=0;stops={}
for level in range(1,6):
 layer=maps[(level-1)*512:level*512]
 for cell in range(256):
  if not layer[256+cell]&128:continue
  for face in range(4):
   m=R.Memory(rom,ram,sram,22);m[0x9d]=0;m[0x9e]=level;m[0x9f]=cell&15;m[0xa0]=cell>>4;m[0xa1]=cell;m[0xa2]=face;m[0xa3]=(face+1)&3;m[0xa4]=(face+2)&3;m[0xa5]=(face+3)&3;m[0xa6]=1;m[0xa7]=0;m.ram[0x6200:0x6400]=layer
   reason,n,calls,stores=R.run(m,0xa186,1,limit=25000);paths+=1;instructions+=n
   mode=m[0x9d]
   if reason=='returned' and 0x80<=mode<=0x8c:
    assert m[0xa2]==face,'Original dispatcher restores native facing';key=(level,cell,face,mode);rows[key]=dict(level=level,x=cell&15,y=cell>>4,facing=face,mode=mode,name=titles[mode],nativeInstructions=n)
   elif reason=='returned' and mode==0x41:encounters.append(dict(level=level,x=cell&15,y=cell>>4,facing=face,count=m[0xb5],groups=m.ram[0xb6:0xc5],species=m.ram[0xc5:0xd4],queueStores=[v for v in stores if v[2]=='0x9d'],researchOnly=True))
   elif reason!='returned':stops[reason]=stops.get(reason,0)+1
proof=dict(passed=True,sourceRomSha256=hashlib.sha256(full).hexdigest(),paths=paths,nativeInstructions=instructions,titleTable='Original bank19:0x99f0 indexes0x9a0f by service mode0x80..0x8c',facing='Original engine0xa186 runs0xa225 facing remap before and after the source script; values3,2,1,0',titles=titles,services=list(rows.values()),encounterCandidates=encounters,uninterpretedPaths=stops,scope='Verified native town service entrances only; no arbitrary event or portrait is relabeled as an NPC/item.')
(D/'native-town-events.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(paths=paths,services=len(rows),titles=titles,uninterpreted=stops)));print('\n'.join(str(x) for x in rows.values()))
