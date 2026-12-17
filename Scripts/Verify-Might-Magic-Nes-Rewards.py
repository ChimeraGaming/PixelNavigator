"""Verify two original rewards and their distinct native collection behavior privately."""
from pathlib import Path
import sys,json,hashlib,importlib.util
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('research',ROOT/'Scripts/Research-Might-Magic-Nes-Rewards.py');R=importlib.util.module_from_spec(spec);spec.loader.exec_module(R)
from py65.devices.mpu6502 import MPU
R.UI.add(0xc288)
R.UI.add(0xc442) # Native full-inventory message renderer; grant/failure branches run unchanged.
D=ROOT/'build/might-magic-nes-053';F=(D/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();assert hashlib.sha256(F).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';P=F[16:16+262144];RAM=(D/'native-session1/field-spawn.ram.bin').read_bytes();SRAM=(D/'native-session1/field-spawn.sram.bin').read_bytes();MAPS=(D/'native-maps/mazes.bin').read_bytes();META=(D/'native-maps/metadata.bin').read_bytes();OUT=D/'reward-lifetime';OUT.mkdir(exist_ok=True)
checks=0;instructions=0

def check(v,why):
 global checks
 checks+=1
 if not v:raise AssertionError(why)

def new(level,party):
 bank,entry=P[0x3a1b7+(level-1)*2:0x3a1b9+(level-1)*2];m=R.Memory(P,RAM,SRAM,22);m[0x9d]=0;m[0x9e]=level;m[0x9f]=1 if level==6 else 6;m[0xa0]=2 if level==6 else 14;m[0xa1]=m[0x9f]+16*m[0xa0];m[0xa2]=3 if level==6 else 0;m[0xa3]=(m[0xa2]+1)&3;m[0xa4]=(m[0xa2]+2)&3;m[0xa5]=(m[0xa2]+3)&3;m[0xa6]=party;m[0xee]=0
 roster=[0,5,10,15,20,31][:party];m.ram[0xa7:0xa7+party]=roster
 template=list(SRAM[0xf00:0xf80])
 for cid in roster:
  base=0x6f00+cid*128;m.ram[base:base+128]=template;m.ram[base+0x31:base+0x3d]=[0]*12
 m.ram[0x6200:0x6400]=MAPS[(level-1)*512:level*512];m[0x61bc]=META[(level-1)*2];m[0x61bd]=META[(level-1)*2+1];m.ram[0x618e:0x6191]=(D/'native-maps/wall-materials.bin').read_bytes()[(level-1)*3:level*3]
 return m,entry,roster

def inventory(m,roster):return [m.ram[0x6f31+c*128:0x6f3d+c*128] for c in roster]
def go(m,entry,choice):
 global instructions
 reason,n,calls,stores=R.run(m,0xa186,choice,limit=60000);instructions+=n;check(reason=='returned','Original reward handler must complete: '+reason);return stores

def save(m,name):
 (OUT/(name+'.ram.bin')).write_bytes(bytes(m.ram[:0x800]));(OUT/(name+'.sram.bin')).write_bytes(bytes(m.ram[0x6000:0x8000]))

rows=[]
for level,item,label in [(6,231,'VELLUM SCROLL'),(25,242,'MAP OF DESERT')]:
 for party in range(1,7):
  m,e,ids=new(level,party);before=inventory(m,ids);flag=m[0x6300+m[0xa1]];go(m,e,2);check(inventory(m,ids)==before,'Declining dialogue must not grant');check(m[0x6300+m[0xa1]]==flag,'Declining must not clear availability')
  for owner in range(party):
   for slot in range(6,12):
    m,e,ids=new(level,party)
    for cid in ids:m.ram[0x6f31+cid*128:0x6f3d+cid*128]=[2]*12
    m[0x6f31+ids[owner]*128+slot]=0;before=inventory(m,ids);flag=m[0x6300+m[0xa1]];go(m,e,1);after=inventory(m,ids);expected=[r[:] for r in before];expected[owner][slot]=item;check(after==expected,'Native first free backpack slot across every active member')
    if level==25:check(m[0x6300+m[0xa1]]==(flag&127),'Map event clears only after actual native grant')
    else:check(m[0x6300+m[0xa1]]==flag,'Scroll event remains repeatable when no longer held')
  m,e,ids=new(level,party)
  for cid in ids:m.ram[0x6f31+cid*128:0x6f3d+cid*128]=[2]*12
  before=inventory(m,ids);flag=m[0x6300+m[0xa1]];go(m,e,1);check(inventory(m,ids)==before,'Full backpack cannot receive reward');check(m[0x6300+m[0xa1]]==flag,'Full inventory is not a collection')
  if level==6:
   for owner in range(party):
    for slot in range(12):
     m,e,ids=new(level,party);m[0x6f31+ids[owner]*128+slot]=item;before=inventory(m,ids);go(m,e,1);check(inventory(m,ids)==before,'Scroll exact native duplicate predicate covers all12slots and active members')
 m,e,ids=new(level,2);save(m,f'level{level}-before');go(m,e,2);save(m,f'level{level}-declined');go(m,e,1);save(m,f'level{level}-picked')
 # Original current-maze loader on room re-entry, with current inventory preserved.
 m.banks[0]=m[0x61bc];c=MPU(memory=m,pc=0xd7a8);n=0
 while c.pc!=0xd7d1:
  check(c.pc>=0xc000 and n<5000,'Original map reload guard');c.step();n+=1
 instructions+=n;check(m.ram[0x6200:0x6400]==list(MAPS[(level-1)*512:level*512]),'Original loader restores complete native maze/event flags');save(m,f'level{level}-revisited-owned')
 m,e,ids=new(level,2)
 for cid in ids:m.ram[0x6f31+cid*128:0x6f3d+cid*128]=[2]*12
 go(m,e,1);save(m,f'level{level}-full')
 rows.append(dict(level=level,x=1 if level==6 else 6,y=2 if level==6 else 14,item=item,name=label,bank=1 if level==6 else 4,entry=0 if level==6 else 1,claim='current active party raw item identity' if level==6 else 'current native cell attribute0x80 cleared after grant; resets on maze reload',sameFloorPermanent=False))
proof=dict(passed=True,checks=checks,nativeInstructions=instructions,sourceRomSha256=hashlib.sha256(F).hexdigest(),rewards=rows,scope='Two independently verified native rewards only. Original full event dispatcher0xa186 includes native facing transforms before/after the source handler. Native inventory selector/record loader/save and grant logic execute unchanged. Only dialogue/input/rendering waits are stubbed deterministically in a private6502VM. No Thor gameplay input or RAM writes. Random battle loot and repeatable destructive exchanges are not deployed as claimed pickups.')
(OUT/'proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2))
