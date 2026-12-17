"""Verify original Pool of Radiance map planes using its MMC3 tile getter."""
from pathlib import Path
import sys,json,hashlib,collections
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
FOLDER=ROOT/'build/pool-radiance-nes-053'
class Memory:
 def __init__(self,prg):self.prg=prg;self.ram=[0]*32768;self.banks=[59,60];self.select=6;self.ram[0x32]=43
 def __getitem__(self,k):
  if isinstance(k,slice):return[self[i]for i in range(*k.indices(65536))]
  if k>=0xc000:return self.prg[62*8192+k-0xc000]
  if k>=0x8000:return self.prg[self.banks[(k-0x8000)//8192]*8192+(k&8191)]
  return self.ram[k]
 def __setitem__(self,k,v):
  if k==0x8000:self.select=v&7
  elif k==0x8001:
   if self.select in(6,7):self.banks[self.select-6]=v&63
  elif k<0x8000:self.ram[k]=v
instructions=0
def run(mem,pc,a=0,x=0,y=0):
 global instructions
 c=MPU(memory=mem,pc=pc);c.a=a;c.x=x;c.y=y;c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
 for i in range(20000):
  if c.pc==0x5ffe:instructions+=i;return c
  assert c.pc>=0x8000 and mem[c.pc]!=0,'Original code bound '+hex(c.pc);c.step()
 raise AssertionError('Native getter instruction bound')
def main():
 rom=next(FOLDER.glob('*.nes')).read_bytes();assert hashlib.sha256(rom).hexdigest()=='901fe070ca01b53d9a66fde371188fc1156f446966c5bd55579e6608017d949f';prg=rom[16:16+524288];translation=list(prg[63*8192+0x1bd6:63*8192+0x1c16]);table=prg[60*8192:61*8192];rows=[];absent=[];counts=collections.Counter();checks=0;payload=bytearray()
 for id in range(33):
  logical=table[0x10ab+id];high=table[0x10cc+id]
  if not high:absent.append(id);continue
  physical=translation[logical];offset=physical*8192+(high-0xa0)*256;data=prg[offset:offset+1024];assert len(data)==1024 and 0xa0<=high<=0xbc
  mem=Memory(prg);mem.ram[0x6c]=id
  for cell in range(256):
   for face in range(4):
    expected=(data[(face//2)*256+cell]>>(4 if face%2==0 else 0))&15
    for relative in range(4):
     c=run(mem,0x831e,a=(face-relative)&3,x=relative,y=cell);assert c.a==expected,(id,cell,face,relative,c.a,expected);checks+=1
    counts[expected]+=1
  rows.append(dict(id=id,width=16,height=16,sourceLogicalBank=logical,sourcePhysicalBank=physical,sourcePointer=high*256,payloadOffset=len(payload),sha256=hashlib.sha256(data).hexdigest()));payload+=data
 out=FOLDER/'native-maps';out.mkdir(exist_ok=True);(out/'mazes.bin').write_bytes(payload);(out/'catalog.json').write_text(json.dumps(dict(version=1,game='pool_of_radiance_nes',levels=rows,nonLayoutSlots=absent,boundaryPlanes=[0,256],eventPlane=512,attributePlane=768),indent=2)+'\n')
 proof=dict(passed=True,layoutSlots=33,originalLayouts=len(rows),nonLayoutSlots=absent,cells=len(rows)*256,checks=checks,nativeInstructions=instructions,nativeGetter='831e..833d with original D646..D666 and FBAD..FBD5 MMC3 bank switching',boundaryCounts=dict(counts),sourceRomSha256=hashlib.sha256(rom).hexdigest(),payloadSha256=hashlib.sha256(payload).hexdigest(),gameMemoryWrites=0,deviceInputs=0,remaining='World/regional representation, event semantics and live map identity require independent proof')
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
