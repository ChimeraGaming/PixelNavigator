"""Verify Might and Magic's native active-character item buffer without game writes."""
from pathlib import Path
import sys,json,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU

def run(cpu,stop,limit=5000):
 n=0
 while cpu.pc not in stop:
  assert cpu.pc>=0xc000 and n<limit,hex(cpu.pc);cpu.step();n+=1
 return n

def main():
 d=ROOT/'build/might-magic-nes-053';full=(d/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();assert hashlib.sha256(full).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';rom=full[16:16+262144];ram=(d/'native-session1/field-spawn.ram.bin').read_bytes();sram=(d/'native-session1/field-spawn.sram.bin').read_bytes();checks=0;instructions=0
 for character in range(34):
  for slot in range(12):
   for item in [1,127,128,255]:
    m=[0]*65536;m[:0x800]=ram;m[0x6000:0x8000]=sram;m[0xc000:]=rom[-16384:];m[0xe5]=0;m[0xa7]=character;base=0x6f00+character*128;m[base+0x31:base+0x3d]=[0]*12;m[base+0x31+slot]=item;cpu=MPU(memory=m,pc=0xf835);instructions+=run(cpu,{0xf83f});assert m[0x3b:0x47]==m[base+0x31:base+0x3d];checks+=1
    m[0xf1]=item;cpu.pc=0xf887;instructions+=run(cpu,{0xf896,0xf899});assert cpu.pc==0xf899 and cpu.a==1;checks+=1
    m[0xf1]=item%255+1;cpu.pc=0xf887;instructions+=run(cpu,{0xf896,0xf899});assert cpu.pc==0xf896 and cpu.a==0;checks+=1
 proof=dict(passed=True,checks=checks,nativeInstructions=instructions,sourceRomSha256=hashlib.sha256(full).hexdigest(),partySelector='0xf835:character ID at0xa7+activeIndex0xe5, native character loader0xe857',nativeRecord='0xe832 maps characterID to0x6f00+id*128; tested addressable IDs0..33; actual roster size is not inferred',inventory='12 raw item bytes at character+0x31..0x3c, copied to0x3b..0x46',nativeOwns='0xf887..0xf899 compares all12rawbytes to requested0xf1, no identity bitmask',scope='Only native active-character inventory layout/lookup verified. This is not a map reward location or permanent claim proof; map reward claims require the separate reward-lifetime proof. Private VM setup uses captured fresh game data. No Thor game inputs or live RAM writes.')
 (d/'native-inventory-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
