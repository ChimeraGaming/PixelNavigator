"""Extract FFIII NES maps from the user's verified Chaos Rush translation.

Map layout, tileset, graphics and palette readers follow the native loaders at
3E:CBA4, 3E:CCBB, 3A:9267, 3E:DE5A and 3A:9091. No ROM bytes are changed.
"""
from pathlib import Path
import argparse, hashlib, json, struct, zipfile
from PIL import Image, ImageDraw
ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'build/ff3-nes-053'
EXPECTED='2eb010382d1e6a0bceb57bae15f54f99658ed998cd1ba6026d575b968dc2c630'
NES=[0x666666,0x002a88,0x1412a7,0x3b00a4,0x5c007e,0x6e0040,0x6c0600,0x561d00,0x333500,0x0b4800,0x005200,0x004f08,0x00404d,0x000000,0x000000,0x000000,0xadadad,0x155fd9,0x4240ff,0x7527fe,0xa01acc,0xb71e7b,0xb53120,0x994e00,0x6b6d00,0x388700,0x0c9300,0x008f32,0x007c8d,0x000000,0x000000,0x000000,0xfffeff,0x64b0ff,0x9290ff,0xc676ff,0xf36aff,0xfe6ecc,0xfe8170,0xea9e22,0xbcbe00,0x88d800,0x5ce430,0x45e082,0x48cdde,0x4f4f4f,0x000000,0x000000,0xfffeff,0xc0dfff,0xd3d2ff,0xe8c8ff,0xfbc2ff,0xfec4ea,0xfeccc5,0xf7d8a5,0xe4e594,0xcfef96,0xbdf4ab,0xb3f3cc,0xb5ebf2,0xb8b8b8,0x000000,0x000000]
def u16(b,a):return struct.unpack_from('<H',b,a)[0]
def digest(b):return hashlib.sha256(b).hexdigest()
def rle(b,at,size):
 out=bytearray();start=at
 while len(out)<size:
  c=b[at];at+=1
  if c&128:
   count=b[at] or 256;at+=1;out.extend([c&127]*count)
  else:out.append(c)
 if len(out)!=size:raise ValueError('RLE overrun at '+hex(start))
 return bytes(out),at-start

def decode_graphics(raw):
 out=[]
 for i in range(len(raw)//16):
  tile=raw[i*16:i*16+16]
  out.append([((tile[y]>>(7-x))&1)|(((tile[y+8]>>(7-x))&1)<<1) for y in range(8) for x in range(8)])
 return out

def tiles_image(graphics,tiles,pals,palette,world=False):
 glyphs=decode_graphics(graphics);out=Image.new('RGB',(16*16,8*16))
 for tid in range(128):
  a=tid if not world else tid%64
  bank=0 if not world or tid<64 else 256
  n=128 if not world else 64
  pal=pals[tid]&3
  for q in range(4):
   index=tiles[bank+a+q*n]
   if index>=len(glyphs):raise ValueError('Unloaded native glyph '+str(index))
   data=glyphs[index]
   for y in range(8):
    for x in range(8):
     c=data[y*8+x];color=NES[palette[0 if c==0 else pal*4+c]&63]
     out.putpixel(((tid%16)*16+(q&1)*8+x,(tid//16)*16+(q>>1)*8+y),((color>>16)&255,(color>>8)&255,color&255))
 return out

def main():
 p=argparse.ArgumentParser();p.add_argument('rom',type=Path);p.add_argument('--stage',type=Path,default=WORK/'atlas-stage');args=p.parse_args()
 raw=args.rom.read_bytes();assert digest(raw)==EXPECTED,'Use the verified Chaos Rush 1.3 build'
 b=raw[16:];assert len(b)==0x80000
 stage=args.stage.resolve();assert stage.is_relative_to(WORK.resolve());base=stage/'games/final_fantasy_iii_nes';base.mkdir(parents=True,exist_ok=True)
 preview=WORK/'atlas-preview';preview.mkdir(exist_ok=True)
 def emit(name,data):
  path=base/name;path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data);return name
 def compact(folder,data):return emit('maps/'+folder+'/'+digest(data)[:24]+'.bin',data)
 definition=json.loads((WORK/'atlas-research/ff3u-nes.json').read_bytes());names={int(k,0):v for k,v in definition['assembly']['mapProperties']['stringTable']['string'].items()}
 layouts=[];layoutspans=[]
 for n in range(256):
  offset=0x22000+u16(b,0x22000+n*2);layout,used=rle(b,offset,1024);layouts.append(layout);layoutspans.append([offset+16,used])
 maps=[];world1maps=[];skipped=[];unique_sources={};allchests=0
 for record in range(768):
  mid=record if record<512 else record-512;propsid=mid if record<512 else mid+256
  props=b[0x4000+propsid*16:0x4010+propsid*16];t=props[0]>>5;g=b[0xc00+mid];lid=b[0xa00+mid]
  if t>=7 or g>=48:
   skipped.append(mid);continue
  tiles=b[0x2380+t*512:0x2580+t*512];attrs=b[0x3180+t*128:0x3200+t*128];graphics=bytearray()
  for n,count in enumerate([26,8,8,14,8,16,16,16]):
   ptr=u16(b,0xe00+g*16+n*2);start=0x6000+ptr;graphics.extend(b[start:start+count*16]);assert start+count*16<=len(b)
  assert len(graphics)==1792;graphics.extend(b[0x1b700:0x1c000]);assert len(graphics)==4096
  palette=bytearray(b[0x1640:0x1650]);palette[0]=15
  for n in range(3):
   for c in range(3):palette[n*4+c+1]=b[0x1100+c*256+props[n+5]]
  palette[13:16]=bytes([0,2,48])
  layout=layouts[lid];treasureptr=0x20000+(u16(b,0x20000+props[14]*2)&0x1fff);treasures=b[treasureptr:treasureptr+16]
  chests=[];treasure_slot=0
  for at,tid in enumerate(layout):
   if 0x78<=tid<=0x7c:
    slot=treasure_slot;treasure_slot+=1
    if tid==0x7c and slot<16:
     item=b[0x3c00+(0x100 if mid>=256 or record>=512 else 0)+treasures[slot]]
     chests.append({'tileX':at%32,'tileY':at//32,'id':treasures[slot],'slot':slot,'itemId':item,'gil':bool(props[1]&32),'label':'Treasure chest'})
  source=b'F3BG'+struct.pack('<I',1)+tiles+attrs+graphics+palette
  data={'id':mid,'key':('m' if record<512 else 'm1-')+str(mid),'name':names.get(propsid,'Map '+str(propsid)),'width':512,'height':512,'layoutId':lid,'tilesetId':t,'graphicsId':g,'props':list(props),'layout':compact('layouts',layout),'source':compact('sources',source),'chests':chests}
  (maps if record<512 else world1maps).append(data);allchests+=len(chests)
  if record<512 and mid in [0,10,18,22,31,43,55,69,78,85,103,111,114,124,256,278,305]:
   sheet=tiles_image(graphics,tiles,attrs,palette);img=Image.new('RGB',(512,512))
   for at,tid in enumerate(layout):img.paste(sheet.crop((tid%16*16,tid//16*16,tid%16*16+16,tid//16*16+16)),(at%32*16,at//32*16))
   img.save(preview/(str(mid)+'.png'))
 worlds=[]
 for world in range(5):
  wi=[0,0,1,2,3][world];cells=bytearray()
  for y in range(256):
   start=0xc000+u16(b,0xd000+wi*512+y*2)+0x1000;line,used=rle(b,start,256);cells.extend(line)
  g=world//2;tiles=b[0:256]+b[0x100+g*256:0x200+g*256];attrs=b[0x400:0x440]+b[0x440+g*64:0x480+g*64];graphics=b[0x14c00:0x15400]+b[0x15400+g*2048:0x15c00+g*2048];palette=b[0x1640+g*16:0x1650+g*16]
  source=b'F3WG'+struct.pack('<I',1)+tiles+attrs+graphics+palette
  data={'id':world,'key':'w'+str(world),'name':['Floating Continent','Floating Continent','Flooded World','Surface World','Underwater'][world],'width':4096,'height':4096,'layout':compact('worlds',cells),'source':compact('sources',source),'chests':[]};worlds.append(data)
  sheet=tiles_image(graphics,tiles,attrs,palette,True);img=Image.new('RGB',(4096,4096))
  for at,tid in enumerate(cells):
   tid=tid if tid<128 else 0
   img.paste(sheet.crop((tid%16*16,tid//16*16,tid%16*16+16,tid//16*16+16)),(at%256*16,at//256*16))
  img.resize((1024,1024),Image.Resampling.NEAREST).save(preview/('world'+str(world)+'.png'))
 catalog={'schema':1,'game':'final_fantasy_iii_nes','sourceRom':{'sha256':EXPECTED,'raMD5':hashlib.md5(b).hexdigest(),'name':'Final Fantasy III (Japan) (En) (v1.3) (Chaos Rush)'},'maps':maps,'world1Maps':world1maps,'worlds':worlds,'rendering':{'source':'Original cartridge layouts, native tiles, native palettes','localSize':[32,32],'worldSize':[256,256]}}
 emit('maps/catalog.json',json.dumps(catalog,separators=(',',':')).encode())
 # Native quadrant/attribute tables and palette values used to validate live updates.
 emit('native/map-tables.bin',b[0x2380:0x3c00]+b[0x1640:0x16a0])
 stats={'sourceRom':catalog['sourceRom'],'mapCount':len(maps),'world1VariantCount':len(world1maps),'worldCount':len(worlds),'layoutCount':len(layouts),'chestReferences':allchests,'skippedInvalidProperties':skipped,'layoutSpans':layoutspans,'stagedFiles':len(list(base.rglob('*')))}
 (WORK/'atlas-verification.json').write_text(json.dumps(stats,indent=2))
 print(json.dumps({k:v for k,v in stats.items() if k not in ('layoutSpans','skippedInvalidProperties')},indent=2));assert digest(args.rom.read_bytes())==EXPECTED
if __name__=='__main__':main()
