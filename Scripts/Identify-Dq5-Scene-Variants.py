"""Identify original map variants using normalized headers and unchanged native payload bytes."""
from pathlib import Path
import argparse,collections,hashlib,importlib.util,json,struct
import numpy as np
spec=importlib.util.spec_from_file_location('scene',Path(__file__).with_name('Extract-Dq5-Scenes.py'));s=importlib.util.module_from_spec(spec);spec.loader.exec_module(s)
def header(data,address=0):
 out=bytearray(data[:96])
 for at in [4,92]:struct.pack_into('<I',out,at,s.u32(out,at)&0x7fffffff)
 if address:
  for at in [40,68,76,84,88]:
   value=s.u32(out,at);struct.pack_into('<I',out,at,value-address if value else 0)
 return out.hex()
def stable_ranges(data):
 out=[]
 for mi in range(s.u32(data,64)):
  mesh=s.u32(data,s.u32(data,68)+mi*4)
  for gi in range(struct.unpack_from('<H',data,mesh+52)[0]):
   group=mesh+s.u32(data,mesh+s.u32(data,mesh+68)+gi*4);part=group+256
   for pi in range(struct.unpack_from('<H',data,group+8)[0]):
    length,flags=struct.unpack_from('<II',data,part);dma=part+s.u32(data,part+8);packets=[(dma+16,dma+16+(s.u32(data,dma)&65535)*16)]
    for extra in range(flags>>16):
     tail=part+s.u32(data,part+48+extra*8+4);packets.append((tail+16,tail+16+(s.u32(data,tail)&65535)*16))
    for pos,end in packets:
     while pos<end:
      word=s.u32(data,pos);code=(word>>24)&127;count=(word>>16)&255;imm=word&65535;pos+=4;amount=0
      if code>=96:
       components=((code>>2)&3)+1;bits=(32,16,8,5)[code&3];amount=((count or 256)*(components*bits if bits!=5 else 16)+31)//32*4;out.append((pos,amount))
      elif code in (32,48):amount=16
      elif code in (80,81):amount=imm*16
      elif code==74:amount=(count or 256)*8
      assert pos+amount<=end;pos+=amount
    part+=length
 light_at=s.u32(data,84);out.append((light_at,s.u32(data,80)*80))
 mset=s.u32(data,88);assert s.u32(data,mset+28)==1;motion=mset+s.u32(data,mset+s.u32(data,mset+52)+4)
 for i in range(s.u32(data,motion+36)):
  at=motion+s.u32(data,motion+60+i*12+4)
  for channel in range(10):
   start=at+s.u32(data,at+8+4*channel);out.append((start,s.NativeCurve(data,start).bytes))
 return out

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('maps',type=Path);p.add_argument('ram',type=Path);p.add_argument('--report',type=Path,required=True);a=p.parse_args();catalog_path=a.maps/'catalog.json';catalog=json.loads(catalog_path.read_text());base=a.native/'files/DATA/MAP';groups=collections.defaultdict(list);stairs=[];objects=0;source_bytes=0
 def source(name):return s.chain((base/(name+'.chaindata.lz')).read_bytes())[0][1]
 for row in catalog['scenes']:
  data=source(row['scene']);row['nativeIdentity']=header(data);groups[row['nativeIdentity']].append(row);poses=s.scene_pose(data);objects+=len(poses);source_bytes+=len(data)
  for name,pose in poses.items():
   if any(token in name.lower() for token in ['kaidan','kidan','hashigo','stair']):stairs.append(dict(scene=row['scene'],mesh=name,pose=pose))
  staged=(a.maps/row['file']).read_bytes();n=struct.unpack_from('<H',staged,12)[0];row['renderSha256']=hashlib.sha256(staged[:12]+staged[14+n:]).hexdigest()
 probes=[];equivalent=0
 for key,rows in groups.items():
  if len(rows)<2:continue
  classes={row['renderSha256'] for row in rows}
  if len(classes)==1:
   equivalent+=len(rows)-1;continue
  originals=[source(row['scene']) for row in rows];length=min(map(len,originals));common=np.ones(length,dtype=bool)
  for data in originals:
   mask=np.zeros(length,dtype=bool)
   for at,n in stable_ranges(data):mask[at:min(length,at+n)]=True
   common &= mask
  locations=set()
  for i in range(len(rows)):
   for j in range(i):
    if rows[i]['renderSha256']==rows[j]['renderSha256']:continue
    diff=np.flatnonzero((np.frombuffer(originals[i][:length],dtype='u1')!=np.frombuffer(originals[j][:length],dtype='u1'))&common)
    if len(diff)==0:raise ValueError('Native variant needs another stable probe: '+rows[i]['scene']+' '+rows[j]['scene'])
    at=int(diff[0]);locations.add(at)
  locations=sorted(locations)
  for row,data in zip(rows,originals):row['nativeProbes']=[dict(offset=at,hex=data[at:at+1].hex()) for at in locations]
  probes.append(dict(scenes=[row['scene'] for row in rows],offsets=locations))
 checks=0;stable_bytes=0
 for label in ['01','02','04','05','07','08']:
  ram=(a.ram/('field-ee-ram-'+label+'.bin')).read_bytes();address=s.u32(ram,0x72b694);key=header(ram[address:address+96],address);rows=groups[key];assert len(rows)==1;data=source(rows[0]['scene'])
  for at,n in stable_ranges(data):assert ram[address+at:address+at+n]==data[at:at+n],(label,at,n);checks+=1;stable_bytes+=n
 catalog_path.write_text(json.dumps(catalog,indent=2)+'\n');report=dict(passed=True,scenes=len(catalog['scenes']),nativeObjects=objects,stairObjects=len(stairs),stablePayloadChecks=checks,stableBytesCompared=stable_bytes,nativeVariantGroups=len(probes),equivalentDuplicates=equivalent,probes=probes,stairs=stairs,scope='Original scene headers and unchanged native payloads. Stair rotations use the shared transform proven against 46 actual matrices. Does not claim every staircase has been walked live.')
 a.report.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items() if k not in ['probes','stairs']},indent=2))
if __name__=='__main__':main()
