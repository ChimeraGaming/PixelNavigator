"""Compare FFIII cartridge-background reconstruction to an isolated Mesen capture."""
from pathlib import Path
import argparse,importlib.util,json
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'build/ff3-nes-053'
spec=importlib.util.spec_from_file_location('ff3_native',ROOT/'Scripts/ff3-extract-atlas.py');native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)
def tile(t):
 if t<128:return t
 if t<192:return 112+((t-128)>>4)
 if t<208:return 116+((t-192)>>2)
 if t<224:return 124
 if t<240:return 120+((t-224)>>2)
 return 96+((t-240)>>2)
def animate(graphics,r,s,world):
 graphics=bytearray(graphics)
 def pair(at,left=False):
  word=s[at]|s[at+1]<<8
  if left:word=((word<<1)|(word>>15))&65535
  else:word=((word>>1)|(word<<15))&65535
  return [word&255,word>>8]
 horizontal=r[0x6d];vertical=r[0x6e]
 if world and r[0x78]>=4:
  phase=horizontal&15;count=(phase*11)&15;written={(n*3)&15 for n in range(1,count+1)}
  for row in range(16):
   at=0x1f00+row*2;value=list(s[at:at+2])if row in written or(horizontal&16)!=0 else pair(at,(vertical&4)==0)
   address=(0x800 if row<8 else 0x900)+8+(row&7)
   graphics[address]=value[0];graphics[address+16]=value[1]
 else:
  if horizontal&128:
   phase=horizontal&15;count=(phase*11)&15;written={(n*3)&15 for n in range(1,count+1)}
   for row in range(16):
    at=0x1f00+row*2;value=list(s[at:at+2])if row in written or(horizontal&16)!=0 else pair(at,True)
    address=0x220+(row//8)*32+(row&7);graphics[address]=value[0];graphics[address+16]=value[1]
  if vertical&128:
   phase=(vertical&15)//2
   for row in range(8):
    # The buffer just rotated down when its counter wrapped to zero.
    at=0x1f20+row*2 if 0<row<=phase or(vertical&16)!=0 else 0x1f20+((row+1)&7)*2
    graphics[0x260+row]=s[at];graphics[0x270+row]=s[at+1]
 return bytes(graphics)

def main():
 p=argparse.ArgumentParser();p.add_argument('capture',type=Path);args=p.parse_args();prefix=args.capture.resolve();r=prefix.with_suffix('.ram.bin').read_bytes();s=prefix.with_suffix('.sram.bin').read_bytes();image=Image.open(prefix.with_suffix('.png')).convert('RGB');base=WORK/'atlas-stage/games/final_fantasy_iii_nes';catalog=json.loads((base/'maps/catalog.json').read_bytes());world=(r[0x2d]&1)==0;wid=r[0x78];mid=r[0x48]
 data=catalog['worlds'][wid] if world else catalog['world1Maps'][mid] if wid==1 else catalog['maps'][mid+(256 if wid>=2 else 0)];source=(base/data['source']).read_bytes();palette=r[0x3c0:0x3d0];sheet=native.tiles_image(animate(source[648:-16],r,s,world),source[8:520],source[520:648],palette,world);cells=(base/data['layout']).read_bytes() if world else s[0x1400:0x1800];original=(base/data['layout']).read_bytes();mask=255 if world else 63;left=((r[0x27]if world else r[0x29])<<4)+r[0x35];top=((r[0x28]if world else r[0x2a])<<4)+r[0x36];expected=Image.new('RGB',image.size);sprites=set();mismatch=[];tested=0;changes=[]
 for n in range(64):
  at=0x200+n*4;y=r[at]+1;x=r[at+3]
  if y>=240:continue
  for yy in range(y,min(240,y+8)):
   for xx in range(x,min(256,x+8)):sprites.add((xx,yy))
 for y in range(240):
  for x in range(256):
   wx=(left+x)&((mask<<4)|15);wy=(top+y)&((mask<<4)|15);tx=wx>>4;ty=wy>>4
   raw=cells[ty*256+tx] if world else cells[ty*32+tx] if tx<32 and ty<32 else data['props'][3];tid=(raw&127)if world else tile(raw);color=sheet.getpixel((tid%16*16+(wx&15),tid//16*16+(wy&15)));expected.putpixel((x,y),color)
   if(x,y)in sprites:continue
   tested+=1
   if color!=image.getpixel((x,y)):mismatch.append([x,y])
 if not world:
  changes=[{'x':i%32,'y':i//32,'original':v,'live':cells[i]}for i,v in enumerate(original)if tile(cells[i])!=v]
 result={'capture':str(prefix.relative_to(ROOT)),'map':data['key'],'camera':[left,top],'backgroundPixelsTested':tested,'backgroundMismatches':len(mismatch),'mismatchBounds':[min((p[0]for p in mismatch),default=0),min((p[1]for p in mismatch),default=0),max((p[0]for p in mismatch),default=0),max((p[1]for p in mismatch),default=0)],'nativeChanges':changes,'sourcePaletteMatchesRAM':source[-16:]==palette,'treasureFlags':list(s[0x40:0x80])}
 output=WORK/('atlas-'+prefix.parent.name+'-'+prefix.name+'-pixels.json');output.write_text(json.dumps(result,indent=2));expected.save(output.with_suffix('.png'));print(json.dumps(result,indent=2));assert not mismatch,'Background mismatch requires review'
if __name__=='__main__':main()
