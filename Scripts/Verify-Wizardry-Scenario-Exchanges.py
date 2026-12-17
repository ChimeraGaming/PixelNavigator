from pathlib import Path
import importlib.util,json
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('verify',ROOT/'Scripts/Verify-Wizardry-Scenario-Events.py');v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
f=ROOT/'build/wizardry-scenarios-053/scenario-2';rom=next(f.glob('*.nes')).read_bytes()[16:131088];ram=(f/'native-session-1/native-first-encounter.ram.bin').read_bytes();sram=(f/'native-session-1/native-first-encounter.sram.bin').read_bytes();base=[0]*65536;base[:2048]=ram;base[0x6000:0x8000]=sram;base[0xa000:]=rom[0x1a000:];cat=json.loads((f/'native-maps/catalog.json').read_text());events=[dict(e,level=l['id'])for l in cat['levels']for e in l['special']if e['type']==14];cases=0
for e in events:
 for count in range(1,7):
  for member in range(count):
   for slot in range(8):
    m=base.copy();m[0x6b81]=count;m[0x6b82:0x6b88]=range(6);m[0xc4:0xc7]=e['parameters']
    for i in range(20):
     at=0x6400+i*96;m[at+0x43:at+0x54]=[0]*17
    at=0x6400+member*96;m[at+0x53]=slot+1;m[at+0x4b:at+0x4b+slot+1]=[1]*(slot+1);m[at+0x4b+slot]=e['parameters'][2];before=m[0x6400:0x6b80].copy();c=v.run(m,0xb5f7,[0xb633,0xb61c],{0xe198:v.returned});v.check(c.pc==0xb633,'Native exact required item enables exchange');v.check(m[at+0x53]==slot+1 and m[at+0x4b+slot]==e['parameters'][0]and m[at+0x43+slot]==32,'Original exchange consumes required and appends original reward without changing count');v.check(m[at+0x4b:at+0x4b+slot]==[1]*slot,'Native exchange preserves earlier active inventory slots');v.check(all(m[a]==before[a-0x6400]for a in range(0x6400,0x6b80)if not at+0x43<=a<=at+0x53),'Native exchange preserves other characters and unrelated character data');cases+=1
 for count in range(1,7):
  m=base.copy();m[0x6b81]=count;m[0x6b82:0x6b88]=range(6);m[0xc4:0xc7]=e['parameters']
  for i in range(20):m[0x6400+i*96+0x53]=0
  before=m[0x6400:0x6b80].copy();c=v.run(m,0xb5f7,[0xb633,0xb61c],{0xe198:v.returned});v.check(c.pc==0xb61c and m[0x6400:0x6b80]==before,'Missing required native item leaves all inventory unchanged')
proof=dict(passed=True,checks=v.checks,nativeInstructions=v.steps,originalExchangeEvents=events,exchangeCases=cases,partyMembers=6,inventorySlots=8,fullInventoryWorks=True,persistenceNotAssumed=True,gameWrites=0)
(f/'native-exchanges-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:value for k,value in proof.items()if k!='originalExchangeEvents'}))
