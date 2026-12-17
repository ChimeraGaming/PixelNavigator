"""Extract original Monomyth 1.0 Party menu layers, icons and menu metadata.

All pixels come from the fingerprinted cartridge or original private menu
captures. The icon decoder executes the cartridge's own ARM routine.
"""
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
BUILD=ROOT/'build/monomyth-053'
NEW=ROOT/'build/monomyth-native-menus-053'
OUT=NEW/'stage/games/pokemon_monomyth/hud/native/party'
SHA='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'

def module(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
GBA=module('monomyth_party_gba',ROOT/'Scripts/render_gba_menu_capture.py')
TEXT=module('monomyth_party_text',ROOT/'Scripts/Extract-Unbound-Localization.py')
DEC=module('monomyth_party_decoder',ROOT/'Scripts/Monomyth-Native-Decode.py')

def u16(b,p):return struct.unpack_from('<H',b,p)[0]
def u32(b,p):return struct.unpack_from('<I',b,p)[0]
def palette(b,offset=0,n=256,transparent=False):
 out=[]
 for i in range(n):
  c=u16(b,offset+i*2);out.append(((c&31)*255//31,((c>>5)&31)*2*255//63,((c>>10)&31)*255//31,0 if transparent and i==0 else 255))
 return out

def text(rom,at,limit=2048):
 result=[];pos=0
 while pos<limit:
  c=rom[at+pos];pos+=1
  if c==255:break
  if c==254:result.append('\n');continue
  if c==252:
   command=rom[at+pos];pos+=1
   pos+={1:1,2:1,3:1,4:3,5:1,6:1,8:1,11:2,12:1,13:1,14:1,16:2,17:1,18:1,19:1,20:1}.get(command,0);continue
  if c==253:pos+=1;continue
  result.append(TEXT.CHARS.get(c,chr(0xe000+c)))
 return ''.join(result)

def ptrtext(rom,at):
 p=u32(rom,at)-0x08000000
 return text(rom,p) if 0<=p<len(rom) else ''

def lz(rom,at):
 if rom[at]!=16:raise ValueError('Original LZ header')
 size=int.from_bytes(rom[at+1:at+4],'little');p=at+4;out=bytearray()
 while len(out)<size:
  flags=rom[p];p+=1
  for bit in range(7,-1,-1):
   if len(out)>=size:break
   if flags&(1<<bit):
    a,b=rom[p:p+2];p+=2;distance=((a&15)<<8|b)+1
    if distance>len(out):raise ValueError('Invalid original LZ distance')
    for _ in range((a>>4)+3):out.append(out[-distance])
   else:out.append(rom[p]);p+=1
 return bytes(out[:size])

def tiled(raw,width,height,pal):
 im=Image.new('RGBA',(width,height));pix=[]
 for y in range(height):
  for x in range(width):
   off=((y//8)*(width//8)+x//8)*32+(y%8)*4+x%8//2;index=(raw[off]>>((x&1)*4))&15;pix.append(pal[index])
 im.putdata(pix);return im

def layers(prefix):
 io=Path(str(prefix)+'-io.bin').read_bytes();v=Path(str(prefix)+'-vram.bin').read_bytes();p=Path(str(prefix)+'-palette.bin').read_bytes();o=Path(str(prefix)+'-oam.bin').read_bytes()
 bg=[GBA.background(v,palette(p),u16(io,8+i*2),u16(io,0x10+i*4),u16(io,0x12+i*4))for i in range(4)]
 return bg,GBA.objects(v,o,palette(p,512)),v,p,o

def save(im,name):
 p=OUT/name;p.parent.mkdir(parents=True,exist_ok=True);im.save(p)

def blank_panel(im,box,egg=False):
 out=im.crop(box);w,h=out.size
 # Native bitmap text occupies these rectangles; the same native panel row
 # supplies its original fill. Labels, outlines and HP frame remain intact.
 for top,bottom,left,right in[(2,14,30,107),(25,37,11,106)]:
  for y in range(top,min(bottom,h-2)):
   for x in range(left,min(right,w-2)):out.putpixel((x,y),out.getpixel((29,y)))
 for y in range(18,21):
  for x in range(48,104):out.putpixel((x,y),[(82,80,82,255),(115,113,115,255),(115,113,115,255)][y-18])
 return out

def native_icons(rom):
 from unicorn import UC_HOOK_MEM_WRITE,UC_HOOK_CODE
 d=DEC.NativeDecoder(rom);uc,r=d.uc,d.reg;uc.mem_map(0x04000000,0x1000);pending=[False]
 def dma(core,access,address,size,value,data):
  if address!=0x040000dc or not value&0x80000000:return
  src,dst=struct.unpack('<II',bytes(core.mem_read(0x040000d4,8)));unit=4 if value&0x04000000 else 2;count=(value&65535) or 65536
  raw=bytes(core.mem_read(src,unit))*count if(value>>23)&3==2 else bytes(core.mem_read(src,unit*count));core.mem_write(dst,raw);pending[0]=True
 def after(core,address,size,data):
  if pending[0]:value=u32(bytes(core.mem_read(0x040000dc,4)),0);core.mem_write(0x040000dc,struct.pack('<I',value&0x7fffffff));pending[0]=False
 uc.hook_add(UC_HOOK_MEM_WRITE,dma,begin=0x040000d4,end=0x040000df);uc.hook_add(UC_HOOK_CODE,after)
 checks=0
 for sid in range(406):
  index=rom[0x9dfba4+sid];assert index<6
  pal=palette(rom,0xdb0780+index*32,16,True)
  for frame in range(2):
   uc.mem_write(0x02000000,bytes(0x40000));uc.mem_write(0x03000000,d.iwram);uc.mem_write(0x10000000,bytes(0x10000))
   uc.reg_write(r.UC_ARM_REG_R0,u32(rom,0x9df54c+sid*4));uc.reg_write(r.UC_ARM_REG_R1,0x10000000);uc.reg_write(r.UC_ARM_REG_R2,frame);uc.reg_write(r.UC_ARM_REG_SP,0x03007d00);uc.reg_write(r.UC_ARM_REG_LR,0x0203f001)
   uc.emu_start(0x081c4284,0x0203f000,count=4000000)
   if uc.reg_read(r.UC_ARM_REG_PC)!=0x0203f000:raise ValueError('Native icon decoder did not return')
   raw=bytes(uc.mem_read(0x10000000,512));save(tiled(raw,32,32,pal),f'icons/{sid}-{frame}.png');checks+=1
 return checks

def main():
 rom=(BUILD/'rom/monomyth_v1_0.gba').read_bytes();assert hashlib.sha256(rom).hexdigest()==SHA
 OUT.mkdir(parents=True,exist_ok=True)
 old=BUILD/'native-party';oracle=NEW/'party-oracle'
 bg,ob,v,p,o=layers(oracle/'six-party');save(bg[1],'list-background.png')
 # Current highlighted panel and normal/fainted idle panels are original BG0.
 save(blank_panel(bg[0],(8,0,116,40)),'panel-selected.png')
 save(blank_panel(bg[0],(120,8,228,48)),'panel-idle.png')
 save(blank_panel(bg[0],(120,48,228,88)),'panel-fainted.png')
 selected,_,_,_,_=layers(oracle/'selected-3');save(blank_panel(selected[0],(120,48,228,88)),'panel-fainted-selected.png')
 egg,_,_,_,_=layers(oracle/'egg-selected');eggpanel=blank_panel(egg[0],(120,88,228,128),True);save(eggpanel,'panel-egg-selected.png')
 pairs={}
 chosen=blank_panel(bg[0],(8,0,116,40));idle=blank_panel(bg[0],(120,8,228,48))
 for y in range(40):
  for x in range(108):
   a=chosen.getpixel((x,y));b=idle.getpixel((x,y));pairs.setdefault(a,{});pairs[a][b]=pairs[a].get(b,0)+1
 mapping={a:max(b,key=b.get)for a,b in pairs.items()};eggpanel.putdata([mapping.get(c,c)for c in eggpanel.getdata()]);save(eggpanel,'panel-egg.png')
 # Empty outlines and the original prompt window are native background pixels.
 one,oneobj,_,_,_=layers(BUILD/'emulator/party-view/party')
 save(one[0].crop((120,8,228,48)),'panel-empty.png')
 prompt=one[2].crop((0,130,182,160));prompt.paste(prompt.getpixel((8,8)),(5,5,177,25));save(prompt,'prompt.png')
 cancel=ob[2].crop((182,132,214,160));save(cancel,'cancel-ball.png')
 # Original selection/cancel balls and held-item symbol are independent OBJ art.
 for name,tile,palbank,wh in[('ball-idle',2,1,(32,32)),('ball-selected',18,1,(32,32)),('held',0,0,(8,8))]:
  size=wh[0]*wh[1]//2;save(tiled(v[0x10000+tile*32:0x10000+tile*32+size],*wh,palette(p,512+palbank*32,16,True)),name+'.png')
 for n,name in enumerate(['poison','paralysis','sleep','freeze','burn','pokerus','fainted']):
  start=0x10000+(58+n*4)*32;save(tiled(v[start:start+128],32,8,palette(p,512+2*32,16,True)),'status-'+name+'.png')
 actions,_,_,_,_=layers(oracle/'six-actions')
 frame=actions[2].crop((144,80,240,160));frame.paste(frame.getpixel((8,8)),(5,5,91,75));save(frame,'actions.png')
 actionprompt=actions[2].crop((0,130,144,160));actionprompt.paste(actionprompt.getpixel((8,8)),(5,5,139,25));save(actionprompt,'action-prompt.png')
 # Native BG1 contains each tab's own labels and border; BG2 is its original pattern.
 for page in range(5):
  b,_,_,_,_=layers(old/f'captures/summary-{page}');save(b[2],'summary-pattern.png');save(b[1],f'summary-{page}.png')
 for page,name in[(2,'battle'),(3,'contest')]:
  cap=old/'controls/page2-a' if page==2 else old/'extra/contest-detail'
  b,ob,_,_,_=layers(cap);save(b[1],f'detail-{name}.png')
  if page==3:
   save(b[0].crop((191,80,199,88)),'appeal-heart.png');save(b[0].crop((191,104,199,112)),'jam-heart.png');save(b[0].crop((207,80,215,88)),'heart-empty.png')
  else:
   bv=Path(str(cap)+'-vram.bin').read_bytes();bp=Path(str(cap)+'-palette.bin').read_bytes();border=Image.new('RGBA',(176,16))
   for part in range(11):
    tile=612 if part==0 else 620 if part==10 else 616;border.alpha_composite(tiled(bv[0x10000+tile*32:0x10000+tile*32+128],16,16,palette(bp,512+6*32,16,True)),(part*16,0))
   save(border,'move-cursor.png')
   for category in range(3):
    off=0x10000+(636+category*8)*32;save(tiled(bv[off:off+256],32,16,palette(bp,512+6*32,16,True)),f'category-{category}.png')
 b,ob,_,_,_=layers(oracle/'egg-summary-0');save(b[1],'summary-egg.png')
 for ball in range(32):
  _,ballobj,_,_,_=layers(NEW/f'summary-oracle/ball-{ball}');save(ballobj[1].crop((132,30,148,46)),f'ball-{ball}.png')
 normal,_,_,_,_=layers(old/'captures/summary-2');save(normal[0].crop((124,20,136,36)),'pp-label.png')
 stats,_,_,_,_=layers(old/'captures/summary-1');save(stats[0].crop((172,16,240,24)),'summary-hp.png')
 exp=stats[0].crop((96,116,240,144))
 # Keep the original labels and bar frame, remove only changing numeric values.
 for box in[(112,2,144,16),(112,18,144,28)]:exp.paste((0,0,0,0),box)
 save(exp,'experience-labels.png')
 # Egg portrait is copied from its own native OBJ layer, never hidden species art.
 merged=Image.new('RGBA',(240,160))
 for layer in reversed(ob):merged.alpha_composite(layer)
 save(merged.crop((175,42,239,106)),'egg.png')
 # Every original type and Contest label uses its native palette bank mapping.
 raw=lz(rom,0xd6e048)
 assert len(raw)==6144
 for i in range(24):
  bank=rom[0xac66b0+i]-13;assert 0<=bank<3
  save(tiled(raw[i*256:(i+1)*256],32,16,palette(rom,0xd6ea80+bank*32,16,True)),f'types/{i}.png')
 ribbon_rows=[0,4,5,6]
 for row in ribbon_rows:
  b,objects,_,_,_=layers(NEW/f'summary-oracle/ribbon-row-{row}');start=max(0,row-3)*5
  for cell in range(20):
   index=start+cell
   if index>=32:break
   x=6+(cell%5)*32;y=18+(cell//5)*32;save(objects[2].crop((x,y,x+32,y+32)),f'ribbons/{index}.png')
  if row==0:
   save(b[1],'summary-ribbon-detail.png');save(objects[1].crop((6,18,38,50)),'ribbon-cursor.png')
 moves=[]
 for i in range(680):
  row=0x4f17e0+i*16;effect,category=rom[0x9fc760+i*8:0x9fc760+i*8+2];appeal,jam=rom[0x9fdca0+effect*4+1:0x9fdca0+effect*4+3]
  moves.append(dict(id=i,name=text(rom,0x4e9d23+i*13,13),power=rom[row+2],type=rom[row+3],accuracy=rom[row+4],pp=rom[row+5],category=rom[row+9],native=rom[row:row+16].hex(),description=ptrtext(rom,0xac02fc+(i-1)*4)if i else'',contest=category,appeal=appeal//10,jam=jam//10,contestEffect=effect,contestDescription=ptrtext(rom,0x9f4f90+effect*4)))
 species={str(i):dict(name=text(rom,0x4e8bbc+i*11,11),number=u16(rom,0x4f484a+(i-1)*2)if i else 0,type1=rom[0x4f6dbc+i*24+6],type2=rom[0x4f6dbc+i*24+7])for i in range(405)if i!=311}
 ribbons=[dict(name=ptrtext(rom,0xac2160+i*8),description=ptrtext(rom,0xac2160+i*8+4))for i in[ *range(1,21),0,*range(21,32)]]
 single_move=[]
 for item in range(32,144):
  pointer=u32(rom,0x4f50d0+(item-32)*4)-0x08000000
  if 0<=pointer<len(rom)-7 and rom[pointer+4]&0x10:single_move.append(item)
 metadata=dict(game='pokemon_monomyth',version='1.0',romSha256=SHA,width=240,height=160,iconCount=406,iconFrames=2,eggIcon=405,natures=[ptrtext(rom,0xac16f4+i*4)for i in range(25)],abilities=[dict(name=text(rom,0x4ee603+i*13,13),description=ptrtext(rom,0x4ef0c8+i*4))for i in range(212)],species=species,moves=moves,regions=[ptrtext(rom,0xa166ac+i*8+4)for i in range(206)],contestTypes=['Cool','Beauty','Cute','Smart','Tough'],ribbons=ribbons,singleMoveItems=single_move,eggStates=[text(rom,p)for p in[0xa9ee67,0xa9ee9e,0xa9eed1,0xa9eefb]],eggOrigins=[text(rom,p)for p in[0xa9f0f3,0xa9f124,0xa9f155,0xa9f1ae,0xa9f181]],sources=dict(iconTable='089DF54C',iconDecoder='081C4284',iconPaletteIndexes='089DFBA4',iconPalettes='08DB0780',typeGraphics='08D6E048',typePalettes='08D6EA80',naturePointers='08AC16F4',contestMoves='089FC760',contestEffects='089FDCA0',contestDescriptions='089F4F90'))
 (OUT/'metadata.json').write_text(json.dumps(metadata,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')
 count=native_icons(rom)
 manifest=dict(romSha256=SHA,icons=count,files=[])
 for path in sorted(OUT.rglob('*')):
  if path.is_file()and path.name!='manifest.json':manifest['files'].append(dict(path=path.relative_to(OUT).as_posix(),size=path.stat().st_size,sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
 (OUT/'manifest.json').write_text(json.dumps(manifest,separators=(',',':'))+'\n',encoding='utf-8')
 print('Extracted original Party assets:',len(manifest['files']),'files,',count,'native icon frames.')
if __name__=='__main__':main()