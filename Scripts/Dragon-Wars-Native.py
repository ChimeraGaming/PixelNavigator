"""Native MMC3 memory and bounded original-code execution for Dragon Wars research."""
from pathlib import Path
import sys,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
FOLDER=ROOT/'build/dragon-wars-nes-053';ROM=next(FOLDER.glob('*.nes')).read_bytes();assert hashlib.sha256(ROM).hexdigest()=='37079e812285e857d1d7ac0b23e69d56713f9f3cfc1fef8785278f8e4be4321f'
PRG=ROM[16:262160];CHR=ROM[262160:]
class Memory:
 def __init__(self,bank=0,ram=None,sram=None):
  self.ram=[0]*32768;self.select=6;self.mode=0;self.banks=[bank*2,bank*2+1];self.instructions=0
  if ram is not None:self.ram[:2048]=ram
  if sram is not None:self.ram[0x6000:0x8000]=sram
 def __getitem__(self,k):
  if isinstance(k,slice):return [self[i]for i in range(*k.indices(65536))]
  k&=65535
  if k>=0xe000:return PRG[31*8192+(k&8191)]
  if k>=0xc000:return PRG[(self.banks[0] if self.mode&64 else 30)*8192+(k&8191)]
  if k>=0xa000:return PRG[self.banks[1]*8192+(k&8191)]
  if k>=0x8000:return PRG[(30 if self.mode&64 else self.banks[0])*8192+(k&8191)]
  if k<0x2000:return self.ram[k&2047]
  return self.ram[k]
 def __setitem__(self,k,v):
  v&=255
  if k==0x8000:self.select=v&7;self.mode=v&192
  elif k==0x8001:
   if self.select in (6,7):self.banks[self.select-6]=v&31
  elif k<0x2000:self.ram[k&2047]=v
  elif k<0x8000:self.ram[k]=v
 def copy(self):
  m=Memory();m.ram=self.ram.copy();m.select=self.select;m.mode=self.mode;m.banks=self.banks.copy();return m

def run(mem,pc,a=0,x=0,y=0,max_steps=200000,hooks=None):
 c=MPU(memory=mem,pc=pc);c.a=a;c.x=x;c.y=y;c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
 for steps in range(max_steps):
  if c.pc==0x5ffe:mem.instructions+=steps;return c,steps
  if hooks and c.pc in hooks:
   hooks[c.pc](c,mem);continue
  if c.pc<0x8000 or mem[c.pc]==0:raise ValueError('Original code escaped '+hex(c.pc))
  c.step()
 raise ValueError('Original code exceeded bound '+hex(c.pc))
