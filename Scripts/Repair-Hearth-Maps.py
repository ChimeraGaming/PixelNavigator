"""Rebuild Hearth 0.1.22 maps from its own ROM and native decompressor.

Hearth uses 12-bit metatile IDs, a secondary set starting at 2048, and
three four-tile layers. It does not use the stock Emerald map encoding.
"""
import argparse,hashlib
from zipfile import ZipFile, ZIP_DEFLATED
from pathlib import Path
import sys,struct,importlib.util,json,io
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/hearth-menu-reference/python-libs'))
spec=importlib.util.spec_from_file_location('hearth_dex',str(ROOT/'Scripts/Repair-Hearth-Dex.py'));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
class MapDecoder(m.NativeDecoder):
 def decode(self,at):
  if at in self.cache:return self.cache[at]
  if self.rom[at]==0x10:
   from importlib.machinery import SourceFileLoader
   g=SourceFileLoader('hearth_map_lz',str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()
   self.cache[at]=g.decompress(self.rom,at);return self.cache[at]
  h=m.word(self.rom,at);size=((h>>4)&0x3fff)*4
  assert h&15 in range(1,7) and 0<size<=0x10000,(hex(at),h,size)
  reg,uc=self.reg,self.uc;self.heap=0x02020000
  uc.mem_write(0x02000000,bytes(0x40000));uc.mem_write(0x03000000,bytes(0x8000))
  uc.mem_write(0x03000000,self.rom[0x19511C0:0x19511C0+0x8A4]);uc.ctl_remove_cache(0x03000000,0x03008000)
  for k,v in [(reg.UC_ARM_REG_R0,at+0x08000000),(reg.UC_ARM_REG_R1,at+0x08000008),(reg.UC_ARM_REG_R2,0x02004000),(reg.UC_ARM_REG_SP,0x03007E00),(reg.UC_ARM_REG_LR,0x0203F001)]:uc.reg_write(k,v)
  uc.emu_start(0x080F45D1,0x0203F000,count=4000000)
  assert uc.reg_read(reg.UC_ARM_REG_PC)==0x0203F000
  self.cache[at]=bytes(uc.mem_read(0x02004000,size));return self.cache[at]
r=None;d=None
def ptr(at):return m.pointer(r,at)
def tile(word,tiles,colors):
 idx=word&1023; pal=word>>12;out=Image.new('RGBA',(8,8));ps=[]
 for y in range(8):
  for x in range(8):
   xx=7-x if word&1024 else x;yy=7-y if word&2048 else y
   off=idx*32+yy*4+xx//2
   v=tiles[off]>>(xx%2*4)&15 if off<len(tiles) else 0
   ps.append(colors[pal*16+v][:3]+(255 if v else 0,))
 out.putdata(ps);return out
def render(layout):
 w,h=struct.unpack_from('<II',r,layout);blocks=ptr(layout+12);a,b=ptr(layout+16),ptr(layout+20)
 # Native secondary tiles and palettes occupy fixed Emerald slots.
 tiles=bytearray(32768);primary=d.decode(ptr(a+4)) if r[a] else r[ptr(a+4):ptr(a+4)+16384];secondary=d.decode(ptr(b+4)) if r[b] else r[ptr(b+4):ptr(b+4)+16384];tiles[:len(primary)]=primary;tiles[512*32:512*32+len(secondary)]=secondary
 pal=bytearray(512);pal[:192]=r[ptr(a+8):ptr(a+8)+192];pal[192:416]=r[ptr(b+8)+192:ptr(b+8)+416]
 colors=[((v&31)*255//31,(v>>5&31)*255//31,(v>>10&31)*255//31,255) for v in struct.unpack('<256H',pal)]
 metaa,metab=ptr(a+12),ptr(b+12);out=Image.new('RGBA',(w*16,h*16),colors[1]);cache={}
 for y in range(h):
  for x in range(w):
   idx=m.half(r,blocks+2*(y*w+x))&4095
   if idx not in cache:
    at=metaa+idx*24 if idx<2048 else metab+(idx-2048)*24;im=Image.new('RGBA',(16,16),colors[1])
    for layer in range(3):
     for q in range(4):
      t=tile(m.half(r,at+layer*8+q*2),tiles,colors);im.alpha_composite(t,((q%2)*8,(q//2)*8))
    cache[idx]=im
   out.paste(cache[idx],(x*16,y*16))
 return out

def repair(rom_path,input_path,output_path):
 global r,d
 r=rom_path.read_bytes()
 if hashlib.md5(r).hexdigest()!=m.ROM_MD5:raise ValueError('Unverified Hearth ROM')
 if r[0x137EBE:0x137EC8]!=bytes.fromhex('80230004000c1b019842'):raise ValueError('Native metatile lookup changed')
 d=MapDecoder(r)
 replacements={};pictures={};records=[]
 with ZipFile(input_path) as z:
  aliases=json.loads(z.read('map_aliases.json'));logical=[n for n in aliases['aliases'] if n.startswith('maps/map_')]
  if len(logical)!=632:raise ValueError('Unexpected native map count')
  for i,name in enumerate(logical):
   bank,num=map(int,Path(name).stem.split('_')[1:]);group=ptr(0xF80200+bank*4);header=ptr(group+num*4);layout=ptr(header)
   w,h=struct.unpack_from('<II',r,layout)
   if not 1<=w<=512 or not 1<=h<=512:raise ValueError('Invalid native map dimensions')
   im=render(layout);buffer=io.BytesIO();im.save(buffer,format='PNG',optimize=True);data=buffer.getvalue();digest=hashlib.sha256(data).hexdigest();content='maps/content_'+digest+'.png'
   pictures[content]=data;aliases['aliases'][name]=content
   records.append({'path':name,'header':header,'layout':layout,'width':w,'height':h,'sha256':digest,'uniform':len(im.convert('RGB').getcolors(2) or [])==1})
   if (i+1)%100==0:print('Rebuilt Hearth maps %d / %d'%(i+1,len(logical)),flush=True)
  replacements.update(pictures);replacements['map_aliases.json']=json.dumps(aliases,separators=(',',':')).encode()
  report={'romMd5':m.ROM_MD5,'mapGroups':0xF80200,'maps':records,'metatileMask':4095,'secondaryMetatileStart':2048,'metatileBytes':24,'decompressor':0x080F45D1,'pictures':len(pictures)}
  replacements['maps/extraction_report.json']=json.dumps(report,indent=2).encode()
  temporary=output_path.with_suffix('.zip.tmp');untouched={}
  with ZipFile(temporary,'w',ZIP_DEFLATED,compresslevel=6) as out:
   for info in z.infolist():
    if info.filename=='map_aliases.json' or info.filename.startswith('maps/') and info.filename.endswith('.png'):continue
    data=z.read(info.filename);untouched[info.filename]=hashlib.sha256(data).hexdigest();out.writestr(info,data)
   for name,data in sorted(replacements.items()):out.writestr(name,data)
 with ZipFile(temporary) as z:
  for name,digest in untouched.items():
   if hashlib.sha256(z.read(name)).hexdigest()!=digest:raise ValueError('Unrelated asset changed')
  if z.testzip():raise ValueError('Output ZIP failed verification')
  for name in logical:Image.open(io.BytesIO(z.read(aliases['aliases'][name]))).load()
 temporary.replace(output_path)
 print(json.dumps({'maps':len(records),'pictures':len(pictures),'unchangedEntries':len(untouched),'uniformMaps':sum(x['uniform'] for x in records),'sha256':hashlib.sha256(output_path.read_bytes()).hexdigest()}),flush=True)
if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--rom',type=Path,required=True);parser.add_argument('--input',type=Path,required=True);parser.add_argument('--output',type=Path,required=True);args=parser.parse_args();repair(args.rom,args.input,args.output)
