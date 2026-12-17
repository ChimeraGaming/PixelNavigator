"""Preserve original field VRAM-copy frames and their native texture bindings."""
from pathlib import Path
import struct,json,hashlib,importlib.util,io,zlib
import numpy as np
ROOT=Path(__file__).resolve().parents[1];WORK=ROOT/'build/dq4-ps1-053';OUT=ROOT/'build/no-preview-053/dq4/texture-cycle-stage'
spec=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Extract-Dq4-Native.py');native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)
def main():
 catalog={};counts={'scenes':0,'cycles':0,'frames':0,'bindings':0,'frameBytes':0};fxRoot=ROOT/'build/no-preview-053/dq4/indexed-page-stage';fx=json.loads((fxRoot/'maps/animated_fields/catalog.json').read_text())
 for job in json.loads((WORK/'geometry-jobs.json').read_text()):
  b=Path(job['source']).read_bytes();models,textures,palettes,instances,sections,boards=native.models(b,True);s=sections[8]
  if not s or not native.u32(b,s):continue
  raw=np.zeros((256,len(textures)*128),np.uint8);provided=np.zeros(raw.shape,bool)
  for ti,t in enumerate(textures):height,width=t['bytes'].shape;raw[:height,ti*128:ti*128+width]=t['bytes'];provided[:height,ti*128:ti*128+width]=True
  cycles=[]
  for index in range(native.u32(b,s)):
   flags=native.u32(b,s+4+index*4);offset=(flags&0x3fffffff)*4;at=s+offset;x,y,w,h,n,f=struct.unpack_from('<6H',b,at);assert flags&0x80000000==0 and f==0 and provided[y:y+h,x*2:(x+w)*2].all();frames=[]
   for phase in range(n):
    sx,sy,duration,ff=struct.unpack_from('<4H',b,at+12+phase*8);assert ff==0 and provided[sy:sy+h,sx*2:(sx+w)*2].all();image=raw[sy:sy+h,sx*2:(sx+w)*2].tobytes();assert len(image)==w*h*2
    if phase==0:assert image==raw[y:y+h,x*2:(x+w)*2].tobytes()
    frames.append((duration,image));counts['frames']+=1;counts['frameBytes']+=len(image)
   cycles.append((index,offset,x*2,y,w*2,h,frames))
  required={};bindings=[];seen={}
  for o in instances:
   kind=(o['flags']>>9)&7
   if not o['flags']&1 or kind not in(0,1):continue
   for poly in(models if kind==0 else boards)[o['model']]:
    if poly['uv']is not None:
     ti=poly['texture']&63;depth=(poly['texture']>>6)&3;required[(ti,depth)]=max(required.get((ti,depth),0),float(poly['uv'][:,0].max()))
  for o in instances:
   kind=(o['flags']>>9)&7
   if not o['flags']&1 or kind not in(0,1):continue
   for poly in(models if kind==0 else boards)[o['model']]:
    if poly['uv']is None:continue
    ti=poly['texture']&63;pi=poly['palette']&0x7fff;depth=(poly['texture']>>6)&3
    if ti>=len(textures)or pi>=len(palettes):continue
    key=(ti,pi,depth)
    if key not in seen:
     seen[key]=len(seen);page=native.indexed_page(textures,ti,depth,required[(ti,depth)]);height,width=page.shape;bindings.append((str(seen[key]),ti,depth,width,height,palettes[pi].tobytes()))
  if job['key']in fx['scenes']:
   record=fx['scenes'][job['key']];defs=json.loads((fxRoot/record['file']).read_text())['models'];directory=native.table(b,sections[3],65535);fxSeen={}
   for model,row in defs.items():
    at=directory[int(model)];_,_,clut,tpage=struct.unpack_from('<4H',b,at);ti=tpage&63;pi=clut&0x7fff;depth=(tpage>>6)&3;image=fx['textures'][row['texture']];binding=(ti,depth,image['width'],image['height'],palettes[pi].tobytes());name='f'+row['texture']
    if name in fxSeen:assert fxSeen[name]==binding
    else:fxSeen[name]=binding;bindings.append((name,*binding))
  # Only pages intersecting an original destination need update metadata.
  bindings=[r for r in bindings if any(min(r[1]*128+r[3]//(2 if r[2]==0 else 1),x+w)>max(r[1]*128,x)and min(r[4],y+h)>y for _,_,x,y,w,h,_ in cycles)]
  out=io.BytesIO();out.write(b'DQ4CYC01');out.write(struct.pack('>II',len(bindings),len(cycles)))
  for name,ti,depth,width,height,palette in bindings:
   name=name.encode('ascii');out.write(struct.pack('>I',len(name))+name);out.write(struct.pack('>5I',ti*128,depth,width,height,len(palette)));out.write(palette)
  for index,offset,x,y,w,h,frames in cycles:
   out.write(struct.pack('>7I',index,offset,x,y,w,h,len(frames)))
   for duration,pixels in frames:out.write(struct.pack('>I',duration));out.write(pixels)
  data=zlib.compress(out.getvalue(),9);signature=hashlib.sha256(data).hexdigest();path=OUT/'maps/texture_cycles'/f'{signature}.dq4cycles';path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data);catalog[job['key']]={'file':path.relative_to(OUT).as_posix(),'sha256':signature,'cycles':len(cycles),'bindings':len(bindings),'nativeMapId':job['mapId']};counts['scenes']+=1;counts['cycles']+=len(cycles);counts['bindings']+=len(bindings)
 (OUT/'maps/texture_cycles/catalog-r7.json').write_text(json.dumps(catalog,separators=(',',':'))+'\n');report={'passed':True,**counts,'output':str(OUT),'allInitialFramesOriginal':True,'originalSourcePixelsRetained':True,'newNativeFramesInvented':0};(ROOT/'build/no-preview-053/dq4/texture-cycle-extraction.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
if __name__=='__main__':main()
