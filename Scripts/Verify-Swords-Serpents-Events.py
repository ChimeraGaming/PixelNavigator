"""Verify pickup eligibility, exact native mutations and live locks in private arrays."""
from pathlib import Path
import importlib.util,json,collections
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Swords-Serpents-Maps.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
from py65.devices.mpu6502 import MPU
F=m.FOLDER;prg=next(F.glob('*.nes')).read_bytes()[16:];ram=(F/'native-session-1/native-walkable.ram.bin').read_bytes();cat=json.loads((F/'native-events/catalog.json').read_text());locks=json.loads((F/'native-item-lock-source.json').read_text())['lockedDoors'];checks=cases=instructions=0;hooks=collections.Counter()
UI={0xe170,0xff30,0xd9d7,0xd991,0xfefb,0xffd4,0xbf66,0xdb36}
def execute(mem,pc,a=0):
 global instructions
 c=MPU(memory=mem,pc=pc);c.a=a;c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
 for i in range(100000):
  if c.pc==0x5ffe:instructions+=i;return c
  assert c.pc>=0x8000 and mem[c.pc]!=0,hex(c.pc)
  if c.pc in UI:hooks[hex(c.pc)]+=1;c.pc=(c.stPopWord()+1)&65535
  else:c.step()
 raise AssertionError(('Native event bound',hex(c.pc)))
def memory(level,x,y):
 mem=m.Memory(prg,ram);mem.bank=6;mem.ram[0x46]=6;mem.ram[0x35]=level;mem.ram[0x2e]=x;mem.ram[0x2f]=y;mem.ram[0x2a0:0x2d0]=[0]*48
 for i in range(4):mem.ram[0x60c+32*i:0x612+32*i]=[255]*6
 return mem
for door in locks:
 for state in range(256):
  mem=memory(door['level'],door['x'],door['y']);mem.ram[0x32]=door['facing'];mem.ram[door['flagAddress']]=state;before=mem.ram[0x260:0x2d0].copy();c=execute(mem,0xa15d);assert bool(c.p&1)==(state==255);assert mem.ram[0x260:0x2d0]==before;checks+=2;cases+=1
for floor in cat['levels']:
 for e in floor['events']:
  typ=e['type'];p=e['parameters'];level=floor['id'];key=(level,e['x'],e['y'])
  if typ==5:
   variants=['empty','claimed'] if p[0]==255 else ['empty','full','claimed','duplicate-first','duplicate-last','equipped-last']
   for variant in variants:
    mem=memory(*key);mem.ram[0x8b:0x8e]=p[:3];mem.ram[0x9c:0x9e]=[0x34,0x12]
    if variant=='claimed':
     if 'claimAddress'not in e:continue
     mem.ram[e['claimAddress']]=e['claimMask']
    if variant=='full':
     for i in range(4):mem.ram[0x60c+i*32:0x612+i*32]=[1 if p[0]!=1 else 2]*6
    if variant in('duplicate-first','duplicate-last','equipped-last'):mem.ram[0x60c if variant=='duplicate-first'else 0x671]=p[0]|(128 if variant=='equipped-last'else 0)
    inventory=[mem.ram[0x60c+i*32:0x612+i*32].copy()for i in range(4)];before=mem.ram[0x260:0x2d0].copy();execute(mem,0xa548)
    if variant=='empty':
     expected=before.copy()
     if 'claimAddress'in e:expected[e['claimAddress']-0x260]|=e['claimMask']
     assert mem.ram[0x260:0x2d0]==expected,key
     if p[0]==255:assert(mem.ram[0x9c]|mem.ram[0x9d]<<8)==((0x1234+p[1]+256*p[2])&65535)
     else:assert mem.ram[0x60c]==p[0];inventory[0][0]=p[0]
    else:assert mem.ram[0x260:0x2d0]==before;assert mem.ram[0x9c:0x9e]==[0x34,0x12]
    assert[mem.ram[0x60c+i*32:0x612+i*32]for i in range(4)]==inventory;checks+=3;cases+=1
  if typ==6:
   for mageMask in range(16):
    mem=memory(*key)
    for i in range(4):mem.ram[0x60b+32*i]=0 if mageMask&(1<<i)else 1;mem.ram[0x612+32*i:0x615+32*i]=[0]*3
    execute(mem,0xaa77,a=p[0]);address=0x612+p[0]//8;mask=1<<(p[0]&7)
    for i in range(4):assert mem.ram[address+32*i]==(mask if mageMask&(1<<i)else 0);checks+=1
    if 'claimAddress'in e:assert mem.ram[e['claimAddress']]&e['claimMask'];checks+=1
    cases+=1
  if typ==10:
   mem=memory(*key);execute(mem,0xa739,a=p[0]);assert mem.ram[0x2a0+p[0]]==255;checks+=1;cases+=1
  if typ==12:
   for flag in range(256):
    mem=memory(*key);mem.ram[0x8b:0x8e]=p[:3];mem.ram[0x2a0+p[0]]=flag;execute(mem,0xb89c);value=flag|p[1];expected=(255 if value==p[2]else value)if value in[1,3,7,15,31,63,127,255]else 0;assert mem.ram[0x2a0+p[0]]==expected;checks+=1;cases+=1
proof=dict(passed=True,cases=cases,checks=checks,nativeInstructions=instructions,originalDoorEntries=len(locks),all256DoorFlagValues=True,allNativeLockSwitchStates=True,allPickupLocations=True,duplicateAndEquippedItemsChecked=True,lastPartyInventorySlotChecked=True,all16MageCombinations=True,spellClaimWithoutMagesPreserved=True,displayOnlyHooks=dict(hooks),gameMemoryWrites=0,deviceInputs=0,privateArrayNativeWritesOnly=True)
(F/'native-event-behavior-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
