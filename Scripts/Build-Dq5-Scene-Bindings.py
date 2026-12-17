"""Bind native FLSC geometry resources to their original MSET instances."""
from pathlib import Path
import argparse,importlib.util,json,struct,hashlib
spec=importlib.util.spec_from_file_location('scene',Path(__file__).with_name('Extract-Dq5-Scenes.py'));s=importlib.util.module_from_spec(spec);spec.loader.exec_module(s)
def names(data):
 mset=data[s.u32(data,88):];assert s.u32(mset,28)==1;motion=mset[s.u32(mset,s.u32(mset,52)+4):];records=s.string_records(motion[s.u32(motion,56):]);out=[]
 for i in range(s.u32(motion,36)):
  ordinal=s.u32(motion,60+i*12);assert ordinal<len(records);out.append(records[ordinal][0])
 fixed=[name for name,mesh in s.scene_meshes(data)];assert len(out)==len(fixed) and len(set(out))==len(out) and set(out)==set(fixed)
 return out,fixed

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('catalog',type=Path);p.add_argument('ram',type=Path);p.add_argument('output',type=Path);p.add_argument('--proof',type=Path,required=True);p.add_argument('--actor-catalog',default='actors/catalog.json');p.add_argument('--ship-hull-framing',action='store_true');a=p.parse_args();catalog=json.loads(a.catalog.read_text());bindings={};changed=[]
 for row in catalog['scenes']:
  data=s.chain((a.native/'files/DATA/MAP'/(row['scene']+'.chaindata.lz')).read_bytes())[0][1];ordered,fixed=names(data);bindings[row['scene']]=ordered
  if ordered!=fixed:changed.append(row['scene'])
 samples=[]
 for label in ['01','02','04','05','07','08','09']:
  ram=(a.ram/('field-ee-ram-'+label+'.bin')).read_bytes();root=s.u32(ram,0x72b694);ident=ram[root+8:root+36].split(b'\0')[0].decode();data=s.chain((a.native/'files/DATA/MAP'/(ident+'_0.chaindata.lz')).read_bytes())[0][1];ordered,fixed=names(data);ptrs=[s.u32(ram,s.u32(ram,root+68)+i*4) for i in range(s.u32(ram,root+64))];link=s.u32(ram,0x7100b4);count=0
  while link:
   owner=link-4
   if s.u32(ram,owner)==0x6ffd88:
    name_at=s.u32(ram,owner+0x1d8);actual=ram[name_at:name_at+32].split(b'\0')[0].decode();resource=ptrs.index(s.u32(ram,owner+0x1dc));assert ordered[resource]==actual,(label,resource,actual,ordered[resource]);samples.append(dict(capture=label,name=actual,resourceIndex=resource));count+=1
   link=s.u32(ram,owner+8)
  assert count==len(ordered)
 payload=dict(version=1,geometryInstanceNames=bindings)
 if a.ship_hull_framing:
  assert 'Frame' in bindings['snout_0'];payload['framingInstances']={'snout_0':['Frame']}
 assert a.actor_catalog.startswith('actors/') and '..' not in a.actor_catalog;payload['actorCatalog']=a.actor_catalog
 a.output.parent.mkdir(parents=True,exist_ok=True);assert not a.output.exists();a.output.write_text(json.dumps(payload,separators=(',',':'))+'\n');proof=dict(passed=True,scenes=len(bindings),correctedScenes=len(changed),nativeInstancesCompared=len(samples),changedScenes=changed,nativeSamples=samples,mappingSha256=hashlib.sha256(a.output.read_bytes()).hexdigest(),scope='Native MSET record order binds FLSC resource indices. Serialized FLSC instance-name order can differ. Seven real captures independently verify the binding, including ship masts and rigging.');a.proof.write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items() if k not in ['changedScenes','nativeSamples']},indent=2))
if __name__=='__main__':main()
