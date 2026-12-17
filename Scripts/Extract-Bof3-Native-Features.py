"""Extract native colored field surfaces without replacing existing geometry assets."""
import argparse,importlib.util,json,struct
import numpy as np
from pathlib import Path

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
rebuild=load("bof3_rebuild_features","Rebuild-Bof3-Maps.py")

def features(model):
    at=rebuild.maps.half(model,36)*4;end=rebuild.maps.half(model,42)*4
    while at and at<end:
        row,col,size,kind=model[at:at+4]
        if not size:break
        finish=at+size*4;pos=at+4
        if finish>end:raise ValueError("Invalid native feature group")
        while pos<finish:
            condition,words,typ=struct.unpack_from("<HBB",model,pos)
            if not words:break
            stop=pos+words*4
            if stop>finish:raise ValueError("Invalid native feature record")
            yield row,col,condition,typ,pos,stop
            pos=stop
        at=finish

def colored(model,labels):
    result=[]
    for row,col,condition,typ,start,end in features(model):
        if typ!=0x21:continue
        if (end-start-4)%32:raise ValueError("Invalid native Gouraud record")
        for at in range(start+4,end,32):
            vertices=[]
            for i in range(4):
                height,y,x=struct.unpack_from("<hbb",model,at+i*4)
                vertices.extend((col*16+8+x/4,-height/8,row*16+8+y/4))
            colors=struct.unpack_from("<4I",model,at+16)
            blend=(16|(((colors[0]>>24)&3)<<5))if colors[0]>>31 else 0
            rgb=[((c>>16)&255)<<16|((c>>8)&255)<<8|(c&255) for c in colors]
            room=int(labels[min(row,model[1]-1),min(col,model[0]-1)])
            result.append((room,condition,blend,vertices,rgb))
    return result

def animated(model,labels,geometry,vram):
    materials,quads,cycles=struct.unpack_from("<3I",geometry,4);at=16;keys=[]
    for _ in range(materials):
        key,row,col,colors=struct.unpack_from("<4H",geometry,at);keys.append(key);at+=8+65536+colors*2
    original=[]
    for index in range(quads):
        room,condition,material,shade,blend=struct.unpack_from("<3H2B",geometry,at);vertices=struct.unpack_from("<20f",geometry,at+8);original.append((room,condition,material,shade,blend,vertices));at+=88
    used=set();result=[]
    for row,col,condition,typ,start,end in features(model):
        if typ!=0x10:continue
        at=start+4
        while at<end:
            vertices=[]
            for i in range(4):
                height,y,x=struct.unpack_from("<hbb",model,at+i*4);vertices.extend((col*16+8+x/4,-height/8,row*16+8+y/4))
            span=at+16;period,count=model[span:span+2];ends=list(model[span+2:span+2+count]);frame=span+(count+5)//4*4
            if not period or not count or ends[-1]!=period or ends!=sorted(set(ends)):raise ValueError("Invalid native animation timing")
            frames=[]
            for i in range(count):
                entry=struct.unpack_from("<I",model,frame+i*4)[0];uv,_,_,shade=rebuild.maps.texture(model,vram,entry);key=(entry>>24)&0xbf
                if key not in keys:raise ValueError("Missing original animation material")
                frames.append((ends[i],key,shade,rebuild.maps.blend(entry),uv.reshape(-1).tolist()))
            room=int(labels[min(row,model[1]-1),min(col,model[0]-1)]);first=frames[0];uv=first[4];packed=[]
            for i in range(4):packed.extend(vertices[i*3:i*3+3]+uv[i*2:i*2+2])
            matching=[i for i,q in enumerate(original)if i not in used and q[:5]==(room,condition,keys.index(first[1]),first[2],first[3])and np.array_equal(q[5],packed)]
            if not matching:raise ValueError("Original static animation binding missing")
            index=matching[0];used.add(index);result.append((index,period,room,condition,vertices,frames));at=frame+count*4
        if at!=end:raise ValueError("Invalid animated wall boundary")
    return result

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--root",type=Path,default=Path("build/issues/bof3"));parser.add_argument("--output",type=Path,required=True);args=parser.parse_args()
    disc=rebuild.discmod.Disc(args.root/"game.bin");report=[]
    for row in json.loads((args.root/"files.json").read_text()):
        if not Path(row["name"]).stem.startswith("AREA"):continue
        area=int(Path(row["name"]).stem[4:]);parts=rebuild.maps.gpu.chunks(disc.read(row["lba"],row["size"]));model=next(b for a,f,b in parts if a==0x80104000);labels,_=rebuild.rooms(model);quads=colored(model,labels);animations=animated(model,labels,(args.root/f"rebuilt/maps/rendering/geometry/{area:03}.bin").read_bytes(),rebuild.maps.materials(parts))
        output=args.output/f"maps/rendering/features/{area:03}.bin";output.parent.mkdir(parents=True,exist_ok=True)
        with output.open("wb")as stream:
            stream.write(struct.pack("<4sII",b"B3F2",len(quads),len(animations)))
            for room,condition,blend,vertices,colors in quads:stream.write(struct.pack("<HHI12f4I",room,condition,blend,*vertices,*colors))
            for index,period,room,condition,vertices,frames in animations:
                stream.write(struct.pack("<I4H12f",index,period,len(frames),room,condition,*vertices))
                for end,key,shade,blend,uv in frames:stream.write(struct.pack("<HHBBH8f",end,key,shade,blend,0,*uv))
        report.append(dict(area=area,coloredQuads=len(quads),animatedQuads=len(animations),originalFrames=sum(len(a[-1])for a in animations),bytes=output.stat().st_size))
    disc.stream.close();args.output.mkdir(parents=True,exist_ok=True);(args.output/"coverage.json").write_text(json.dumps(report,indent=2)+"\n");print("Extracted",sum(r["coloredQuads"]for r in report),"native colored surfaces across",sum(r["coloredQuads"]>0 for r in report),"of",len(report),"original areas;",sum(r["animatedQuads"]for r in report),"animated walls with",sum(r["originalFrames"]for r in report),"native frames")
if __name__=="__main__":main()
