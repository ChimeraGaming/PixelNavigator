"""Preserve original indexed texture pixels for native DQ5 palette animation."""
from pathlib import Path
import argparse,importlib.util,struct,json,hashlib,re,zipfile
sp=importlib.util.spec_from_file_location('s',Path(__file__).with_name('Extract-Dq5-Scenes.py'));s=importlib.util.module_from_spec(sp);sp.loader.exec_module(s)
sha=lambda b:hashlib.sha256(b).hexdigest()
def indexed(data):
 psm=s.u32(data,56)
 if psm not in (19,20):return None
 width,height=struct.unpack_from('<II',data,64);end=128+s.u32(data,52)*16;p=128;uploads=[];regs={};active=None
 while p<end:
  lo,hi=struct.unpack_from('<QQ',data,p);p+=16;n=lo&32767;mode=lo>>58&3;nr=lo>>60&15;nr=nr or 16;size=n*16 if mode>=2 else n*nr*16 if mode==0 else ((n*nr*8+15)//16)*16;block=data[p:p+size];assert p+size<=end
  if mode==0:
   for j in range(n*nr):
    assert (hi>>(4*(j%nr)))&15==14;value,address=struct.unpack_from('<QQ',block,j*16);regs[address]=value
    if address==83 and value==0:active=bytearray();uploads.append(active)
  elif mode==2:assert active is not None;active.extend(block)
  else:raise ValueError('Unsupported native indexed GIF mode')
  p+=size
 assert p==end and len(uploads)>=2
 raw=uploads[0];pixels=bytes(v for b in raw for v in (b&15,b>>4))[:width*height] if psm==20 else bytes(raw[:width*height]);assert len(pixels)==width*height
 colors=16 if psm==20 else 256
 if psm==19:pixels=bytes((v&231)|((v&8)<<1)|((v&16)>>1) for v in pixels)
 output=b'DQ5P'+struct.pack('<IIII',1,width,height,colors)+pixels
 return output,width,height,colors

def main():
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('native',type=Path);ap.add_argument('catalog',type=Path);ap.add_argument('bindings',type=Path);ap.add_argument('output',type=Path);ap.add_argument('--proof',type=Path,required=True);a=ap.parse_args();catalog=json.loads(a.catalog.read_text());bindings=json.loads(a.bindings.read_text())['geometryInstanceNames'];cache={};chains={};files={};scenes={};materials=0;checks=0
 def textures(base):
  if base in cache:return cache[base]
  source=a.native/'files/DATA/MAP'/(base+'.chaindata.lz');tx=next(raw for slot,raw in s.chain(source.read_bytes(),allow_truncated_script=True) if raw[:4]==b'TXPC');lookup={};names=[];keys=[];palette={}
  for i in range(s.u32(tx,8)):
   start=s.u32(tx,16+i*4);end=s.u32(tx,20+i*4) if i+1<s.u32(tx,8) else len(tx);data=tx[start:end];name=data[4:48].split(b'\0')[0].decode().lower();image=s.ebtx(data);key=sha(struct.pack('<II',*image.size)+image.tobytes());assert key in catalog['textures']
   names.append(name);keys.append(key);lookup[name]=key;blob=indexed(data)
   if blob is not None:
    payload,w,h,n=blob;ident=sha(payload);files.setdefault(ident,payload);palette[name]=[key,ident,w,h,n]
  for i,name in enumerate(names):
   stem=Path(name).stem
   if stem not in lookup and len({keys[j]for j,x in enumerate(names) if Path(x).stem==stem})==1:lookup[stem]=keys[i]
  cache[base]=(lookup,names,keys,palette);return cache[base]
 for row in catalog['scenes']:
  ident=row['scene'];baseid,slot=ident.rsplit('_secondary_',1) if '_secondary_' in ident else (ident,'0');slot=int(slot);base=row.get('sourceBase',baseid.rsplit('_',1)[0]);lookup,names,keys,palettes=textures(base)
  if baseid not in chains:chains[baseid]=dict(s.chain((a.native/'files/DATA/MAP'/(baseid+'.chaindata.lz')).read_bytes(),allow_truncated_script=True))
  raw=chains[baseid][slot];meshes=s.scene_instances(raw) if slot or baseid=='mcout2_0' else s.scene_meshes(raw);selected={}
  for mi,(_,mesh) in enumerate(meshes):
   records=s.string_records(mesh[s.u32(mesh,60):]);bound={}
   for ti in range(struct.unpack_from('<H',mesh,50)[0]):
    ordinal,image=struct.unpack_from('<HH',mesh,s.u32(mesh,72)+ti*4);requested=records[ordinal][0].lower();token=requested if requested in lookup else re.sub(r'_\d+$','',requested)
    key=lookup.get(token)
    if key is None and image<len(keys) and Path(names[image]).stem==token:key=keys[image]
    assert key is not None
    # Preserve the exact native image binding, including identical-looking palettes with different pixel indices.
    options=[name for name in names if keys[names.index(name)]==key and (name==requested or Path(name).stem==token)]
    if image<len(names) and keys[image]==key and Path(names[image]).stem==token:source=names[image]
    elif len(options)==1:source=options[0]
    else:assert options and len({str(palettes.get(n))for n in options})==1;source=options[0]
    if source in palettes:bound[records[ordinal][1]]=palettes[source]
   values={}
   for gi in range(struct.unpack_from('<H',mesh,52)[0]):
    at=s.u32(mesh,s.u32(mesh,68)+gi*4);texture=struct.unpack_from('<i',mesh,at+4)[0];name=mesh[at+16:at+48].split(b'\0')[0].decode()
    if texture in bound:values[name]=bound[texture];materials+=1
   if values:selected[bindings[ident][mi]]=values
  payload=(json.dumps(selected,separators=(',',':'))+'\n').encode();key=sha(payload);scenes[ident]=key;(a.output/'bindings').mkdir(parents=True,exist_ok=True);(a.output/'bindings'/(key+'.json')).write_bytes(payload)
 (a.output/'pixels').mkdir(exist_ok=True)
 for key,payload in files.items():(a.output/'pixels'/(key+'.dq5p')).write_bytes(payload)
 (a.output/'catalog-r14.json').write_text(json.dumps({'version':1,'scenes':scenes},separators=(',',':'))+'\n');report={'passed':True,'scenes':len(scenes),'nativeBaseTexturePacks':len(cache),'indexedPixelFiles':len(files),'indexedNativeMaterials':materials,'pixelBytes':sum(len(b)-20 for b in files.values()),'newImageArt':False,'originalPngChanged':False,'method':'Original EBTX GIF indexed uploads retained with exact PSMT8 CLUT-address permutation or PSMT4 indices. All flattened PNG identities checked against the existing native catalog.'};a.proof.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
if __name__=='__main__':main()
