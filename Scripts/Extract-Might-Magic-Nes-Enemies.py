"""Extract NES enemy names and 17-byte records using the game's loader."""
from pathlib import Path
import sys,struct,json,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
D=ROOT/'build/might-magic-nes-053';full=(D/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();p=full[16:16+262144];assert hashlib.sha256(full).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';m=[0]*65536;m[0xc000:]=p[-16384:];m[0x8000:0xa000]=p[12*8192:13*8192];first=struct.unpack_from('<H',p,12*8192+0xd5)[0];count=(first-0x80d5)//2;assert count==196 and 0x8a66+count*17==0x976a;rows=[];instructions=0

def call(pc):
 global instructions
 c=MPU(memory=m,pc=pc);c.sp=0xfb;m[0x1fc]=255;m[0x1fd]=191;n=0
 while c.pc!=0xc000:
  assert n<5000 and c.pc>=0x8000;c.step();n+=1
 instructions+=n
punct={0x26:'+',0x27:'-',0x2d:"'",0x2e:'!',0x79:'&',0x24:'.',0x2f:'?'}
for index in range(count):
 group,species=index//16+1,index%16+1;m[0xb6]=group;m[0xc5]=species;m[0x3e3]=0;call(0x803c);assert m[0x3b3]==index;call(0x809c);record=bytes(m[0x3c4:0x3d5]);assert record==p[12*8192+0xa66+index*17:12*8192+0xa66+(index+1)*17];m[0x3b4:0x3c4]=[255]*16;call(0x8066);raw=bytes(m[0x3b4:0x3c4]);assert 255 in raw;raw=raw[:raw.index(255)];name=''.join(chr(v+55) if 10<=v<=35 else str(v) if v<10 else ' ' if v==254 else punct[v] for v in raw);rows.append(dict(id=index,group=group,species=species,name=name,record=list(record)))
assert rows[10]['name']=='POLTERGEIST';proof=dict(passed=True,count=count,nativeInstructions=instructions,sourceRomSha256=hashlib.sha256(full).hexdigest(),nativeIndex='bank12:0x803c maps(group-1)*16+(species-1) from0xb6/0xc5',nativeNames='bank12:0x8066, pointer table0x80d5',nativeRecords='bank12:0x809c,17-byte records0x8a66',livePoltergeist=dict(group=1,species=11,id=10,source='Actual user battle RAM and screenshot'),enemies=rows,scope='Original names and raw records only. Stat meanings, live HP and bribe mechanics remain under independent audit; no unverified labels or rates shown.')
(D/'native-enemies.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(passed=True,enemies=count,nativeInstructions=instructions,poltergeist=rows[10])))
