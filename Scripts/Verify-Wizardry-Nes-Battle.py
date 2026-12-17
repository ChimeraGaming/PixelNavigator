"""Execute original Wizardry enemy-group initialization and verify every native HP/status slot."""
from pathlib import Path
import sys,json,hashlib
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-nes-053';sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
rom=(P/'original/Wizardry - Proving Grounds of the Mad Overlord (USA).nes').read_bytes();prg=rom[16:131088];ram=(P/'native-research3/native-murphy-combat.ram.bin').read_bytes();sram=(P/'native-research3/native-murphy-combat.sram.bin').read_bytes();checks=steps=cases=0;largest=0;counts=set()
for enemy in range(101):
 for group in range(1,5):
  for level in [1,5,10]:
   for rng in [(0,0),(19,128)]:
    m=[0]*65536;m[:2048]=ram;m[0x6000:0x8000]=sram;m[0x8000:0xc000]=prg[6*16384:7*16384];m[0xc000:]=prg[-16384:];m[0xfb]=6;m[0xf]=enemy;m[0x3d]=level;m[0x40],m[0x41]=rng;m[0x7bba:0x7bde]=[255]*36
    c=MPU(memory=m,pc=0xe02d);c.x=group;c.sp=0xfd;m[0x1fe]=0xfd;m[0x1ff]=0x5f
    for n in range(30000):
     if c.pc==0x5ffe:break
     if c.pc==0xc1b5:
      bank=c.a&7;m[0x8000:0xc000]=prg[bank*16384:(bank+1)*16384];c.pc=c.stPopWord()+1
     else:
      assert c.pc>=0x8000,(enemy,group,hex(c.pc));c.step()
    else:raise AssertionError('Original group instruction bound')
    steps+=n;count=m[0x7ac4+group];assert 1<=count<=9;counts.add(count);assert m[0x7ad1+group]==enemy;assert m[0x7ac8+group]==prg[0x14000+enemy*128+0x62];checks+=3
    start=(group-1)*9
    for i in range(9):
     at=start+i;status=m[0x7bba+at]
     if i<count:
      h=m[0x7be4+at]+m[0x7c0e+at]*256;maximum=m[0x7c38+at]+m[0x7c62+at]*256;assert status==0 and 0<h==maximum<=32767,(enemy,group,i,h,maximum,status);largest=max(largest,h);checks+=3
     else:assert status==255;checks+=1
    cases+=1
proof=dict(passed=True,sourceSha256=hashlib.sha256(rom).hexdigest(),cases=cases,checks=checks,nativeInstructions=steps,enemyIds=101,groups=4,floorRange=[1,5,10],nativeGroupSizes=sorted(counts),largestGeneratedHp=largest,source='Original fixed-bank e02d..e0a9, cf2a data copy, e0d0 HP dice, bank5 original records. Only MMC1 bank-selection hardware effect emulated.',nativeGroupStartIndices=list(prg[-16384+0x2028:-16384+0x202d]) if False else list(prg[-16384+0x2028:-16384+0x202d]),hp='Native indices6..41; low7bde/high7c08, maximumlow7c32/high7c5c, status7bb4; native group size7ac5..8, species7ad2..5',liveRamWrites=0)
(P/'native-battle-hp-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
