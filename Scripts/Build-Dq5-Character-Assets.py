"""Stage DQ5 character resources, preserving the game's skinning rules."""
from pathlib import Path
from io import BytesIO
import argparse,collections,hashlib,importlib.util,json,struct,zipfile
import numpy as np
spec=importlib.util.spec_from_file_location('dq5_actor_builder',Path(__file__).with_name('Build-Dq5-Actor-Assets.py'));base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
sha=base.sha

def main():
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('native',type=Path);parser.add_argument('output',type=Path);parser.add_argument('--packs',type=Path,default=Path('Assets/app-assets/game_asset_packs.json'));parser.add_argument('--active-catalog');parser.add_argument('--output-catalog',default='maps/actors/catalog-r5.json');parser.add_argument('--map-prop-survey',type=Path);parser.add_argument('--rebind-rigid',action='store_true');args=parser.parse_args()
 if args.output.exists():raise ValueError('Preserve earlier actor staging')
 manifest=json.loads((args.native/'manifest.json').read_text(encoding='utf-8-sig'))
 if manifest['sourceSha256']!='e51796e3677f6b5b96a9f3c90159d8cc2cc54d0dc607ac1ce314bffc32d2ce02':raise ValueError('Wrong native disc')
 entries={r['name']:r for r in manifest['entries']};pack=next(r for r in json.loads(args.packs.read_text(encoding='utf-8-sig'))['packs'] if r['gameId']=='dragon_quest_v_ps2');archives=[];existing={}
 for shard in pack['shards']:
  path=Path(shard['url'].split('/main/',1)[1]);raw=path.read_bytes()
  if sha(raw)!=shard['sha256']:raise ValueError('Base map ZIP checksum')
  archive=zipfile.ZipFile(BytesIO(raw));archives.append(archive)
  for name in archive.namelist():existing[name]=archive
 catalog=json.loads(existing['maps/catalog.json'].read('maps/catalog.json'));bindings=json.loads(existing['maps/scene_bindings.json'].read('maps/scene_bindings.json'));actor_path=args.active_catalog or 'maps/'+bindings.get('actorCatalog','actors/catalog.json');actors=json.loads(existing[actor_path].read(actor_path));models=actors['models'];by_name=collections.defaultdict(list);failures=[];source_hashes={}
 for source in sorted((args.native/'files/DATA/CHARACTER').glob('*.chaindata.lz')):
  original=source.read_bytes();relative='DATA/CHARACTER/'+source.name
  if sha(original)!=entries[relative]['sha256']:raise ValueError('Original character changed')
  data=base.actors.scene.chain(original)[0][1];source_hashes[relative]=sha(original)
  try:parsed=base.actors.model(data)
  except ValueError as error:failures.append(dict(file=source.name,error=str(error)));continue
  by_name[parsed['name']].append((source,original,data,parsed,None,None))
 for base_name in ([] if args.map_prop_survey else ['snb1a','snf1a','snout']):
  source=args.native/'files/DATA/MAP'/(base_name+'.chaindata.lz');original=source.read_bytes();relative='DATA/MAP/'+source.name
  if sha(original)!=entries[relative]['sha256']:raise ValueError('Original ship archive changed')
  source_hashes[relative]=sha(original);sections=dict(base.actors.scene.chain(original));nested=dict(base.actors.scene.chain(sections[3]))
  for slot,chunk in nested.items():
   if slot==0:continue
   data=base.actors.scene.chain(chunk)[0][1]
   if data[:4]!=b'SKMD':raise ValueError('Original ship prop tag')
   parsed=base.actors.model(data);by_name[parsed['name']].append((source,original,data,parsed,base_name+'_'+parsed['name'],source.name+':slot3:'+str(slot)))
 if args.map_prop_survey:
  survey=json.loads(args.map_prop_survey.read_text());failures.extend(survey['failures']);seen=set()
  for row in survey['models']:
   if row['sha256'] in seen:continue
   seen.add(row['sha256']);source=args.native/'files/DATA/MAP'/row['source'];original=source.read_bytes();relative='DATA/MAP/'+source.name
   if sha(original)!=entries[relative]['sha256']:raise ValueError('Original map archive changed')
   source_hashes[relative]=sha(original);sections=dict(base.actors.scene.chain(original,allow_truncated_script=True));nested=dict(base.actors.scene.chain(sections[3]));data=base.actors.scene.chain(nested[row['slot']])[0][1]
   if sha(data)!=row['sha256']:raise ValueError('Survey resource identity changed')
   parsed=base.actors.model(data)
   if parsed['name']!=row['name']:raise ValueError('Survey native model name changed')
   by_name[parsed['name']].append((source,original,data,parsed,'prop_'+parsed['name'],source.name+':slot3:'+str(row['slot'])))
 args.output.mkdir(parents=True);files={};ambiguous={};added=[];kept=[];updated=[];original_count=len(models)
 for name,candidates in sorted(by_name.items()):
  identities={sha(row[2]) for row in candidates}
  if len(identities)!=1:
   ambiguous[name]=[dict(file=row[0].name,nativeSha256=sha(row[2])) for row in candidates];continue
  source,original,data,model,label,description=candidates[0]
  if name in models:
   if models[name]['nativeModelSha256']!=sha(data):raise ValueError('Existing actor changed')
   rigid=any(not group['palette'] for mesh in model['meshes'] for group in mesh['groups'])
   if not args.rebind_rigid or not rigid:kept.append(name);continue
  keys=[]
  for native_name,image in model['textures']:
   rgba=image.tobytes();key=sha(struct.pack('<II',image.width,image.height)+rgba);stream=BytesIO();image.save(stream,format='PNG',compress_level=9);png=stream.getvalue();metadata=dict(width=image.width,height=image.height,rgbaSha256=sha(rgba),pngSha256=sha(png))
   if key in catalog['textures'] or key in actors.get('textures',{}):
    prior=catalog['textures'].get(key,actors.get('textures',{}).get(key))
    if prior['rgbaSha256']!=metadata['rgbaSha256'] or prior['width']!=image.width or prior['height']!=image.height:raise ValueError('Native texture collision')
   else:actors.setdefault('textures',{})[key]=metadata;files['maps/textures/'+key+'.png']=png
   keys.append(key)
  parts=[dict(part,texture=group['texture']) for mesh in model['meshes'] for group in mesh['groups'] for part in group['parts']];out=BytesIO();out.write(b'DQ5A'+struct.pack('<II',1,len(model['bones'])));base.text(out,name);out.write(struct.pack('<I',len(parts)))
  for part in parts:
   base.text(out,'' if part['texture'] is None else keys[part['texture']]);count=len(part['positions']);indices=np.asarray(part['triangles'],dtype='<u2').reshape(-1);out.write(struct.pack('<II',count,len(indices)))
   for i in range(count):
    out.write(struct.pack('<3f3h4B2h',*part['positions'][i],*part['normals'][i],*part['colors'][i],*np.rint(part['uv'][i]*4096).astype('<i2')));weights=[0]*4;bones=[-1]*4
    for j in range(part['bones'].shape[1]):weights[j]=int(round(part['weights'][i,j]*4096));bones[j]=int(part['bones'][i,j])
    out.write(struct.pack('<4h4h',*weights,*bones))
   out.write(indices.tobytes())
  payload=out.getvalue()
  if name in models and models[name]['sha256']==sha(payload):kept.append(name);continue
  replacing=name in models;path=('actors/rigid-r7/'+name if args.rebind_rigid else 'actors/characters/'+(label or source.name.split('.')[0]))+'.dq5a';files['maps/'+path]=payload;models[name]=dict(file=path,sha256=sha(payload),bones=len(model['bones']),source=description or source.name,sourceSha256=sha(original),nativeModelSha256=sha(data),parts=len(parts),vertices=sum(len(p['positions']) for p in parts),triangles=sum(len(p['triangles']) for p in parts));(updated if replacing else added).append(name)
 actors['scope']='Original character meshes with verified standard native skin packets and unambiguous resource names. Unsupported skin packets and ambiguous names are excluded; facial and cloth morphs remain pending.'
 files[args.output_catalog]=(json.dumps(actors,indent=2)+'\n').encode()
 for name,payload in sorted(files.items()):
  target=args.output/name;target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(payload)
 proof=dict(stagedAllSupported=True,sourceActorCatalog=actor_path,activeActorCatalog=args.output_catalog,baseActorModels=original_count,sourceArchiveSha256=manifest['sourceSha256'],sourceFiles=len(source_hashes),sourceHashes=source_hashes,addedModels=len(added),addedNames=added,updatedModels=len(updated),updatedNames=updated,keptModels=kept,totalModels=len(models),unsupported=failures,ambiguous=ambiguous,files={name:dict(bytes=len(raw),sha256=sha(raw)) for name,raw in files.items()},allNpcCoverageClaimed=False,gameWrites=0,nativeSkinValidationRelaxed=False)
 (args.output/'proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(addedModels=len(added),updatedModels=len(updated),totalModels=len(models),files=len(files),unsupported=len(failures),ambiguous=list(ambiguous),bytes=sum(map(len,files.values())))))
 for archive in archives:archive.close()
if __name__=='__main__':main()
