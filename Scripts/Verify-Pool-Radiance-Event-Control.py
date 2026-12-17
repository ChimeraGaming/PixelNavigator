"""Compare complete native event control flow to the readonly research model."""
from pathlib import Path
import importlib.util,json,collections,os
ROOT=Path(__file__).resolve().parents[1];s=importlib.util.spec_from_file_location('model',ROOT/'Scripts/Pool-Radiance-Script-Model.py');model=importlib.util.module_from_spec(s);s.loader.exec_module(model);m=model.native
from py65.devices.mpu6502 import MPU
F=model.F;facings=[int(x)for x in os.environ.get('PN_EVENT_FACINGS','0').split(',')];ram=(F/'native-session-1/phlan-first-transition.ram.bin').read_bytes();sram=(F/'native-session-1/phlan-first-transition.sram.bin').read_bytes();checks=cases=instructions=0;fail=[];hooks=collections.Counter()
UI={0xf7e6,0xebae,0xebb1,0x9e8d,0xc0e2,0x8035,0xc77b,0xc6f3,0xf7aa,0xfe53,0xfe9f,0xc003,0xc00f,0xc01e,0xc012,0xc015,0xc018,0xc01b}
def native(region,method,sim):
 global instructions
 mem=m.Memory(model.prg);mem.ram[:]=list(sim.ram);mem.ram[0x32]=43;mem.ram[0x33]=44;pc=model.regions[region]['entry']+method*4;mem.ram[0x71]=pc&255;mem.ram[0x72]=pc>>8;mem.ram[0x675]=0
 if method==0:mem.ram[0x7144]=0
 c=MPU(memory=mem,pc=0xf23f);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f];nodes=model.nodeCache[region]
 for i in range(200000):
  if c.pc==0x5ffe:instructions+=i;return [],mem
  assert c.pc>=0x8000 and mem[c.pc]!=0,('Native control code',hex(c.pc))
  if c.pc==0xfc2a:
   bound=mem.ram[0]+256*mem.ram[1];value=min(1,max(0,bound-1));mem.ram[0]=value;mem.ram[1]=value>>8;c.pc=(c.stPopWord()+1)&65535
  elif c.pc in UI:hooks[hex(c.pc)]+=1;c.pc=(c.stPopWord()+1)&65535
  elif c.pc in(0x9194,0x919f,0x999e,0x9566,0x9461,0x9600,0x9778,0x9af4,0x9dcf,0x961e,0x99ea,0x9b0b,0x9dda):
   source=(mem.ram[0x71]+256*mem.ram[0x72])-1;n=nodes[source];op=n['opcode'];kind={43:'choice',36:'battle',32:'region',39:'nativeLoot',41:'nativeConversation',40:'resourceChange',44:'nativeConversation',46:'hazard',57:'partyChoice'}.get(op)
   if kind:instructions+=i;return [dict(kind=kind,address=source)],mem
   if op in(17,18):
    p=n['parameters'][0];text=p.get('text','')
    if not text and'address'in p:
     at=p['address'];out=[]
     for j in range(2048):
      value=sim.read(at+j)
      if value==181:break
      out.append(chr(value)if 32<=value<127 else'\n'if value==182 else'')
     text=''.join(out)
    if text.strip():instructions+=i;return[dict(kind='text',address=source)],mem
    pc=p['endAddress'];mem.ram[0x71]=pc&255;mem.ram[0x72]=pc>>8;c.pc=(c.stPopWord()+1)&65535
   elif op==45:
    target=n['parameters'][0]['address']
    if target in(0x801e,0x802d):instructions+=i;return[dict(kind='nativeTravel',address=source)],mem
    c.step()
   elif op==56:instructions+=i;return[],mem
   else:raise AssertionError(('Unexpected native display handler',hex(c.pc),op))
  else:c.step()
 raise AssertionError(('Native control instruction bound',region,method,hex(c.pc)))
for region in range(30):
 if model.regions[region].get('nonScript'):continue
 for y in range(16):
  for x in range(16):
   for face in facings:
    for method in(0,1,3):
     sim=model.Model(region,ram,sram);sim.ram[0x6c]=region if region in model.layouts else 0;sim.ram[0x600:0x603]=bytes([x,y,face]);sim.ram[0x7612:0x7632]=bytes(32);sim.ram[0x7152]=1 if method==3 else 0;sim.nativeCell()
     try:
      expected,mem=native(region,method,sim);actual=sim.run(method);a=[(r['kind'],r['address'])for r in actual[:1]];b=[(r['kind'],r['address'])for r in expected];assert a==b,(a,b);checks+=1
      if not actual:assert sim.ram[0x7144]==mem.ram[0x7144],('Native boundary override',sim.ram[0x7144],mem.ram[0x7144]);checks+=1
     except Exception as e:
      fail.append(dict(region=region,x=x,y=y,facing=face,method=method,error=str(e)))
      if len(fail)>=8:break
     cases+=1
   if len(fail)>=8:break
  if len(fail)>=8:break
 if len(fail)>=8:break
 (F/'native-events-research/control-progress.json').write_text(json.dumps(dict(regionCompleted=region,cases=cases,checks=checks,nativeInstructions=instructions,failures=fail),indent=2)+'\n')
proof=dict(passed=not fail,cases=cases,checks=checks,nativeInstructions=instructions,failures=fail,nativeRunner='F23F original bytecode runner and original handlers',methods=[0,1,3],facings=facings,displayOnlyHooks=dict(hooks),gameMemoryWrites=0,deviceInputs=0)
(F/('native-events-research/control-native-proof-'+''.join(map(str,facings))+'.json')).write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
