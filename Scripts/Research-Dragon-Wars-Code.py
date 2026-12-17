"""Disassemble the Dragon Wars prototype's 6502 code in its MMC3 bank windows."""
from pathlib import Path
import sys,argparse,json
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
from py65.disassembler import Disassembler
ROM=next((ROOT/'build/dragon-wars-nes-053').glob('*.nes')).read_bytes();PRG=ROM[16:262160];CHR=ROM[262160:]
def memory(bank=0):
 m=[0]*65536;m[0x8000:0xc000]=PRG[bank*16384:(bank+1)*16384];m[0xc000:]=PRG[-16384:];return m
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('bank',type=lambda s:int(s,0));p.add_argument('start',type=lambda s:int(s,0));p.add_argument('end',type=lambda s:int(s,0));a=p.parse_args();m=memory(a.bank);d=Disassembler(MPU(memory=m));pc=a.start
 while pc<a.end:
  n,s=d.instruction_at(pc);print(f'{pc:04X} {bytes(m[pc:pc+n]).hex():6} {s}');pc+=n
