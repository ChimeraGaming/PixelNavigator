"""Extract original Monomyth Bag artwork and item text for the native menu pack."""
from pathlib import Path
import hashlib,importlib.util,json,struct
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
ROM=ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba'
CAP=ROOT/'build/monomyth-053/native-bag'
OUT=ROOT/'build/monomyth-native-menus-053/stage/games/pokemon_monomyth/hud/native/bag'
SHA='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'
spec=importlib.util.spec_from_file_location('renderer',ROOT/'Scripts/render_gba_menu_capture.py');renderer=importlib.util.module_from_spec(spec);spec.loader.exec_module(renderer)
spec=importlib.util.spec_from_file_location('native_text',ROOT/'Scripts/Extract-Unbound-Localization.py');text=importlib.util.module_from_spec(spec);spec.loader.exec_module(text)

def colors(raw,offset=0):
 result=[]
 for i in range(256):
  v=struct.unpack_from('<H',raw,offset+i*2)[0]
  result.append(((v&31)*255//31,((v>>5)&31)*510//63,((v>>10)&31)*255//31,255))
 return result

def capture(name):
 base=CAP/name
 raw={key:Path(str(base)+'-'+key+'.bin').read_bytes()for key in['io','vram','palette','oam']}
 raw['reference']=Image.open(str(base)+'.png').convert('RGBA')
 raw['bg']=[]
 pal=colors(raw['palette'])
 for n in range(3):raw['bg'].append(renderer.background(raw['vram'],pal,renderer.word(raw['io'],8+n*2),renderer.word(raw['io'],16+n*4),renderer.word(raw['io'],18+n*4)))
 return raw

def object_image(capture,index):
 a,b,c=struct.unpack_from('<HHH',capture['oam'],index*8)
 shapes=(((8,8),(16,16),(32,32),(64,64)),((16,8),(32,8),(32,16),(64,32)),((8,16),(8,32),(16,32),(32,64)))
 width,height=shapes[a>>14][b>>14]
 if a&0x100:
  base=((b>>9)&31)*32;matrix=tuple(struct.unpack_from('<h',capture['oam'],base+n*8+6)[0]for n in range(4))
  if matrix!=(256,0,0,256):raise ValueError('Unexpected transformed Bag object')
 palette=colors(capture['palette'],512);image=Image.new('RGBA',(width,height));pixels=image.load()
 for y in range(height):
  for x in range(width):
   sx=width-1-x if b&0x1000 else x;sy=height-1-y if b&0x2000 else y
   at=0x10000+(c&1023)*32+(sy//8*(width//8)+sx//8)*32+(sy&7)*4+(sx&7)//2
   v=(capture['vram'][at]>>((sx&1)*4))&15
   if v:pixels[x,y]=palette[(c>>12)*16+v]
 return image

def decompress(rom,address):
 at=address-0x8000000
 if rom[at]!=0x10:raise ValueError('Expected native item LZ77')
 size=int.from_bytes(rom[at+1:at+4],'little');at+=4;out=bytearray()
 while len(out)<size:
  mask=rom[at];at+=1
  for bit in range(7,-1,-1):
   if len(out)>=size:break
   if mask&(1<<bit):
    x,y=rom[at:at+2];at+=2;length=(x>>4)+3;distance=((x&15)<<8|y)+1
    for _ in range(length):out.append(out[-distance])
   else:out.append(rom[at]);at+=1
 return bytes(out[:size])

def tile_image(raw,palette):
 result=Image.new('RGBA',(24,24));pixels=result.load()
 for y in range(24):
  for x in range(24):
   b=raw[(y//8*3+x//8)*32+(y&7)*4+(x&7)//2];v=(b>>((x&1)*4))&15
   if v:pixels[x,y]=palette[v]
 return result

def decode(raw):
 result=[];at=0
 while at<len(raw):
  b=raw[at];at+=1
  if b==255:break
  if b==254:result.append('\n')
  elif b==249:
   result.append(chr(0xe100+raw[at]));at+=1
  elif b in text.CHARS:result.append(text.CHARS[b])
  else:result.append(chr(0xe000+b))
 return ''.join(result)

def blank_panel(image,bounds,interior):
 image=image.crop(bounds);fill=image.getpixel((interior[0]+2,interior[1]+1))
 # Use an original flat window interior pixel, preserving its native borders.
 if fill[3]!=255:raise ValueError('Missing original menu interior')
 from PIL import ImageDraw
 ImageDraw.Draw(image).rectangle((interior[0],interior[1],interior[2]-1,interior[3]-1),fill=fill)
 return image

def glyph(rom,code,font,foreground=(0,0,0,255),shadow=(213,210,205,255)):
 base={0:0xacfc48,1:0xae8248,2:0xae0048,7:0xad7e48}[font]+code*64
 image=Image.new('RGBA',(16,16));p=image.load()
 for y in range(16):
  for x in range(16):
   at=base+((y//8)*2+x//8)*16+(y&7)*2
   v=(int.from_bytes(rom[at:at+2],'little')>>((7-(x&7))*2))&3
   if v in(1,2):p[x,y]=foreground if v==1 else shadow
 return image

def label(rom,image,value,x,top,font=7,foreground=(0,0,0,255),shadow=(213,210,205,255)):
 widths={0:0xad7c48,1:0xaf0248,2:0xae8048,7:0xadfe48};chars={v:k for k,v in text.CHARS.items()if len(v)==1};chars[' ']=0;left=x
 for c in value:
  if c=='\n':x=left;top+=16;continue
  code=ord(c)-0xe000 if 0xe000<=ord(c)<0xe200 else chars.get(c,0xac)
  image.alpha_composite(glyph(rom,code,font,foreground,shadow),(x,top));x+=rom[widths[font]+code]

def main():
 rom=ROM.read_bytes();assert hashlib.sha256(rom).hexdigest()==SHA
 OUT.mkdir(parents=True,exist_ok=True);(OUT/'icons').mkdir(exist_ok=True)
 paths=[]
 def save(name,image):image.save(OUT/name,optimize=True);paths.append(name)
 source=[]
 for pocket in range(8):
  c=capture('pocket-'+str(pocket));source.append(c)
  base=Image.new('RGBA',(240,160),colors(c['palette'])[0]);base.alpha_composite(c['bg'][2]);save('background-'+str(pocket)+'.png',base)
  save('title-'+str(pocket)+'.png',c['bg'][0].crop((28,8,100,24)))
  save('bag-'+str(pocket)+'.png',object_image(c,3))
 save('arrow-left.png',object_image(source[1],0));save('arrow-right.png',object_image(source[1],1));save('return.png',object_image(source[0],2));save('cursor.png',source[1]['bg'][0].crop((112,17,120,33)))
 context=capture('actions/medicine-action');save('cursor-inactive.png',context['bg'][0].crop((112,17,120,33)));save('context-cursor.png',context['bg'][1].crop((120,105,128,121)))
 registered=capture('register/registered');save('registered.png',registered['bg'][0].crop((191,16,215,32)))
 keyContext=capture('controlled/context-6');save('context-4.png',blank_panel(keyContext['bg'][1],(112,112,240,160),(8,8,127,41)))
 selected=capture('reorder/selected');line=Image.new('RGBA',(128,8))
 for n in range(8):line.alpha_composite(object_image(selected,n),(((selected['oam'][n*8+2]|selected['oam'][n*8+3]<<8)&511)-112,0))
 save('cursor-selected.png',line)
 for name,path,bounds,interior in [('context','actions/medicine-action',(112,96,240,160),(8,8,127,57)),('quantity','toss/quantity',(184,128,240,160),(8,8,55,25)),('confirm','toss/confirm',(184,112,240,160),(8,8,55,41))]:
  c=capture(path);save(name+'.png',blank_panel(c['bg'][1],bounds,interior))
 (OUT/'options').mkdir(exist_ok=True)
 for name,src,x,y in[('use','actions/medicine-action',128,105),('register','actions/medicine-action',184,105),('toss','actions/medicine-action',128,121),('give','actions/medicine-action',184,121),('free','actions/medicine-action',128,137),('cancel','actions/medicine-action',184,137),('deselect','register/registered-context',184,105),('check','controlled/context-5',128,105)]:
  native=capture(src);save('options/'+name+'.png',native['bg'][1].crop((x,y,x+56,y+16)))
 items={};palettePadding=bytes(480)
 for item in range(447):
  row=0x9f15cc+item*32;p=struct.unpack_from('<I',rom,row+28)[0]-0x8000000
  nativeName=decode(rom[row+6:row+20]);name='Pok\u00e9block Case'if item==330 else nativeName
  if 133<=item<=193:name=decode(rom[0x9f8f5c+item*28:0x9f8f5c+item*28+7])+' Berry'
  graphics,palette=struct.unpack_from('<II',rom,0xaafa00+item*8);raw=decompress(rom,graphics);pal=decompress(rom,palette)
  assert len(raw)==288 and len(pal)==32
  image=tile_image(raw,colors(pal+palettePadding));padded=Image.new('RGBA',(32,32));padded.alpha_composite(image,(0,0));save('icons/'+str(item)+'.png',padded)
  items[str(item)]={'name':name,'nativeName':nativeName,'description':decode(rom[p:p+512]),'pocket':rom[row+3]>>3,'type':rom[row+3]&7,'canGive':not bool(rom[row+3]&2),'canToss':item not in(1,411,412,413,445)}
 (OUT/'items.json').write_text(json.dumps(items,ensure_ascii=False,separators=(',',':')),encoding='utf8')
 # Reconstruct the actual untouched pocket fixtures using only exported art and glyphs.
 proofs=[]
 for pocket,c in enumerate(source):
  result=Image.open(OUT/('background-'+str(pocket)+'.png')).convert('RGBA')
  for name,xy in[('title-'+str(pocket)+'.png',(28,8)),('arrow-left.png',(21,8)),('arrow-right.png',(91,8)),('bag-'+str(pocket)+'.png',(36,34))]:result.alpha_composite(Image.open(OUT/name),xy)
  item=32 if pocket==1 else 4 if pocket==2 else None
  result.alpha_composite(Image.open(OUT/('icons/'+str(item)+'.png'if item else'return.png')),(8,72))
  result.alpha_composite(Image.open(OUT/'cursor.png'),(112,17))
  if item:
   label(rom,result,items[str(item)]['nativeName'],120,17);label(rom,result,'Close Bag',120,33)
   label(rom,result,chr(0xd7),217,17);label(rom,result,str(2 if item==32 else 6),226,17)
   label(rom,result,items[str(item)]['description'],3,105,1)
  else:label(rom,result,'Close Bag',120,17);label(rom,result,'Return to\nthe field.',3,105,1)
  different=sum(a!=b for a,b in zip(result.getdata(),c['reference'].getdata()))
  (CAP/'reconstruction').mkdir(exist_ok=True);result.save(CAP/'reconstruction'/('pocket-'+str(pocket)+'.png'))
  proofs.append({'pocket':pocket,'differentPixels':different})
 for folder in['berries','list','tm-details']:(OUT/folder).mkdir(exist_ok=True)
 for identifier in range(332,391):
  native=capture('controlled/item-'+str(identifier));save('list/'+str(identifier)+'.png',native['bg'][0].crop((120,16,233,32)))
  details=capture('controlled/item-'+str(identifier)+'-context');image=details['reference'].crop((0,104,105,156));save('tm-details/'+str(identifier)+'.png',image)
 for identifier in range(133,194):
  native=capture('controlled/item-'+str(identifier));save('list/'+str(identifier)+'.png',native['bg'][0].crop((120,16,208,32)))
 berryFolder=OUT/'berries'
 for berry in range(133,194):
  image=Image.open(CAP/'berries'/('berry-'+str(berry)+'.png')).convert('RGBA');assert image.size==(240,160);save('berries/'+str(berry)+'.png',image)
 assert all(v['differentPixels']==0 for v in proofs),proofs
 report={'sourceRomSha256':SHA,'schema':1,'pocketNames':['Items','Medicine','Pok\u00e9Balls','Battle Items','TMs & HMs','Berries','Key Items','Free Space'],'nativeContextArrays':[[0,2,1,3,14,4]]*4+[[0,2,3,4],[9,2,0,3,1,4],[0,2,15,4],[0,2,1,3,14,4]],'contextLabels':['Use','Toss','Register','Give','Cancel','Use','Check','Walk','Deselect','Check Tag','Confirm','Show','Give','Confirm','Free Space',''],'itemCount':447,'originalCaptures':8,'nativeListRows':120,'nativeTmDetailPanels':59,'nativeListFont':7,'nativeDescriptionFont':1,'nativeBerryTagCount':61,'berryTagProvenance':'Original callback081CFD39 in isolated transient selected-item fixture; no inventory/save changes','listRows':8,'nativeReconstruction':proofs}
 (OUT/'metadata.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8')
 print(json.dumps({'stage':str(OUT),'bytes':sum(p.stat().st_size for p in OUT.rglob('*')if p.is_file()),'files':len(list(OUT.rglob('*.png')))+2,'proofs':proofs}),flush=True)
if __name__=='__main__':main()
