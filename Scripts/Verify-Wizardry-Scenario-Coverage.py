"""Account for every native maze event and verify remaining environment predicates."""
from pathlib import Path
import importlib.util,json,collections
ROOT=Path(__file__).resolve().parents[1]
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,ROOT/path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
v=load('verify','Scripts/Verify-Wizardry-Scenario-Events.py');text=load('native_text','Scripts/Extract-Wizardry-Scenario-Information.py')
meaning={2:{0:'No event',1:'Staircase',2:'Teleport',3:'Drop',4:'Fatal area',5:'Damage',6:'Damage',7:'Spinner',8:'Original information',9:'Castle return',10:'Paid well or sage',11:'Magic restriction',12:'Item requirement',13:'Direct item',14:'Item exchange',15:'Quest encounter',16:'Eligible encounter',17:'Solo passage',18:'Equipped regalia trial',19:'Trial transition',20:'Fountain',21:'Activated Staff reward',22:'Search encounter'},3:{0:'No event',2:'Staircase',4:'Original information',6:'Fatal area',8:'Eligible encounter or guardian',10:'Teleport',12:'Repeatable item',14:'Pool',16:'Direct item',18:'Item exchange',20:'Search encounter',22:'Item requirement',24:'Moat',26:'Item requirement',28:'Paid passage',30:'Original character information',32:'Missing-item teleport',34:'Crystal guardian',36:'Crystal guardian',38:'Drop',40:'Damage',42:'Magic restriction',44:'Native state control',46:'No operation'}}
expected={2:{0:0xb660,1:0xb661,2:0xb681,3:0xb39d,4:0xb3ba,5:0xb2fc,6:0xb2f6,7:0xb2e0,8:0xb8e8,9:0xb8f8,10:0xb4b4,11:0xb2ee,12:0xb5aa,13:0xb6d7,14:0xb5e8,15:0xb4ab,16:0xb641,17:0xb828,18:0xb834,19:0xb845,20:0xb722,21:0xb87a,22:0xb2ba},3:{0:0xbb10,2:0xbb11,4:0xbd63,6:0xbab0,8:0xba42,10:0xbb31,12:0xbbde,14:0xbc2b,16:0xbbd9,18:0xb999,20:0xb973,22:0xb944,24:0xb8cf,26:0xb769,28:0xb7d8,30:0xb779,32:0xb75a,34:0xb737,36:0xb72b,38:0xb652,40:0xb5aa,42:0xb5a5,44:0xbb0b,46:0xbb10}}
proof=[];conditionalCases=0
for n in[2,3]:
 f=ROOT/f'build/wizardry-scenarios-053/scenario-{n}';prg=next(f.glob('*.nes')).read_bytes()[16:131088];base=[0]*65536;base[:2048]=(f/'native-session-1/native-walkable.ram.bin').read_bytes();base[0x6000:0x8000]=(f/'native-session-1/native-walkable.sram.bin').read_bytes();base[0xa000:]=prg[0x1a000:];cat=json.loads((f/'native-maps/catalog.json').read_text());counts=collections.Counter(e['type']for l in cat['levels']for e in l['special'])
 for kind,handler in expected[n].items():
  at=0xb219+kind*2 if n==2 else 0xb575+kind;v.check(base[at]|base[at+1]<<8==handler,'Exact original dispatch for '+str(kind))
 v.check(set(counts)<=set(meaning[n]),'Every original event accounted for')
 # The exact field-spell predicate reads DE; nonzero chooses the native Fizzle path.
 for flag in[0,1]:
  m=base.copy();m[0x8000:0xa000]=prg[12*8192:13*8192];m[0xde]=flag;m[0x90]=0;entry=0x8cfc if n==2 else 0x8d0e;allowed=0x8d0e if n==2 else 0x8d25;blocked=0x8d00 if n==2 else 0x8d12;c=v.run(m,entry,[allowed,blocked]);v.check(c.pc==(blocked if flag else allowed),'Original field spell restriction')
 m=base.copy();m[0xde]=0;v.run(m,0xb2ee if n==2 else 0xb5a5,0x5ffe,{0xb8f2:v.returned});v.check(m[0xde]==1,'Native event activates exact spell restriction')
 mem=text.Memory(prg);mem.ram[0x1fe:0x200]=[0xfd,0x5f];cpu=text.MPU(memory=mem,pc=0xe413 if n==2 else 0xe793);cpu.sp=0xfd;cpu.a=0x8c;wait=0xfcb8 if n==2 else 0xe3b0
 for count in range(100000):
  if cpu.pc==0x5ffe:break
  if cpu.pc==wait:cpu.pc=cpu.stPopWord()+1;continue
  v.check(cpu.pc>=0x8000 and mem[cpu.pc]!=0,'Bounded native short-message decompressor');cpu.step()
 else:raise AssertionError('Native short-message bound')
 nativeMessage=bytes(mem.ram[0x7600:0x7700]).split(b'\0')[0].decode('ascii').strip();v.check(nativeMessage=='* Fizzle *','Exact original field spell feedback')

 if n==3:
  e=next(e for l in cat['levels']for e in l['special']if e['type']==32)
  for count in range(1,7):
   for member in range(count):
    for slot in range(8):
     for owned in[False,True]:
      m=base.copy();m[0x6b81]=count;m[0x6b82:0x6b88]=range(6);m[0xc4:0xc7]=e['parameters']
      for i in range(20):m[0x6400+i*96+0x53]=0
      at=0x6400+96*member;m[at+0x53]=slot+1;m[at+0x4b:at+0x4b+slot+1]=[0]*(slot+1);m[at+0x4b+slot]=e['parameters'][2]if owned else 0;before=m[0x6400:0x6b80].copy();c=v.run(m,0xb75a,[0xb768,0xbb31]);v.check(c.pc==(0xb768 if owned else 0xbb31),'Native conditional teleport fires only without the required item');v.check(m[0x6400:0x6b80]==before,'Conditional teleport preserves all roster data');conditionalCases+=1
  m=base.copy();m[0x77ef]=123;v.run(m,0xbb0b,0x5ffe);v.check(m[0x77ef]==0,'Original type44 is state control');m=base.copy();before=m.copy();v.run(m,0xbb10,0x5ffe);v.check(m[0x6400:0x8000]==before[0x6400:0x8000],'Original type46 has no gameplay effect')
 proof.append(dict(scenario=n,cells=sum(counts.values()),types=[dict(type=k,cells=counts[k],meaning=meaning[n][k],handler=hex(expected[n][k]))for k in sorted(counts)]))
result=dict(passed=True,checks=v.checks,nativeInstructions=v.steps,conditionalTeleportCases=conditionalCases,nativeRestrictionMessage='* Fizzle *',scenarios=proof,deviceInputs=0,deviceWrites=0,wholeGamePlaythroughClaimed=False)
(ROOT/'build/wizardry-scenarios-053/native-completion-coverage-proof.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:value for k,value in result.items()if k!='scenarios'}))
