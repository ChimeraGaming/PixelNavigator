"""Recover original field party-bank animation records used by NPC actors."""
import argparse,hashlib,importlib.util,json,struct
from pathlib import Path
spec=importlib.util.spec_from_file_location("party",Path(__file__).with_name("Extract-Bof3-Party.py"));party=importlib.util.module_from_spec(spec);spec.loader.exec_module(party)
def main():
 parser=argparse.ArgumentParser();parser.add_argument("--root",type=Path,default=Path("build/issues/bof3"));parser.add_argument("--output",type=Path,required=True);args=parser.parse_args()
 discmod=party.load("disc","Inspect-Bof3-Disc.py");disc=discmod.Disc(args.root/"game.bin");banks={};sources=[];unsupported=[]
 for source in json.loads((args.root/"files.json").read_text()):
  name=source["name"].lstrip("/")
  if not name.startswith("BIN/PLCHAR/PL")or not name.endswith(".EMI"):continue
  for address,flags,packed in party.maps.chunks(disc.read(source["lba"],source["size"])):
   if address!=0x8003b800 or flags!=1:continue
   data=party.field.decompress(packed);count=party.word(data,0)//4
   for slot in range(count):
    start=party.word(data,slot*4);end=party.word(data,(slot+1)*4)if slot+1<count else len(data);bank=data[start:end];header=bank[:64].hex()
    if header in banks:
     assert banks[header]["sha256"]==hashlib.sha256(bank).hexdigest();continue
    row=dict(bytes=len(bank),sha256=hashlib.sha256(bank).hexdigest(),frames={},standing={},fallbackFrames=[]);banks[header]=row;images,palettes,animations,lookup=struct.unpack_from("<4I",bank);programs={}
    for dispatch in range((len(bank)-lookup)//3):
     image,program,flip=bank[lookup+dispatch*3:lookup+dispatch*3+3]
     assert image<party.word(bank,images)//4 and program<party.half(bank,animations)//2
     if program in programs:assert programs[program][1]==image
     else:programs[program]=(dispatch,image)
    for program,(dispatch,image)in sorted(programs.items()):
     at=animations+party.half(bank,animations+program*2);records,steps=bank[at:at+2];pointers=at+2+steps*2
     for record in range(records):
      frame=pointers+party.half(bank,pointers+record*2);assert frame<len(bank)
      if str(frame)in row["frames"]:continue
      if bank[frame]==0:row["frames"][str(frame)]={"empty":True};continue
      try:sprite,origin=party.pose(bank,dispatch,True,record=record,mirror=False)
      except ValueError as error:
       if str(error)=="Empty sprite":row["frames"][str(frame)]={"empty":True};continue
       unsupported.append(dict(file=name,slot=slot,program=program,dispatch=dispatch,record=record,frame=frame,error=str(error)));row["fallbackFrames"].append(frame);continue
      digest=hashlib.sha256(struct.pack("<2I",*sprite.size)+sprite.tobytes()).hexdigest();file="rendering/sprites/field-party/frames/"+digest+".png";target=args.output/file;target.parent.mkdir(parents=True,exist_ok=True)
      if not target.exists():sprite.save(target)
      row["frames"][str(frame)]=dict(origin,file=file)
    for direction in range(8):
     image,program,flip=bank[lookup+direction*3:lookup+direction*3+3];at=animations+party.half(bank,animations+program*2);records,steps=bank[at:at+2];pointers=at+2+steps*2;record=bank[at+3]if steps else 0;frame=pointers+party.half(bank,pointers+record*2);assert str(frame)in row["frames"]and not row["frames"][str(frame)].get("empty");row["standing"][str(direction)]=dict(row["frames"][str(frame)],flip=bool(flip))
    sources.append(dict(file=name,slot=slot,header=header,bankSha256=row["sha256"],programs=len(programs),frames=len(row["frames"])))
 disc.stream.close();target=args.output/"rendering/sprites/field-party/catalog.json";target.parent.mkdir(parents=True,exist_ok=True);target.write_text(json.dumps(banks,separators=(",",":"))+"\n")
 proof=dict(originalBanks=len(sources),sourceFrames=sum(len(v["frames"])for v in banks.values()),uniqueImages=len(list((args.output/"rendering/sprites/field-party/frames").glob("*.png"))),sources=sources,unsupported=unsupported,scope="Original native source field PLCHAR banks and independently decodable referenced records. Records exceeding their supplied source texture are explicitly recorded for fallback to the same original bank's direction-specific standing pose; no invented padding. Native mirror state remains a runtime input.")
 (args.output/"coverage.json").write_text(json.dumps(proof,indent=2)+"\n");print(json.dumps({k:v for k,v in proof.items()if k not in("sources","unsupported")}))
if __name__=="__main__":main()
