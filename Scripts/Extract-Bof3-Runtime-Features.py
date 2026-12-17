"""Extract original camera-facing and rotating field objects with exact native materials."""
import argparse,importlib.util,json,struct
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location("bof3_features",Path(__file__).with_name("Extract-Bof3-Native-Features.py"));features=importlib.util.module_from_spec(spec);spec.loader.exec_module(features);rebuild=features.rebuild

def packed(value):return tuple((value>>shift)&1023 for shift in (20,10,0))
def signed(value):return(value&511)-(value&512)
def material_keys(data):
    count=struct.unpack_from("<I",data,4)[0];at=16;keys=set()
    for _ in range(count):
        key,row,col,colors=struct.unpack_from("<4H",data,at);keys.add(key);at+=8+65536+colors*2
    return keys

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--root",type=Path,default=Path("build/issues/bof3"));parser.add_argument("--output",type=Path,required=True);args=parser.parse_args();disc=rebuild.discmod.Disc(args.root/"game.bin");rows={int(Path(v["name"]).stem[4:]):v for v in json.loads((args.root/"files.json").read_text())if Path(v["name"]).stem.startswith("AREA")};report=[]
    for area,source in rows.items():
        parts=rebuild.maps.gpu.chunks(disc.read(source["lba"],source["size"]));model=next(b for a,f,b in parts if a==0x80104000);vram=rebuild.maps.materials(parts)
        for donor in rebuild.DONORS.get(area,()):
            row=rows[donor];vram=np.where(vram!=0,vram,rebuild.maps.materials(rebuild.maps.gpu.chunks(disc.read(row["lba"],row["size"]))))
        labels,_=rebuild.rooms(model);known=material_keys((args.root/f"rebuilt/maps/rendering/geometry/{area:03d}.bin").read_bytes());new={};rotating=[];billboards=[]
        def texture(entry):
            key=(entry>>24)&0xbf;uv,pixels,palette,shade=rebuild.maps.texture(model,vram,entry)
            if key not in known and key not in new:
                pi=(entry>>24)&15;depth=4 if entry&0x80000000 else 8;new[key]=(483+(pi if depth==8 else 0),0 if depth==8 else pi*16,pixels,palette)
            return key,shade,rebuild.maps.blend(entry),uv.reshape(-1).tolist()
        for row,col,condition,typ,start,end in features.features(model):
            if typ not in (0x22,0x27):continue
            height,y,x=struct.unpack_from("<hbb",model,start+4);anchor=(col*16+8+x/4,-height/8,row*16+8+y/4);room=int(labels[min(row,model[1]-1),min(col,model[0]-1)])
            if typ==0x22:
                if(end-start-12)%24:raise ValueError("Invalid original rotating model boundary")
                velocity=packed(struct.unpack_from("<I",model,start+8)[0])
                for at in range(start+12,end,24):
                    rotation=packed(struct.unpack_from("<I",model,at)[0]);local=[signed(v)for i in range(4)for v in packed(struct.unpack_from("<I",model,at+4+i*4)[0])];entry=struct.unpack_from("<I",model,at+20)[0];key,shade,blend,uv=texture(entry);rotating.append((room,condition,key,shade,blend,anchor,velocity,rotation,local,uv))
            else:
                period,count=model[start+8:start+10];ends=list(model[start+10:start+10+count]);at=start+8+(count+5)//4*4
                if not period or not count or ends!=sorted(set(ends))or ends[-1]!=period or at+count*8!=end:raise ValueError("Invalid original billboard timing")
                frames=[]
                for i in range(count):
                    offsets=struct.unpack_from("<4b",model,at+i*8);entry=struct.unpack_from("<I",model,at+i*8+4)[0];key,shade,blend,uv=texture(entry);frames.append((ends[i],key,shade,blend,offsets,uv))
                billboards.append((room,condition,period,anchor,frames))
        output=args.output/f"maps/rendering/runtime/{area:03d}.bin";output.parent.mkdir(parents=True,exist_ok=True)
        with output.open("wb")as stream:
            stream.write(struct.pack("<4s3I",b"B3R1",len(new),len(rotating),len(billboards)))
            for key,(row,col,pixels,palette)in sorted(new.items()):stream.write(struct.pack("<4H",key,row,col,len(palette)));stream.write(pixels.astype("u1").tobytes());stream.write(palette.astype("<u2").tobytes())
            for room,condition,key,shade,blend,anchor,velocity,rotation,local,uv in rotating:stream.write(struct.pack("<3H2B3f18h8f",room,condition,key,shade,blend,*anchor,*velocity,*rotation,*local,*uv))
            for room,condition,period,anchor,frames in billboards:
                stream.write(struct.pack("<4H3f",room,condition,period,len(frames),*anchor))
                for end,key,shade,blend,offsets,uv in frames:stream.write(struct.pack("<2H2B4bH8f",end,key,shade,blend,*offsets,0,*uv))
        report.append(dict(area=area,newMaterials=len(new),rotatingFaces=len(rotating),billboards=len(billboards),bytes=output.stat().st_size))
    disc.stream.close();table=(args.root/"hidden-item-ram.bin").read_bytes()[0x186908:0x18a908];(args.output/"maps/rendering/runtime/native_trig.bin").write_bytes(table);(args.output/"coverage.json").write_text(json.dumps(report,indent=2)+"\n");print("Extracted",sum(r["rotatingFaces"]for r in report),"rotating faces,",sum(r["billboards"]for r in report),"camera-facing objects and",sum(r["newMaterials"]for r in report),"original materials across",len(report),"areas")
if __name__=="__main__":main()
