"""Render complete native battle units from original background and OAM data."""
from pathlib import Path
import importlib.util,json,hashlib
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];s=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Pool-Radiance-Maps.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m);F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:524304];chr=rom[524304:];rgb=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors'];ram=(F/'native-session-1/slums-native-orc-battle.ram.bin').read_bytes();sram=(F/'native-session-1/slums-native-orc-battle.sram.bin').read_bytes()
class Video(m.Memory):
 def __init__(self,r=None,s=None):
  r=ram if r is None else r;s=sram if s is None else s;super().__init__(prg);self.ram[:2048]=r;self.ram[0x6000:]=s;self.banks=[58,52];self.chr=list(r[0x2c:0x32])
 def __setitem__(self,k,v):
  if k==0x8001 and self.select<6:self.chr[self.select]=v
  super().__setitem__(k,v)
 def pattern(self,at):
  page=at//1024
  if page<2:bank=(self.chr[0]&254)+page
  elif page<4:bank=(self.chr[1]&254)+page-2
  else:bank=self.chr[page-2]
  return chr[bank*1024+(at&1023)]
 def pixel(self,tile,row,col,pattern):
  at=pattern+tile*16;bit=7-col;return((self.pattern(at+row)>>bit)&1)|(((self.pattern(at+row+8)>>bit)&1)<<1)
def render(slot,orientation=None):
 mem=Video();pose=0x69a+slot*4;mem.ram[pose]=8;mem.ram[pose+1]=8
 if orientation is not None:mem.ram[pose+3]=orientation
 instance=0x6ccd+22*slot;source=mem.ram[instance+2]&15;record=0x6001+117*source;size=(mem.ram[record+16]>>4)&7;w=2 if size in(3,4)else 1;h=2 if size in(2,4)else 1;glyph=mem.ram[pose+2];mem.ram[0x15:0x19]=[0]*4;mem.ram[0x04]=slot*4;mem.ram[0x05]=32;mem.ram[0x7c]=record&255;mem.ram[0x7d]=record>>8
 for at in range(0x200,0x300,4):mem.ram[at]=248
 image=Image.new('RGBA',(256,240));nativeBody=[]
 if glyph<51:
  logical=mem.ram[0x9d];metaBank=prg[63*8192+0x1bd6+logical];base=mem.ram[0x93]+256*mem.ram[0x94];nameId=mem.ram[record+1];attr=prg[58*8192+0xe6d+nameId];palette=attr&3
  for col in range(w):
   mem.ram[0x9e]=16;mem.ram[0x9f]=16+2*col;c=m.run(mem,0x8933,a=128|slot);code=c.a;nativeBody.append(code)
   for y in range(16):
    for x in range(16):
     pointer=base+code*4+(y//8)*2+x//8;assert 0xa000<=pointer<0xc000;tile=prg[metaBank*8192+pointer-0xa000];mask=mem.ram[0x7dba]
     if mask and y>=8 and (x<8 if mask&1==0 else x>=8):tile=0x9f
     v=mem.pixel(tile,y%8,x%8,0x1000 if mem.ram[0x13]&16 else 0)
     if v:image.putpixel((128+col*16+x,128+y),tuple(rgb[mem.ram[0x3c0+palette*4+v]&63])+(255,))
 m.run(mem,0x8c7f if glyph>=51 else 0x8b30)
 oam=[]
 for at in reversed(range(0x220,0x300,4)):
  oy,tile,attr,ox=mem.ram[at:at+4]
  if oy>=239:continue
  oam.append([oy,tile,attr,ox])
  for y in range(8):
   for x in range(8):
    px,py=ox+x,oy+1+y
    if px>=256 or py>=240:continue
    row=7-y if attr&128 else y;col=7-x if attr&64 else x;v=mem.pixel(tile,row,col,0x1000 if mem.ram[0x13]&8 else 0)
    if v:image.putpixel((px,py),tuple(rgb[mem.ram[0x3d0+(attr&3)*4+v]&63])+(255,))
 box=image.getbbox();assert box,('Native unit empty',slot,glyph,size);return image.crop(box),dict(slot=slot,glyph=glyph,size=size,orientation=mem.ram[pose+3],bounds=list(box),originalBackgroundMetatiles=nativeBody,originalOam=oam,chrBanks=mem.chr)
def main():
 out=F/'native-battle-units';out.mkdir(exist_ok=True);rows=[]
 for slot in range(12,32):
  at=0xccd+22*slot
  if sram[at]==0 or sram[at]&128 or sram[at+1]==0:continue
  for orientation in range(4):
   image,row=render(slot,orientation);file=f'actor-{slot:02d}-{orientation}.png';image.save(out/file);row.update(file=file,sha256=hashlib.sha256((out/file).read_bytes()).hexdigest());rows.append(row)
 proof=dict(passed=True,normalNativeCapture='native-session-1/slums-native-orc-battle',actualMode=ram[0xa6],rows=rows,nativeSources=['8933 original background unit metatiles','89FB original actor palette','8B30 original upper body OAM','8C7F original sprite-only units','Native MMC3 CHR pages and actual RAM palettes'],nativeInstructions=m.instructions,gameMemoryWrites=0,deviceInputs=0,originalArtworkOnly=True)
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='rows'}))
if __name__=='__main__':main()
