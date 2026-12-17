"""Read all original Might and Magic NES mazes through its native loader."""
from pathlib import Path
import sys,json,struct,hashlib,argparse
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU

def main():
 p=argparse.ArgumentParser();p.add_argument('rom',type=Path);p.add_argument('capture',type=Path);p.add_argument('output',type=Path);a=p.parse_args();rom=a.rom.read_bytes();prg=rom[16:16+262144]
 assert hashlib.sha256(rom).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44'
 ptr=struct.unpack_from('<55H',prg,0x38e00);assert ptr==tuple(0x8e6e+i*78 for i in range(55));records=[];payload=[];checks=0
 for i,pointer in enumerate(ptr):
  meta=prg[0x38000+pointer-0x8000:0x38000+pointer-0x8000+78];bank,offset=meta[74:76];assert bank<32 and offset<16
  m=[0]*65536;m[0xc000:]=prg[-0x4000:];m[0x8000:0xa000]=prg[bank*8192:(bank+1)*8192];m[0x61bd]=offset;cpu=MPU(memory=m,pc=0xd7a8);n=0
  while cpu.pc!=0xd7d1:
   assert n<5000 and cpu.pc>=0xc000;cpu.step();n+=1
  walls=bytes(m[0x6200:0x6400]);source=bank*8192+offset*512;assert walls==prg[source:source+512];checks+=512
  name=''.join(chr(v+55) if 10<=v<=35 else str(v) if v<10 else ' ' if v==254 else '' for v in meta[:13]).strip()
  records.append(dict(id=i+1,name=name,sourceBank=bank,sourceOffset=offset,nativeInstructions=n,sha256=hashlib.sha256(walls).hexdigest()));payload.append(walls)
 actual=a.capture.read_bytes()[0x200:0x400];assert actual==payload[0];a.output.mkdir(parents=True,exist_ok=True)
 (a.output/'mazes.bin').write_bytes(b''.join(payload));(a.output/'metadata.bin').write_bytes(bytes(v for m in records for v in [m['sourceBank'],m['sourceOffset']]));(a.output/'catalog.json').write_text(json.dumps({'version':1,'game':'might_and_magic_nes','width':16,'height':16,'levels':records},indent=2)+'\n')
 proof=dict(passed=True,levels=55,sourceRomSha256=hashlib.sha256(rom).hexdigest(),nativeMetadataTable='bank28:0x8e00,55 pointers;78-byte records',loader='0xd7a8..0xd7d1',capturedSorpigalMatches=True,checks=checks+512,scope='Original maze walls/attributes and map names only; item meanings and claims not inferred')
 (a.output/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
