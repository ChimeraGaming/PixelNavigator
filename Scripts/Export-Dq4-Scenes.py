"""Export original field geometry and indexed textures for camera-aware rendering."""
from pathlib import Path
import hashlib
import importlib.util
import io
import json
import math
import struct
import zlib
import numpy as np

ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'build/dq4-ps1-053'
OUT=WORK/'asset-pack-3d-lighting'
spec=importlib.util.spec_from_file_location('dq4_native',ROOT/'Scripts/Extract-Dq4-Native.py')
native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)


def export(job):
    key=job['key'];model,texture,palette,instances,_,billboards=native.models(Path(job['source']).read_bytes(),preserve_semi=True)
    groups={};images=[];textures={};points=[];skipped=[]
    required_u={}
    for instance in instances:
        kind=(instance['flags']>>9)&7
        if not instance['flags']&1 or kind not in (0,1):continue
        for polygon in (model if kind==0 else billboards)[instance['model']]:
            if polygon['uv'] is not None:
                pair=(polygon['texture']&63,(polygon['texture']>>6)&3)
                required_u[pair]=max(required_u.get(pair,0),float(polygon['uv'][:,0].max()))
    for instance in instances:
        kind=(instance['flags']>>9)&7
        if not instance['flags']&1 or kind not in (0,1):continue
        polygons=(model if kind==0 else billboards)[instance['model']]
        for polygon in polygons:
            if polygon['uv'] is not None:
                ti=polygon['texture']&63;pi=polygon['palette']&0x7fff;depth=(polygon['texture']>>6)&3
                if ti>=len(texture) or pi>=len(palette):
                    skipped.append({'texture':ti,'palette':pi});continue
                pair=(ti,pi,depth)
                if pair not in textures:
                    pixels=native.indexed_page(texture,ti,depth,required_u[(ti,depth)]);colors=np.asarray(palette[pi][pixels],dtype=np.uint8)
                    textures[pair]=len(images);images.append(colors)
                image=textures[pair];height,width=images[image].shape[:2]
                uv=polygon['uv']/np.array([width,height])
            else:image=-1;uv=np.zeros((len(polygon['vertices']),2))
            vertices=native.transform(polygon['vertices'],instance);points.extend(vertices.tolist())
            anchor=np.asarray(instance['position'],dtype=float) if kind==1 else np.zeros(3)
            positions=vertices-anchor
            colors=polygon['colors']/128.
            material=kind | (2 | (((polygon['texture']>>8)&3)<<2) if polygon['command']&2 else 0) | (16 if polygon['command']&1 else 0)
            data=groups.setdefault((image,material),[])
            triangles=[(0,1,2)]+([(1,3,2)] if len(vertices)==4 else [])
            for tri in triangles:
                for at in tri:data.extend([*positions[at],*anchor,*uv[at],*colors[at]])
    if not groups:return None
    vertices=np.asarray(points);low=vertices.min(axis=0);high=vertices.max(axis=0)
    output=io.BytesIO();output.write(b'DQ4M002\0');output.write(struct.pack('>6fII',*low,*high,len(images),len(groups)))
    for image in images:
        h,w=image.shape[:2];output.write(struct.pack('>II',w,h));output.write(image.tobytes())
    counts=[]
    for (image,material),values in sorted(groups.items()):
        data=np.asarray(values,dtype='>f4');count=len(data)//11
        assert len(data)%11==0 and count%3==0
        output.write(struct.pack('>iiI',image,material,count));output.write(data.tobytes());counts.append(count)
    data=zlib.compress(output.getvalue(),6);path=OUT/'maps/scenes'/f'{key}.dq4mesh';path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data)
    return {'file':f'maps/scenes/{path.name}','sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data),'uncompressedBytes':output.tell(),'vertices':sum(counts),'textures':len(images),'groups':len(groups),'bounds':[*low.tolist(),*high.tolist()],'skippedTextureReferences':skipped}


def main():
    jobs=json.loads((WORK/'geometry-jobs.json').read_text());catalog={};errors=[]
    for index,job in enumerate(jobs):
        try:
            entry=export(job)
            if entry:catalog[job['key']]=entry
            else:errors.append({'mapId':job['mapId'],'geometry':job['key'],'error':'No static native instances'})
        except Exception as error:errors.append({'mapId':job['mapId'],'geometry':job['key'],'error':str(error)})
        if (index+1)%50==0:print(json.dumps({'processed':index+1,'scenes':len(catalog),'errors':len(errors)}),flush=True)
    (OUT/'maps/scenes/catalog.json').write_text(json.dumps(catalog,separators=(',',':')))
    report={'scenes':len(catalog),'bytes':sum(x['bytes'] for x in catalog.values()),'vertices':sum(x['vertices'] for x in catalog.values()),'errors':errors,'unavailableTextureReferences':sum(len(x['skippedTextureReferences']) for x in catalog.values())}
    (WORK/'lighting-scene-export-report.json').write_text(json.dumps(report,indent=2));print(json.dumps(report),flush=True)


if __name__=='__main__':main()
