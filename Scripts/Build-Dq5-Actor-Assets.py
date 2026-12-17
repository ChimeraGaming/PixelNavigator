"""Stage original DQ5 character skinning data and lossless native textures."""
from pathlib import Path
from io import BytesIO
import argparse,hashlib,importlib.util,json,struct
import numpy as np
spec=importlib.util.spec_from_file_location('actors',Path(__file__).with_name('Extract-Dq5-Actors.py'));actors=importlib.util.module_from_spec(spec);spec.loader.exec_module(actors)
def sha(data):return hashlib.sha256(data).hexdigest()
def text(out,value):
 data=value.encode('ascii');out.write(struct.pack('<H',len(data)));out.write(data)
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('maps',type=Path);a=p.parse_args();catalog=json.loads((a.maps/'catalog.json').read_text());models={}
 sources=[]
 for name in ['hero_child','papas','sailor','heishi','kamome']:
  source=a.native/'files/DATA/CHARACTER'/f'{name}.chaindata.lz';original=source.read_bytes();sources.append((name,source.name,original,actors.scene.chain(original)[0][1]))
 for base in ['snb1a','snf1a','snout']:
  source=a.native/'files/DATA/MAP'/f'{base}.chaindata.lz';original=source.read_bytes();sections=dict(actors.scene.chain(original));nested=dict(actors.scene.chain(sections[3]));
  for slot,chunk in nested.items():
   if slot==0:continue
   sections2=actors.scene.chain(chunk)
   if sections2[0][1][:4]!=b'SKMD':raise ValueError('Expected native map actor')
   data=sections2[0][1];name=data[10:40].split(b'\0')[0].decode('ascii');sources.append((base+'_'+name,source.name+':slot3:'+str(slot),original,data))
 seen={}
 for name,source_name,original,data in sources:
  model=actors.model(data)
  if model['name'] in seen:
   if seen[model['name']]!=sha(data):raise ValueError('Ambiguous native actor identity')
   continue
  seen[model['name']]=sha(data);keys=[]
  for native_name,image in model['textures']:
   rgba=image.tobytes();key=sha(struct.pack('<II',image.width,image.height)+rgba);out=BytesIO();image.save(out,format='PNG',compress_level=9);png=out.getvalue();target=a.maps/'textures'/f'{key}.png'
   if target.exists() and target.read_bytes()!=png:raise ValueError('Existing native texture differs')
   target.write_bytes(png);catalog['textures'][key]=dict(width=image.width,height=image.height,rgbaSha256=sha(rgba),pngSha256=sha(png));keys.append(key)
  parts=[dict(part,texture=g['texture']) for mesh in model['meshes'] for g in mesh['groups'] for part in g['parts']];out=BytesIO();out.write(b'DQ5A'+struct.pack('<II',1,len(model['bones'])));text(out,model['name']);out.write(struct.pack('<I',len(parts)))
  for part in parts:
   text(out,'' if part['texture'] is None else keys[part['texture']]);count=len(part['positions']);indices=np.asarray(part['triangles'],dtype='<u2').reshape(-1);out.write(struct.pack('<II',count,len(indices)))
   for i in range(count):
    out.write(struct.pack('<3f3h4B2h',*part['positions'][i],*part['normals'][i],*part['colors'][i],*np.rint(part['uv'][i]*4096).astype('<i2')))
    weights=[0]*4;bones=[-1]*4
    for j in range(part['bones'].shape[1]):weights[j]=int(round(part['weights'][i,j]*4096));bones[j]=int(part['bones'][i,j])
    out.write(struct.pack('<4h4h',*weights,*bones))
   out.write(indices.tobytes())
  payload=out.getvalue();path='actors/'+name+'.dq5a';target=a.maps/path;target.parent.mkdir(parents=True,exist_ok=True)
  if target.exists():raise ValueError('Preserve existing actor package')
  target.write_bytes(payload);models[model['name']]=dict(file=path,sha256=sha(payload),bones=len(model['bones']),source=source_name,sourceSha256=sha(original),nativeModelSha256=sha(data),parts=len(parts),vertices=sum(len(p['positions']) for p in parts),triangles=sum(len(p['triangles']) for p in parts))
 (a.maps/'actors/catalog.json').write_text(json.dumps(dict(version=1,models=models,scope='Original player and Papas meshes, weights and texture pixels. Auxiliary facial and cloth morph animation remains pending.'),indent=2)+'\n');(a.maps/'catalog.json').write_text(json.dumps(catalog,indent=2)+'\n');print(json.dumps(models,indent=2))
if __name__=='__main__':main()
