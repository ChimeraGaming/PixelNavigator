"""Bounded disassembly of the verified supplied NES cartridges."""
from pathlib import Path
import argparse,sys,json
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
from py65.disassembler import Disassembler
p=argparse.ArgumentParser();p.add_argument('game',choices=['swords-serpents','pool-radiance']);p.add_argument('bank',type=int);p.add_argument('start',type=lambda x:int(x,16));p.add_argument('end',type=lambda x:int(x,16));p.add_argument('--base',type=lambda x:int(x,16));p.add_argument('--a-bank',type=int);a=p.parse_args();assert 0<a.end-a.start<=4096
rom=next((ROOT/'build'/(a.game+'-nes-053')).glob('*.nes')).read_bytes();size=int.from_bytes(rom[4:5],'little')*16384;prg=rom[16:16+size];m=[0]*65536
if a.game=='swords-serpents':
 assert 0<=a.bank<8;m[0x8000:0xc000]=prg[a.bank*16384:(a.bank+1)*16384];m[0xc000:]=prg[7*16384:]
else:
 assert 0<=a.bank<64;base=a.base or (0xc000 if a.bank==62 else 0xe000 if a.bank==63 else 0x8000);m[0xc000:]=prg[62*8192:];m[base:base+8192]=prg[a.bank*8192:(a.bank+1)*8192]
 if a.a_bank is not None:m[0xa000:0xc000]=prg[a.a_bank*8192:(a.a_bank+1)*8192]
c=MPU(memory=m);d=Disassembler(c);pc=a.start
while pc<a.end:
 n,s=d.instruction_at(pc);print(f'{pc:04x} {s}');pc+=n
