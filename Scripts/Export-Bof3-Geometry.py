"""Export original room quads, indexed textures and native CLUT cycle records."""
import argparse, json, struct
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import importlib.util
import numpy as np

spec=importlib.util.spec_from_file_location('rebuild',Path(__file__).with_name('Rebuild-Bof3-Maps.py'))
rebuild=importlib.util.module_from_spec(spec);spec.loader.exec_module(rebuild)
maps=rebuild.maps

def cycles(model,vram):
    at=maps.half(model,34)*4; result=[]
    if not at:return result
    while at+4<=len(model):
        period,words,kind=struct.unpack_from('<HBB',model,at)
        if not words:break
        stop=at+words*4
        if words<2 or stop>len(model):raise ValueError('Invalid animation group')
        condition=maps.word(model,at+4)&65535;steps=[]
        if kind==0x80 and period:
            for pos in range(at+8,stop,4):
                target,x,row,tick=model[pos:pos+4]
                if target<0x30 or row>31 or x>240:continue
                steps.append((tick,480+(target>>4),(target&15)*16,vram[480+row,x:x+16].copy()))
        if steps:result.append((period,condition,steps))
        at=stop
    return result

def export(row,root,area_files):
    area=int(Path(row['name']).stem[4:]);disc=rebuild.discmod.Disc(root/'game.bin')
    parts=maps.gpu.chunks(disc.read(row['lba'],row['size']))
    model=next(data for address,flag,data in parts if address==0x80104000)
    labels,_=rebuild.rooms(model);vram=maps.materials(parts)
    for donor in rebuild.DONORS.get(area,()):
        source=area_files[donor]
        base=maps.materials(maps.gpu.chunks(disc.read(source['lba'],source['size'])))
        vram=np.where(vram!=0,vram,base)
    disc.stream.close()
    polys=maps.polygons(model,vram)+maps.features(model,vram)+maps.decorations(model,vram,(root/'disc/SLUS_004.22').read_bytes())
    materials={}
    for p in polys:
        key=(p[9]>>24)&0xbf
        if key not in materials:
            palette=(p[9]>>24)&15;depth=4 if p[9]&0x80000000 else 8
            materials[key]=(len(materials),483+(palette if depth==8 else 0),0 if depth==8 else palette*16,p[2],p[3])
    animations=cycles(model,vram)
    out=root/f'rebuilt/maps/rendering/geometry/{area:03}.bin';out.parent.mkdir(parents=True,exist_ok=True)
    with out.open('wb') as f:
        f.write(struct.pack('<4sIII',b'B3G1',len(materials),len(polys),len(animations)))
        for key,(index,row,col,pixels,palette) in materials.items():
            f.write(struct.pack('<HHHH',key,row,col,len(palette)))
            f.write(pixels.astype('u1').tobytes());f.write(palette.astype('<u2').tobytes())
        for p in polys:
            xyz,uv,_,_,shade,row,col,condition,blend,entry=p
            f.write(struct.pack('<HHHBB',int(labels[row,col]),condition,materials[(entry>>24)&0xbf][0],shade,blend))
            f.write(np.column_stack((xyz,uv)).astype('<f4').tobytes())
        for period,condition,steps in animations:
            f.write(struct.pack('<HHI',period,condition,len(steps)))
            for tick,row,col,palette in steps:
                f.write(struct.pack('<HHHH',tick,row,col,16));f.write(palette.astype('<u2').tobytes())
    return dict(area=area,quads=len(polys),materials=len(materials),cycles=len(animations),bytes=out.stat().st_size)

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--root',type=Path,default=Path('build/issues/bof3'));parser.add_argument('--area',type=int)
    args=parser.parse_args();rows=[r for r in json.loads((args.root/'files.json').read_text()) if Path(r['name']).stem.startswith('AREA')]
    areas={int(Path(r['name']).stem[4:]):r for r in rows}
    if args.area is not None:rows=[areas[args.area]]
    with ThreadPoolExecutor(max_workers=4) as pool:
        results=list(pool.map(lambda r:export(r,args.root,areas),rows))
    (args.root/'geometry-audit.json').write_text(json.dumps(results,indent=2)+'\n')
    print(dict(areas=len(results),quads=sum(r['quads'] for r in results),cycles=sum(r['cycles'] for r in results),bytes=sum(r['bytes'] for r in results)),flush=True)
if __name__=='__main__':main()
