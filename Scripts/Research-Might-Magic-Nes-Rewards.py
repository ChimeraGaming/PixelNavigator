"""Inspect map scripts in isolation; candidate rewards still need verification."""
from pathlib import Path
import sys,json,struct,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU

class Memory:
 def __init__(self,rom,ram,sram,bank):
  self.rom=rom;self.ram=[0]*65536;self.ram[:0x800]=ram;self.ram[0x6000:0x8000]=sram;self.banks=[bank,29];self.select=6;self.ram[0x207]=bank;self.ram[0x208]=29;self.ram[0x511]=bank;self.ram[0x512]=29;self.writes=[]
 def __getitem__(self,k):
  if isinstance(k,slice):return [self[i] for i in range(*k.indices(65536))]
  if k>=0xc000:return self.rom[-16384+k-0xc000]
  if k>=0x8000:return self.rom[self.banks[(k-0x8000)//8192]*8192+k%8192]
  return self.ram[k%0x10000]
 def __setitem__(self,k,v):
  assert 0<=v<=255
  if k==0x8000:self.select=v&7
  elif k==0x8001:
   if self.select in (6,7):self.banks[self.select-6]=v&31
  elif k<0x8000:self.ram[k]=v

UI={0xf8be,0xf8fb,0xf974,0xf947,0xf823,0xf7f0,0xa7b3,0xc272,0xd210,0xd82a,0xd82d,0xf8ac,0xe989,0xc29f,0xd0a8}
# Rendering/UI only. Unknown paths stop instead of silently stubbing effects.
def run(m,entry,choice,limit=10000):
 c=MPU(memory=m,pc=entry);c.sp=0xfb;m[0x1fc]=0xff;m[0x1fd]=0x4f;n=0;calls=[];stores=[]
 while c.pc!=0x5000:
  if n>=limit:return f'limit:{m.banks[0]}:{c.pc:04x}',n,calls,stores
  pc=c.pc
  if pc in UI and (pc!=0xa7b3 or m.banks[1]==29):calls.append(hex(pc));c.pc=c.stPopWord()+1;n+=1;continue
  if pc==0xf905:m[0xf0]=choice;c.pc=c.stPopWord()+1;n+=1;continue
  if pc==0xf943:m[0xf0]=1;c.pc=c.stPopWord()+1;n+=1;continue
  if pc in (0xf96b,):return 'battle',n,calls,stores
  if not 0x8000<=pc<0x10000:return 'unexpected:'+hex(pc),n,calls,stores
  op=m[pc]
  if op==0:return 'brk:'+hex(pc),n,calls,stores
  if op in (0x85,0x95,0x8d,0x9d,0x99,0x91):
   addr=None
   if op==0x85:addr=m[pc+1]
   elif op==0x95:addr=(m[pc+1]+c.x)&255
   elif op==0x8d:addr=m[pc+1]+256*m[pc+2]
   elif op==0x9d:addr=(m[pc+1]+256*m[pc+2]+c.x)&65535
   elif op==0x99:addr=(m[pc+1]+256*m[pc+2]+c.y)&65535
   elif op==0x91:zp=m[pc+1];addr=(m[zp]+256*m[(zp+1)&255]+c.y)&65535
   if 0x3b<=addr<=0x46 or addr==0x9d and c.a==0x41:stores.append([m.banks[0],hex(pc),hex(addr),c.a])
  c.step();n+=1
 return 'returned',n,calls,stores

def main():
 d=ROOT/'build/might-magic-nes-053';full=(d/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();assert hashlib.sha256(full).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';rom=full[16:16+262144];ram=(d/'native-session1/field-spawn.ram.bin').read_bytes();sram=(d/'native-session1/field-spawn.sram.bin').read_bytes();maps=(d/'native-maps/mazes.bin').read_bytes();out=[];failed={};count=0
 for level in range(1,56):
  bank,entry=rom[0x3a1b7+(level-1)*2:0x3a1b9+(level-1)*2];walls=maps[(level-1)*512:level*512]
  for cell in range(256):
   if not walls[256+cell]&128:continue
   for face in range(4):
    for choice in (1,2):
     m=Memory(rom,ram,sram,bank);m[0x9d]=0;m[0x9e]=level;m[0x9f]=cell&15;m[0xa0]=cell>>4;m[0xa1]=cell;m[0xa2]=face;m[0xa6]=1;m[0xa7]=0;m.ram[0x6200:0x6400]=walls
     # Isolated synthetic empty backpack, current native character record/lookup unchanged.
     m.ram[0x6f31:0x6f3d]=[0]*12
     reason,n,calls,stores=run(m,0x8000+entry*3,choice);count+=1
     grant=[x for x in stores if x[3]>=171]
     if grant:out.append(dict(level=level,x=cell&15,y=cell>>4,face=face,choice=choice,bank=bank,entry=entry,stop=reason,nativeInstructions=n,inventoryStores=grant,finalInventory=m.ram[0x6f31:0x6f3d],uiCalls=sorted(set(calls))))
     if reason not in ('returned','battle'):failed[reason]=failed.get(reason,0)+1
 proof=dict(researchOnly=True,notDeployed=True,paths=count,candidates=out,stoppedPaths=failed,scope='Original native map scripts with isolated inventory and deterministic UI choices. Unknown paths stop. Candidate inventory writes require separate eligibility, actual grant, persistence and native flag proof before deployment.')
 (d/'reward-candidate-research-r2.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(paths=count,candidates=len(out),stopped=failed)));print('\n'.join(str({k:r[k] for k in ('level','x','y','face','choice','stop','inventoryStores')}) for r in out))
if __name__=='__main__':main()
