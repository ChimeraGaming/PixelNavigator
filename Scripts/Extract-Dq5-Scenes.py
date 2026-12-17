"""Decode original DQ5 EBTX uploads and inspect native FLSC scene packets."""
import struct,math,hashlib,json
import importlib.util
from pathlib import Path
_curve_spec=importlib.util.spec_from_file_location('dq5_native_curves',Path(__file__).with_name('dq5_native_curves.py'))
_curve_module=importlib.util.module_from_spec(_curve_spec)
_curve_spec.loader.exec_module(_curve_module)
NativeCurve=_curve_module.NativeCurve
from PIL import Image

def u32(b,p):return struct.unpack_from('<I',b,p)[0]
def chain(b, allow_truncated_script=False):
 n=u32(b,0)
 if not 0<n<256:raise ValueError('Not a chain')
 out=[]
 for i in range(n):
  p,z=struct.unpack_from('<II',b,16+i*8)
  if z:
   if p+z>len(b):
    last=not any(u32(b,16+j*8+4) for j in range(i+1,n))
    if not (allow_truncated_script and i==5 and last and p+16<=len(b) and b[p:p+4]==b'MSDA'):raise ValueError('Chain section bounds')
    z=len(b)-p
   out.append((i,b[p:p+z]))
 return out

def ebtx(b):
 if b[:4]!=b'EBTX':raise ValueError('Not EBTX')
 width,height=struct.unpack_from('<II',b,64);psm=u32(b,56);end=128+u32(b,52)*16
 if end>len(b):raise ValueError('EBTX GIF bounds')
 regs={};uploads=[];active=None;p=128
 while p<end:
  if p+16>end:raise ValueError('Truncated GIF tag')
  lo,hi=struct.unpack_from('<QQ',b,p);p+=16;n=lo&32767;mode=(lo>>58)&3;nr=(lo>>60)&15;nr=nr or 16
  size=n*16 if mode>=2 else n*nr*16 if mode==0 else ((n*nr*8+15)//16)*16
  data=b[p:p+size]
  if p+size>end:raise ValueError('GIF payload bounds')
  if mode==0:
   for j in range(n*nr):
    reg=(hi>>(4*(j%nr)))&15
    if reg!=14:raise ValueError('Unexpected packed GIF register')
    value,address=struct.unpack_from('<QQ',data,j*16);regs[address]=value
    if address==83 and value==0:
     bitblt=regs[80];rr=regs[82];active={'psm':(bitblt>>56)&63,'width':rr&4095,'height':(rr>>32)&4095,'data':bytearray()};uploads.append(active)
  elif mode==2:
   if active is None:raise ValueError('Image without transfer')
   active['data'].extend(data)
  else:raise ValueError('Unsupported EBTX GIF mode')
  p+=size
 first=uploads[0];assert first['width']==width and first['height']==height and first['psm']==psm
 if psm in (0,1):
  channels=4 if psm==0 else 3;needed=width*height*channels;raw=bytes(first['data'][:needed]);im=Image.frombytes('RGBA' if channels==4 else 'RGB',(width,height),raw).convert('RGBA')
  if channels==4:im.putalpha(im.getchannel('A').point(lambda a:min(255,a*2)))
 elif psm in (19,20):
  raw=first['data'];needed=width*height
  if psm==20:indices=bytearray(v for x in raw for v in (x&15,x>>4))[:needed]
  else:indices=raw[:needed]
  assert len(indices)==needed and len(uploads)>1
  pal=uploads[1];assert pal['psm'] in (0,2)
  colors=[]
  for i in range(256 if psm==19 else 16):
   j=(i&231)|((i&8)<<1)|((i&16)>>1) if psm==19 else i
   if pal['psm']==0:
    r,g,bb,a=pal['data'][j*4:j*4+4];colors.append((r,g,bb,min(255,a*2)))
   else:
    word=struct.unpack_from('<H',pal['data'],j*2)[0];colors.append(((word&31)*255//31,((word>>5)&31)*255//31,((word>>10)&31)*255//31,255 if word&32768 else 0))
  rgba=bytes(v for i in indices for v in colors[i]);im=Image.frombytes('RGBA',(width,height),rgba)
 else:raise ValueError('Unsupported PS2 pixel format '+str(psm))
 return im

def textures(tx):
 assert tx[:4]==b'TXPC';n=u32(tx,8);out={}
 for i in range(n):
  off=u32(tx,16+i*4);end=u32(tx,20+i*4) if i+1<n else len(tx);t=tx[off:end];name=t[4:48].split(b'\0')[0].decode('ascii').lower();out[name]=ebtx(t)
 return out


def string_records(table):
 n=u32(table,0);out=[]
 if n>65536 or 80+n*32>len(table):raise ValueError('String table bounds')
 for i in range(n):
  row=table[80+i*32:112+i*32];length=row[0]
  if length>27:raise ValueError('String length')
  out.append((row[1:1+length][::-1].decode('ascii'),u32(row,28)))
 return out

def strings(table):
 records=string_records(table);out={value:name for name,value in records}
 if len(out)!=len(records):raise ValueError('Duplicate native name ID')
 return out


def vif(data):
 p=0;out=[]
 while p+4<=len(data):
  word=u32(data,p);code=(word>>24)&127;count=(word>>16)&255;imm=word&65535;p+=4;amount=0
  if code>=96:
   components=((code>>2)&3)+1;bits=(32,16,8,5)[code&3];amount=((count or 256)*(components*bits if bits!=5 else 16)+31)//32*4
  elif code in (32,48):amount=16
  elif code in (80,81):amount=imm*16
  elif code==74:amount=(count or 256)*8
  elif code not in (0,1,2,3,4,5,6,7,16,17,19,20,21,23):raise ValueError('Unknown VIF code '+hex(code))
  if p+amount>len(data):raise ValueError('VIF payload bounds')
  if code>=96:out.append((code,count or 256,imm,data[p:p+amount]))
  p+=amount
 if p!=len(data):raise ValueError('Unaligned VIF packet')
 return out

def mesh_parts(mesh):
 import numpy as np
 if mesh[:4]!=b'FLMS':raise ValueError('Not FLMS')
 texture_count,count=struct.unpack_from('<HH',mesh,50);group_table=u32(mesh,68);texture_names=strings(mesh[u32(mesh,60):]);material_names=strings(mesh[u32(mesh,56):]);out=[]
 if texture_count!=len(texture_names) or count>len(material_names) or any(i not in material_names for i in range(count)):raise ValueError('Material/texture table count mismatch')
 for i in range(count):
  offset=u32(mesh,group_table+i*4);size=u32(mesh,offset);group=mesh[offset:offset+size]
  if len(group)!=size:raise ValueError('Group bounds')
  texture_id=struct.unpack_from('<i',group,4)[0]
  if texture_id < -1 or texture_id >= texture_count:raise ValueError('Material texture index')
  if group[16:48].split(b'\0')[0].decode('ascii')!=material_names[i]:raise ValueError('Material name binding')
  pieces=struct.unpack_from('<H',group,8)[0];p=256
  for piece in range(pieces):
   length,flags=struct.unpack_from('<II',group,p)
   if length<64 or p+length>len(group):raise ValueError('Piece bounds')
   auxiliary_count=flags>>16;dma=u32(group,p+8)
   if u32(group,p+12)!=48 or dma!=((48+auxiliary_count*8+15)&~15):raise ValueError('DMA table size mismatch '+str((mesh[8:40],i,p,length,hex(flags),dma,u32(group,p+12))))
   qwc=u32(group,p+dma)&65535;packet_end=p+dma+16+qwc*16
   if packet_end>p+length:raise ValueError('DMA QWC exceeds piece')
   if auxiliary_count==0 and packet_end!=p+length:raise ValueError('Unexpected static packet tail')
   auxiliary=[]
   for j in range(auxiliary_count):
    key,offset=struct.unpack_from('<II',group,p+48+j*8);tail=p+offset
    if tail<packet_end or tail+16>p+length:raise ValueError('Auxiliary DMA offset')
    tq=u32(group,tail)&65535;te=tail+16+tq*16
    if te>p+length:raise ValueError('Auxiliary DMA bounds')
    auxiliary.append((key,vif(group[tail+16:te])))
   uploads=vif(group[p+dma+16:packet_end]);attributes={}
   for code,num,imm,data in uploads:
    location=imm&1023
    if location in attributes:raise ValueError('Duplicate VIF attribute')
    attributes[location]=(code,num,data)
   expected={2:104,3:105,4:110,5:105}
   for location,code in expected.items():
    if location not in attributes or attributes[location][0]!=code:raise ValueError('Unsupported vertex layout')
   n=attributes[2][1]
   if any(attributes[location][1]!=n for location in expected):raise ValueError('Vertex attribute length mismatch')
   positions=np.frombuffer(attributes[2][2],dtype='<f4',count=n*3).reshape(n,3).copy();normals=np.frombuffer(attributes[3][2],dtype='<i2',count=n*3).reshape(n,3).copy();colors=np.frombuffer(attributes[4][2],dtype='u1',count=n*4).reshape(n,4).copy();uv=np.frombuffer(attributes[5][2],dtype='<i2',count=n*3).reshape(n,3).copy()
   if not np.isfinite(positions).all():raise ValueError('Nonfinite native vertex')
   triangles=[];strip_triangle=0
   for j in range(2,n):
    if int(uv[j,2])&2:strip_triangle=0;continue
    triangles.append((j-2,j-1,j) if strip_triangle%2==0 else (j-1,j-2,j));strip_triangle+=1
   out.append(dict(texture=texture_names[texture_id] if texture_id>=0 else None,material=material_names[i],materialId=i,textureId=texture_id,positions=positions,colors=colors,normals=normals,uv=uv[:,:2].astype('float32')/4096,flags=uv[:,2],triangles=triangles,auxiliary=auxiliary));p+=length
  if p!=len(group):raise ValueError('Group tail mismatch')
 return out

def scene_pose(scene, frame=0):
 import numpy as np
 off=u32(scene,88);mset=scene[off:]
 if mset[:4]!=b'MSET':raise ValueError('Not MSET')
 count=u32(mset,28);entries=u32(mset,52)
 if count!=1:raise ValueError('Multiple motions need selection')
 motion=mset[u32(mset,entries+4):]
 if motion[:2]!=b'MT':raise ValueError('Not motion')
 count=u32(motion,36);names=[name for name,value in string_records(motion[u32(motion,56):])];out={}
 for i in range(count):
  node,at,extra=struct.unpack_from('<III',motion,60+i*12);values=[]
  for channel in range(10):
   p=at+u32(motion,at+8+channel*4)
   values.append(NativeCurve(motion,p).value(frame))
  out[names[node]]=values
 return out

def scene_meshes(scene):
 if scene[:4]!=b'FLSC':raise ValueError('Not FLSC')
 count=u32(scene,64);table=u32(scene,68);names_at=u32(scene,76);out=[]
 for i in range(count):
  start=u32(scene,table+i*4);end=u32(scene,table+(i+1)*4) if i+1<count else u32(scene,88);name=scene[names_at+i*32:names_at+(i+1)*32].split(b'\0')[0].decode('ascii');out.append((name,scene[start:end]))
 return out


def scene_instances(data):
 if data[:4]!=b'FLSC':raise ValueError('Not FLSC')
 count=u32(data,64);instances=u32(data,72);table=u32(data,68);names=u32(data,76);out=[];seen=set()
 if not 0<count<=instances<=4096 or names+instances*32>len(data):raise ValueError('Native scene instance count')
 for i in range(instances):
  record=data[names+i*32:names+(i+1)*32];name=record[:26].split(b'\0')[0].decode('ascii');mesh=struct.unpack_from('<H',record,30)[0]
  if not name or name in seen or mesh>=count:raise ValueError('Native scene instance reference')
  seen.add(name);start=u32(data,table+mesh*4);end=u32(data,table+(mesh+1)*4) if mesh+1<count else u32(data,88)
  if start>=end or data[start:start+4]!=b'FLMS':raise ValueError('Native scene geometry bounds')
  out.append((name,data[start:end]))
 return out


def main():
 import argparse,re
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('native_root',type=Path);parser.add_argument('scene');parser.add_argument('output',type=Path);args=parser.parse_args()
 if not re.fullmatch(r'[a-zA-Z0-9_]+',args.scene):raise ValueError('Scene ID must be a native basename')
 base=args.native_root/'DATA/MAP';sections=chain((base/(args.scene+'.chaindata.lz')).read_bytes(),allow_truncated_script=True);tx=next(data for slot,data in sections if data[:4]==b'TXPC');args.output.mkdir(parents=True,exist_ok=True);images=textures(tx)
 for name,im in images.items():im.save(args.output/(name+'.png'))
 print('Decoded',len(images),'original EBTX textures. Native animation, camera and lighting comparison remains separate.')
if __name__=='__main__':main()
