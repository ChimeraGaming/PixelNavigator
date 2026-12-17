"""Render original native enemy CHR, nametable, OAM and palette in a private VM."""
from pathlib import Path
import importlib.util,sys,json,hashlib
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];D=ROOT/'build/bards-tale-nes-053';sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
sp=importlib.util.spec_from_file_location('base',ROOT/'Scripts/Verify-Bards-Tale-Reward-Lifetime.py');base=importlib.util.module_from_spec(sp);sp.loader.exec_module(base)
full=(D/"rom/Bard's Tale, The (USA).nes").read_bytes();assert hashlib.sha256(full).hexdigest()=='546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08';rom=full[16:];ram=(D/'device-evidence-457/live.ram.bin').read_bytes();sram=(D/'device-evidence-457/live.sram.bin').read_bytes();palette=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors']
class VideoMemory(list):
 def __init__(self,m,vram):super().__init__(m);self.vram=vram;self.latch=0;self.address=0;self.writes=0
 def __setitem__(self,at,value):
  if at==0x2006:
   if self.latch==0:self.address=(value&63)*256;self.latch=1
   else:self.address=(self.address&0x3f00)|value;self.latch=0
  elif at==0x2007:self.vram[self.address&0x3fff]=value;self.address=(self.address+1)&0x3fff;self.writes+=1
  else:super().__setitem__(at,value)

def upload(n,entry,vram):
 memory=VideoMemory(n.m,vram);cpu=MPU(memory=memory,pc=entry);cpu.sp=0x7f;memory[0x180]=0xff;memory[0x181]=0x4f;count=0
 while cpu.pc!=0x5000:
  assert count<20000 and cpu.pc>=0x6000,(hex(entry),hex(cpu.pc),count)
  cpu.step();count+=1
 return count,memory.writes

def render(enemy):
 n=base.Native(rom,ram,sram);n.m[0x328:0x32e]=[0,enemy,0,0,1,0];n.m[0x345:0x347]=[0,0];n.run(0xc4c1,0xc4d3);vram=bytearray(0x4000);steps=uploads=0
 def execute(start,stops):
  nonlocal steps,uploads
  n.cpu.pc=start;count=0
  while n.cpu.pc not in stops:
   assert count<100000 and n.cpu.pc>=0x8000,(enemy,hex(start),hex(n.cpu.pc),count)
   if n.cpu.pc==0xc533:n.select(n.m[0x59]);n.cpu.pc=n.cpu.stPopWord()+1
   elif n.cpu.pc in (0xc314,0xc31f,0xc32a,0xc2ef,0xc309):
    entries={0xc314:0x72d7,0xc31f:0x771f,0xc32a:0xc461,0xc2ef:0xc442,0xc309:0x7462};c,w=upload(n,entries[n.cpu.pc],vram);steps+=c;uploads+=w;n.cpu.pc=n.cpu.stPopWord()+1
   elif n.cpu.pc in (0xc2fc,0xc34b):n.cpu.pc=n.cpu.stPopWord()+1
   else:n.cpu.step()
   count+=1
  steps+=count
 execute(0xd696,{0xd6c9,0xd75a});execute(0xdfd8,{0xdfe8});n.select(6);n.m[0x59]=6
 if n.m[0x345]:execute(0xb73c,{0xb765})
 else:n.cpu.x=1;execute(0xb6f3,{0xb738})
 # Native selected palette is uploaded after each group during layout.
 vram[0x3f00:0x3f20]=bytes(n.m[0x205:0x225]);im=Image.new('RGBA',(256,240));bg=0x1000 if n.m[0xff]&16 else 0
 for y in range(240):
  for x in range(256):
   tx,ty=x//8,y//8;t=vram[0x2000+ty*32+tx];at=bg+t*16;bit=7-x%8;row=y%8;value=((vram[at+row]>>bit)&1)|(((vram[at+row+8]>>bit)&1)<<1)
   if value:
    attr=vram[0x23c0+(ty//4)*8+tx//4];pal=(attr>>(((ty%4)//2)*4+((tx%4)//2)*2))&3;im.putpixel((x,y),tuple(palette[vram[0x3f00+pal*4+value]&63])+(255,))
 for i in reversed(range(64)):
  at=0x700+i*4;oy,t,attr,ox=n.m[at:at+4]
  for yy in range(8):
   for xx in range(8):
    px=ox+xx;py=oy+1+yy
    if px>=256 or py>=240:continue
    row=7-yy if attr&128 else yy;bit=xx if attr&64 else 7-xx;basechr=(0x1000 if n.m[0xff]&8 else 0)+t*16;value=((vram[basechr+row]>>bit)&1)|(((vram[basechr+row+8]>>bit)&1)<<1)
    if value and (not attr&32 or im.getpixel((px,py))[3]==0):im.putpixel((px,py),tuple(palette[vram[0x3f10+(attr&3)*4+value]&63])+(255,))
 # The original battle background is black. Key its invisible pixels before bounds.
 pixels=im.load()
 for yy in range(im.height):
  for xx in range(im.width):
   if pixels[xx,yy][:3]==(0,0,0):pixels[xx,yy]=(0,0,0,0)
 box=im.getbbox();assert box,(enemy,uploads);return im,box,dict(enemyId=enemy,nativeInstructions=steps,ppuWrites=uploads,bounds=list(box),special=bool(n.m[0x345]),oam=[n.m[a:a+4] for a in range(0x700,0x800,4) if n.m[a]<240],control=n.m[0xff],palette=n.m[0x205:0x225])
if __name__=='__main__':
 out=D/'native-bard-battle-art';out.mkdir(exist_ok=True);im,box,proof=render(4);im.save(out/'004-screen.png');im.crop(box).save(out/'004.png');(out/'prototype.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
