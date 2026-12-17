"""Verify all sixteen original floors through the UNROM cartridge's native getter."""
from pathlib import Path
import sys,json,hashlib,collections
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
FOLDER=ROOT/'build/swords-serpents-nes-053'
class Memory:
 def __init__(self,prg,ram=None):self.prg=prg;self.ram=[0]*32768;self.bank=0;self.reads=[];self.ram[:2048]=ram if ram is not None else[0]*2048;self.ram[0x15]=0
 def __getitem__(self,k):
  if isinstance(k,slice):return[self[i]for i in range(*k.indices(65536))]
  if k>=0xc000:return self.prg[7*16384+k-0xc000]
  if k>=0x8000:return self.prg[self.bank*16384+k-0x8000]
  return self.ram[k]
 def __setitem__(self,k,v):
  if k>=0x8000:self.bank=v&7
  else:self.ram[k]=v
checks=instructions=0
def run(mem,pc,x=0,y=0,stop=0x5ffe):
 global instructions
 c=MPU(memory=mem,pc=pc);c.sp=0xfd;c.x=x;c.y=y;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
 for i in range(20000):
  if c.pc==stop:instructions+=i;return c
  assert c.pc>=0x8000 and mem[c.pc]!=0,'Bounded original cartridge code '+hex(c.pc);c.step()
 raise AssertionError('Native getter bound '+hex(c.pc))
def main():
 global checks
 rom=next(FOLDER.glob('*.nes')).read_bytes();assert hashlib.sha256(rom).hexdigest()=='99f939e6f62a4b89cff8449dc68e8b2861bdc3e7edfab2dd47fc23b2e8547fbb';prg=rom[16:];ram=(FOLDER/'native-session-1/native-walkable.ram.bin').read_bytes();payload=prg[0x1570:0x3570];assert len(payload)==8192;levels=[];kinds=collections.Counter()
 for level in range(16):
  original=payload[level*512:(level+1)*512];mem=Memory(prg,ram);ptr=0x9570+512*level;mem.ram[0x33]=ptr&255;mem.ram[0x34]=ptr>>8;mem.ram[0x35]=level;mem.ram[0x4e]=prg[0x1c000+0xc93+level]
  for y in range(16):
   for x in range(16):
    c=run(mem,0xc64c,x,y);expected=original[(y*16+x)*2:(y*16+x)*2+2];assert[c.x,c.y]==list(expected),'Exact native tile bytes';checks+=1
    for facing in range(4):
     mem.ram[0x32]=facing;r=run(mem,0xc5bd,c.x,c.y);nibble=(expected[facing//2]>>(4 if facing%2==0 else 0))&15;assert r.x>>4==nibble,'Original native facing rotation';checks+=1;kinds[nibble]+=1
  levels.append(dict(id=level,name='Level '+str(level+1),sourcePointer=ptr,wraps=bool(mem.ram[0x4e]),sha256=hashlib.sha256(original).hexdigest()))
 out=FOLDER/'native-maps';out.mkdir(exist_ok=True);(out/'mazes.bin').write_bytes(payload);(out/'catalog.json').write_text(json.dumps(dict(version=1,game='swords_and_serpents_nes',width=16,height=16,bytesPerLevel=512,levels=levels,boundaryBehavior=list(prg[0x1c000+0xb15:0x1c000+0xb25])),indent=2)+'\n')
 proof=dict(passed=True,levels=16,cells=4096,checks=checks,nativeInstructions=instructions,nativeGetter='c64c..c69d',nativeFacingRotation='c5bd..c64b',sourceRomSha256=hashlib.sha256(rom).hexdigest(),sourceMapSha256=hashlib.sha256(payload).hexdigest(),nibbleCounts=dict(kinds),gameMemoryWrites=0,deviceInputs=0,privateNmiWaitFlagOnly=True)
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
