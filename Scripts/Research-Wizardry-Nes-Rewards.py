"""Private proof of Wizardry's original reward ownership, grant and encounter handlers."""
from pathlib import Path
import sys,json,hashlib,struct
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
P=ROOT/'build/wizardry-nes-053'
ROM=(P/'original/Wizardry - Proving Grounds of the Mad Overlord (USA).nes').read_bytes()
assert hashlib.sha256(ROM).hexdigest()=='193a68e9d5629cf454a040a38bbe106580f8cf3363060973a55d75de987339e4'
PRG=ROM[16:131088];BASE=[0]*65536
BASE[:2048]=(P/'native-session1/native-walk-a.ram.bin').read_bytes()
BASE[0x6000:0x8000]=(P/'native-session1/native-walk-a.sram.bin').read_bytes()
BASE[0x8000:0xc000]=PRG[0x10000:0x14000];BASE[0xc000:]=PRG[-16384:]
checks=0;instructions=0;cases={};stops={}
def check(b,why):
 global checks
 checks+=1
 if not b: raise AssertionError(why)
def fresh(n,counts=None,statuses=None,item=97):
 m=BASE.copy();m[0x7def]=m[0x7ac4]=n;m[0x275]=m[0xf]=item
 for i in range(6):
  page=0x60+i;m[0x7ddc+i]=page;b=page*256
  m[b+0x25]=(statuses or [0]*6)[i]
  m[b+0x4c:b+0x5c]=[0]*16;m[b+0x5c]=(counts or [0]*6)[i]
  for j in range(m[b+0x5c]):m[b+0x54+j]=j+1
 return m

def run(m,pc,stop=0x5ffe,hooks=None,limit=10000):
 global instructions
 cpu=MPU(memory=m,pc=pc);cpu.sp=0xfd;m[0x1fe]=0xfd;m[0x1ff]=0x5f
 for step in range(limit):
  if cpu.pc==stop: instructions+=step;return cpu
  if hooks and cpu.pc in hooks:
   hooks[cpu.pc](cpu);cpu.pc=cpu.stPopWord()+1;continue
  check(0xc000<=cpu.pc<=0xffff,'Original fixed-bank control flow '+hex(cpu.pc))
  check(m[cpu.pc]!=0,'No unexpected BRK')
  cpu.step()
 raise AssertionError('Native instruction bound '+hex(cpu.pc))

# Exact original item records and special event locations.
catalog=json.loads((P/'native-maps/catalog.json').read_text());rewards=[];fixed=[]
for level in catalog['levels']:
 for e in level['special']:
  if e['type'] in (10,32):
   item=e['parameters'][1];o=0x10000+0x100+64*item
   a=PRG[o+17];raw=PRG[o+18:o+18+a]
   rewards.append(dict(type=e['type'],level=level['id'],x=e['x'],y=e['y'],message=e['parameters'][0],itemId=item,originalNameBytes=list(raw),originalName=raw.decode('ascii')))
  if e['type']==12:
   fixed.append(dict(level=level['id'],x=e['x'],y=e['y'],parameters=e['parameters']))
ids=sorted(set(r['itemId'] for r in rewards));check(all(0<=i<=100 for i in ids),'Original bounded item records')
# Presence checks execute all original inventory slots, not item display flags.
for item in ids:
 for n in range(1,7):
  m=fresh(n,item=item);before=m[0x6000:0x8000];c=run(m,0xd9f2)
  check(not(c.p&2),'Absent original item yields nonzero');check(m[0x6000:0x8000]==before,'Read-only predicate')
  for member in range(n):
   for slot in range(8):
    for flags in [0,0x20,0x80,0xff]:
     counts=[8]*6;m=fresh(n,counts,item=item);b=(0x60+member)*256
     m[b+0x54+slot]=item;m[b+0x4c+slot]=flags;before=m[0x6000:0x8000]
     c=run(m,0xd9f2);check(bool(c.p&2),'Native item presence all members/slots/flags');check(m[0x6000:0x8000]==before,'Predicate preserves SRAM')
     m[b+0x54+slot]=1;c=run(m,0xd9f2);check(not(c.p&2),'Removing item re-enables native reward')
     # An ID outside the declared active inventory is not owned.
     m[b+0x54+slot]=item;m[b+0x5c]=slot;c=run(m,0xd9f2);check(not(c.p&2),'Unused slot does not hide reward')
cases['ownership']=len(ids)*sum(1+4*n*8 for n in range(1,7))
# Find original RNG seeds selecting every active party member.
seed_for={}
for n in range(1,7):
 for low in range(0,256,17):
  for high in range(0,256,17):
   m=fresh(n);m[0x40]=low;m[0x41]=high;c=MPU(memory=m,pc=0xcd3c);c.a=n;c.sp=0xfd;m[0x1fe]=0xfd;m[0x1ff]=0x5f
   for j in range(1000):
    if c.pc==0x5ffe:break
    c.step()
   else:raise AssertionError('RNG bound')
   check(c.a<n,'Original RNG selection in party bounds');seed_for.setdefault((n,c.a),(low,high));instructions+=j
 check(all((n,i) in seed_for for i in range(n)),'Every native start member covered')
# Grant to each eligible slot and rotate past full/status-ineligible recipients.
grant_cases=0
for n in range(1,7):
 for start in range(n):
  for good in range(n):
   for count in range(8):
    for bad_status in [1,2,3,4,5,6]:
     counts=[8]*6;statuses=[bad_status]*6;counts[good]=count;statuses[good]=0
     m=fresh(n,counts,statuses);m[0x40],m[0x41]=seed_for[n,start];before=m[0x6000:0x8000];c=run(m,0xe7dc)
     b=(0x60+good)*256;expected=before.copy();expected[b-0x6000+0x5c]=count+1;expected[b-0x6000+0x4c+count]=0x20;expected[b-0x6000+0x54+count]=97
     check(m[0x6000:0x8000]==expected,'Native grant changes only count, flag, next item slot');check(not(c.p&0x80),'Native grant success return');grant_cases+=1
  for statuses,counts in [([0]*6,[8]*6),([1]*6,[0]*6),([5]*6,[0]*6)]:
   m=fresh(n,counts,statuses);m[0x40],m[0x41]=seed_for[n,start];before=m[0x6000:0x8000];c=run(m,0xe7dc)
   check(c.a==0xff and c.p&0x80,'No eligible member reports failure');check(m[0x6000:0x8000]==before,'Failed grant preserves entire SRAM');grant_cases+=1
cases['grant']=grant_cases
# Native menu uses original inline jump tables. Intercept UI drawing/input only.
def ui(c):pass
def yes(c):c.memory[0x14]=0x80
hooks={0xc58b:ui,0xc145:yes,0xc35b:ui,0xe799:ui}
for r in rewards:
 for owned in [False,True]:
  m=fresh(6,item=r['itemId']);m[0x274]=r['message'];m[0x275]=r['itemId'];m[0x276]=0
  if owned:m[0x6054]=r['itemId'];m[0x605c]=1
  before=m[0x6000:0x8000];c=run(m,0xd819 if r['type']==10 else 0xd827,stop=0xd15c,hooks=hooks)
  check((m[0x6000:0x8000]==before)==owned,'Original reward event skips owned item and grants absent item')
  c=run(m,0xd9f2);check(bool(c.p&2),'Original event ends with party ownership')
  # No permanent native maze/event byte is written by the reward path.
  check(m[0x7a00:0x7fff]==before[0x1a00:0x1fff],'Reward leaves native maze event/cache region unchanged')
for e in fixed:
 m=fresh(6);m[0x274:0x277]=e['parameters'];before=m[0x6000:0x8000];c=run(m,0xd857,stop=0xdf73,hooks=hooks)
 check(m[0x7ad1]==e['parameters'][1],'Native fixed encounter enemy ID');check(m[0x7dee]==2 and m[0x2bb]==2,'Native fixed encounter battle mode')
 c=MPU(memory=m,pc=0xdf73)
 enemy=e['parameters'][1];o=0x14000+enemy*128;size=PRG[o+32];name=PRG[o+33:o+33+size]
 e.update(enemyId=enemy,originalIdentifiedName=name.decode('ascii'),claimFlag=None,behavior='Original Yes prompt dispatches encounter; no permanent item claim inferred')
proof=dict(passed=True,checks=checks,nativeInstructions=instructions,sourceSha256=hashlib.sha256(ROM).hexdigest(),cases=cases,rewards=rewards,fixedEncounters=fixed,eligibility='Native d9f2 tests item IDs only in every active member inventory; removing the item re-enables the reward. This is current ownership, not a permanent claimed flag.',grant='Native e7dc selects an original random start member, skips any nonzero status or full inventory, writes one item with original flag20.',uiHooks='Original UI drawing/wait calls skipped; original Yes/No selector and dispatch run with A-button input; no RNG or grant instructions patched.',liveRamWrites=0,productChanged=False)
(P/'native-rewards-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2))
