"""Render original Dragon Wars portrait OAM and MMC3 CHR without changing gameplay."""
from pathlib import Path
import importlib.util,json,hashlib
from PIL import Image
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
F=n.FOLDER;rgb=json.loads((n.ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors'];baseline=(F/'native-session-2/field-east-step.ram.bin').read_bytes()
class Video(n.Memory):
 def __init__(self):
  super().__init__(ram=baseline);self.chr=[self.ram[0x104],self.ram[0x106],*self.ram[0x108:0x10c]];self.mode=self.ram[0x10c]&192
 def __setitem__(self,k,v):
  if k==0x8001 and self.select<6:self.chr[self.select]=v
  super().__setitem__(k,v)
 def pattern(self,at):
  if self.mode&128:at^=4096
  page=at//1024;bank=(self.chr[page//2]&254)+(page&1)if page<4 else self.chr[page-2]
  return n.CHR[(bank&127)*1024+(at&1023)]
def render(model,palette,variant=0,pattern=0):
 m=Video();m.ram[0x520:0x526]=[model,128,112,0,0,255 if variant==0 else 0];m.ram[0x540]=palette;m.ram[0x5f]=0;m.ram[0x24]=0
 for at in range(0x200,0x300,4):m.ram[at]=248
 def ret(c,m):c.pc=(c.stPopWord()+1)&65535
 cpu,steps=n.run(m,0xc3db,hooks={0xed9c:ret,0xed95:ret});im=Image.new('RGBA',(256,240));oam=[]
 for at in reversed(range(0x200,0x200+m.ram[0x24]*4,4)):
  oy,t,attr,ox=m.ram[at:at+4];oam.append([oy,t,attr,ox])
  for y in range(8):
   for x in range(8):
    px,py=ox+x,oy+1+y
    if px>=256 or py>=240:continue
    row=7-y if attr&128 else y;bit=x if attr&64 else 7-x;address=pattern+t*16;v=((m.pattern(address+row)>>bit)&1)|(((m.pattern(address+row+8)>>bit)&1)<<1)
    if v:im.putpixel((px,py),tuple(rgb[m.ram[0x411+(attr&3)*4+v-1]&63])+(255,))
 box=im.getbbox();assert box,(model,palette,variant)
 return im,dict(model=model,palette=palette,variant=variant,bounds=list(box),oam=oam,chrBanks=m.chr,chrMode=m.mode,nativeInstructions=steps)
if __name__=='__main__':
 out=F/'native-battle-art';out.mkdir(exist_ok=True);rows=[]
 original=Image.open(F/'native-session-2/field-east-turn.png').convert('RGB');im,wizard=render(35,141,1);pixels=0
 for y in range(im.height):
  for x in range(im.width):
   pixel=im.getpixel((x,y))
   if pixel[3]:assert tuple(pixel[:3])==original.getpixel((x,y)),(x,y,pixel,original.getpixel((x,y)));pixels+=1
 source=n.PRG[6*16384:7*16384];enemies=[]
 for i in range(256):
  record=list(source[0xee0+i*16:0xef0+i*16])
  if not any(record):continue
  assert record[0]<=60 and record[2]+(record[3]<<8)>0,(i,record)
  enemies.append(dict(id=i,model=record[0],nameId=record[1],hp=record[2]|record[3]<<8,bytes=record))
 pairs=sorted({(r['model'],r['nameId'])for r in enemies}|{(35,141)})
 for model,palette in pairs:
  for variant in range(2):
   im,row=render(model,palette,variant);file=f'{model:02d}-{palette:03d}-{variant}.png';im.crop(row['bounds']).save(out/file);row.update(file=file,sha256=hashlib.sha256((out/file).read_bytes()).hexdigest());rows.append(row)
 (out/'enemies.json').write_text(json.dumps(dict(enemies=enemies),indent=2)+'\n')
 proof=dict(passed=True,sourceRomSha256=hashlib.sha256(n.ROM).hexdigest(),enemyRecords=len(enemies),modelPalettePairs=len(pairs),nativeFrames=len(rows),nativeInstructions=sum(r['nativeInstructions']for r in rows),exactNormalCapturePixels=pixels,normalReference='native-session-2/field-east-turn',source='Original C3DB OAM builder, C4D6 palettes, C1BF complete sprite data, MMC3 CHR pages and original animation pointers. Native pixels only.',gameMemoryWrites=0,rows=rows)
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='rows'}))
