"""Bounded original 6502 stair, inventory and reward behavior proofs, host-only."""
from pathlib import Path
import json,sys,struct,hashlib,collections
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-scenarios-053';sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
checks=steps=0

def check(ok,why):
 global checks;checks+=1
 if not ok:raise AssertionError(why)
def run(m,pc,stop,hooks=None,y=0):
 global steps
 c=MPU(memory=m,pc=pc);c.sp=0xfd;c.y=y;m[0x1fe]=0xfd;m[0x1ff]=0x5f;stops={stop}if isinstance(stop,int)else set(stop)
 for i in range(20000):
  if c.pc in stops:steps+=i;return c
  if hooks and c.pc in hooks:
   target=hooks[c.pc]
   if callable(target):target(c)
   else:c.pc=target
   continue
  check(c.pc>=0x8000 and m[c.pc]!=0,'Bounded original code '+hex(c.pc));c.step()
 raise AssertionError('Instruction bound '+hex(c.pc))
def returned(c):c.pc=c.stPopWord()+1

def verify(n):
 global checks,steps
 start_checks,start_steps=checks,steps;folder=P/f'scenario-{n}';rom=next(folder.glob('*.nes')).read_bytes();prg=rom[16:131088];capture=folder/'native-session-1';ram=(capture/('native-first-encounter.ram.bin'if n==2 else'legacy-native-battle.ram.bin')).read_bytes();sram=(capture/('native-first-encounter.sram.bin'if n==2 else'legacy-native-battle.sram.bin')).read_bytes();base=[0]*65536;base[:2048]=ram;base[0x6000:0x8000]=sram;base[0xa000:]=prg[0x1a000:];cat=json.loads((folder/'native-maps/catalog.json').read_text());event=0x6e79 if n==2 else 0x6de0
 items=[]
 for id in range(138 if n==2 else 110):
  if n==2:
   raw=prg[0x10000+id*31:0x10000+(id+1)*31];ptr=struct.unpack_from('<H',raw)[0];name=prg[0x10000+ptr-0x8000:].split(b'\0')[0];display=name.decode('latin1')
  else:
   ptr=struct.unpack_from('<H',prg,0x10000+id*2)[0];name=prg[0x10000+ptr-0x8000:0x10000+ptr-0x8000+16];display=name.decode('ascii').rstrip()
  items.append(dict(id=id,name=display,originalNameBytes=list(name)))
 routes=[]
 for level in cat['levels']:
  for e in level['special']:
   if e['type']not in([1,2]if n==2 else[2,10]):continue
   x,y,l=e['parameters'];m=base.copy();m[0xc4:0xc7]=[x,y,l];m[0xec]=level['id'];run(m,0xb681 if n==2 else 0xbb31,0xb695 if n==2 else 0xbb45)
   check(m[0xea:0xed]==[x,y,l]and m[0xed:0xf0]==[x,y,l],'Original destination and previous coordinate copy');routes.append(dict(level=level['id'],x=e['x'],y=e['y'],destX=x,destY=y,destLevel=l,stairs=e['type']==(1 if n==2 else 2)))
 # Exact native inventory predicate uses all declared current party members/slots.
 predicate=0xb976 if n==2 else 0xbdc8
 def fresh(count):
  m=base.copy();m[0x6b81]=count;m[0x6b82:0x6b88]=range(6)
  for member in range(20):
   at=0x6400+member*96;m[at]=2 if n==2 else 3;m[at+0x43:at+0x54]=[0]*17
  return m
 reward_events=[dict(e,level=l['id'])for l in cat['levels']for e in l['special']if e['type']==(13 if n==2 else 16)]
 check(len(reward_events)==1,'One original direct gift event')
 reward=reward_events[0];item=reward['parameters'][0 if n==2 else 2];gift_checks=0
 for count in range(1,7):
  for receiver in range(count):
   for used in range(8):
    m=fresh(count);m[0xc4:0xc7]=reward['parameters'];m[0xec]=reward['level'];offset=reward['index']*4;m[event+offset]=reward['type']
    for member in range(count):m[0x6400+member*96+0x53]=used if member==receiver else 8
    before=m[0x6400:0x6b80].copy();entry=0xb6d7 if n==2 else 0xbbd9
    def confirm(c):c.stPopWord();c.pc=0xb6eb
    hooks={0xb90b:returned,0xe198:returned,0xb9c2:confirm}if n==2 else{0xbd4a:returned}
    run(m,entry,0xb717 if n==2 else 0xbc20,hooks,y=offset)
    check(m[event+offset]==0,'Original direct gift deactivates its current event')
    at=0x6400+receiver*96;check(m[at+0x53]==used+1 and m[at+0x43+used]==32 and m[at+0x4b+used]==item,'Native gift chooses first non-full party inventory and appends exact item');gift_checks+=1
    allowed={at+0x53,at+0x43+used,at+0x4b+used};check(all(m[a]==before[a-0x6400]for a in range(0x6400,0x6b80)if a not in allowed),'Native gift preserves unrelated roster bytes')
  m=fresh(count);m[0xc4:0xc7]=reward['parameters']
  for member in range(count):m[0x6400+member*96+0x53]=8
  before=m[0x6400:0x6b80].copy();hooks={0xb90b:returned,0xe198:returned,0xb9c2:confirm}if n==2 else{0xbd4a:returned}
  run(m,(0xb6d7 if n==2 else 0xbbd9),0xa981 if n==2 else 0xa543,hooks);check(m[0x6400:0x6b80]==before,'Full inventory does not fabricate a received item')
  for member in range(count):
   for slot in range(8):
    m=fresh(count);m[0xc6]=item;at=0x6400+member*96;m[at+0x53]=slot+1;m[at+0x4b+slot]=item;before=m[0x6400:0x6b80].copy();c=run(m,predicate,0x5ffe);check(c.x==slot,'Native item predicate finds exact current-party slot');check(m[0x6400:0x6b80]==before,'Inventory predicate is read-only')
 # The separate original predicate checks all twenty roster records, including the last slot.
 global_predicate=0xb93a if n==2 else 0xbd7d
 for member in range(20):
  for slot in range(8):
   for eligible in [False,True]:
    m=fresh(6);m[0xc6]=item
    for other in range(20):m[0x6400+other*96]=0
    at=0x6400+member*96;m[at]=((2 if n==2 else 3)if eligible else 1);m[at+0x53]=slot+1;m[at+0x4b+slot]=item;before=m[0x6400:0x6b80].copy();c=run(m,global_predicate,0x5ffe)
    check(bool(c.p&2)==eligible,'Native whole-roster ownership predicate respects its exact record state')
    check(m[0x6400:0x6b80]==before,'Whole-roster predicate is read-only')
 proof=dict(passed=True,scenario=n,checks=checks-start_checks,nativeInstructions=steps-start_steps,nativeRoutes=len(routes),giftCases=gift_checks,nativeItemNames=len(items),inventoryMembers=6,inventorySlots=8,firstNonFullRecipientVerified=True,fullInventoryPreserved=True,eventPersistenceNotAssumed=True,deviceWrites=0)
 (folder/'native-events-proof.json').write_text(json.dumps(proof,indent=2)+'\n');(folder/'native-items.json').write_text(json.dumps(dict(items=items,directGift=dict(reward,itemId=item),routes=routes),separators=(',',':'))+'\n');return proof
if __name__=='__main__':
 for n in[2,3]:print(json.dumps(verify(n)))
