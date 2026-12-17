"""Read-only ARM/Thumb inspection for the supplied Monomyth cartridge."""
from pathlib import Path
import argparse,struct,sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/monomyth-053/python'))
from capstone import Cs,CS_ARCH_ARM,CS_MODE_THUMB
from capstone.arm import ARM_OP_MEM,ARM_REG_PC
parser=argparse.ArgumentParser()
parser.add_argument("start",type=lambda n:int(n,0))
parser.add_argument("end",type=lambda n:int(n,0))
args=parser.parse_args()
rom=(ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba').read_bytes()
start=args.start&0x1ffffff;end=args.end&0x1ffffff
cpu=Cs(CS_ARCH_ARM,CS_MODE_THUMB);cpu.detail=True
for ins in cpu.disasm(rom[start:end],0x08000000+start):
 extra=""
 if ins.mnemonic=="ldr" and len(ins.operands)>1 and ins.operands[1].type==ARM_OP_MEM and ins.operands[1].mem.base==ARM_REG_PC:
  at=((ins.address+4)&~3)+ins.operands[1].mem.disp
  if 0x08000000<=at<0x0a000000:extra=" ; [%08x] = %08x"%(at,struct.unpack_from("<I",rom,at-0x08000000)[0])
 print("%08x: %-10s %-8s %s%s"%(ins.address,ins.bytes.hex(),ins.mnemonic,ins.op_str,extra))
