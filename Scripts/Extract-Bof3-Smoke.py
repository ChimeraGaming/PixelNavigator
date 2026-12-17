"""Extract original type0f smoke textures, UV phases and native height references."""
import argparse,importlib.util,json,struct
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location("bof3_smoke_source",Path(__file__).with_name("Extract-Bof3-Native-Features.py"));f=importlib.util.module_from_spec(spec);spec.loader.exec_module(f);rebuild=f.rebuild

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--root",type=Path,default=Path("build/issues/bof3"));parser.add_argument("--height-reference",type=Path,required=True);parser.add_argument("--output",type=Path,required=True);args=parser.parse_args()
    proof=json.loads(args.height_reference.read_text());assert proof["passed"]
    heights={}
    for row in proof["rows"]:
        values={h for modifier,h in row["nativeFloors"]};assert len(values)==1
        heights[row["area"],row["source"]]=(row["row"],row["col"],values.pop())
    disc=rebuild.discmod.Disc(args.root/"game.bin");rows={int(Path(v["name"]).stem[4:]):v for v in json.loads((args.root/"files.json").read_text())if Path(v["name"]).stem.startswith("AREA")};report=[];used=set()
    for area,source in rows.items():
        parts=rebuild.maps.gpu.chunks(disc.read(source["lba"],source["size"]));model=next(b for a,flags,b in parts if a==0x80104000);vram=rebuild.maps.materials(parts)
        for donor in rebuild.DONORS.get(area,()):
            row=rows[donor];vram=np.where(vram!=0,vram,rebuild.maps.materials(rebuild.maps.gpu.chunks(disc.read(row["lba"],row["size"]))))
        labels,_=rebuild.rooms(model);sources=[];material=None
        for row,col,condition,kind,start,end in f.features(model):
            if kind!=15:continue
            assert end-start==4;expectedRow,expectedCol,height=heights[area,start];assert(row,col)==(expectedRow,expectedCol);used.add((area,start));frames=[]
            for layer in range(8):
                phases=[]
                for phase in range(8):
                    entry=0xba009124|((((7-layer)*8+7-phase)//4)<<19);uv,pixels,palette,shade=rebuild.maps.texture(model,vram,entry);blend=rebuild.maps.blend(entry);key=(entry>>24)&0xbf
                    if material is None:material=(key,483,((entry>>24)&15)*16,pixels,palette,shade,blend)
                    else:assert(key,blend)==(material[0],material[6]);assert np.array_equal(pixels,material[3])and np.array_equal(palette,material[4])
                    phases.append((shade,blend,uv.reshape(-1).tolist()))
                frames.extend(phases)
            room=int(labels[min(row,model[1]-1),min(col,model[0]-1)]);sources.append((room,condition,col,row,height,frames))
        output=args.output/f"maps/rendering/smoke/{area:03d}.bin";output.parent.mkdir(parents=True,exist_ok=True)
        with output.open("wb")as stream:
            stream.write(struct.pack("<4s2I",b"B3S1",int(material is not None),len(sources)))
            if material:
                key,row,col,pixels,palette,shade,blend=material;stream.write(struct.pack("<4H",key,row,col,len(palette)));stream.write(pixels.astype("u1").tobytes());stream.write(palette.astype("<u2").tobytes())
                for room,condition,x,y,height,frames in sources:
                    stream.write(struct.pack("<4HhH2B",room,condition,x,y,height,key,shade,blend))
                    for frameShade,frameBlend,uv in frames:stream.write(struct.pack("<2BH8f",frameShade,frameBlend,0,*uv))
        report.append(dict(area=area,originalSources=len(sources),bytes=output.stat().st_size))
    disc.stream.close();assert used==set(heights);(args.output/"coverage.json").write_text(json.dumps(report,indent=2)+"\n");print("Extracted",len(used),"original smoke sources across",sum(bool(r["originalSources"])for r in report),"areas;",len(report),"complete area records")
if __name__=="__main__":main()
