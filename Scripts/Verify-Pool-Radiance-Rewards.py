"""Verify exact original reward money fields, random tables and native name glyphs."""
from pathlib import Path
import json,importlib.util
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Pool-Radiance-Maps.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:524304];chr=rom[524304:];tables={r['id']:r for r in json.loads((F/'native-items/catalog.json').read_text())['randomTables']};checks=cases=instructions=0
from py65.devices.mpu6502 import MPU
image=Image.open(F/'native-session-2/begin-three-member-party.png').convert('RGB');text='You arrive at the city of'
for i,char in enumerate(text):
 for y in range(8):
  for x in range(8):
   expected=(chr[ord(char)*16+8+y]>>(7-x))&1;actual=int(image.getpixel((16+i*8+x,168+y))[0]>100);assert actual==expected,(i,char,x,y);checks+=1
for start,end,target,reward,size,maximum in((0x87fe,0x883a,0x7682,0x7260,3,int.from_bytes(prg[3*8192+0x951:3*8192+0x954],'little')),(0x8882,0x88b7,0x7680,0x7264,2,int.from_bytes(prg[3*8192+0x954:3*8192+0x956],'little'))):
 assert maximum>0
 for before in(0,1,160,65500,65535,maximum-1,maximum):
  for add in(0,1,8,350,65535):
   mem=m.Memory(prg);mem.banks=[3,53]
   for i in range(size):mem.ram[target+i]=(before>>(8*i))&255;mem.ram[reward+i]=(add>>(8*i))&255
   c=MPU(memory=mem,pc=start)
   for step in range(1000):
    if c.pc==end:instructions+=step;break
    c.step()
   else:raise AssertionError('Native currency bound')
   value=sum(mem.ram[target+i]<<(8*i)for i in range(size));expected=min(maximum,(before+add)&((1<<(size*8))-1));assert value==expected,(hex(start),before,add,value,expected,maximum);checks+=1;cases+=1
for group in range(1,42):
 for seed in range(100):
  mem=m.Memory(prg);mem.banks=[3,53];mem.ram[0x076a]=group;c=MPU(memory=mem,pc=0x90c7);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f];rolls=[];rng=seed
  for step in range(10000):
   if c.pc==0x5ffe:instructions+=step;break
   if c.pc==0xfc2a:assert mem.ram[0]==100 and mem.ram[1]==0;rolls.append(rng);mem.ram[0]=rng;mem.ram[1]=0;rng=(rng*37+17)%100;c.pc=(c.stPopWord()+1)&65535
   else:c.step()
  else:raise AssertionError(('Native random reward bound',group,seed))
  current=group;cursor=0
  for depth in range(30):
   assert current in tables,(group,seed,rolls,current,c.a);roll=rolls[cursor];cursor+=1;row=next(x for x in tables[current]['entries']if roll<x['threshold']);target=row['target']
   if current>=9 and row['threshold']!=255:expected=target;break
   current=target
   if current==0:expected=0;break
  else:raise AssertionError('Original reward table recursion')
  assert c.a==expected and cursor==len(rolls),(group,seed,c.a,expected);checks+=2;cases+=1
proof=dict(passed=True,cases=cases,checks=checks,nativeInstructions=instructions,originalRandomTables=41,seedsPerTable=100,nativeFontPixelChecks=len(text)*64,nativeItemControlGlyphs=[1,3],fontSource='OriginalCHR tile code, second bitplane, matched to actual normal native guide text at16,168. Inline bitmap glyphs, no emoji.',currencySource='Original87FE..883A Gold24bit addition and8882..88B7 Gems16bit addition, named by E425/E42C and read byE457/E478.',gameMemoryWrites=0,deviceInputs=0);(F/'native-items/reward-native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
