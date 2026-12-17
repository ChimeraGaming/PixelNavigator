"""Inspect original DQ5 SKMD meshes, native skin weights and bind transforms."""
from pathlib import Path
import argparse,hashlib,importlib.util,json,struct
import numpy as np
spec=importlib.util.spec_from_file_location('dq5_scene',Path(__file__).with_name('Extract-Dq5-Scenes.py'))
scene=importlib.util.module_from_spec(spec);spec.loader.exec_module(scene)

def model(data):
 if data[:4]!=b'SKMD':raise ValueError('Native SKMD required')
 bone_count=struct.unpack_from('<H',data,44)[0];mesh_count=struct.unpack_from('<H',data,42)[0]
 if not 0<bone_count<=256 or not 0<mesh_count<=64:raise ValueError('Native actor bounds')
 bindings=[];mesh_ids=[]
 for i in range(mesh_count):
  at=96+i*32
  if at+32>len(data):raise ValueError('Native rigid binding bounds')
  bone,mesh=struct.unpack_from('<HH',data,at+28)
  if bone>=bone_count or mesh>=mesh_count:raise ValueError('Native mesh instance bounds')
  bindings.append(bone);mesh_ids.append(mesh)
 bones=[]
 for i in range(bone_count):
  at=scene.u32(data,scene.u32(data,52)+i*4)
  if at+160>len(data):raise ValueError('Native bone record bounds')
  matrix=np.array(struct.unpack_from('<16f',data,at+48)).reshape(4,4,order='F')
  if not np.isfinite(matrix).all():raise ValueError('Nonfinite native bind matrix')
  bones.append(dict(name=data[at+112:at+144].split(b'\0')[0].decode('ascii'),bind=matrix,parent=struct.unpack_from('<i',data,at+148)[0]))
 txpc=data[scene.u32(data,60):];images=list(scene.textures(txpc).items());meshes=[]
 for mesh_index in range(mesh_count):
  at=scene.u32(data,scene.u32(data,56)+mesh_ids[mesh_index]*4);mesh=data[at:]
  if mesh[:4]!=b'MESH':raise ValueError('Native actor MESH required')
  groups_count=struct.unpack_from('<H',mesh,38)[0];material_records=scene.string_records(mesh[scene.u32(mesh,44):]);materials=dict((value,name) for name,value in material_records);texture_assignment={};texture_records=scene.string_records(mesh[scene.u32(mesh,48):])
  for i in range(struct.unpack_from('<H',mesh,40)[0]):
   ordinal,texture=struct.unpack_from('<HH',mesh,scene.u32(mesh,60)+i*4)
   if ordinal>=len(texture_records):raise ValueError('Actor texture ordinal')
   material=texture_records[ordinal][1]
   if material in texture_assignment or texture>=len(images):raise ValueError('Actor texture binding')
   texture_assignment[material]=texture
  groups=[]
  for i in range(groups_count):
   start=scene.u32(mesh,scene.u32(mesh,56)+i*4);group=mesh[start:]
   if group[:2]!=b'MT':raise ValueError('Native actor material tag')
   material_id,ordinal=struct.unpack_from('<HH',group,4)
   if material_id!=i or ordinal>=len(material_records) or material_records[ordinal][1]!=i:raise ValueError('Native material ordinal binding')
   part_count,palette_count=struct.unpack_from('<HH',group,16);palette_at=struct.unpack_from('<H',group,2)[0]
   palette=struct.unpack_from('<'+str(palette_count)+'H',group,palette_at)
   if any(b>=bone_count for b in palette):raise ValueError('Native bone palette index')
   pos=struct.unpack_from('<H',group,20)[0];parts=[]
   for part in range(part_count):
    if group[pos:pos+2]!=b'PM':raise ValueError('Native actor primitive tag '+repr((i,part,hex(pos),group[pos:pos+16].hex())))
    header=struct.unpack_from('<H',group,pos+2)[0];size=scene.u32(group,pos+4);dma=scene.u32(group,pos+8);aux_count=struct.unpack_from('<H',group,pos+12)[0]
    if header!=16 or dma!=((16+aux_count*8+15)&~15) or pos+dma+16>len(group):raise ValueError('Native actor primitive header')
    qwc=scene.u32(group,pos+dma)&65535;primary_end=dma+16+qwc*16;end=primary_end;aux=[]
    for extra in range(aux_count):
     key,offset=struct.unpack_from('<II',group,pos+16+extra*8)
     if offset<primary_end or pos+offset+16>len(group):raise ValueError('Native actor auxiliary offset')
     aux_end=offset+16+(scene.u32(group,pos+offset)&65535)*16
     if pos+aux_end>len(group):raise ValueError('Native actor auxiliary bounds')
     aux.append((key,scene.vif(group[pos+offset+16:pos+aux_end])));end=max(end,aux_end)
    if size==0 and part==part_count-1:size=end
    if size!=end or pos+size>len(group):raise ValueError('Native actor primitive length')
    uploads=scene.vif(group[pos+dma+16:pos+primary_end]);attributes={imm&1023:(code,n,payload) for code,n,imm,payload in uploads}
    required={3:0x68,4:0x69,5:0x6e,6:0x6d}
    if 7 not in attributes or 8 not in attributes:raise ValueError('Native skin influences absent')
    influences=((attributes[7][0]>>2)&3)+1
    if attributes[7][0] not in (0x61,0x65,0x69,0x6d) or attributes[8][0]!=attributes[7][0]+1:raise ValueError('Native skin influence encoding')
    if any(a not in attributes or attributes[a][0]!=code for a,code in required.items()):raise ValueError('Unsupported native skin layout '+repr((i,part,[(a,hex(c),n,len(v)) for a,(c,n,v) in attributes.items()])))
    count=attributes[3][1]
    if any(attributes[a][1]!=count for a in required):raise ValueError('Native skin attribute count')
    positions=np.frombuffer(attributes[3][2],dtype='<f4').reshape(count,3).copy();normals=np.frombuffer(attributes[4][2],dtype='<i2',count=count*3).reshape(count,3).copy();colors=np.frombuffer(attributes[5][2],dtype='u1').reshape(count,4).copy();uv=np.frombuffer(attributes[6][2],dtype='<i2').reshape(count,4).copy();weights=np.frombuffer(attributes[7][2],dtype='<i2',count=count*influences).reshape(count,influences).copy()/4096.;raw=np.frombuffer(attributes[8][2],dtype='u1',count=count*influences).reshape(count,influences).copy()
    if not np.isfinite(positions).all() or np.any(raw%4):raise ValueError('Native skin data')
    indices=raw//4;enabled=indices!=0
    enabled[:,0]=True
    if palette_count==0:
     if influences!=1 or np.any(raw) or np.max(abs(weights-1))>1/1024:raise ValueError('Unsupported native rigid packet')
    elif np.any(indices>palette_count) or np.max(abs(np.sum(weights*enabled,axis=1)-1))>1/1024:raise ValueError('Native skin weight sum or bone index')
    # Native palette slot zero is the mesh binding, followed by the material palette.
    mapped=np.full((count,influences),-1,dtype=np.int32)
    mapped[:,0]=bindings[mesh_index]
    for vertex in range(count):
     for influence in range(influences):
      if indices[vertex,influence]:mapped[vertex,influence]=palette[indices[vertex,influence]-1]
    triangles=[];phase=0
    for vertex in range(2,count):
     if int(uv[vertex,2])&2:phase=0;continue
     triangles.append((vertex-2,vertex-1,vertex) if phase%2==0 else (vertex-1,vertex-2,vertex));phase+=1
    parts.append(dict(auxiliary=aux,positions=positions,normals=normals,colors=colors,uv=uv[:,:2]/4096.,flags=uv[:,2],weights=weights,bones=mapped,triangles=np.array(triangles,dtype=np.int32)));pos+=size
   groups.append(dict(material=materials[i],texture=None if struct.unpack_from('<H',group,24)[0]==65535 else texture_assignment[struct.unpack_from('<H',group,24)[0]],palette=palette,parts=parts))
  meshes.append(dict(name=mesh[6:36].split(b'\0')[0].decode('ascii'),groups=groups))
 return dict(name=data[10:40].split(b'\0')[0].decode('ascii'),bones=bones,meshes=meshes,textures=images)

def skin(part,matrices):
 points=np.column_stack((part['positions'],np.ones(len(part['positions']))));out=np.zeros((len(points),3))
 for influence in range(part['bones'].shape[1]):
  mask=part['bones'][:,influence]>=0;ids=part['bones'][mask,influence]
  out[mask]+=np.einsum('nij,nj->ni',matrices[ids],points[mask])[:,:3]*part['weights'][mask,influence,None]
 if not np.isfinite(out).all():raise ValueError('Nonfinite native skin result')
 return out

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('--ram',type=Path);p.add_argument('--report',type=Path,required=True);a=p.parse_args();rows=[]
 for name,node in [('hero_child',0x9363a0),('papas',0x936630)]:
  source=a.native/'files/DATA/CHARACTER'/f'{name}.chaindata.lz';data=scene.chain(source.read_bytes())[0][1];parsed=model(data);vertices=triangles=0;pose_error=0;matrices=None
  if a.ram:
   ram=a.ram.read_bytes();bone_base=scene.u32(ram,node+0x1b8);live=[]
   for bone,entry in enumerate(parsed['bones']):
    ptr=bone_base+bone*416;world=np.array(struct.unpack_from('<16f',ram,ptr+256)).reshape(4,4,order='F');native=np.array(struct.unpack_from('<16f',ram,ptr+320)).reshape(4,4,order='F');pose_error=max(pose_error,float(np.max(abs(world@entry['bind']-native))));live.append(native)
   matrices=np.array(live)
   if pose_error>.001:raise ValueError('Native world/bind/skin transform mismatch')
  for mesh in parsed['meshes']:
   for group in mesh['groups']:
    for part in group['parts']:
     vertices+=len(part['positions']);triangles+=len(part['triangles'])
     if matrices is not None:skin(part,matrices)
  rows.append(dict(name=parsed['name'],bones=len(parsed['bones']),meshes=len(parsed['meshes']),vertices=vertices,triangles=triangles,textures=[n for n,im in parsed['textures']],sourceSha256=hashlib.sha256(source.read_bytes()).hexdigest(),maximumWorldBindSkinError=pose_error))
 report=dict(passed=True,actors=rows,scope='Original native skeleton, material and skin packets; live joint matrices independently match original bind transforms. Rendering and continuous sampling remain pending.')
 a.report.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
