"""Rebuild Elite Redux 2.65 beta 2 maps with its native 12-bit IDs.

The ROM uses two tile layers and secondary metatiles starting at 2048.
Keep every non-map asset unchanged.
"""
import argparse,hashlib,importlib.util,io,json,struct
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
from importlib.machinery import SourceFileLoader
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('map_tiles',ROOT/'Scripts/Repair-Hearth-Maps.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
ROM_MD5='5cfc389c1e6849dc7aa76093aa5c619e'
class LzDecoder:
 def __init__(self):self.cache={};self.lz=SourceFileLoader('elite_map_lz',str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()
 def decode(self,at):
  if at not in self.cache:self.cache[at]=self.lz.decompress(m.r,at)
  return self.cache[at]
def render(layout):
 r=m.r;w,h=struct.unpack_from('<II',r,layout);blocks=m.ptr(layout+12);a,b=m.ptr(layout+16),m.ptr(layout+20)
 tiles=bytearray(32768);primary=m.d.decode(m.ptr(a+4)) if r[a] else r[m.ptr(a+4):m.ptr(a+4)+16384];secondary=m.d.decode(m.ptr(b+4)) if r[b] else r[m.ptr(b+4):m.ptr(b+4)+16384]
 assert len(primary)<=16384 and len(secondary)<=16384
 tiles[:len(primary)]=primary;tiles[16384:16384+len(secondary)]=secondary
 pal=bytearray(512);pal[:192]=r[m.ptr(a+8):m.ptr(a+8)+192];pal[192:416]=r[m.ptr(b+8)+192:m.ptr(b+8)+416]
 colors=[((v&31)*255//31,(v>>5&31)*255//31,(v>>10&31)*255//31,255) for v in struct.unpack('<256H',pal)]
 metaa,metab=m.ptr(a+12),m.ptr(b+12);out=Image.new('RGBA',(w*16,h*16),colors[1]);cache={}
 for y in range(h):
  for x in range(w):
   idx=struct.unpack_from('<H',r,blocks+2*(y*w+x))[0]&4095
   if idx not in cache:
    at=metaa+idx*16 if idx<2048 else metab+(idx-2048)*16;im=Image.new('RGBA',(16,16),colors[1])
    for layer in range(2):
     for q in range(4):im.alpha_composite(m.tile(struct.unpack_from('<H',r,at+layer*8+q*2)[0],tiles,colors),((q%2)*8,(q//2)*8))
    cache[idx]=im
   out.paste(cache[idx],(x*16,y*16))
 return out
def repair(rom_path,input_path,output_path):
 m.r=rom_path.read_bytes();assert hashlib.md5(m.r).hexdigest()==ROM_MD5,'Unverified Elite Redux ROM'
 assert m.r[0x145E34:0x145E3E]==bytes.fromhex('80230004000c1b019842'),'Native metatile lookup changed'
 m.d=LzDecoder();pictures={};records=[];untouched={}
 with ZipFile(input_path) as z:
  aliases=json.loads(z.read('map_aliases.json'));logical=[n for n in aliases['aliases'] if n.startswith('maps/map_')];assert len(logical)==565
  for i,name in enumerate(logical):
   bank,num=map(int,Path(name).stem.split('_')[1:]);header=m.ptr(m.ptr(0x116DDC8+bank*4)+num*4);layout=m.ptr(header);w,h=struct.unpack_from('<II',m.r,layout);assert 1<=w<=512 and 1<=h<=512
   im=render(layout);buffer=io.BytesIO();im.save(buffer,format='PNG',optimize=True);data=buffer.getvalue();digest=hashlib.sha256(data).hexdigest();content='maps/content_'+digest+'.png';pictures[content]=data;aliases['aliases'][name]=content
   records.append({'path':name,'header':header,'layout':layout,'width':w,'height':h,'sha256':digest,'uniform':len(im.convert('RGB').getcolors(2) or [])==1})
   if (i+1)%100==0:print('Rebuilt Elite Redux maps %d / %d'%(i+1,len(logical)),flush=True)
  replacements=dict(pictures);replacements['map_aliases.json']=json.dumps(aliases,separators=(',',':')).encode();replacements['maps/extraction_report.json']=json.dumps({'romMd5':ROM_MD5,'mapGroups':0x116DDC8,'metatileMask':4095,'secondaryMetatileStart':2048,'metatileBytes':16,'pictures':len(pictures),'maps':records},indent=2).encode()
  output_path.parent.mkdir(parents=True,exist_ok=True);temporary=output_path.with_suffix('.zip.tmp')
  with ZipFile(temporary,'w',ZIP_DEFLATED,compresslevel=6) as out:
   for info in z.infolist():
    if info.filename=='map_aliases.json' or info.filename.startswith('maps/') and info.filename.endswith('.png'):continue
    data=z.read(info.filename);untouched[info.filename]=hashlib.sha256(data).hexdigest();out.writestr(info,data)
   for name,data in sorted(replacements.items()):out.writestr(name,data)
 with ZipFile(temporary) as z:
  for name,digest in untouched.items():assert hashlib.sha256(z.read(name)).hexdigest()==digest,'Unrelated asset changed'
  assert not z.testzip()
  for name in logical:Image.open(io.BytesIO(z.read(aliases['aliases'][name]))).load()
 temporary.replace(output_path);print(json.dumps({'maps':len(records),'pictures':len(pictures),'unchangedEntries':len(untouched),'sha256':hashlib.sha256(output_path.read_bytes()).hexdigest()}),flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--rom',type=Path,required=True);p.add_argument('--input',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args();repair(a.rom,a.input,a.output)
