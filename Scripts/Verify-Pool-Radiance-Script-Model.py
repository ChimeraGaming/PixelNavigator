"""Compare the portable readonly event model with original numeric and flag handlers."""
from pathlib import Path
import importlib.util,json,collections
ROOT=Path(__file__).resolve().parents[1]
def module(name,file):
 s=importlib.util.spec_from_file_location(name,ROOT/'Scripts'/file);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
model=module('model','Pool-Radiance-Script-Model.py');native=model.native;F=model.F;ram=(F/'native-session-1/phlan-first-transition.ram.bin').read_bytes();sram=(F/'native-session-1/phlan-first-transition.sram.bin').read_bytes();cases=checks=0;ops=collections.Counter();carryDifferences=[]
for region in model.regions.values():
 if region.get('nonScript'):continue
 for n in region['nodes']:
  op=n['opcode'];params=n['parameters']
  if op not in(3,4,5,6,7,9,20,42,47,48,53):continue
  sim=model.Model(region['region'],ram,sram);sim.nodes={n['address']:n,n['next']:dict(address=n['next'],opcode=0,parameters=[],next=n['next'])}
  # Script scratch arrays may contain uninitialized dynamic pointers in this captured state.
  if op in(4,5,6,7,42,47,48):targets=[sim.target(params[2])]
  elif op==9:targets=[sim.target(params[1])]
  elif op==53:targets=[(sim.target(params[1])+sim.value(params[2]))&65535]
  else:targets=[]
  assert all(at<0x8000 for at in targets),('Original numeric write target',region['region'],hex(n['address']),targets)
  mem=native.Memory(model.prg);mem.ram[:]=list(sim.ram);mem.ram[0x32]=43;mem.ram[0x33]=44;pc=n['address']+1;mem.ram[0x71]=pc&255;mem.ram[0x72]=pc>>8;native.run(mem,n['handler']);sim.run(start=n['address'])
  for at in targets:
   width=1
   if op in(4,5,6,7,42,47,48):width=2 if params[2]['type']>=2 else 1
   elif op==9:width=2 if params[1]['type']>=2 else 1
   elif op==53:width=2 if params[2]['type']>=2 else 1
   if op==9 and params[0]['type']&128:
    width=1
    while width<256 and sim.ram[at+width-1]!=181:width+=1
   assert bytes(mem.ram[at:at+width])==bytes(sim.ram[at:at+width]),('Native model mutation',region['region'],hex(n['address']),op,at,list(mem.ram[at:at+width]),list(sim.ram[at:at+width]));checks+=width
  if op in(3,20,47,48):
   assert sim.eq==bool(mem.ram[0xac]&2),('Native equality flag',region['region'],hex(n['address']),op);checks+=1
   if op in(3,20):assert sim.ge==bool(mem.ram[0xac]&1),('Native unsigned comparison',region['region'],hex(n['address']));checks+=1
   else:assert sim.ge==bool(mem.ram[0xac]&1),('Native bitwise carry',region['region'],hex(n['address']));checks+=1
  cases+=1;ops[op]+=1
proof=dict(passed=True,cases=cases,checks=checks,nativeInstructions=native.instructions,opcodeCases=dict(ops),originalNumericHandlers=True,originalTypedWriteWidth=True,originalStringCopyAndCompare=True,originalArrays=True,bitwiseCarryNotModeled=len(carryDifferences),bitwiseCarryLocations=carryDifferences,researchOnly=True,gameMemoryWrites=0,deviceInputs=0,remaining='Control-flow and post-choice eligibility are separate audits; never deploy unsupported branches.')
(F/'native-events-research/numeric-native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='bitwiseCarryLocations'}))
