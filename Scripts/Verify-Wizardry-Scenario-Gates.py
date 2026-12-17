"""Prove source item gates, roster gates and encounter eligibility on private memory."""
from pathlib import Path
import importlib.util,json
ROOT=Path(__file__).resolve().parents[1]
def module(name,file):
 spec=importlib.util.spec_from_file_location(name,ROOT/file);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
V=module('verify','Scripts/Verify-Wizardry-Scenario-Events.py');I=module('text','Scripts/Extract-Wizardry-Scenario-Information.py')
rows=[];gateCases=encounterCases=0
for n in [2,3]:
 folder=ROOT/f'build/wizardry-scenarios-053/scenario-{n}';prg=next(folder.glob('*.nes')).read_bytes()[16:131088];ram=(folder/'native-session-1/native-walkable.ram.bin').read_bytes();sram=(folder/'native-session-1/native-walkable.sram.bin').read_bytes();base=[0]*65536;base[:2048]=ram;base[0x6000:0x8000]=sram;base[0xa000:]=prg[0x1a000:];catalog=json.loads((folder/'native-maps/catalog.json').read_text());events=[dict(e,level=f['id'])for f in catalog['levels']for e in f['special']];maze=(folder/'native-maps/mazes.bin').read_bytes()
 def new(count=1):
  m=base.copy();m[0x6b81]=count;m[0x6b82:0x6b88]=range(6)
  for i in range(20):
   at=0x6400+i*96;m[at]=2 if n==2 else 3;m[at+0x43:at+0x54]=[0]*17
  return m
 for e in events:
  if e['type']not in([12]if n==2 else[22,26]):continue
  required=e['parameters'][2];last=137 if n==2 and required>=130 else required
  for count in range(1,7):
   for member in range(count):
    for slot in range(8):
     for item in sorted({1,required,last,required-1,min(last+1,137 if n==2 else 109)}):
      m=new(count);m[0xc4:0xc7]=e['parameters'];at=0x6400+member*96;m[at+0x53]=slot+1;m[at+0x4b:at+0x4b+slot+1]=[0]*(slot+1);m[at+0x4b+slot]=item;before=m[0x6400:0x6b80].copy()
      if n==2:c=V.run(m,0xb5aa,[0xb5e2,0xb5bb]);allowed=c.pc==0xb5e2
      elif e['type']==22:c=V.run(m,0xb944,[0xb949,0xb94a]);allowed=c.pc==0xb949
      else:c=V.run(m,0xb769,[0xb76e,0xb76f]);allowed=c.pc==0xb76e
      V.check(allowed==(required<=item<=last),'Original native item gate accepts exact item range');V.check(m[0x6400:0x6b80]==before,'Item gates never consume inventory');gateCases+=1
 # Original whole-roster crystal/orb predicates, including inactive character eligibility.
 if n==3:
  for type,entry,crystal in [(34,0xb737,3),(36,0xb72b,4)]:
   for member in range(20):
    for slot in range(8):
     for eligible in [False,True]:
      for item in [1,2,crystal,9]:
       m=new();m[0xc4]=74 if type==34 else 73;at=0x6400+member*96;m[at]=3 if eligible else 1;m[at+0x53]=slot+1;m[at+0x4b+slot]=item;before=m[0x6400:0x6b80].copy();c=V.run(m,entry,[0x5ffe,0xb985]);skipped=c.pc==0x5ffe;V.check(skipped==(eligible and item in [1,2,crystal]),'Original crystal guardian is skipped for exact eligible roster records');V.check(m[0x6400:0x6b80]==before,'Crystal gate is read-only');gateCases+=1
 for e in events:
  if e['type']!=(16 if n==2 else 8):continue
  index=maze[(e['level']-1)*1200+800+e['y']*20+e['x']]
  for value in [0,1]:
   m=I.Memory(prg);m.ram=base.copy();m.ram[0xec]=e['level'];m.ram[0xea]=e['x'];m.ram[0xeb]=e['y'];m.ram[0x7500+index]=value;c=V.run(m,0xa760 if n==2 else 0xa312,0x5ffe);V.check(c.a==value and c.x==index,'Original encounter getter resolves exact original cell index and mutable eligibility');encounterCases+=1
  if n==3:
   for active in [0,1]:
    for neutral in ([False,True]if e['parameters'][0]==77 else[False]):
     m=I.Memory(prg);m.ram=new();m.ram[0xec]=e['level'];m.ram[0xea]=e['x'];m.ram[0xeb]=e['y'];m.ram[0xc4:0xc7]=e['parameters'];m.ram[0x7500+index]=active
     if neutral:m.ram[0x6453]=1;m.ram[0x644b]=2;m.ram[0x6443]=32
     c=V.run(m,0xba42,[0x5ffe,0x8038,0xb788]);expected=0x5ffe if not active else 0xb788 if neutral else 0x8038;V.check(c.pc==expected,'Original guardian speaks peacefully only for exact current-party Neutral Crystal');encounterCases+=1
 rows.append(dict(scenario=n,originalEvents=len(events)))
proof=dict(passed=True,checks=V.checks,nativeInstructions=V.steps,itemAndCrystalGateCases=gateCases,encounterCases=encounterCases,scenarios=rows,gameInputs=0,gameWrites=0)
(ROOT/'build/wizardry-scenarios-053/native-gates-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
