"""Stage DQ5 native scene meshes, authored curves and lossless texture images."""
import argparse,hashlib,importlib.util,json,re,struct
from pathlib import Path
from io import BytesIO
import numpy as np

spec=importlib.util.spec_from_file_location('dq5_scenes',Path(__file__).with_name('Extract-Dq5-Scenes.py'))
scene=importlib.util.module_from_spec(spec);spec.loader.exec_module(scene)

def sha(data):return hashlib.sha256(data).hexdigest()
def text(out,value):
 data=value.encode('utf-8')
 if len(data)>65535:raise ValueError('Native name too long')
 out.write(struct.pack('<H',len(data)));out.write(data)
def write(path,data):
 path.parent.mkdir(parents=True,exist_ok=True)
 if path.exists() and path.read_bytes()!=data:raise ValueError('Existing staged asset differs: '+str(path))
 if not path.exists():path.write_bytes(data)
def curves(fls):
 mset=fls[scene.u32(fls,88):];entries=scene.u32(mset,52)
 if scene.u32(mset,28)!=1:raise ValueError('Motion selection required')
 motion=mset[scene.u32(mset,entries+4):];names=[name for name,value in scene.string_records(motion[scene.u32(motion,56):])];out={}
 for i in range(scene.u32(motion,36)):
  node,at,unused=struct.unpack_from('<III',motion,60+i*12);parts=[]
  for channel in range(10):
   offset=at+scene.u32(motion,at+8+channel*4);curve=scene.NativeCurve(motion,offset);parts.append(motion[offset:offset+curve.bytes])
  out[names[node]]=parts
 return out

def build(native,output,selected,native_instances=False):
 manifest=json.loads((native/'manifest.json').read_text(encoding='utf-8'))
 if manifest['sourceSha256']!='e51796e3677f6b5b96a9f3c90159d8cc2cc54d0dc607ac1ce314bffc32d2ce02':raise ValueError('Wrong native archive')
 entries={e['name']:e for e in manifest['entries']};files=native/'files';checks=[]
 def source(name):
  data=(files/name).read_bytes();expected=entries[name]
  if sha(data)!=expected['sha256']:raise ValueError('Native source checksum: '+name)
  checks.append(dict(path=name,sha256=expected['sha256']));return data
 root=output/'games/dragon_quest_v_ps2/maps';catalog=[];pngs={};source_textures={};base_cache={};vertices=0;triangles=0;auxiliary=0
 for ident_index,selection in enumerate(selected):
  source_ident,slot=selection if isinstance(selection,tuple) else (selection,0)
  ident=source_ident if slot==0 else source_ident+'_secondary_'+str(slot)
  if ident_index%50==0:print('Native scenes staged',ident_index,'of',len(selected),flush=True)
  if not re.fullmatch(r'[a-z0-9_]+_[0-9]+',source_ident) or not 0<=slot<256:raise ValueError('Expected an original numbered scene and section')
  base=source_ident.rsplit('_',1)[0]
  if base not in base_cache:
   data=source('DATA/MAP/'+base+'.chaindata.lz');sections=scene.chain(data,allow_truncated_script=True);tx=next(b for i,b in sections if b[:4]==b'TXPC');images=scene.textures(tx);lookup={};stems={}
   for name,image in images.items():
    pixels=image.tobytes();key=sha(struct.pack('<II',image.width,image.height)+pixels);png=BytesIO();image.save(png,format='PNG',compress_level=9)
    write(root/'textures'/(key+'.png'),png.getvalue());pngs[key]=dict(width=image.width,height=image.height,rgbaSha256=sha(pixels),pngSha256=sha(png.getvalue()))
    full=name.lower();stem=Path(name).stem.lower();lookup[full]=key;stems.setdefault(stem,set()).add(key);source_textures[base+'/'+name]=key
   for stem,keys in stems.items():
    if stem not in lookup and len(keys)==1:lookup[stem]=next(iter(keys))
   for section_slot,section in sections:
    if section[:4]==b'TXPC':continue
    write(root/'native'/base/('slot-%d.bin'%section_slot),section)
   base_cache[base]=(lookup,[name.lower() for name in images],[lookup[name.lower()] for name in images])
  lookup,native_texture_names,native_texture_keys=base_cache[base];data=source('DATA/MAP/'+source_ident+'.chaindata.lz');fls=dict(scene.chain(data,allow_truncated_script=True))[slot];meshes=(scene.scene_instances(fls) if native_instances else scene.scene_meshes(fls));poses=curves(fls)
  if set(poses)!=set(n for n,b in meshes):raise ValueError('Native mesh pose binding')
  out=BytesIO();out.write(b'DQ5S'+struct.pack('<II',1,len(meshes)));text(out,ident);out.write(fls[48:64]);light_count=scene.u32(fls,80);light_at=scene.u32(fls,84)
  if light_count>4096 or light_at+light_count*80>len(fls):raise ValueError('Native light bounds')
  out.write(struct.pack('<I',light_count));out.write(fls[light_at:light_at+light_count*80]);scene_vertices=0;scene_triangles=0
  for name,mesh in meshes:
   texture_records=scene.string_records(mesh[scene.u32(mesh,60):]);texture_count=struct.unpack_from('<H',mesh,50)[0];bindings={}
   for texture_index in range(texture_count):
    ordinal,image=struct.unpack_from('<HH',mesh,scene.u32(mesh,72)+texture_index*4)
    if ordinal>=len(texture_records):raise ValueError('Native FLMS texture ordinal: '+ident+':'+name)
    requested=texture_records[ordinal][0].lower();token=requested if requested in lookup else re.sub(r'_\d+$','',requested)
    if token in lookup:key=lookup[token]
    elif image<len(native_texture_keys) and Path(native_texture_names[image]).stem.lower()==token:key=native_texture_keys[image]
    else:raise ValueError('Native texture binding unresolved: '+ident+':'+name+':'+requested)
    texture_id=texture_records[ordinal][1]
    if texture_id in bindings:raise ValueError('Duplicate native FLMS texture binding')
    bindings[texture_id]=key
   text(out,name)
   for curve in poses[name]:out.write(struct.pack('<I',len(curve)));out.write(curve)
   groups=scene.mesh_parts(mesh);out.write(struct.pack('<I',len(groups)))
   for group in groups:
    texture=group['texture'];key=''
    if texture is not None:
     key=bindings[group['textureId']]
    text(out,key);text(out,group['material']);count=len(group['positions']);indices=np.asarray(group['triangles'],dtype='<u2').reshape(-1);extra=group['auxiliary']
    out.write(struct.pack('<III',count,len(indices),len(extra)))
    vertex_data=np.empty(count,dtype=np.dtype([('position','<f4',(3,)),('normal','<i2',(3,)),('color','u1',(4,)),('uv','<i2',(3,))]))
    vertex_data['position']=group['positions'];vertex_data['normal']=group['normals'];vertex_data['color']=group['colors'];vertex_data['uv'][:,:2]=np.rint(group['uv']*4096).astype('<i2');vertex_data['uv'][:,2]=group['flags'];out.write(vertex_data.tobytes())
    out.write(indices.tobytes())
    for key_id,uploads in extra:
     out.write(struct.pack('<II',key_id,len(uploads)))
     for code,num,imm,payload in uploads:out.write(struct.pack('<IIII',code,num,imm,len(payload)));out.write(payload)
    scene_vertices+=count;scene_triangles+=len(indices)//3;auxiliary+=len(extra)
  payload=out.getvalue();write(root/'scenes'/(ident+'.dq5s'),payload);catalog.append(dict(scene=ident,nativeId=fls[8:36].split(b'\0')[0].decode('ascii'),sourceBase=base,file='scenes/'+ident+'.dq5s',sha256=sha(payload),bytes=len(payload),meshes=len(meshes),meshNames=[name for name,mesh in meshes],nativeHeader64=fls[:4].hex()+struct.pack('<I',scene.u32(fls,4)&0x7fffffff).hex()+fls[8:64].hex(),vertices=scene_vertices,triangles=scene_triangles));vertices+=scene_vertices;triangles+=scene_triangles
 doc=dict(format='DQ5S',version=1,gameId='dragon_quest_v_ps2',scenes=catalog,textures=pngs,originalTextureNames=source_textures,sourceFiles=checks,scope='Private native asset staging. Geometry, authored curves and texture pixels retain original data. Native camera, dynamic actors, lighting and blend-state comparison remain pending.')
 write(root/'catalog.json',(json.dumps(doc,indent=2)+'\n').encode('utf-8'))
 report=dict(passed=True,scenes=len(catalog),baseMaps=len(base_cache),uniqueTextures=len(pngs),vertices=vertices,triangles=triangles,auxiliaryPackets=auxiliary,stagedFiles=sum(p.is_file() for p in output.rglob('*')),stagedBytes=sum(p.stat().st_size for p in output.rglob('*') if p.is_file()),nativeSourcesVerified=len(checks),nativePixelsResampled=False,productionReady=False)
 print(json.dumps(report,indent=2));return report

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('output',type=Path);choose=p.add_mutually_exclusive_group(required=True);choose.add_argument('--scene',action='append');choose.add_argument('--all',action='store_true');p.add_argument('--report',type=Path,required=True);p.add_argument('--exclude-catalog',type=Path);p.add_argument('--native-instances',action='store_true');a=p.parse_args();selected=a.scene
 if a.all:
  selected=[]
  for file in sorted((a.native/'files/DATA/MAP').glob('*.chaindata.lz')):
   data=file.read_bytes()
   if len(data)<24 or not 0<scene.u32(data,0)<256:continue
   parts=scene.chain(data,allow_truncated_script=True);primary=next((raw for slot,raw in parts if slot==0),None)
   if primary is not None and primary[:4]==b'FLSC' and len(primary)>=96 and 0<scene.u32(primary,64)<10000:selected.append(file.name[:-len('.chaindata.lz')])
  if not selected:raise ValueError('No native mesh scenes')
  print('Staging',len(selected),'original scenes',flush=True)
 if a.exclude_catalog:
  known={row['scene'] for row in json.loads(a.exclude_catalog.read_text())['scenes']};selected=[name for name in selected if name not in known]
  print('Staging',len(selected),'previously omitted original primary scenes',flush=True)
 report=build(a.native,a.output,selected,a.native_instances);a.report.write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
if __name__=='__main__':main()
