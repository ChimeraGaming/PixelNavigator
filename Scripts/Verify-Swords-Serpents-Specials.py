"""Verify native special-event eligibility and progression in isolated private arrays."""
from pathlib import Path
import importlib.util,json,collections
ROOT=Path(__file__).resolve().parents[1];s=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Swords-Serpents-Maps.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
from py65.devices.mpu6502 import MPU
F=m.FOLDER;prg=next(F.glob('*.nes')).read_bytes()[16:];baseline=(F/'native-session-2/native-normal-attacks-24.ram.bin').read_bytes();checks=cases=instructions=0
UI={0xe170,0xff30,0xd9d7,0xd991,0xfefb,0xffd4,0xdb36,0xd067,0xd0c0,0xd45b};hooks=collections.Counter()
def memory():
 mem=m.Memory(prg,baseline);mem.bank=6;mem.ram[0x46]=6
 for i in range(4):mem.ram[0x60c+32*i:0x612+32*i]=[255]*6
 return mem
def execute(mem,pc):
 global instructions
 c=MPU(memory=mem,pc=pc);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f];transfer=None
 for i in range(200000):
  if c.pc==0x5ffe:instructions+=i;return transfer
  assert c.pc>=0x8000 and mem[c.pc]!=0,hex(c.pc)
  if c.pc==0xf9b9:
   at=c.x+(c.y<<8);transfer=tuple(mem[at+j]for j in range(3));c.pc=(c.stPopWord()+1)&65535
  elif c.pc in UI:hooks[hex(c.pc)]+=1;c.pc=(c.stPopWord()+1)&65535
  else:c.step()
 raise AssertionError(('Native special bound',hex(c.pc)))
# Black crystal temple deliberately compares the raw inventory byte, unlike the Ruby counting predicate.
for slot in range(25):
 for equipped in range(2):
  mem=memory()
  if slot<24:mem.ram[0x60c+(slot//6)*32+slot%6]=58|(128 if equipped else 0)
  before=mem.ram[0x600:0x680].copy();transfer=execute(mem,0xb98f);assert(transfer is not None)==(slot<24 and not equipped);assert mem.ram[0x600:0x680]==before;checks+=2;cases+=1
# All carried Ruby entries count, including equipped copies and duplicates, and exactly seven is required.
for count in range(25):
 for equipped in range(2):
  mem=memory()
  for slot in range(count):mem.ram[0x60c+(slot//6)*32+slot%6]=16|(128 if equipped else 0)
  before=mem.ram[0x600:0x680].copy();transfer=execute(mem,0xbcad);assert mem.ram[0x8c]==count;assert(transfer is not None)==(count==7);assert mem.ram[0x600:0x680]==before;checks+=3;cases+=1
# All sixteen magician combinations, both visit states, and current mana below or at native maximum.
for mask in range(16):
 for revisited in range(2):
  for full in range(2):
   mem=memory();mem.ram[0x97]=revisited
   for i in range(4):mem.ram[0x60b+32*i]=0 if mask&(1<<i)else 1;mem.ram[0x60a+32*i]=9 if full else 2;mem.ram[0x616+32*i]=9
   before=mem.ram[0x2a0:0x2d0].copy();execute(mem,0xbdb1)
   for i in range(4):assert mem.ram[0x60a+32*i]==(9 if full or revisited and mask&(1<<i)else 2);checks+=1
   assert mem.ram[0x2a0:0x2d0]==before;checks+=1;cases+=1
# The pole sequence is 4,10,10,4. Every possible x and progress is checked.
for progress in range(8):
 for x in range(16):
  mem=memory();mem.ram[0x96]=progress;mem.ram[0x2e]=x;transfer=execute(mem,0xbe5d)
  win=progress>=3 and x==4;expected=0 if win else progress+1 if x==([4,10,10][progress]if progress<3 else 4)else 1 if x==4 else 0
  assert mem.ram[0x96]==expected,(progress,x,mem.ram[0x96],expected);assert(transfer is not None)==win;checks+=2;cases+=1
for facing in range(4):
 for previousX in range(16):
  for previousY in range(16):
   mem=memory();mem.ram[0x32]=facing;mem.ram[0x30]=previousX;mem.ram[0x31]=previousY;before=mem.ram[0x2a0:0x2d0].copy();transfer=execute(mem,0xfdb5);assert(transfer is not None)==(facing==3 and previousX==15 and previousY==3);assert mem.ram[0x2a0:0x2d0]==before;checks+=2;cases+=1
proof=dict(passed=True,cases=cases,checks=checks,nativeInstructions=instructions,nativeHandlers=['B98F black crystal raw item predicate','BCAD exact Ruby inventory count','BDB1 magician fountain','BE5D pole sequence','FDB5 approach teleporter'],displayOnlyHooks=dict(hooks),allInventorySlots=True,equippedItemsChecked=True,allMageCombinations=True,allPreviousPositionsAndFacings=True,gameMemoryWrites=0,deviceInputs=0,privateArrayNativeWritesOnly=True)
(F/'native-special-events-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
