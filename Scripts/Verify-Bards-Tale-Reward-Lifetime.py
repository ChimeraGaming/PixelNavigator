"""Verify native reward availability and current-party ownership separately."""
from pathlib import Path
import sys,json,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
class Native:
 def __init__(self,rom,ram,sram):
  self.rom=rom;self.m=[0]*65536;self.m[:0x800]=ram;self.m[0x6000:0x8000]=sram;self.m[0xc000:]=rom[-0x4000:];self.cpu=MPU(memory=self.m);self.select(0);self.steps=0
 def select(self,bank):self.m[0x8000:0xc000]=self.rom[bank*16384:(bank+1)*16384]
 def run(self,start,stop,limit=200000):
  self.cpu.pc=start;count=0
  while self.cpu.pc!=stop:
   assert count<limit and self.cpu.pc>=0x8000,hex(self.cpu.pc)
   if self.cpu.pc==0xc533:
    self.select(self.m[0x59]);self.cpu.pc=(self.cpu.stPopWord()+1)&65535
   else:self.cpu.step()
   count+=1
  self.steps+=count;return count
 def load(self,level):self.m[0x202]=level;return self.run(0xc121,0xc151)
 def cell(self,x,y):return (self.m[0x7f80+y*8+x//2]>>(4 if x%2==0 else 0))&15
 def capture(self,path):
  path.with_suffix('.ram.bin').write_bytes(bytes(self.m[:0x800]));path.with_suffix('.sram.bin').write_bytes(bytes(self.m[0x6000:0x8000]))
def main():
 d=ROOT/'build/bards-tale-nes-053';full=(d/"rom/Bard's Tale, The (USA).nes").read_bytes();assert hashlib.sha256(full).hexdigest()=='546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08';rom=full[16:];ram=(d/'native-session3/field-step2.ram.bin').read_bytes();sram=(d/'native-session3/field-step2.sram.bin').read_bytes();source=json.loads((d/'native-reward-source-r2.json').read_text());out=d/'reward-lifetime';out.mkdir(exist_ok=True);checks=0;cases=[]
 for record in source['sourceLocations']:
  n=Native(rom,ram,sram);level,x,y,item=record['level'],record['x'],record['y'],record['itemId'];n.m[0x203]=255;n.load(level);n.m[0x7b]=y;n.m[0x7c]=x;n.m[0x5c]=1
  for base in [0x6a9b,0x6ac6,0x6af1,0x6b1c,0x6b47,0x6b72]:n.m[base+0x23:base+0x2b]=[0]*8
  initial=bytes(n.m[0x7d80:0x8000]);ready=n.cell(x,y);assert ready!=0;checks+=1;n.capture(out/f'level{level}-before')
  prerequisite=record.get('prerequisiteItemId',0)
  if prerequisite:n.select(3);n.m[0x2a7]=prerequisite;n.run(0x98d6,0x99f4);assert n.m[0x6abe]==prerequisite;checks+=1
  n.capture(out/f'level{level}-eligible')
  if record['eventNibblesClearBeforeReward']:
   n.m[0x2b9]=y;n.m[0x2ba]=x;n.m[0x260]=4;n.run(0xcb80,0xcbd8);n.m[0x2df]=n.m[0x2e1];n.run(0xd293,0xd2b6);assert n.cell(x,y)==0;assert item not in n.m[0x6abe:0x6ac6];checks+=2
  n.capture(out/f'level{level}-entered');unchanged=bytes(n.m[0x7d80:0x8000]);same_steps=n.load(level);assert bytes(n.m[0x7d80:0x8000])==unchanged;assert same_steps<100;checks+=2
  n.select(3);n.m[0x2a7]=item;n.run(0x98d6,0x99f4);assert item in n.m[0x6abe:0x6ac6];checks+=1;n.capture(out/f'level{level}-picked')
  n.load(0);n.load(level);assert bytes(n.m[0x7d80:0x8000])==initial;assert n.cell(x,y)==ready;assert item in n.m[0x6abe:0x6ac6];checks+=3;n.capture(out/f'level{level}-revisited-owned')
  n.select(3);before=bytes(n.m[0x6a9b:0x6b9d]);n.m[0x2a7]=item;n.run(0x98d6,0x99f4);assert bytes(n.m[0x6a9b:0x6b9d])==before;checks+=1
  n.m[0x6abe+n.m[0x6abe:0x6ac6].index(item)]=0;n.select(3);n.m[0x2a7]=item;n.run(0x98d6,0x99f4);assert item in n.m[0x6abe:0x6ac6];checks+=1
  cases.append(dict(level=level,x=x,y=y,itemId=item,eventNibble=ready,preRewardClear=record['eventNibblesClearBeforeReward'],prerequisiteItemId=prerequisite,sameLevelKeepsEventState=True,reentryRestoresOriginalEvent=True,currentPartyOwnershipSuppressesDuplicate=True,privateRemovalAllowsGrantAgain=True,nativeInstructions=n.steps))
 identity_checks=0
 for member in range(6):
  for slot in range(8):
   for item in [54,55,56,57,58,88]:
    for flag in [0,128]:
     n=Native(rom,ram,sram);n.m[0x60]=member;n.m[0x61]=slot;n.m[0x6a9b+43*member+0x23+slot]=item|flag;n.run(0xe4b0,0xe4c5);assert n.m[0x349]==item;identity_checks+=1
 proof=dict(passed=True,checks=checks,cases=cases,nativeInventoryIdentityChecks=identity_checks,nativeInventoryIdentity='0xe4b0..0xe4c5 resolves selected native inventory slot and AND0x7f, matching native use/name handling. Flag bit does not change owned item identity. The grant duplicate loop compares raw bytes, so it can differ for flagged items; markers follow actual inventory identity.',
nativeLoaderGate='0xc121..0xc151, cached map0x0203, original bank1loader',nativeAvailability='Current event layer nibble0x7f80, before-reward clear0xd293; retained for same level and restored on native level reentry',nativeOwned='Original unique-item grant0x98d6 checks only current party8slot inventories at character+0x23, six native unique IDs; no permanent collection bit used by these six reward handlers',scope='Private original6502execution. Fixtures use captured fresh private character pose/data and original native map loader, with isolated inventory setups. No Thor input/RAM writes or user-save changes. Event clearing is availability, never collection. Markers may show known reward not currently held, with availability separate; hide only on actual native ownership.',romSha256=hashlib.sha256(full).hexdigest())
 (out/'proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
