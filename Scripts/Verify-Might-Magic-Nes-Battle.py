"""Original bribe branches, resource effects, enemy HP and status strings."""
from pathlib import Path
import sys,json,struct,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path[:0]=[str(ROOT/'build/nes-audit-deps'),str(ROOT/'Scripts')]
from py65.devices.mpu6502 import MPU
from importlib.machinery import SourceFileLoader
research=SourceFileLoader('native_rewards',str(ROOT/'Scripts/Research-Might-Magic-Nes-Rewards.py')).load_module();Memory=research.Memory
D=ROOT/'build/might-magic-nes-053';full=next((D/'rom').glob('*.nes')).read_bytes();rom=full[16:16+262144];ram=(D/'device-evidence-449/user-battle.ram.bin').read_bytes();sram=(D/'device-evidence-449/user-battle.sram.bin').read_bytes();assert hashlib.sha256(full).hexdigest()=="69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44";checks=steps=0

def execute(m,pc,choice=0,roll=1,raw=None,stop=None):
 global steps
 c=MPU(memory=m,pc=pc);c.sp=0xfb;m[0x1fc]=255;m[0x1fd]=79;n=0
 while c.pc!=0x5000 and c.pc!=stop:
  assert n<40000,(hex(c.pc),m.banks)
  if c.pc in (0xd957,0xef42,0xd852,0xd187,0xc288,0xbcfb):
   if c.pc==0xd957:m[0x289]=choice
   c.pc=c.stPopWord()+1
  elif c.pc==0xe4c6 and raw is None:m[0xf0]=roll;c.pc=c.stPopWord()+1
  elif c.pc==0xe502 and raw is not None:m[0x24a]=raw;c.pc=c.stPopWord()+1
  else:c.step()
  n+=1
 steps+=n
 return c

def check(v):
 global checks
 checks+=1;assert v
# Confirm exact inclusive range from original modulo routine for all source bytes.
for bound in (2,8,100):
 for byte in range(256):
  m=Memory(rom,ram,sram,22);m[0xf0]=bound;c=execute(m,0xe4c6,raw=byte);check(m[0xf0]==byte%bound+1)
# Native choice labels at bank29:af91 are GEMS, FOOD, GOLD, CANCEL.
labels=[];at=29*8192+0xf91
for i in range(4):
 while rom[at]==254:at+=1
 vals=[]
 while rom[at]!=255:vals.append(rom[at]);at+=1
 at+=1;labels.append(''.join(chr(v+55) if 10<=v<=35 else ' ' if v==254 else '?' for v in vals).strip())
check(labels==['GEMS','FOOD','GOLD','CANCEL'])
for party in range(1,7):
 for choice in range(4):
  for first in (False,True):
   for roll in range(1,101):
    m=Memory(rom,ram,sram,22);m[0xa6]=party;m.ram[0xa7:0xa7+party]=list(range(party));m[0x6189]=31
    for member in range(party):
     at=0x6f00+member*128
     for off,size in ((0x21,2),(0x29,3),(0x2f,1)):m.ram[at+off:at+off+size]=[7 if first or member else 0]*size
    before=m.ram[0x6f00:0x7200].copy();c=execute(m,0xaee3,choice=choice,roll=roll)
    success=first and (choice==0 or choice==1 and roll<31 or choice==2 and roll==1)
    assert c.a==int(success),(party,choice,first,roll,c.a,m.ram[0x0b:0x3b]);check(True)
    after=m.ram[0x6f00:0x7200]
    expected=before.copy()
    if success:
     off,size=((0x21,2),(0x2f,1),(0x29,3))[choice]
     for member in range(party):expected[member*128+off:member*128+off+size]=[0]*size
    check(after==expected)
# Confirm native HP initializes at record byte2 plus roll1..8 (modulo256).
rows=json.loads((D/'native-enemies.json').read_text())['enemies']
for row in rows:
 for roll in range(1,9):
  m=Memory(rom,ram,sram,22);m[0xb5]=1;m[0xb6]=row['group'];m[0xc5]=row['species'];c=execute(m,0xab7a,roll=roll,stop=0xaba7);check(m[0x3f0]==(row['record'][2]+roll)%256);check(m[0x410]==0)
# Original damage subtraction and native defeat state, including zero/overkill.
for hp in range(256):
 for damage in (0,1,7,99,255):
  m=Memory(rom,ram,sram,22);m[0x39f]=0;m[0x440]=damage;m[0x3f0]=hp;m[0x410]=0;c=execute(m,0xbcc8);check(m[0x3f0]==max(0,hp-damage));check(m[0x410]==(255 if damage>=hp else 0))
# These are exactly the game enemy-condition abbreviations, not expanded guesses.
status=[]
for i in range(8):
 at=struct.unpack_from('<H',rom,22*8192+0x18fc+i*2)[0];vals=[]
 while rom[22*8192+at-0x8000]!=255:vals.append(rom[22*8192+at-0x8000]);at+=1
 status.append(''.join(chr(v+55) if 10<=v<=35 else ' ' if v==254 else '?' for v in vals))
proof=dict(sourceRomSha256=hashlib.sha256(full).hexdigest(),passed=True,checks=checks,nativeInstructions=steps,bribe=dict(source='bank29:aee3..af90; e4c6 original modulo+1 verified for all256sourcebytes',choices=labels,gemRule='First active character must have gems; always succeeds, removes every active character gem balance',foodRule='First active character must have food; roll1..100 must be less than native map6189. Success removes all active character food',goldRule='First active character must have gold; roll1..2 must equal1. Success removes every active character gold balance',forcedEncounters='Original bank29:abe7..abed skipsad69 bribe menu when mode41',failure='No resources removed by failed or cancelled bribe; no live game writes'),enemyHp='bank29:ab7a initializes03f0[i] from native recordbyte2 plus1..8; actual native display bank22:985e reads03f0[i]',nativeConditionAbbreviations=status,scope='Isolated original6502 execution. Does not change Thor game. Display exact roll conditions rather than assuming uniform PRNG percentages.')
(D/'native-battle-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2))
