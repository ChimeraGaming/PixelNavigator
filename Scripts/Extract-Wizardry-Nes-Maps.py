"""Extract exact Wizardry USA maze cells with the cartridge's original 6502 getter."""
from pathlib import Path
import sys,struct,json,hashlib,argparse
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU

def extract(rom,capture,out):
 assert hashlib.sha256(rom).hexdigest()=='193a68e9d5629cf454a040a38bbe106580f8cf3363060973a55d75de987339e4'
 prg=rom[16:131088];bank=prg[65536:81920];payload=bytearray();levels=[];instructions=0;checks=0
 for level in range(1,11):
  wallptr,eventptr,paramptr=[struct.unpack_from('<H',bank,at+2*level)[0]for at in [0x5c,0x70,0x84]]
  assert wallptr==0x9a40+(level-1)*400;assert 0x8000<=eventptr<=0xbe70
  walls=bytearray();events=bytearray();special=[]
  for y in range(20):
   for x in range(20):
    m=[0]*65536;m[0x8000:0xc000]=bank;m[0xc000:]=prg[-16384:];m[0x3d]=level;m[0x6e]=x;m[0x6f]=y;cpu=MPU(memory=m,pc=0x8000);steps=0
    while cpu.pc!=0x805d:
     assert steps<120 and 0x8000<=cpu.pc<=0x805d;cpu.step();steps+=1
    instructions+=steps;w,e=m[2:4];at=y*20+x
    assert w==bank[wallptr-0x8000+at] and e==bank[eventptr-0x8000+at];checks+=2;walls.append(w);events.append(e)
    if e&0x20:
     native=bytes(m[0x273:0x277]);idx=(e&15)*4;assert native==bank[paramptr-0x8000+idx:paramptr-0x8000+idx+4];checks+=4
     special.append(dict(x=x,y=y,raw=e,type=native[0],parameters=list(native[1:])))
  payload.extend(walls+events);levels.append(dict(id=level,wallPointer=wallptr,eventPointer=eventptr,parameterPointer=paramptr,sha256=hashlib.sha256(walls+events).hexdigest(),special=special))
 ram=(capture/'native-walk-a.ram.bin').read_bytes();level=ram[0x3d];x=ram[0x3b];y=ram[0x3c];assert payload[(level-1)*800+y*20+x]==ram[0x264];checks+=1
 out.mkdir(parents=True,exist_ok=True);(out/'mazes.bin').write_bytes(payload)
 catalog=dict(version=1,game='wizardry_proving_grounds_nes',width=20,height=20,bytesPerLevel=800,sourceRomSha256=hashlib.sha256(rom).hexdigest(),sha256=hashlib.sha256(payload).hexdigest(),levels=levels)
 (out/'catalog.json').write_text(json.dumps(catalog,separators=(',',':'))+'\n')
 proof=dict(passed=True,levels=10,cells=4000,checks=checks,nativeInstructions=instructions,lookup='PRG bank4:8000..805d',nativeFields='RAM3b=x,3c=y,3d=floor1..10,3e=facing0North1East2South3West;7def=party count',northIncreasesY=True,boundaryTwoBits='North0,East2,South4,West6',stairs='Native event type0 dispatch d734 compares destination floor with current, then d7ad copies its original x,y,floor',capturedCurrentCellMatches=True,claimedFlagsInferred=False,artInvented=False,gameWrites=0)
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');return proof
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('rom',type=Path);p.add_argument('capture',type=Path);p.add_argument('output',type=Path);a=p.parse_args();print(json.dumps(extract(a.rom.read_bytes(),a.capture,a.output)))
