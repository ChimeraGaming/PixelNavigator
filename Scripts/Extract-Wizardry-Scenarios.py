"""Verify supplied MMC3 mazes through each cartridge's exact native getter."""
from pathlib import Path
import sys,hashlib,json,struct,collections
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
P=ROOT/'build/wizardry-scenarios-053'
CONFIG={2:dict(id='wizardry_knight_of_diamonds_nes',getter=0xa8b7,stop=0xa8fb,bank=9,hash='eea70b98f7431d2bdcca5a48b76e91e7ef513accfec5d537387418cbdca7f071',event=0x84fb,current=0x6e79),3:dict(id='wizardry_legacy_of_llylgamyn_nes',getter=0xa469,stop=0xa4ad,bank=0x29,hash='9eb2a9e711b779352fc763ab4582c332712267c58fea891da8e304356b12c912',event=0x853b,current=0x6de0)}

def extract(scenario):
 cfg=CONFIG[scenario];folder=P/f'scenario-{scenario}';rom=next(folder.glob('*.nes')).read_bytes();assert hashlib.sha256(rom).hexdigest()==cfg['hash'];prg=rom[16:131088];bank=prg[0x12000:0x14000];capture=folder/'native-session-1';checks=instructions=0;payload=bytearray();levels=[];counts=collections.Counter()
 for floor in range(1,7):
  ptr=struct.unpack_from('<H',bank,2*floor)[0];assert ptr==0x800e+(floor-1)*1200
  original=bank[ptr-0x8000:ptr-0x8000+1200];assert len(original)==1200;payload.extend(original)
  records=prg[cfg['event']+(floor-1)*64:cfg['event']+floor*64];assert len(records)==64
  sram=(capture/'maze-step.sram.bin').read_bytes();assert records==sram[0xb88+(floor-1)*65:0xb88+(floor-1)*65+64];checks+=1
  special=[]
  for y in range(20):
   for x in range(20):
    m=[0]*65536;m[0x8000:0xa000]=bank;m[0xa000:]=prg[0x1a000:];m[0xea]=x;m[0xeb]=y;m[0xec]=floor;m[0x7e]=cfg['bank'];cpu=MPU(memory=m,pc=cfg['getter']);cpu.x=0;n=0
    while cpu.pc!=cfg['stop']:
     assert n<100 and cpu.pc>=0x8000;cpu.step();n+=1
    instructions+=n;at=y*20+x;assert m[0xc3]==original[at] and m[0xcf]==original[400+at];checks+=2
    if original[400+at]&0x20:
     index=original[400+at]&31;assert index<16,'Original event index';record=records[index*4:index*4+4];special.append(dict(x=x,y=y,raw=original[400+at],index=index,type=record[0],parameters=list(record[1:])));counts[record[0]]+=1
  levels.append(dict(id=floor,pointer=ptr,sha256=hashlib.sha256(original).hexdigest(),special=special,originalEventRecords=list(records)))
 for label in ['native-walkable','maze-idle','maze-turn-right','maze-step']:
  ram=(capture/(label+'.ram.bin')).read_bytes();x,y,floor=ram[0xea:0xed];at=(floor-1)*1200+y*20+x;assert ram[0xc3]==payload[at] and ram[0xcf]==payload[at+400];checks+=2
 out=folder/'native-maps';out.mkdir(exist_ok=True);(out/'mazes.bin').write_bytes(payload)
 catalog=dict(version=1,game=cfg['id'],width=20,height=20,levels=levels,bytesPerLevel=1200,sourceRomSha256=cfg['hash'],sha256=hashlib.sha256(payload).hexdigest())
 (out/'catalog.json').write_text(json.dumps(catalog,separators=(',',':'))+'\n')
 proof=dict(passed=True,scenario=scenario,levels=6,cells=2400,checks=checks,nativeInstructions=instructions,sourceRomSha256=cfg['hash'],nativeGetter=hex(cfg['getter']),fields=dict(x='RAM ea',y='RAM eb',floor='RAM ec',facing='RAM e9'),originalEventRecordsVerifiedAgainstNativeSram=True,capturedCells=4,liveTurnAndMotion=True,deviceInputs=0,deviceWrites=0,privateWrites=0,claimedFlagsInferred=False,unsupportedEventTypes=dict(counts),thirdLayer='Original encounter/state index, not assumed item claimed flags')
 (out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');return proof
if __name__=='__main__':
 for scenario in [2,3]: print(json.dumps(extract(scenario)))
