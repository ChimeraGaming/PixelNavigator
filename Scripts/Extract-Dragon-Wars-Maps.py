"""Extract Dragon Wars layouts and check tile addressing against the game code."""
from pathlib import Path
import importlib.util,struct,json,hashlib
S=Path(__file__).resolve().parent;s=importlib.util.spec_from_file_location('native',S/'Dragon-Wars-Native.py');n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
out=n.FOLDER/'native-maps';out.mkdir(exist_ok=True);rows=[];payload=bytearray();instructions=checks=0
for id in range(32):
 bank=2 if id<22 else 3;index=id if id<22 else id-22;p=n.PRG[bank*16384:(bank+1)*16384];pointer=struct.unpack_from('<H',p,index*2)[0];at=pointer-0x8000;w,h,flags=p[at:at+3];size=w*h*2;data=p[at+3:at+3+size];assert 1<=w<=50 and 1<=h<=34 and len(data)==size
 m=n.Memory();m.ram[0x6a2b]=id;c,count=n.run(m,0xc6a7);instructions+=count;assert m.ram[0x80]|m.ram[0x81]<<8==pointer and m.ram[0x607:0x60a]==[w,h,flags];checks+=4
 m.banks=[bank*2,bank*2+1]
 for y in range(h):
  for x in range(w):
   m.ram[0x78]=x;m.ram[0x79]=y;c,count=n.run(m,0xc886);instructions+=count;got=m.ram[0x82]|m.ram[0x83]<<8;expected=pointer+3+(y*w+x)*2;assert got==expected and bytes([m[got],m[got+1]])==data[(y*w+x)*2:(y*w+x)*2+2];checks+=3
 rows.append(dict(id=id,width=w,height=h,flags=flags,sourceBank=bank,sourcePointer=pointer,payloadOffset=len(payload),bytes=size,sha256=hashlib.sha256(data).hexdigest()));payload+=data
(out/'maps.bin').write_bytes(payload);(out/'catalog.json').write_text(json.dumps(dict(version=1,game='dragon_wars_nes',maps=rows,bytesPerCell=2),indent=2)+'\n')
proof=dict(passed=True,maps=len(rows),cells=len(payload)//2,checks=checks,nativeInstructions=instructions,selector='Original C6A7..C6EA and EAA4 MMC3 bank selection',getter='Original C886..C8BD',sourceRomSha256=hashlib.sha256(n.ROM).hexdigest(),payloadSha256=hashlib.sha256(payload).hexdigest(),liveGameInputs=0,liveMemoryWrites=0,remaining='Boundary interpretation, native quest passage overrides, event meanings and actual claimed flags')
(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
