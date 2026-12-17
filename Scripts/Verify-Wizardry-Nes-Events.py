"""Bounded private execution of the remaining original Wizardry maze handlers."""
from pathlib import Path
import hashlib,json,sys,collections
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-nes-053'
sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
rom=(P/'original/Wizardry - Proving Grounds of the Mad Overlord (USA).nes').read_bytes()
assert hashlib.sha256(rom).hexdigest()=='193a68e9d5629cf454a040a38bbe106580f8cf3363060973a55d75de987339e4'
prg=rom[16:131088];base=[0]*65536
base[:2048]=(P/'native-session1/native-walk-a.ram.bin').read_bytes()
base[0x6000:0x8000]=(P/'native-session1/native-walk-a.sram.bin').read_bytes()
base[0x8000:0xc000]=prg[0x10000:0x14000];base[0xc000:]=prg[-16384:]
checks=steps=0;cases=collections.Counter();notes={}
def ck(ok,why):
 global checks
 checks+=1
 if not ok:raise AssertionError(why)
def fresh(n=6):
 m=base.copy();m[0x7def]=n;m[0x7ac4]=n;m[0x40]=7;m[0x41]=19;m[0x3b]=5;m[0x3c]=6;m[0x3d]=2;m[0x27a]=3;m[0x27b]=4
 for i in range(6):
  m[0x7ddc+i]=0x60+i;m[(0x60+i)*256+0x5c]=0;m[(0x60+i)*256+0x62]=0;m[(0x60+i)*256+0x11]=0;m[0x7bb4+i]=0;m[0x7bde+i]=100;m[0x7c08+i]=0
 return m
def noop(c):pass
def press(c):c.memory[0x14]=0x80;c.memory[0x10]=0x5a
hooks={0xc58b:noop,0xc35b:noop,0xc145:press,0xdcb7:noop}
def run(m,pc,stop,h=None,limit=30000,x=0,a=0):
 global steps
 c=MPU(memory=m,pc=pc);c.x=x;c.a=a;c.sp=0xfd;m[0x1fe]=0xfd;m[0x1ff]=0x5f
 if isinstance(stop,int):stop={stop}
 use=dict(hooks);use.update(h or {})
 for i in range(limit):
  if c.pc in stop:steps+=i;return c
  if c.pc in use:use[c.pc](c);c.pc=c.stPopWord()+1;continue
  ck(c.pc>=0x8000 and m[c.pc]!=0,'Original bounded code '+hex(c.pc));c.step()
 raise AssertionError('Instruction bound '+hex(c.pc))
catalog=json.loads((P/'native-maps/catalog.json').read_text())
events=[dict(e,level=l['id']) for l in catalog['levels'] for e in l['special']]
# Handler pointers are original even-byte event IDs, not guessed labels.
handlers={t:base[0xd70e+t]|base[0xd70f+t]<<8 for t in sorted({e['type'] for e in events})}
for e in events:
 t=e['type'];m=fresh();m[0x274:0x277]=e['parameters'];m[0x3d]=e['level'];m[0x3b]=e['x'];m[0x3c]=e['y']
 if t in (0,2):
  run(m,0xd7ad,0x5ffe);ck((m[0x3b],m[0x3c],m[0x3d])==tuple(e['parameters']),'Exact destination');cases['original destinations']+=1
 elif t in (4,6):
  before=m[0x6000:0x8000];run(m,handlers[t],0xd15c if t==4 else 0xd765);ck(before==m[0x6000:0x8000],'Message is not an item grant');cases['messages']+=1
 elif t==8:
  lo,hi,_=e['parameters']
  for choice in range(hi-lo+1):
   m=fresh();m[0x274:0x277]=e['parameters'];m[0x282]=255;inputs=iter([4]*choice+[128])
   def select(c):c.memory[0x14]=next(inputs,128)
   run(m,handlers[t],0xd127,{0xc145:select});ck(m[0x3d]==lo+choice and m[0x282]==0,'Elevator selection exact range and reset');cases['elevator selections']+=1
  m=fresh();m[0x274:0x277]=e['parameters'];old=m[0x3d];run(m,handlers[t],0xd15c,{0xc145:lambda c:c.memory.__setitem__(0x14,64)});ck(m[0x3d]==old,'Cancel elevator preserves floor');cases['elevator cancels']+=1
 elif t==16:
  for low,high in [(0,0),(1,0),(7,19),(255,255)]:
   m[0x40]=low;m[0x41]=high;before=m[0x6000:0x8000];run(m,handlers[t],0xd156);ck(m[0x3e]==((low+high+(1 if low==255 else 0))&3),'Original spinner RNG facing');ck(m[0x6000:0x8000]==before,'Spinner no claim writes');cases['spinner orientations']+=1
 elif t in (18,36):
  for active in (False,True):
   m=fresh();m[0x274:0x277]=e['parameters'];m[0x3b]=e['x'];m[0x3c]=e['y'];m[0x540:0x590]=[255 if active else 0]*80
   before=m[0x540:0x590];c=run(m,handlers[t],{0xdf68,0xd15c});expected=active and e['parameters'][2]!=0
   ck((c.pc==0xdf68)==expected,'Encounter uses native transient room bitmap and event enable');ck(m[0x540:0x590]==before,'Eligibility alone never clears room event')
   if expected and t==18:ck(e['parameters'][0]<=c.a<=e['parameters'][0]+e['parameters'][1],'Original enemy range')
   if expected and t==36:ck(c.a==96,'Unawarded Werdna species')
   cases['room encounter eligibility']+=1
  if t==36:
   for mode in ('amulet','award'):
    m=fresh();m[0x274:0x277]=e['parameters'];m[0x540:0x590]=[255]*80
    if mode=='amulet':m[0x6054]=e['parameters'][1];m[0x605c]=1
    else:m[0x6562]=1
    c=run(m,handlers[t],0xdf68);ck(c.a==95,'Original cleared Werdna alternative');cases['final encounter alternatives']+=1
 elif t==20:
  for n in range(1,7):
   for owned in (False,True):
    m=fresh(n);m[0x274:0x277]=e['parameters']
    if owned:m[(0x60+n-1)*256+0x5b]=e['parameters'][1];m[(0x60+n-1)*256+0x5c]=8
    before=m[0x6000:0x8000];run(m,handlers[t],0xd15c if owned else 0xd156)
    ck((m[0x3b],m[0x3c])==((5,6) if owned else (3,4)),'Item gate blocks absent item and preserves owned pose');ck(before==m[0x6000:0x8000],'Gate never consumes key');cases['item gates']+=1
 elif t==22:
  before=m[0x6000:0x8000];run(m,handlers[t],0xd15c);ck(m[0x2a8]==1,'Original event control latch');ck(before==m[0x6000:0x8000],'Latch not item claim');cases['event latch']+=1
 elif t==24:
  before=m[0x6000:0x8000];run(m,handlers[t],0xd15c);ck(m[0x282]==255,'Original effect byte282');ck(before==m[0x6000:0x8000],'Effect byte not item claim');cases['native effect byte']+=1
 elif t==26:
  for n in range(1,7):
   m=fresh(n)
   for i in range(n):m[0x7bb4+i]=i%7;m[0x7bde+i]=42
   old=m.copy();run(m,handlers[t],0xd9ae)
   for i in range(n):ck(m[0x7bb4+i]==(5 if old[0x7bb4+i]<5 else old[0x7bb4+i]) and m[0x7bde+i]==(0 if old[0x7bb4+i]<5 else 42),'Native lethal hazard status eligibility')
   ck(m[0x7bb4+n:0x7bba]==old[0x7bb4+n:0x7bba],'Hazard bounded to active party');cases['lethal hazard parties']+=1
 elif t==28:
  run(m,handlers[t],0xd127);ck((m[0x3b],m[0x3c],m[0x3d])==tuple(e['parameters']),'Original timed destination');cases['timed transition']+=1
 elif t==30:
  run(m,handlers[t],0xd771);ck(m[0x38:0x3e]==[0]*6 and m[0x7dd6:0x7ddc]==[0]*6,'Original castle return reset');cases['castle return']+=1
 elif t==34:
  for award in (False,True):
   m=fresh();m[0x274:0x277]=e['parameters'];m[0x6562]=int(award);run(m,handlers[t],0xd15c)
   ck(m[0x274]==(134 if award else e['parameters'][0]),'Original award message conditional');cases['award message']+=1
# Damage hazards: all native definitions, party sizes and save/death paths.
for e in [e for e in events if e['type']==14]:
 for n in range(1,7):
  for scenario in ('avoid','survive','fatal','alreadydead'):
   m=fresh(n);m[0x274:0x277]=e['parameters'];m[0x3d]=e['level']
   for i in range(n):
    m[(0x60+i)*256+0x11]=255 if scenario=='avoid' else 0;m[0x7bde+i]=232 if scenario=='survive' else 1;m[0x7c08+i]=3 if scenario=='survive' else 0;m[0x7bb4+i]=6 if scenario=='alreadydead' else 0
   before=m.copy();run(m,0xd87e,0xd8ee)
   for i in range(n):
    hp=m[0x7bde+i]+256*m[0x7c08+i];oldhp=before[0x7bde+i]+256*before[0x7c08+i]
    ck((hp==oldhp) if scenario in ('avoid','alreadydead') else (0<=hp<oldhp),'Original damage/avoid/dead eligibility')
    if scenario=='fatal':ck(hp==0 and m[0x7bb4+i]==5,'Native lethal damage status')
   cases['damage hazards']+=1
# Native effect24 is also read by the original party spell dispatch; prove the branch,
# without guessing a permanent claim or adding new product labels.
for member in range(6):
 for effect in (0,255):
  m=fresh();m[0x282]=effect;m[0x7d04+member]=0;messages=[]
  c=run(m,0xe505,{0xe537,0xcfe8},{0xc7a6:lambda c:messages.append(c.y),0xcfcf:noop},x=member,a=2)
  ck(c.pc==(0xcfe8 if effect else 0xe537),'Original native spell action effect gate')
  ck(messages==([0x31,0xb4] if effect else [0x31]),'Original native spell response IDs')
  cases['native effect spell gating']+=1
notes['claims']='Only existing ownership-based reward markers are deployed. Room bitmap clearing, effect bytes, messages and hazards are not treated as permanent item claims.'
notes['coverage']='Every remaining original event definition is classified by its original dispatch. Damage, gates, orientation, elevator choices/cancel, encounter eligibility, kill hazards, control latches and transitions executed on private memory copies. Original reward/fixed-encounter handlers covered by native-rewards-proof.json.'
notes['limits']='Private native execution is not a full normal-playthrough. UI rendering and wait calls are intercepted; original handler/RNG instructions remain unchanged. Effect24 is proved to block the original party spell action and select responseB4; no guessed new marker or permanent claim is added.'
proof=dict(passed=True,checks=checks,nativeInstructions=steps,cases=cases,eventTypes={str(t):dict(count=sum(e['type']==t for e in events),handler=hex(handlers[t])) for t in handlers},notes=notes,sourceSha256=hashlib.sha256(rom).hexdigest(),gameInputs=0,liveRamWrites=0,productChanged=False)
(P/'native-remaining-events-proof.json').write_text(json.dumps(proof,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(passed=True,checks=checks,nativeInstructions=steps,cases=cases)))
