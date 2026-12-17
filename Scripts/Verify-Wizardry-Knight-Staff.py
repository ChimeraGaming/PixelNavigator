"""Execute the original final regalia exchange privately, preserving unrelated data."""
from pathlib import Path
import importlib.util,itertools,json
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('verify',ROOT/'Scripts/Verify-Wizardry-Scenario-Events.py');v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
f=ROOT/'build/wizardry-scenarios-053/scenario-2';prg=next(f.glob('*.nes')).read_bytes()[16:131088];base=[0]*65536;base[:2048]=(f/'native-session-1/native-first-encounter.ram.bin').read_bytes();base[0x6000:0x8000]=(f/'native-session-1/native-first-encounter.sram.bin').read_bytes();base[0xa000:]=prg[0x1a000:]
cat=json.loads((f/'native-maps/catalog.json').read_text());event=next(e for e in cat['levels'][0]['special']if e['index']==9);v.check((event['x'],event['y'])==(14,14),'Exact original final quest location')
cases=0
for regalia in itertools.permutations(range(125,130)):
 for extra in range(4):
  m=base.copy();m[0x6b81]=1;m[0x6b82]=0;at=0x6400;m[at+0x43:at+0x54]=[0]*17;items=list(regalia)+list(range(10,10+extra));m[at+0x53]=len(items);m[at+0x4b:at+0x4b+len(items)]=items;m[at+0x43:at+0x43+len(items)]=[160]*5+[32]*extra;m[0x6e9d]=21;before=m[0x6400:0x6b80].copy();c=v.run(m,0xb87a,0xb8c8,{0xb8f2:v.returned,0xb90b:v.returned},y=36)
  v.check(m[0x6e9d]==0,'Actual native reward event clears');v.check(m[at+0x53]==extra+1,'Five regalia replaced by single reward');v.check(m[at+0x4b:at+0x4b+extra+1]==list(range(10,10+extra))+[124],'Actual Staff of Gnilda plus unrelated active inventory preserved');v.check(all(m[a]==before[a-0x6400]for a in range(0x6400,0x6b80)if not at+0x43<=a<=at+0x53),'Other character data preserved');cases+=1
m=base.copy();v.run(m,0xb869,0xb877,{0xb1d0:v.returned});v.check(m[0xec]==1 and m[0x6e9d]==21,'Original trial activates the exact floor-one event')
proof=dict(passed=True,cases=cases,checks=v.checks,nativeInstructions=v.steps,requiredEquippedItems=list(range(125,130)),reward=124,nativeHandler='b87a..b8c8',sourceMapIndex=9,sourceLevel=1,sourceX=14,sourceY=14,currentEventType=21,coordinatesVerifiedFromOriginalRecord=True,gameWrites=0)
(f/'native-staff-quest-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
