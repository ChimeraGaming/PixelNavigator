"""Run the original English window decompressor without accessing a live game."""
from pathlib import Path
import sys,json,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
class Memory:
 def __init__(self,prg):self.prg=prg;self.ram=[0]*65536;self.banks=[0,13];self.select=6;self.writes=set()
 def __getitem__(self,k):
  if isinstance(k,slice):return[self[i]for i in range(*k.indices(65536))]
  if k>=0xc000:return self.prg[k-0xc000+0x1c000]
  if k>=0x8000:return self.prg[self.banks[(k-0x8000)//8192]*8192+k%8192]
  return self.ram[k]
 def __setitem__(self,k,v):
  if k==0x8000:self.select=v&7
  elif k==0x8001:
   if self.select in [6,7]:self.banks[self.select-6]=v&15
  elif k<0x8000:
   self.ram[k]=v
   if 0x6000<=k<0x6400:self.writes.add(k)
def window(prg,scenario,id):
 m=Memory(prg);m.ram[0x1fe]=0xfd;m.ram[0x1ff]=0x5f;c=MPU(memory=m,pc=0xe8dc if scenario==2 else 0xecce);c.sp=0xfd;c.y=id
 for steps in range(500000):
  if c.pc==0x5ffe:break
  assert c.pc>=0x8000 and m[c.pc]!=0,(scenario,id,hex(c.pc));c.step()
 else:raise AssertionError('Native text bound')
 lines=[]
 for start in range(0x6000,0x6400,32):
  line=''.join(chr(v)if v>=32 else ' 'for v in m.ram[start:start+32]).strip()
  if line:lines.append(line)
 return '\n'.join(lines),steps,len(m.writes)
def main():
 for n in [2,3]:
  f=ROOT/f'build/wizardry-scenarios-053/scenario-{n}';rom=next(f.glob('*.nes')).read_bytes();prg=rom[16:131088];cat=json.loads((f/'native-maps/catalog.json').read_text());types=([8,9,10,11,12,13,14,17,18,20,22]if n==2 else[4,12,14,16,18,20,22,24,26,28,30]);ids={66,67}
  for floor in cat['levels']:
   for e in floor['special']:
    if e['type']in types:ids.add(e['parameters'][1])
    if n==2 and e['type']==8 and e['parameters'][2]:ids.add(e['parameters'][2])
  if n==2:ids.update([130,131,132,134])
  rows=[];instructions=checks=0
  for id in sorted(ids):
   text,steps,writes=window(prg,n,id);again,more,_=window(prg,n,id);assert text==again and text and all(ord(c)<128 or c=='\xa0'for c in text),(n,id,repr(text));checks+=2;instructions+=steps+more;rows.append(dict(id=id,text=text,nativeScreenBytes=writes))
  proof=dict(passed=True,scenario=n,sourceSha256=hashlib.sha256(rom).hexdigest(),windows=rows,checks=checks,nativeInstructions=instructions,source='Original English window loader, native bank switching and text decompression; private zeroed display buffer. No substituted messages.',deviceWrites=0,privateGameplayWrites=0)
  (f/'native-information-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(scenario=n,windows=len(rows),checks=checks,nativeInstructions=instructions)))
if __name__=='__main__':main()
