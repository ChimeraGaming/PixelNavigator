"""Extract original ALFE maps and native sprite frames from a user-owned ROM."""
from pathlib import Path
from functools import lru_cache
import argparse, hashlib, json, struct, sys, zipfile
from PIL import Image
import numpy as np

parser=argparse.ArgumentParser()
parser.add_argument('rom')
args=parser.parse_args()
root=Path(__file__).resolve().parent.parent
rom=Path(args.rom).read_bytes()
if len(rom)!=0x800000 or rom[0xac:0xb0]!=b'ALFE' or hashlib.sha1(rom).hexdigest()!='18e0715dec419f3501c301511530d2edcd590f8b':
 raise ValueError('Expected the original USA revision 0 ALFE ROM')
def u32(at):return struct.unpack_from('<I',rom,at)[0]
def offset(ptr):
 if not 0x08000000<=ptr<0x08800000:raise ValueError('Invalid ROM pointer')
 return ptr-0x08000000

class Bits:
 def __init__(self,at):self.at=at;self.word=0;self.left=0
 def bit(self):
  if not self.left:self.word=u32(self.at);self.at+=4;self.left=32
  result=self.word>>31;self.word=(self.word<<1)&0xffffffff;self.left-=1;return result
 def bits(self,n):
  value=0
  for _ in range(n):value=value*2+self.bit()
  return value
 def gamma(self):
  value=1
  for _ in range(31):
   value=value*2+self.bit()
   if not self.bit():return value
  raise ValueError('Invalid gamma code')

def decompress(at,size,kind=1):
 reader=Bits(at);out=bytearray();db=8;lb=kind;base=0;last=1
 def append(value):
  if len(out)>=size:raise ValueError('Output overflow')
  out.append(value&255)
 def copy(distance,length):
  if not 1<=distance<=len(out) or len(out)+length>size:raise ValueError('Invalid copy')
  for _ in range(length):out.append(out[-distance])
 for operation in range(size*4+1024):
  if reader.bit():append(reader.bits(lb)+base)
  elif reader.bit():
   code=reader.gamma()
   if code==2:distance=last;length=reader.gamma()
   else:
    distance=reader.bits(db)+((code-3)<<db);last=distance;length=reader.gamma()
    length+=3 if distance>=65536 else 2 if distance>=14335 else 1 if distance>=639 else 4 if distance<=127 else 0
   copy(distance,length)
  elif not reader.bit():
   distance=reader.bits(7)
   if distance:last=distance;copy(distance,reader.bits(2)+2)
   else:
    code=reader.bits(2)
    if code==0:
     if len(out)!=size:raise ValueError('Incomplete output')
     return bytes(out)
    db=reader.bits(code+3)
  else:
   code=reader.bits(4)-1
   if code==0:append(0)
   elif code>0:copy(code,1)
   elif reader.bit():
    while True:
     for _ in range(256):append(reader.bits(8))
     if not reader.bit():break
   else:
    base=0;lb=reader.bit()+7
    if lb==7:base=reader.bits(8)
 raise ValueError('Unterminated stream')

@lru_cache(maxsize=8192)
def blob(ptr):
 at=offset(ptr);kind=u32(at);size=u32(at+4)
 if not 0<size<=0x40000 or kind not in [0,1,2]:raise ValueError('Invalid blob header')
 return rom[at+8:at+8+size] if kind==0 else decompress(at+8,size,kind)

def palette(at):
 result=[]
 for i in range(256):
  c=int.from_bytes(rom[at+i*2:at+i*2+2],'little')
  result.append(((c&31)*255//31,((c>>5)&31)*255//31,((c>>10)&31)*255//31,255 if i else 0))
 return result
bg=palette(0x1da4c8);obj=palette(0x1da6c8)
def tile_image(indices,colors,w=8,h=8,tiled=False):
 image=Image.new('RGBA',(w,h))
 if tiled:
  pixels=[colors[indices[((y//8)*(w//8)+x//8)*64+(y%8)*8+x%8]] for y in range(h) for x in range(w)]
 else:pixels=[colors[i] for i in indices]
 image.putdata(pixels);return image

game='dragon_ball_z_legacy_of_goku_ii'
stage=root/'build/issues/log2/extracted'
mapsdir=stage/'maps';mapsdir.mkdir(parents=True,exist_ok=True)
spritesdir=root/'Assets/app-assets/games'/game/'sprites';spritesdir.mkdir(parents=True,exist_ok=True)
all_frames={};unique={};shapes=[[(8,8),(16,16),(32,32),(64,64)],[(16,8),(32,8),(32,16),(64,32)],[(8,16),(8,32),(16,32),(32,64)]]
for at in range(0x30000,0x400000-12,4):
 x,y,w,h=struct.unpack_from('<bbBB',rom,at);a0,a1,ptr=struct.unpack_from('<HHI',rom,at+4)
 shape=a0>>14;size=a1>>14
 if not a0&0x2000 or shape>=3 or (w,h)!=shapes[shape][size] or not 0x08030000<=ptr<0x08400000:continue
 try:
  d=blob(ptr)
  if len(d)!=w*h:continue
 except (ValueError,struct.error,IndexError):continue
 image=tile_image(d,obj,w,h,True)
 if a1&0x1000:image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
 if a1&0x2000:image=image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
 digest=hashlib.sha256(image.tobytes()+bytes([w,h])).hexdigest()[:20]
 file=unique.get(digest)
 if file is None:
  file=f'sprites/frame_{at+0x08000000:08x}.png';image.save(spritesdir/Path(file).name);unique[digest]=file
 all_frames[f'{at+0x08000000:08x}']={'file':file,'x':x,'y':y,'width':w,'height':h,'graphics':f'{ptr:08x}'}
print(f'Sprites: {len(all_frames)} native frames, {len(unique)} unique images',flush=True)

# Scripted pickups use width, height, OAM attributes and a linear image blob.
# They are a separate native resource format from animated character frames.
pickups={}
for at in range(0,len(rom)-16,4):
 w,h,attrs,ptr=struct.unpack_from('<4I',rom,at);a0=attrs&65535;a1=attrs>>16
 shape=a0>>14;size=a1>>14
 if not a0&0x2000 or shape>=3 or (w,h)!=shapes[shape][size] or not 0x08000000<=ptr<0x08800000:continue
 try:
  d=blob(ptr)
  if len(d)!=w*h:continue
 except (ValueError,struct.error,IndexError):continue
 image=tile_image(d,obj,w,h)
 if a1&0x1000:image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
 if a1&0x2000:image=image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
 key=f'{at+0x08000000:08x}';file=f'sprites/pickup_{key}.png';image.save(spritesdir/Path(file).name)
 pickups[key]={'file':file,'x':0,'y':0,'width':w,'height':h,'graphics':f'{ptr:08x}','kind':'item'}
print(f'Pickup images: {len(pickups)} original resources',flush=True)

maps=[];errors=[];factories={};objects={};flightSignatures=set();flightCount=0
# Original arrow circles in the brown, blue and snow palettes, in both directions.
for record,descriptor in [(0x086a8414,0x086a8a1c),(0x085065a4,0x0850666c),(0x084f0540,0x084f090c),(0x084f0558,0x084f090c),(0x08531fc0,0x0853253c),(0x08531fd8,0x0853253c)]:
 a0,a1,a2=struct.unpack_from('<HHI',rom,offset(record)+16);w,h=shapes[a0>>14][a1>>14]
 data=blob(u32(offset(descriptor)+0x2c));start=(a2&1023)*32
 image=tile_image(data[start:start+w*h],obj,w,h,True)
 if a1&0x1000:image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
 if a1&0x2000:image=image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
 flightSignatures.add(hashlib.sha256(image.tobytes()).digest())
for ref in range(0x400000,len(rom)-4,4):
 if u32(ref)!=0x084df574:continue
 at=ref-0x4c
 try:
  bank=blob(u32(at+0x48))
  if len(bank)%2 or len(bank)>1800:raise ValueError('Invalid tile list')
  ids=[]
  for delta in struct.unpack('<'+'H'*(len(bank)//2),bank):ids.append((ids[-1]+delta+1 if ids else delta)&65535)
  gfx=b''.join(blob(u32(0x4df574+(idx>>8)*4))[(idx&255)*64:(idx&255)*64+64] for idx in ids)
  animations=[]
  for i in range(u32(at+0xc)):
   r=offset(u32(offset(u32(at+0x10))+i*4));count,n,dest=struct.unpack_from('<BBH',rom,r)
   data=decompress(offset(u32(r+4))+4,n*64)
   if dest*64+len(data)>len(gfx):gfx=gfx.ljust(dest*64+len(data),b'\0')
   gfx=gfx[:dest*64]+data+gfx[dest*64+len(data):]
   animations.append({'resource':f'{r+0x08000000:08x}','destination':dest,'tiles':n,'frames':count})
  layers=[]
  world=at==0x5c0814
  if world:
   # The Mode 7 renderer streams original 8-bit terrain chunks into a rolling
   # affine cache. Extract the complete terrain, rather than the sky plane.
   res=offset(u32(at+0x1c));cols,rows=rom[res+4:res+6]
   image=Image.new('RGBA',(cols*256,rows*256));cache={}
   for ch in range(cols*rows):
    data=blob(u32(res+8+ch*4))
    if len(data)!=1024:raise ValueError('Invalid world terrain chunk')
    for cell,idx in enumerate(data):
     if idx not in cache:cache[idx]=tile_image(gfx[idx*64:idx*64+64],[(r,g,b,255) for r,g,b,a in bg])
     image.paste(cache[idx],((ch%cols)*256+(cell%32)*8,(ch//cols)*256+(cell//32)*8))
   layers.append((2,image,0,0))
  for layer in range(4):
   if world:continue
   res=offset(u32(at+0x14+layer*4));factory=u32(res);factories[f'{factory:08x}']=factories.get(f'{factory:08x}',0)+1
   if factory!=0x080056a1:continue
   cols,rows=rom[res+20:res+22]
   if not 1<=cols<=32 or not 1<=rows<=32:raise ValueError('Invalid chunk dimensions')
   image=Image.new('RGBA',(cols*256,rows*256))
   cache={}
   for ch in range(cols*rows):
    ptr=u32(res+24+ch*4)
    if not ptr:continue
    d=blob(ptr)
    if len(d)!=2048:raise ValueError('Invalid map chunk')
    for cell,val in enumerate(struct.unpack('<1024H',d)):
     idx=val&1023
     if idx*64+64>len(gfx):raise ValueError(f'Tile {idx} missing from {len(gfx)//64} tiles')
     tile=cache.get(val)
     if tile is None:
      tile=tile_image(gfx[idx*64:idx*64+64],bg)
      if val&1024:tile=tile.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
      if val&2048:tile=tile.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
      cache[val]=tile
     image.alpha_composite(tile,((ch%cols)*256+(cell%32)*8,(ch//cols)*256+(cell//32)*8))
   # Native field scroll is (world * multiplier + translation) >> 10.
   # Each plane carries its own authored translation, including 64 pixels per BG.
   mx,my,tx,ty=struct.unpack_from('<4i',rom,res+4)
   left=-tx//1024;top=-ty//1024
   layers.append((layer,image,left,top))
  if not layers:raise ValueError('No field layers')
  placements=[];flightCircles=[];circleImages=[]
  objectCount=u32(at+0x24)
  if objectCount>1024:raise ValueError('Invalid object count')
  if objectCount:
   objectBase=offset(u32(at+0x28));objectGfx=blob(u32(at+0x2c))
   for i in range(objectCount):
    record=objectBase+i*24
    x1,y1,x2,y2,a0,a1,a2=struct.unpack_from('<4iHHI',rom,record)
    shape=a0>>14;size=a1>>14
    if not a0&0x2000 or shape>=3:continue
    w,h=shapes[shape][size];start=(a2&1023)*32
    if start+w*h>len(objectGfx):continue
    image=tile_image(objectGfx[start:start+w*h],obj,w,h,True)
    if a1&0x1000:image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    if a1&0x2000:image=image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
    key=f'{record+0x08000000:08x}';file=f'sprites/object_{key}.png';image.save(spritesdir/Path(file).name)
    objects[key]={'file':file,'x':0,'y':0,'width':w,'height':h}
    placement={'record':key,'x':x1,'y':y1,'width':x2-x1,'height':y2-y1}
    if hashlib.sha256(image.tobytes()).digest() in flightSignatures:
     placement['kind']='flightCircle';flightCircles.append(placement);circleImages.append((image,x1,y1));flightCount+=1
    placements.append(placement)
  worldLeft=min(x for _,im,x,y in layers);worldTop=min(y for _,im,x,y in layers)
  width=max(x+im.width for _,im,x,y in layers)-worldLeft;height=max(y+im.height for _,im,x,y in layers)-worldTop
  # GBA priority ties favor the lower BG number. A lighting mask blends only
  # with the nearest opaque layer selected as a second target by BLDCNT.
  blend=struct.unpack_from('<H',rom,at)[0];eva=min(16,rom[at+2]);evb=min(16,rom[at+3])
  pixels=np.zeros((height,width,4),dtype=np.uint8)
  raw=np.zeros((height,width,3),dtype=np.uint8);owner=np.full((height,width),-1,dtype=np.int8)
  for layer,im,x,y in sorted(layers,key=lambda item:(rom[at+4+item[0]]&3,item[0]),reverse=True):
   source=np.asarray(im);ys=slice(y-worldTop,y-worldTop+im.height);xs=slice(x-worldLeft,x-worldLeft+im.width)
   dest=pixels[ys,xs];prior=raw[ys,xs];ids=owner[ys,xs];mask=source[:,:,3]>0
   color=source[:,:,:3].copy()
   if ((blend>>6)&3)==1 and blend&(1<<layer):
    second=mask & (ids>=0) & (((blend>>(8+np.maximum(ids.astype(np.int32),0)))&1)!=0)
    top5=(source[:,:,:3].astype(np.uint16)*31+127)//255
    back5=(prior.astype(np.uint16)*31+127)//255
    merged=np.minimum(31,(top5*eva+back5*evb)//16)*255//31
    color[second]=merged[second].astype(np.uint8)
   dest[mask,:3]=color[mask];dest[mask,3]=255;prior[mask]=source[mask,:3];ids[mask]=layer
  combined=Image.fromarray(pixels)
  for image,x,y in circleImages:combined.alpha_composite(image,(x-worldLeft,y-worldTop))
  bounds=combined.getbbox()
  if bounds is None:raise ValueError('Empty map')
  filename=f'map_{at+0x08000000:08x}.png';combined.crop(bounds).save(mapsdir/filename)
  maps.append({'descriptor':f'{at+0x08000000:08x}','file':'maps/'+filename,'originX':bounds[0]+worldLeft,'originY':bounds[1]+worldTop,'width':bounds[2]-bounds[0],'height':bounds[3]-bounds[1],'blend':blend,'eva':eva,'evb':evb,'animations':animations,'objects':placements,'flightCircles':flightCircles,'worldMap':world})
 except (ValueError,struct.error,IndexError) as error:errors.append([f'{at+0x08000000:08x}',str(error)])
 if len(maps)%25==0:print('Maps:',len(maps),flush=True)
# Closed wooden and purple/gold chest art; open bases remain ordinary scenery.
# Match original pixels across placements rather than treating every interactive
# map object (chairs, switches, barriers) as loot.
chestSignatures={hashlib.sha256(Image.open(spritesdir/Path(objects[key]['file']).name).convert('RGBA').tobytes()).digest()
                 for key in ['08606070','08698a60']}
for art in objects.values():
 if hashlib.sha256(Image.open(spritesdir/Path(art['file']).name).convert('RGBA').tobytes()).digest() in chestSignatures:art['kind']='item'
catalog={'romCode':'ALFE','romSha1':hashlib.sha1(rom).hexdigest(),'maps':maps,'frameCount':len(all_frames)}
(spritesdir/'catalog.json').write_text(json.dumps({'romCode':'ALFE','frames':all_frames,'objects':objects,'pickups':pickups,'palette':[(a<<24)|(r<<16)|(g<<8)|b for r,g,b,a in obj]},separators=(',',':')))
(mapsdir/'catalog.json').write_text(json.dumps(catalog,separators=(',',':')))
(stage/'extraction-report.json').write_text(json.dumps({'maps':len(maps),'frames':len(all_frames),'uniqueSprites':len(unique),'objects':len(objects),'pickups':len(pickups),'flightCircles':flightCount,'factories':factories,'errors':errors},indent=2))
archive=root/'Maps/GBA/dragon_ball_z'/game/'usa-rev0'/f'{game}_maps_usa.zip';archive.parent.mkdir(parents=True,exist_ok=True)
with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED,9) as zipped:
 for file in sorted(mapsdir.glob('*')):zipped.write(file,file.relative_to(stage).as_posix())
groups=json.loads((root/'Scripts/bundled-maps.json').read_text())
groups=[g for g in groups if g['game']!=game]+[{'game':game,'archives':[archive.relative_to(root).as_posix()],'entries':[p.relative_to(stage).as_posix() for p in sorted(mapsdir.glob('*'))]}]
(root/'Scripts/bundled-maps.json').write_text(json.dumps(groups,separators=(',',':')))
print(json.dumps({'maps':len(maps),'sprites':len(all_frames),'uniqueSprites':len(unique),'errors':errors,'factories':factories}),flush=True)
