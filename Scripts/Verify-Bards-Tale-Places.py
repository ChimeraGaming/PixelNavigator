"""Check town services and entrance rendering in an isolated game instance."""
from pathlib import Path
import sys,struct,json,hashlib,importlib.util
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('lifetime',ROOT/'Scripts/Verify-Bards-Tale-Reward-Lifetime.py');module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);Native=module.Native
D=ROOT/'build/bards-tale-nes-053';full=(D/"rom/Bard's Tale, The (USA).nes").read_bytes();assert hashlib.sha256(full).hexdigest()=='546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08';rom=full[16:];ram=(D/'native-session3/field-step2.ram.bin').read_bytes();sram=(D/'native-session3/field-step2.sram.bin').read_bytes();events=json.loads((D/'native-events.json').read_text());checks=0;instructions=0

def check(ok):
 global checks
 assert ok
 checks+=1

def u16(b,a):return struct.unpack_from('<H',b,a)[0]
def text(raw):
 chars={128:' ',206:'.',207:',',208:"'",209:'!',210:'?',232:':',1:' ',2:' '}
 return ''.join(chr(v-0x9a+65) if 0x9a<=v<=0xb3 else chr(v-0xb4+97) if 0xb4<=v<=0xcd else chr(v-0x90+48) if 0x90<=v<=0x99 else chars.get(v,f'[{v:02x}]') for v in raw)
def native(n,start,stop,hooks=(),limit=100000):
 global instructions
 n.cpu.pc=start;steps=0
 while n.cpu.pc!=stop:
  assert n.cpu.pc>=0x8000 and steps<limit,(hex(n.cpu.pc),steps,hex(start),hex(stop))
  if n.cpu.pc==0xc533:n.select(n.m[0x59]);n.cpu.pc=n.cpu.stPopWord()+1
  elif n.cpu.pc in hooks:n.cpu.pc=n.cpu.stPopWord()+1
  else:n.cpu.step()
  steps+=1
 instructions+=steps
 return steps

# All original records are confirmed through the actual lookup, not just table parsing.
for level in events:
 for e in level['events']:
  n=Native(rom,ram,sram);n.m[0x202]=level['level'];n.m[0x2b9]=e['y'];n.m[0x2ba]=e['x'];native(n,0xd01f,0xd07e);check(n.cpu.x==e['type'] and n.m[0x2e0]==e['param'])

bank0=rom[:16384];bank3=rom[3*16384:4*16384];msgtable=u16(bank3,u16(bank3,0x30)-0x8000)-0x8000
service={8:('GL','Adventurers\' Guild',0x8052,0),9:('TV',None,0x94af,None),10:('TM','Temple',0xa7a4,0x24),15:('EQ',"Garth's Equipment Shoppe",0x99f8,0x2e),22:('RC','Review Council',0xaf37,0x49)}
places=[]
for e in events[0]['events']:
 kind=e['type']&127
 if kind not in service:continue
 code,name,target,message=service[kind];handler=u16(rom[-16384:],0x10a3+kind*2)
 n=Native(rom,ram,sram);n.m[0x202]=0;n.m[0x7c]=e['x'];n.m[0x7b]=e['y'];n.m[0x2e0]=e['param'];native(n,handler,target,(0xd2db,0xec00));check(n.m[0x59]==5)
 evidence=dict(handler=hex(handler),bank5Entry=hex(target))
 if kind==9:
  calls=[];n.cpu.pc=target
  while n.cpu.pc!=0x94d2:
   if n.cpu.pc==0xdfac:calls.append(n.cpu.a);n.cpu.pc=n.cpu.stPopWord()+1
   else:n.cpu.step()
   instructions+=1
   check(instructions<2000000)
  check(calls[0]==2 and calls[2]==3 and calls[1] in range(4,8));pt=u16(bank0,0x3787+calls[1]*2)-0x8000;end=bank0.index(4,pt);name=text(bank0[pt:end]);evidence.update(nativeStringId=calls[1],nativeNamePointer=hex(pt+0x8000),nativeNameTiles=bank0[pt:end].hex())
 else:
  native(n,target,0xecd2,(0xe79b,));check(n.cpu.a==message);pt=u16(bank3,msgtable+message*2)-0x8000;raw=bank3[pt:pt+110];evidence.update(nativeMessageId=message,nativeMessagePointer=hex(pt+0x8000),nativeMessagePrefix=text(raw));check(name.lower() in text(raw).lower())
 places.append(dict(level=0,x=e['x'],y=e['y'],type=kind,param=e['param'],code=code,name=name,proof=evidence))
check(len(places)==8 and len({(p['x'],p['y']) for p in places})==8)

# Original town overlay renderer selects entrance sprites using layer1 E/W/S/N bits.
# Test every native town cell and heading. No extrapolation to dungeon overlay layers.
doors=[];town=(D/'native-maps/mazes.bin').read_bytes()[:640]
def cell(layer,x,y):return (town[layer*128+y*8+x//2]>>(4 if x%2==0 else 0))&15
for y in range(16):
 for x in range(16):
  for face in range(4):
   n=Native(rom,ram,sram);n.m[0x202]=0;n.m[0x7b]=y;n.m[0x7c]=x;n.m[0x7e]=face;n.m[0x7d80:0x8000]=town;n.select(3);native(n,0x86ad,0xcadb,(0xc2fc,));present=bool(cell(1,x,y)&(1<<face));check((n.m[0x738]!=0xf0)==present);check(n.m[0x260] in (0,4))
   if present:doors.append(dict(x=x,y=y,face=face,blocked=bool(cell(0,x,y)&(1<<face))))
check(len(doors)==54 and not any(d['blocked'] for d in doors))
out=dict(passed=True,checks=checks,original6502Instructions=instructions,romSha256=hashlib.sha256(full).hexdigest(),eventRecordsVerified=246,places=places,townEntranceSides=doors,townEntranceChecks=1024,nativeEntranceRenderer='bank3:86ad..cadb; layer1 directional bits, level0 only',nativeEventLookup='d01f..d07e',sourceScope='Eight original town services and54original town entrance sides. Original display-only preparation calls bypassed in private6502VM; dispatch, name choices and entrance sprite selection executed. No live game input or RAM writes. Dungeon overlays are not labeled as doors; no lock or item claim is inferred.')
(D/'native-places-proof.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(dict(passed=True,checks=checks,original6502Instructions=instructions,places=[{k:p[k] for k in ['x','y','code','name']} for p in places],townEntranceSides=len(doors))))
