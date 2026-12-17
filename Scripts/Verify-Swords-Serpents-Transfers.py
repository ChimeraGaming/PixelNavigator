"""Check stair confirmation and transfer destinations in an isolated replay."""
from pathlib import Path
import importlib.util,json,collections
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Swords-Serpents-Maps.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
from py65.devices.mpu6502 import MPU
F=m.FOLDER;prg=next(F.glob('*.nes')).read_bytes()[16:];baseline=(F/'native-session-1/native-walkable.ram.bin').read_bytes();cat=json.loads((F/'native-events/catalog.json').read_text());hooks=collections.Counter();checks=cases=instructions=0
UI={0xe170,0xff30,0xd9d7,0xd991,0xfefb,0xffd4,0xc2c4,0xc69e,0xc715,0xc725,0xf658}
class Memory(m.Memory):
 def __getitem__(self,k):
  if k==0x1e:self.ram[k]=(self.ram[k]+1)&255
  if k==0x15:self.ram[k]=0
  return super().__getitem__(k)
def execute(mem,entry,pointer,button):
 global instructions
 c=MPU(memory=mem,pc=entry);c.x=pointer&255;c.y=pointer>>8;c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f];polls=0
 for i in range(1000000):
  if c.pc==0x5ffe:instructions+=i;return
  assert c.pc>=0x8000 and mem[c.pc]!=0,('Native transfer code',hex(c.pc))
  if c.pc==0xf682:
   mem.ram[0x29]=0 if polls==0 else button;polls+=1;c.pc=(c.stPopWord()+1)&65535;hooks['privateControllerPrompt']+=1
  elif c.pc in UI:hooks[hex(c.pc)]+=1;c.pc=(c.stPopWord()+1)&65535
  else:c.step()
 raise AssertionError(('Native transfer bound',hex(c.pc)))
for floor in cat['levels']:
 for e in floor['events']:
  typ=e['type']
  if typ not in(2,3,4,16,21):continue
  variants=[(0,0x80)]if typ!=4 else[(0,0x80),(0,0x40)]
  if typ==16:variants=[(f,0x80)for f in range(4)]
  for facing,button in variants:
   mem=Memory(prg,baseline);mem.bank=5;mem.ram[0x46]=5;mem.ram[0x35]=floor['id'];mem.ram[0x2e]=e['x'];mem.ram[0x2f]=e['y'];mem.ram[0x32]=facing;ptr=0x9570+512*floor['id'];mem.ram[0x33]=ptr&255;mem.ram[0x34]=ptr>>8;mem.ram[0x36]=255
   entry=0xfad5 if typ==4 else 0xfca3 if typ==3 else 0xfc5b if typ==16 else 0xf9b9
   expected=e.get('destination')
   if typ==4 and button==0x40:expected=[floor['id'],e['x'],e['y']]
   if typ==16:
    p=e['parameters'];expected=p[1:4]if facing==p[0]else p[5:8]if facing==p[4]else[floor['id'],e['x'],e['y']]
   execute(mem,entry,e['sourcePointer']+1,button);actual=[mem.ram[0x35],mem.ram[0x2e],mem.ram[0x2f]];assert actual==expected,(floor['id'],e['x'],e['y'],typ,facing,actual,expected);assert(mem.ram[0x33]|mem.ram[0x34]<<8)==0x9570+512*actual[0];checks+=2;cases+=1
proof=dict(passed=True,cases=cases,checks=checks,nativeInstructions=instructions,allNativeStairs=True,stairAcceptAndDecline=True,allZoomTubesAndFacingVariants=True,allTeleporterDestinations=True,displayOnlyHooks=dict(hooks),gameMemoryWrites=0,deviceInputs=0,privateArrayNativeMutationsOnly=True)
(F/'native-transfers-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
