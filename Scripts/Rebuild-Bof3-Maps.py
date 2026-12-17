"""Package original textured terrain by native navigation room, alongside collision maps."""
import argparse
from collections import deque
from concurrent.futures import ProcessPoolExecutor
import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import zipfile
import numpy as np

def module(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    value=importlib.util.module_from_spec(spec);spec.loader.exec_module(value);return value

maps=module('maps','Extract-Bof3-Maps.py')
discmod=module('disc','Inspect-Bof3-Disc.py')
sprites=module('sprites','Extract-Bof3-Field-Sprites.py')

# The overworld overlays reuse the original grass and sea texture pages.
DONORS={16:(187,60),33:(187,60),45:(187,60),65:(187,60),152:(187,60),
        87:(60,),88:(60,),115:(60,),121:(60,),151:(60,)}


def rooms(model):
    cols,rows=model[:2]
    walk=np.frombuffer(model,dtype=np.uint8,count=cols*rows,offset=maps.half(model,20)*4).reshape(rows,cols)
    labels=np.zeros((rows,cols),dtype=np.uint16)
    regions=0
    for y in range(rows):
        for x in range(cols):
            if walk[y,x]==0x10 or labels[y,x]:continue
            regions+=1;labels[y,x]=regions;queue=deque([(y,x)])
            while queue:
                r,c=queue.popleft()
                for rr,cc in ((r-1,c),(r+1,c),(r,c-1),(r,c+1)):
                    if 0<=rr<rows and 0<=cc<cols and walk[rr,cc]!=0x10 and not labels[rr,cc]:
                        labels[rr,cc]=regions;queue.append((rr,cc))
    # F-class cells are examine/emote triggers. Isolated triggers are props,
    # not rooms; seeding them as rooms cuts holes out of surrounding terrain.
    valid=set(labels[(walk!=0x10)&(walk<0xf0)].tolist())-{0}
    if valid:
        labels[~np.isin(labels,list(valid))]=0
    else:
        labels[:]=1
    # Assign surrounding structures to the nearest walkable room.
    queue=deque(zip(*np.nonzero(labels)))
    while queue:
        y,x=queue.popleft()
        for r,c in ((y-1,x),(y+1,x),(y,x-1),(y,x+1)):
            if 0<=r<rows and 0<=c<cols and not labels[r,c]:
                labels[r,c]=labels[y,x];queue.append((r,c))
    return labels,walk


def export(job):
    row,root,output,area_files=job
    disc=discmod.Disc(Path(root)/'game.bin')
    emi=disc.read(row['lba'],row['size'])
    area=int(Path(row['name']).stem[4:])
    parts=maps.gpu.chunks(emi)
    model=next(data for address,flag,data in parts if address==0x80104000)
    labels,walk=rooms(model)
    vram=maps.materials(parts)
    for donor in DONORS.get(area,()):
        source=area_files[donor]
        base=maps.materials(maps.gpu.chunks(disc.read(source['lba'],source['size'])))
        vram=np.where(vram!=0,vram,base)
    disc.stream.close()
    polys=maps.polygons(model,vram)
    features=maps.features(model,vram)+maps.decorations(model,vram,(Path(root)/'disc/SLUS_004.22').read_bytes())
    polys += [p for p in features if p[7]==0x4001]
    groups={}
    for p in polys:groups.setdefault(int(labels[p[5],p[6]]),[]).append(p)
    conditional={}
    for p in features:
        if p[7]!=0x4001:conditional.setdefault(int(labels[p[5],p[6]]),{}).setdefault(p[7],[]).append(p)
    output=Path(output);(output/'rendering').mkdir(parents=True,exist_ok=True)
    metadata={'id':area,'cols':model[0],'rows':model[1],'sourceSha256':hashlib.sha256(emi).hexdigest(),'rooms':[]}
    supported=set(groups)|set(conditional)
    metadata['unrenderedRooms']=sorted(set(map(int,np.unique(labels)))-supported)
    for label in sorted(supported):
        group=groups.get(label,[])
        all_polys=group+[p for layer in conditional.get(label,{}).values() for p in layer]
        points=np.concatenate([maps.project(p[0]) for p in all_polys]);bounds=(points.min(axis=0),points.max(axis=0))
        if group:
            image,projection=maps.render(group,1200,bounds)
        else:
            image,projection=maps.render(all_polys,1200,bounds)
            image=maps.Image.new('RGBA',image.size)
        file=f'rendering/{area:03}_{label:03}.png'
        image.save(output/file)
        layers=[]
        for condition,layer in conditional.get(label,{}).items():
            overlay,_=maps.render(layer,1200,bounds)
            crop=overlay.getbbox()
            if crop is None:continue
            layerfile=f'rendering/{area:03}_{label:03}_{condition:04x}.png';overlay.crop(crop).save(output/layerfile)
            layers.append(dict(condition=condition,file=layerfile,x=crop[0],y=crop[1]))
        metadata['rooms'].append(dict(projection,id=label,file=file,width=image.width,height=image.height,layers=layers))
    with (output/f'rendering/{area:03}.bin').open('wb') as out:
        out.write(b'B3RM'+bytes(model[:2])+b'\0\0')
        out.write(model[48:48+model[0]*model[1]*4])
        out.write(labels.astype('<u2').tobytes());out.write(walk.tobytes())
    sprite_meta={};sprite_dir=output/f'rendering/sprites/{area:03}';sprite_dir.mkdir(parents=True,exist_ok=True)
    for key,descriptor,svram,programs in sprites.extract(parts):
        index=descriptor[7];base=maps.word(programs,index*4);block=programs[base:]
        for program in range(maps.half(block,0)//2):
            anim=maps.half(block,program*2);records,steps=block[anim:anim+2];pointers=anim+2+steps*2
            for record in range(records):
                frame=base+pointers+maps.half(block,pointers+record*2);lookup=f'{index}:{frame}'
                if lookup in sprite_meta:continue
                try:
                    image,origin=sprites.pose(svram,programs,descriptor,program,record)
                except ValueError:continue
                file=f'rendering/sprites/{area:03}/{index}_{frame}.png';image.save(output/file)
                sprite_meta[lookup]=dict(origin,file=file,key=key)
    (output/f'rendering/sprites/{area:03}.json').write_text(json.dumps(sprite_meta,separators=(',',':'))+'\n')
    return metadata,len(polys)+len(features),len(sprite_meta)


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--root',type=Path,default=Path('build/issues/bof3'))
    parser.add_argument('--workers',type=int,default=6);args=parser.parse_args()
    output=args.root/'rebuilt/maps';output.mkdir(parents=True,exist_ok=True)
    files=json.loads((args.root/'files.json').read_text())
    files=[r for r in files if Path(r['name']).stem.startswith('AREA')]
    results=[];failures=[]
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        area_files={int(Path(row['name']).stem[4:]):row for row in files}
        jobs=[(row,str(args.root),str(output),area_files) for row in files]
        futures=[(row,pool.submit(export,job)) for row,job in zip(files,jobs)]
        for i,(row,future) in enumerate(futures):
            try:results.append(future.result())
            except Exception as error:failures.append({'file':row['name'],'error':str(error)})
            if (i+1)%10==0:print('Original map audit',i+1,'/',len(files),'failures',len(failures),flush=True)
    catalog={'schema':1,'gameId':'breath_of_fire_iii','projection':'native-textured-height-mesh','areas':[r[0] for r in results]}
    (output/'rendering/catalog.json').write_text(json.dumps(catalog,separators=(',',':'))+'\n')
    report={'areas':len(results),'rooms':sum(len(r[0]['rooms']) for r in results),'unrenderedRooms':{str(r[0]['id']):r[0]['unrenderedRooms'] for r in results if r[0]['unrenderedRooms']},'polygons':sum(r[1] for r in results),'spriteFrames':sum(r[2] for r in results),'failures':failures}
    (args.root/'rendering-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(report,flush=True)


if __name__=='__main__':main()
