"""Read-only oracle for the native Monomyth integer HSL palette routine."""
from pathlib import Path
import sys,struct,random,json,hashlib
ROOT=Path(__file__).resolve().parents[1];BASE=ROOT/'build/monomyth-053';OUT=BASE/'state/coat-oracle';OUT.mkdir(parents=True,exist_ok=True)
sys.path.insert(0,str(BASE/'python'))
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB
from unicorn.arm_const import *
rom=(BASE/'rom/monomyth_v1_0.gba').read_bytes();cpu=Uc(UC_ARCH_ARM,UC_MODE_THUMB);cpu.mem_map(0x08000000,len(rom));cpu.mem_write(0x08000000,rom);cpu.mem_map(0x02000000,0x40000);cpu.mem_map(0x03000000,0x10000)
fixture=BASE/'emulator/battle-start/battle-1';ram=fixture.with_name(fixture.name+'-ewram.bin').read_bytes();iram=fixture.with_name(fixture.name+'-iwram.bin').read_bytes();cpu.mem_write(0x02000000,ram);cpu.mem_write(0x03000000,iram)
s1,s2=struct.unpack_from('<II',iram,0x1240);STOP=0x03007000;PAL=0x02001000

def call(addr,args,stack=()):
 sp=0x03006000;cpu.reg_write(UC_ARM_REG_SP,sp)
 for reg,val in zip([UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_R3],args):cpu.reg_write(reg,val&0xffffffff)
 for i,v in enumerate(stack):cpu.mem_write(sp+i*4,struct.pack('<I',v))
 cpu.reg_write(UC_ARM_REG_LR,STOP|1);cpu.emu_start(addr|1,STOP,count=200000)
 if cpu.reg_read(UC_ARM_REG_PC)!=STOP:raise RuntimeError('Native palette oracle exceeded instruction bound')
 return cpu.reg_read(UC_ARM_REG_R0)
rng=random.Random(0x434f4154);colors=[]
for i in range(4096):
 color=rng.randrange(32768);deltas=[rng.randrange(-512,513)for _ in range(3)];result=call(0x0805f004,[color,*deltas]);colors.append([color,*deltas,result])
(OUT/'colors.tsv').write_text(''.join('\t'.join(map(str,row))+'\n'for row in colors),encoding='utf-8')
(OUT/'coats.bin').write_bytes(rom[0x489a30:0x489a30+405*168]);inputs=[];outputs=[];rows=[]
for i in range(810):
 species=i%405;pid=rng.getrandbits(32);ot=rng.getrandbits(32);coat=rng.randrange(16);extra=1 if i%11==0 else 0;enabled=i%9!=0
 cpu.mem_write(s2+0x15,bytes([0x10 if enabled else 0]));cpu.mem_write(s1+0x19e9,b'\0')
 base=b''.join(struct.pack('<H',rng.randrange(32768))for _ in range(16));cpu.mem_write(PAL,base)
 call(0x0805da20,[PAL,species,ot,pid],[coat,extra]);inputs.append(base);outputs.append(bytes(cpu.mem_read(PAL,32)));rows.append([species,ot,pid,coat,extra,int(enabled)])
(OUT/'inputs.bin').write_bytes(b''.join(inputs));(OUT/'outputs.bin').write_bytes(b''.join(outputs));(OUT/'palettes.tsv').write_text(''.join('\t'.join(map(str,row))+'\n'for row in rows),encoding='utf-8')
(OUT/'oracle.json').write_text(json.dumps({'romSha256':hashlib.sha256(rom).hexdigest(),'nativeColorRoutine':'0805F004','nativePaletteRoutine':'0805DA20','colorCases':len(colors),'paletteCases':len(rows),'nativeFixturesUnmodified':True},indent=2),encoding='utf-8');print('Native coat oracle:',len(colors),'colors,',len(rows),'palettes')
