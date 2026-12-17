"""Replay native boundary classification for every original maze cell/direction."""
from pathlib import Path
import sys,struct,json,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
D=ROOT/'build/might-magic-nes-053';full=(D/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();assert hashlib.sha256(full).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';rom=full[16:16+262144];maps=(D/'native-maps/mazes.bin').read_bytes();result=bytearray();materials=bytearray();instructions=0;counts={};checks=0
for level in range(1,56):
 m=[0]*65536;m[0xc000:]=rom[-16384:];m[0x8000:0xa000]=rom[28*8192:29*8192];m[0x9e]=level;c=MPU(memory=m,pc=0xd755)
 while c.pc!=0xd772:c.step();instructions+=1
 kinds=m[0x618e:0x6191];assert all(0<=x<=5 for x in kinds);materials.extend(kinds);m[0x6200:0x6400]=maps[(level-1)*512:level*512]
 for y in range(16):
  for x in range(16):
   for face in range(4):
    m[0x9f]=x;m[0xa0]=y;m[0xa2]=face;m[0xa4]=(face+2)%4;c.pc=0xcde6;c.sp=0xff;n=0
    while c.pc!=0xce59:
     assert 0xcde6<=c.pc<0xce70 and n<500;c.step();n+=1
    instructions+=n;raw=m[0x2d3];blocked=bool(m[0x2d4]);assert raw<=3;kind=kinds[raw-1]+1 if raw else int(blocked);result.extend([kind,int(blocked),raw]);counts[kind]=counts.get(kind,0)+1;checks+=1
(D/'native-maps/boundary-types.bin').write_bytes(result);(D/'native-maps/wall-materials.bin').write_bytes(materials)
proof=dict(passed=True,checks=checks,nativeInstructions=instructions,sourceRomSha256=hashlib.sha256(full).hexdigest(),metadataLoader='Original0xd755..0xd772 writes per-map material class at0x618e..0x6190',nativeBoundary='Original0xcde6..0xce59 selects facing wall code and collision flag using0xce5d/0xce61',doorIdentity='Native forward interaction0xcc95 indexes material class; class1 text says Locked door!',materialMessages=['Solid wall!','Locked door!','Too dense!','Impassable!','Rough seas!','Too windy!'],nativeFacingRemap=list(rom[0x3a242:0x3a246]),kindCounts=counts,scope='Original native classification only. Geometry/source extraction is reused; no invented one-way arrows or replacement artwork.')
(D/'native-boundary-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
