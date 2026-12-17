"""Verify cartridge stair transfers, teleports and encounter tile dispatch privately."""
from pathlib import Path
import importlib.util,json,hashlib,struct
ROOT=Path(__file__).resolve().parents[1];D=ROOT/'build/bards-tale-nes-053'
spec=importlib.util.spec_from_file_location('nativebase',ROOT/'Scripts/Verify-Bards-Tale-Reward-Lifetime.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);Native=m.Native
full=(D/"rom/Bard's Tale, The (USA).nes").read_bytes();assert hashlib.sha256(full).hexdigest()=='546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08';rom=full[16:];ram=(D/'device-native-454/town-two.ram.bin').read_bytes();sram=(D/'device-native-454/town-two.sram.bin').read_bytes();events=json.loads((D/'native-events.json').read_text());checks=0;instructions=0;records=[];fixtures=D/'event-fixtures-457';fixtures.mkdir(exist_ok=True)
def check(ok,why):
 global checks
 checks+=1;assert ok,why
def run(n,start,stop,hooks=(),choice=None,limit=200000):
 global instructions
 n.cpu.pc=start;steps=0
 while n.cpu.pc!=stop:
  assert n.cpu.pc>=0x8000 and steps<limit,(hex(n.cpu.pc),hex(start),hex(stop),steps)
  if n.cpu.pc==0xc533:n.select(n.m[0x59]);n.cpu.pc=n.cpu.stPopWord()+1
  elif n.cpu.pc==0xe82c and choice is not None:n.m[0x61]=choice;n.cpu.pc=n.cpu.stPopWord()+1
  elif n.cpu.pc in hooks:n.cpu.pc=n.cpu.stPopWord()+1
  else:n.cpu.step()
  steps+=1
 instructions+=steps
 return steps
def setup(level,e):
 n=Native(rom,ram,sram);run(n,0xd685,0xd695);run(n,0xdc17,0xdc4a,(0xe8ad,0xc2ef));n.m[0x203]=255;n.load(level);n.m[0x7b]=e['y'];n.m[0x7c]=e['x'];n.m[0x7e]=0;n.m[0x2e0]=e['param'];return n
def save(n,stem):n.capture(fixtures/stem)
# Display-only input/render preparation is bypassed. Original transfer assignments execute.
for level in events:
 for e in level['events']:
  kind=e['type']&127;source=level['level'];row=dict(level=source,x=e['x'],y=e['y'],eventType=e['type'],param=e['param'],preclear=bool(e['type']&128))
  if kind==5:
   b=rom[3*16384:4*16384];at=0xed5+e['param']*4;record=list(b[at:at+4]);expected=(record[1],record[2]&15,record[2]>>4,record[3]>>4);check(expected[0]<16 and max(expected[1:])<16,'Native stair table bounds')
   for choice in (0,1):
    n=setup(source,e);run(n,0xd948,0xd955,(0xd2db,0xecd8,0xe7b8),choice);actual=(n.m[0x202],n.m[0x7c],n.m[0x7b],n.m[0x7e]);check(actual==expected if choice==0 else actual[:3]==(source,e['x'],e['y']),'Stair travel or cancel preserves origin');check(n.m[0x245]==1,'Native scene refresh requested')
   row.update(kind='stairs',name='Stairs',code='S',destination=dict(level=expected[0],x=expected[1],y=expected[2]),nativeHandler='bank3:8e52..d955',nativeTableRecord=record);records.append(row)
  elif kind==4:
   n=setup(source,e);run(n,0xd913,0xd947,(0xecd2,));check((n.m[0x202],n.m[0x7c],n.m[0x7b])==(source,e['param']&15,e['param']>>4),'Original teleport target');row.update(kind='teleport',name='Teleport',code='TP',destination=dict(level=source,x=n.m[0x7c],y=n.m[0x7b]),nativeHandler='d913..d947');records.append(row)
  elif kind==35:
   n=setup(source,e);before=bytes(n.m[0x6a9b:0x6b9d]);expected=(12 if source==11 else 11,e['param']&15,e['param']>>4);run(n,0xd188,0xd1a4,(0xecd2,));check((n.m[0x202],n.m[0x7c],n.m[0x7b])==expected,'Original inter-floor shift destination');check(bytes(n.m[0x6a9b:0x6b9d])==before,'Native floor shift preserves party');check(n.m[0x245]==1,'Original shift refresh requested');row.update(kind='teleport',name='Teleport',code='TP',destination=dict(level=expected[0],x=expected[1],y=expected[2]),nativeHandler='d188..d1a4');records.append(row)
  elif kind in (18,21):
   start,stop,expected=(0xdabd,0xdafb,(9,1,0)) if kind==18 else (0xdb2e,0xdb6c,(2,2,0))
   for choice in (0,1):
    n=setup(source,e);run(n,start,stop if choice==0 else 0xdba4,(0xd2db,0xecd2,0xe7b8),choice);actual=(n.m[0x202],n.m[0x7c],n.m[0x7b]);check(actual==expected if choice==0 else actual==(source,e['x'],e['y']),'Original town stairs transfer/decline')
   row.update(kind='stairs',name='Stairs',code='S',destination=dict(level=expected[0],x=expected[1],y=expected[2]),nativeHandler=hex(start));records.append(row)
  elif kind in (2,24,27,28,31,33,38,39):
   # Execute actual random group selection for type2 and literal scripted groups otherwise.
   handler=struct.unpack_from('<H',rom[-16384:],0x10a3+kind*2)[0];groups=[]
   for seed in (0,17,63,127,191,255):
    n=setup(source,e);n.m[0x5a]=seed
    for base in [0x6a9b,0x6ac6,0x6af1,0x6b1c,0x6b47,0x6b72]:n.m[base+0x10]=0
    run(n,handler,0xd5d3,(0xdc17,));check(n.m[0x372]==1 and n.m[0x5c]==2,'Actual native encounter entry reached with both members');group=list(n.m[0x328:0x32e]);check(sum(group[3:])>0,'Original encounter contains native enemies');groups.append(group)
   row.update(kind='encounter',name='Encounter tile' if kind==2 else 'Fixed encounter',code='E',nativeHandler=hex(handler),randomEnemies=kind==2,nativeGroups=groups);records.append(row)
# Independent field-availability lifetime: clearing happens before any outcome, reentry reloads it.
for row in records:
 n=setup(row['level'],row);check(n.cell(row['x'],row['y'])!=0,'Original event present')
 if row['preclear']:
  n.m[0x2b9]=row['y'];n.m[0x2ba]=row['x'];n.m[0x260]=4;n.run(0xcb80,0xcbd8);n.m[0x2df]=n.m[0x2e1];n.run(0xd293,0xd2b6);check(n.cell(row['x'],row['y'])==0,'Native event is consumed before battle outcome');n.load(row['level']);check(n.cell(row['x'],row['y'])==0,'Same native map retains entry clearing');n.load(0 if row['level']!=0 else 1);n.load(row['level']);check(n.cell(row['x'],row['y'])!=0,'Original event returns when maze reloads')
for level in range(16):
 n=setup(level,dict(x=7,y=14,param=0));save(n,f'level{level}-events')
 # Save a distinct private post-entry fixture for every original maze.
 for row in records:
  if row['level']==level and row['preclear']:
   n.m[0x2b9]=row['y'];n.m[0x2ba]=row['x'];n.m[0x260]=4;n.run(0xcb80,0xcbd8);n.m[0x2df]=n.m[0x2e1];n.run(0xd293,0xd2b6)
 save(n,f'level{level}-entered')
proof=dict(passed=True,checks=checks,original6502Instructions=instructions,romSha256=hashlib.sha256(full).hexdigest(),records=records,counts={kind:sum(r['kind']==kind for r in records) for kind in ['stairs','teleport','encounter']},actualPartyCount=2,scope='Original transfer/teleport/encounter code executed in an isolated6502VM using captured two-member party. Rendering/input polling calls bypassed privately; original state and random enemy selection execute. Entry clearing is current availability, never victory or item claim. All source events return on maze reload. No live device inputs, RAM writes or saves changed.')
(D/'native-events-proof-457.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:proof[k] for k in ['passed','checks','original6502Instructions','counts']}))
