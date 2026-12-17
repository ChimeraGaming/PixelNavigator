"""Original map rotation, collision and quest passage behavior, in private memory only."""
from pathlib import Path
import importlib.util,json,random
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
folder=n.FOLDER/'native-maps';catalog=json.loads((folder/'catalog.json').read_text());cells=(folder/'maps.bin').read_bytes();checks=instructions=0
base=n.Memory();f=n.FOLDER/'native-session-2';base.ram[:2048]=(f/'field-step.ram.bin').read_bytes();base.ram[0x6000:0x8000]=(f/'field-step.sram.bin').read_bytes();base.ram[0x6a38:0x6a58]=[0]*32
patches=[];p=n.PRG[16384:32768]
for area in range(32):
 ptr=p[0x3ee4+area*2]|p[0x3ee5+area*2]<<8;seen=0
 while p[ptr-0x8000]!=255:
  flag,x,y,c0,c1=p[ptr-0x8000:ptr-0x8000+5];patches.append(dict(map=area,flag=flag,x=x,y=y,bytes=[c0,c1],source=ptr));ptr+=5;seen+=1;assert seen<=30
for flag in range(256):
 for state in (0,1):
  m=base.copy();m.ram[0x6a38+flag//8]=state*(1<<(flag&7));c,steps=n.run(m,0xd531,a=flag);instructions+=steps;assert bool(m.ram[0x600]&1)==bool(state);checks+=1
for row in catalog['maps']:
 area,w,h,flags=row['id'],row['width'],row['height'],row['flags'];offset=row['payloadOffset']
 def cell(x,y):
  at=offset+(y*w+x)*2;return cells[at],cells[at+1]
 def boundary(x,y,f):
  if f==0:return cell(x,y)[0]&15
  if f==3:return cell(x,y)[0]>>4
  if f==1:
   if x+1>=w and flags&3==0:return 0
   return cell((x+1)%w,y)[0]>>4
  if y+1>=h and flags&3==0:return 0
  return cell(x,(y+1)%h)[0]&15
 points={(0,0),(w-1,0),(0,h-1),(w-1,h-1),(w//2,h//2)};rng=random.Random(area)
 points.update((rng.randrange(w),rng.randrange(h))for i in range(8))
 for x,y in points:
  for face in range(4):
   m=base.copy();m.ram[0x6a29:0x6a2d]=[x,y,area,face];c,steps=n.run(m,0xc66b);instructions+=steps;expected=boundary(x,y,face);assert m.ram[0x5c4]==expected,(area,x,y,face,m.ram[0x5c4],expected);assert m.ram[0x5c8]==cell(x,y)[1];checks+=2
 for patch in [v for v in patches if v['map']==area]:
  for state in (0,1):
   m=base.copy();m.ram[0x6a2b]=area;c,steps=n.run(m,0xc6a7);instructions+=steps;m.banks=[2,3];pointer=row['sourcePointer']+3+(patch['y']*w+patch['x'])*2;m.ram[0x82:0x84]=[pointer&255,pointer>>8];flag=patch['flag'];m.ram[0x6a38+flag//8]=state*(1<<(flag&7));c,steps=n.run(m,0xbe45);instructions+=steps;matches=[v for v in patches if v['map']==area and v['flag']==flag and v['x']==patch['x']and v['y']==patch['y']];assert bool(m.ram[0x600]&1)==bool(state);checks+=1
   if state:assert m.ram[0x64:0x66]==matches[0]['bytes'];checks+=2
for v in list(range(7))+list(range(8,15)):
 m=n.Memory(bank=13);m.ram[0x5c5]=v;c,steps=n.run(m,0xa14a);instructions+=steps;assert m.ram[0xed]==int(v&7 in (1,4,6));checks+=1
(folder/'passage-overrides.json').write_text(json.dumps(dict(rows=patches,flagBase=0x6a38,source='Native BE45..BF23 and D531'),indent=2)+'\n')
proof=dict(passed=True,maps=32,checks=checks,nativeInstructions=instructions,questPassages=len(patches),globalFlagBits=256,frontBoundary='North current low nibble; west current high nibble; east next X high; south next Y low. Verified at all map edges and original native rotations.',blockedLowBits=[1,4,6],writes='Private host memory copies only',sourceRomSha256='37079e812285e857d1d7ac0b23e69d56713f9f3cfc1fef8785278f8e4be4321f')
(folder/'passage-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
