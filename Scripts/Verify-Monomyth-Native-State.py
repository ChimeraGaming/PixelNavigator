"""Compare Monomyth's game getters with the Java codec in a local CPU replay."""
from pathlib import Path
import struct,sys,random,json,subprocess
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/monomyth-053/python'))
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB
from unicorn.arm_const import *
BASE=ROOT/'build/monomyth-053';OUT=BASE/'state/oracle';OUT.mkdir(parents=True,exist_ok=True)
rom=(BASE/'rom/monomyth_v1_0.gba').read_bytes()
cpu=Uc(UC_ARCH_ARM,UC_MODE_THUMB);cpu.mem_map(0x08000000,0x2000000);cpu.mem_write(0x08000000,rom);cpu.mem_map(0x02000000,0x40000);cpu.mem_map(0x03000000,0x10000)
STOP=0x03007000;RECORD=0x02001000

def call(address,*args):
 cpu.reg_write(UC_ARM_REG_SP,0x03006000)
 for reg,value in zip([UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_R3],args):cpu.reg_write(reg,value)
 cpu.reg_write(UC_ARM_REG_LR,STOP|1);cpu.emu_start(address|1,STOP,count=200000)
 if cpu.reg_read(UC_ARM_REG_PC)!=STOP:raise RuntimeError('Native getter exceeded instruction bound')
 return cpu.reg_read(UC_ARM_REG_R0)

def getter(raw,field):
 cpu.mem_write(RECORD,bytes(raw));return call(0x080576f0,RECORD,field,0)

FIELDS=[11,56,57,58,59,60,61,62,63,12,25,32,38,92,46,45]+list(range(13,21))+list(range(26,32))+list(range(39,45))
raws=[];expected=[];rng=random.Random(0x4d4f4e45)
for index in range(192):
 raw=bytearray(100);pid=(rng.getrandbits(32)//24)*24+(index%24);pid&=0xffffffff;ot=rng.getrandbits(32)
 struct.pack_into('<II',raw,0,pid,ot);raw[8:18]=bytes([0xbd,0xe6,0xd5,0xd7,0xdf,0xe0,0xdd,0xe7,0xe7,255]);raw[18]=2;raw[19]=2
 struct.pack_into('<HH',raw,28,0,0);raw[84]=5;raw[85]=255
 for at in [86,88,90,92,94,96,98]:struct.pack_into('<H',raw,at,rng.randrange(10,80))
 struct.pack_into('<H',raw,86,5)
 blocks=[bytearray(rng.randbytes(12))for _ in range(4)]
 species=[1,173,311,398,404,34,15,87][index%8];struct.pack_into('<HHI',blocks[0],0,species,rng.randrange(447),rng.randrange(1000000));blocks[0][10]=(blocks[0][10]&0xe0)|rng.randrange(1,28)
 for n in range(4):struct.pack_into('<H',blocks[1],n*2,rng.randrange(1,514));blocks[1][8+n]=rng.randrange(1,40)
 blocks[3][7]&=0x3f;blocks[3][11]=(blocks[3][11]&0xcf)|((index%3)<<4)
 # Arrange with the actual cartridge GetSubstruct, then encrypt with the actual cartridge cipher.
 for block,data in enumerate(blocks):
  at=call(0x08056db8,RECORD,pid,block)-RECORD;raw[at:at+12]=data
 struct.pack_into('<H',raw,28,sum(struct.unpack('<24H',raw[32:80]))&65535)
 cpu.mem_write(RECORD,bytes(raw));call(0x08056c60,RECORD);raw=bytearray(cpu.mem_read(RECORD,100))
 values=[getter(raw,f)for f in FIELDS];shiny=call(0x0805d2d4,ot,pid,species,values[13]);values.append(shiny)
 raws.append(raw);expected.append(values)
# Natural, unmodified mGBA party records are covered as well as all native shuffle orders.
for path in sorted((BASE/'emulator').rglob('*-ewram.bin')):
 data=path.read_bytes();count=data[0x25905]
 if count<1 or count>6:continue
 for slot in range(count):
  raw=data[0x25908+slot*100:0x25908+(slot+1)*100]
  if raw in raws:continue
  try:
   values=[getter(raw,f)for f in FIELDS];pid,ot=struct.unpack_from('<II',raw);values.append(call(0x0805d2d4,ot,pid,values[0],values[13]));raws.append(raw);expected.append(values)
  except Exception:pass
(OUT/'records.bin').write_bytes(b''.join(raws))
(OUT/'expected.tsv').write_text('\n'.join('\t'.join(map(str,row))for row in expected)+'\n')
(OUT/'oracle.json').write_text(json.dumps({'romSha256':__import__('hashlib').sha256(rom).hexdigest(),'records':len(raws),'nativeGetters':FIELDS,'nativeCipher':hex(0x08056c60),'nativeGetMonData':hex(0x080576f0),'nativeShinyPredicate':hex(0x0805d2d4),'unmodifiedNativeFixtures':len(raws)-192},indent=2))
print(json.dumps({'records':len(raws),'nativeFieldsPerRecord':len(FIELDS)+1,'output':str(OUT)},indent=2))
