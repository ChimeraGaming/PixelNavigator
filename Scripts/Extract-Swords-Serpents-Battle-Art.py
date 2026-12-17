"""Execute original UNROM graphics loaders and render their complete native OAM."""
from pathlib import Path
import importlib.util,json,sys,hashlib
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
s=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Swords-Serpents-Maps.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
from py65.devices.mpu6502 import MPU
F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:];baseline=(F/'native-session-1/native-battle-confirm.ram.bin').read_bytes();palette=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors']
class Video(m.Memory):
 def __init__(self):super().__init__(prg,baseline);self.vram=[0]*0x4000;self.uploads=0;self.ram[0x5b]=255;self.ram[0x62]=0
 def __getitem__(self,k):
  if k==0x1e:self.ram[k]=(self.ram[k]+1)&255
  if k==0x15 and self.ram[k]:
   cmd=self.ram[k];assert cmd==2,('Unexpected native display operation',cmd)
   source=self.ram[0x10]|self.ram[0x11]<<8;target=self.ram[0x12]|self.ram[0x13]<<8;length=self.ram[0x14] or 256
   for i in range(length):self.vram[(target+i)&0x3fff]=self[source+i]
   self.uploads+=length;self.ram[k]=0
  return super().__getitem__(k)
 def execute(self,pc,a=0,x=0):
  c=MPU(memory=self,pc=pc);c.a=a;c.x=x;c.sp=0xfd;self.ram[0x1fe:0x200]=[0xfd,0x5f]
  for i in range(400000):
   if c.pc==0x5ffe:return i
   assert c.pc>=0x8000 and self[c.pc]!=0,('Native graphics bound',hex(c.pc))
   if c.pc==0xd477:self.ram[0x1e]=(self.ram[0x1e]+1)&255;c.pc=0xd47d
   else:c.step()
  raise AssertionError(('Graphics instruction bound',hex(c.pc)))
def render(model,variant):
 mem=Video();steps=mem.execute(0xd067,a=model,x=variant);steps+=mem.execute(0xd0c0);im=Image.new('RGBA',(256,240));oam=[]
 for at in reversed(range(0x700,0x800,4)):
  oy,t,attr,ox=mem.ram[at:at+4]
  if oy>=239:continue
  oam.append([oy,t,attr,ox])
  for y in range(16):
   for x in range(8):
    px,py=ox+x,oy+1+y
    if px>=256 or py>=240:continue
    row=15-y if attr&128 else y;bit=x if attr&64 else 7-x;chr=(t&1)*4096+(t&254)*16+(row//8)*16;row%=8;v=((mem.vram[chr+row]>>bit)&1)|(((mem.vram[chr+row+8]>>bit)&1)<<1)
    if v:im.putpixel((px,py),tuple(palette[mem.vram[0x3f10+(attr&3)*4+v]&63])+(255,))
 box=im.getbbox();assert box,(model,variant,mem.uploads,mem.ram[0x51:0x60]);return im,box,dict(model=model,variant=variant,bounds=list(box),nativeInstructions=steps,ppuBytes=mem.uploads,oam=oam,palette=mem.vram[0x3f10:0x3f20])
def main():
 source=json.loads((F/'native-enemy-source.json').read_text());pairs=sorted({(e['model'],e['palette'])for level in source['levels']for e in level['enemies']});assert len(pairs)==35
 out=F/'native-battle-art';out.mkdir(exist_ok=True);rows=[]
 for model,variant in pairs:
  im,box,row=render(model,variant);name=f'{model:03d}-{variant}.png';im.crop(box).save(out/name);row.update(file=name,sha256=hashlib.sha256((out/name).read_bytes()).hexdigest());rows.append(row)
 proof=dict(passed=True,sourceRomSha256=hashlib.sha256(rom).hexdigest(),originalModelPalettePairs=len(rows),originalEnemyRecords=sum(len(x['enemies'])for x in source['levels']),nativeInstructions=sum(x['nativeInstructions']for x in rows),source='Original D067 graphics selector, D47E decompressor, D4EA palette uploader, D0C0 animation builder and complete 8x16 OAM rendering. Private NMI display transfer simulation only.',gameMemoryWrites=0,deviceInputs=0,rows=rows)
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='rows'}))
if __name__=='__main__':main()
