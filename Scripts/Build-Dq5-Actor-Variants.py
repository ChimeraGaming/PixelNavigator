"""Stage DQ5 NPC variants and data used to check their native payloads."""
from pathlib import Path
from io import BytesIO
import argparse,hashlib,importlib.util,json,struct,zipfile,collections
import numpy as np
spec=importlib.util.spec_from_file_location('base',Path(__file__).with_name('Build-Dq5-Actor-Assets.py'));base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
sha=base.sha

def image_ranges(data):
 tx=base.actors.scene.u32(data,60);ranges=[];n=base.actors.scene.u32(data,tx+8)
 for i in range(n):
  start=tx+base.actors.scene.u32(data,tx+16+i*4);at=start+128;end=at+base.actors.scene.u32(data,start+52)*16
  while at<end:
   lo,hi=struct.unpack_from('<QQ',data,at);at+=16;count=lo&32767;mode=(lo>>58)&3;nr=(lo>>60)&15 or 16;amount=count*16 if mode>=2 else count*nr*16 if mode==0 else ((count*nr*8+15)//16)*16
   if mode==2:ranges.append((at,amount))
   if at+amount>end:raise ValueError('Native GIF bounds')
   at+=amount
 return ranges

def stable_ranges(data):
 ranges=image_ranges(data)
 for mi in range(struct.unpack_from('<H',data,42)[0]):
  mesh=base.actors.scene.u32(data,base.actors.scene.u32(data,56)+mi*4)
  for gi in range(struct.unpack_from('<H',data,mesh+38)[0]):
   group=mesh+base.actors.scene.u32(data,mesh+base.actors.scene.u32(data,mesh+56)+gi*4);palette=struct.unpack_from('<H',data,group+2)[0];part_count,palette_count=struct.unpack_from('<HH',data,group+16)
   if palette_count:ranges.append((group+palette,palette_count*2))
   pos=group+struct.unpack_from('<H',data,group+20)[0]
   for pi in range(part_count):
    assert data[pos:pos+2]==b'PM';size=base.actors.scene.u32(data,pos+4);dma=pos+base.actors.scene.u32(data,pos+8);at=dma+16;end=at+(base.actors.scene.u32(data,dma)&65535)*16
    while at<end:
     word=base.actors.scene.u32(data,at);code=(word>>24)&127;count=(word>>16)&255 or 256;imm=word&65535;at+=4;amount=0
     if code>=96:
      components=((code>>2)&3)+1;bits=(32,16,8,5)[code&3];amount=(count*(components*bits if bits!=5 else 16)+31)//32*4
      if imm&1023 in (3,4,5,6,7,8):ranges.append((at,amount))
     elif code in (32,48):amount=16
     elif code in (80,81):amount=imm*16
     elif code==74:amount=count*8
     assert at+amount<=end;at+=amount
    if size==0:assert pi==part_count-1;break
    pos+=size
 return ranges

def encode(model,keys):
 parts=[dict(part,texture=group['texture'])for mesh in model['meshes']for group in mesh['groups']for part in group['parts']];out=BytesIO();out.write(b'DQ5A'+struct.pack('<II',1,len(model['bones'])));base.text(out,model['name']);out.write(struct.pack('<I',len(parts)))
 for part in parts:
  base.text(out,''if part['texture']is None else keys[part['texture']]);count=len(part['positions']);indices=np.asarray(part['triangles'],dtype='<u2').reshape(-1);out.write(struct.pack('<II',count,len(indices)))
  for i in range(count):
   out.write(struct.pack('<3f3h4B2h',*part['positions'][i],*part['normals'][i],*part['colors'][i],*np.rint(part['uv'][i]*4096).astype('<i2')));weights=[0]*4;bones=[-1]*4
   for j in range(part['bones'].shape[1]):weights[j]=int(round(part['weights'][i,j]*4096));bones[j]=int(part['bones'][i,j])
   out.write(struct.pack('<4h4h',*weights,*bones))
  out.write(indices.tobytes())
 return out.getvalue(),parts

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('output',type=Path);a=p.parse_args();assert not a.output.exists();manifest=json.loads((a.native/'manifest.json').read_text(encoding='utf-8-sig'));assert manifest['sourceSha256']=='e51796e3677f6b5b96a9f3c90159d8cc2cc54d0dc607ac1ce314bffc32d2ce02';entries={r['name']:r for r in manifest['entries']};packs=json.loads(Path('Assets/app-assets/game_asset_packs.json').read_text());pack=next(r for r in packs['packs']if r['gameId']=='dragon_quest_v_ps2');files={};zs=[]
 for shard in pack['shards']:
  path=Path(shard['url'].split('/main/',1)[1]);assert sha(path.read_bytes())==shard['sha256'];z=zipfile.ZipFile(path);zs.append(z)
  for name in z.namelist():assert name not in files;files[name]=z
 actors=json.loads(files['maps/actors/catalog-r7.json'].read('maps/actors/catalog-r7.json'));catalog=json.loads(files['maps/catalog-r8.json'].read('maps/catalog-r8.json'));groups=collections.defaultdict(dict)
 for source in ['arakure','sakana','sijin_b','h000','h105','shonin','syonin_b']:
  name='DATA/CHARACTER/'+source+'.chaindata.lz';raw=(a.native/'files'/name).read_bytes();assert sha(raw)==entries[name]['sha256'];data=base.actors.scene.chain(raw)[0][1];model=base.actors.model(data);groups[model['name']][sha(data)]=(source,raw,data,model)
 a.output.mkdir(parents=True);outputs={};probes=[];actors['variants']={};proof=[]
 for name,unique in sorted(groups.items()):
  options=list(unique.values());assert len(options)==2;length=min(len(row[2])for row in options);common=np.ones(length,dtype=bool)
  for row in options:
   mask=np.zeros(length,dtype=bool)
   for at,n in stable_ranges(row[2]):mask[at:min(length,at+n)]=True
   common &=mask
  diff=np.flatnonzero((np.frombuffer(options[0][2][:length],dtype='u1')!=np.frombuffer(options[1][2][:length],dtype='u1'))&common);assert len(diff)>0,name
  windows=[]
  for point in [int(diff[0]),int(diff[-1])]:
   starts=[]
   for count in [32,16,8,4,2]:
    starts=[at for at in range(max(64,point-count+1),min(point,length-count)+1)if common[at:at+count].all()]
    if starts:break
   assert starts,(name,point)
   start=min(starts,key=lambda at:abs(at-(point-count//4)));assert any(options[0][2][i]!=options[1][2][i]for i in range(start,start+count))
   if not any(start<at+n and at<start+count for at,n in windows):windows.append((start,count))
  actors['variants'][name]=[]
  for source,original,data,model in options:
   keys=[]
   for native_name,image in model['textures']:
    rgba=image.tobytes();key=sha(struct.pack('<II',image.width,image.height)+rgba);out=BytesIO();image.save(out,format='PNG',compress_level=9);png=out.getvalue();metadata={'width':image.width,'height':image.height,'rgbaSha256':sha(rgba),'pngSha256':sha(png)};prior=catalog['textures'].get(key,actors.get('textures',{}).get(key))
    if prior is not None:assert prior==metadata
    else:actors.setdefault('textures',{})[key]=metadata;outputs['maps/textures/'+key+'.png']=png
    keys.append(key)
   payload,parts=encode(model,keys);path='actors/variants-r9/'+name+'-'+sha(data)[:16]+'.dq5a';outputs['maps/'+path]=payload;entry={'file':path,'sha256':sha(payload),'bones':len(model['bones']),'source':source+'.chaindata.lz','sourceSha256':sha(original),'nativeModelSha256':sha(data),'nativeBytes':len(data),'parts':len(parts),'probes':[{'offset':at,'hex':data[at:at+n].hex()}for at,n in windows]};actors['variants'][name].append(entry);proof.append({'name':name,**entry})
  probes.append({'name':name,'offsets':[at for at,n in windows],'counts':[n for at,n in windows]})
 outputs['maps/actors/catalog-r9.json']=(json.dumps(actors,indent=2)+'\n').encode()
 for name,raw in outputs.items():
  assert name not in files;path=a.output/name;path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(raw)
 report={'passed':True,'variantGroups':len(groups),'variantModels':len(proof),'unambiguousModels':len(actors['models']),'models':proof,'probesUseOriginalImageOrSkinPayloads':True,'nativeSkinValidationRelaxed':False,'files':{name:{'bytes':len(raw),'sha256':sha(raw)}for name,raw in outputs.items()}}
 (a.output/'proof.json').write_text(json.dumps(report,indent=2)+'\n');(a.output/'variant-probes.json').write_text(json.dumps(probes,indent=2)+'\n');print(json.dumps({'variantGroups':len(groups),'variantModels':len(proof),'files':len(outputs),'bytes':sum(map(len,outputs.values())),'probes':probes}))
 for z in zs:z.close()
if __name__=='__main__':main()
