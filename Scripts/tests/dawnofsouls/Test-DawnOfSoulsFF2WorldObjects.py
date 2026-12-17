"""Execute the original FF2 world-object draw loop with allocation/queue boundaries stubbed.

The native getter, flags, ten-record iteration, viewport checks, coordinates,
priority selection, palette/base tile and frame lookup all execute from ROM.
No device, original save, or production state is modified.
"""
import argparse
import json
import struct
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[3]/'Tools/pylibs'))
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB,UC_HOOK_CODE
from unicorn.arm_const import *

class NativeWorldObjects:
    def __init__(self,rom,ram):
        self.rom=rom;self.ram=ram;self.queued=[]
        u=self.u=Uc(UC_ARCH_ARM,UC_MODE_THUMB);u.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
        u.mem_map(0x08000000,0x1000000);u.mem_write(0x08000000,rom)
        u.mem_map(0x02000000,0x40000);u.mem_map(0x03000000,0x8000)
        self.field=struct.unpack_from('<I',ram,struct.unpack_from('<I',ram,0x1f20+0x139c)[0]-0x02000000+0xc4)[0]
        self.position=struct.unpack_from('<I',ram,self.field-0x02000000+0x1562c)[0]
        u.hook_add(UC_HOOK_CODE,self.hook)
    def hook(self,u,address,size,unused):
        # Stack-local object construction, resource ownership and render queue are
        # replaced; the native read-only frame table lookup remains original.
        if address==0x08014cd0:u.mem_write(u.reg_read(UC_ARM_REG_R0),bytes(12))
        elif address==0x08014c8c:u.mem_write(u.reg_read(UC_ARM_REG_R0)+8,struct.pack('<I',u.reg_read(UC_ARM_REG_R1)))
        elif address==0x08014f10:pass
        elif address==0x08000f60:
            raw=bytes(u.mem_read(u.reg_read(UC_ARM_REG_R1),16))
            x,y,attr,palette,tile,flags,frame=struct.unpack('<hhBBHII',raw)
            self.queued.append(dict(x=x,y=y,palette=palette,tile=tile,priority=flags&3,frame=frame))
        else:return
        u.reg_write(UC_ARM_REG_PC,u.reg_read(UC_ARM_REG_LR))
    def run(self,slot,physical_flags,dy=0,semantic_flags=0):
        u=self.u;u.mem_write(0x02000000,self.ram);self.queued.clear()
        root=self.field-0x02000000;at=root+0xb988+slot*12
        kind=self.ram[at];x,y=struct.unpack_from('<HH',self.ram,at+2)
        u.mem_write(0x02001f20+0x4c4,struct.pack('<H',physical_flags))
        u.mem_write(0x02001f20+0x4b4,struct.pack('<H',semantic_flags))
        u.mem_write(self.field+0x15be8,b'\0')
        u.mem_write(self.position+0x24,struct.pack('<HH',x*128,(y*8+dy)*16))
        u.reg_write(UC_ARM_REG_SP,0x03007ff0);u.reg_write(UC_ARM_REG_R0,self.field);u.reg_write(UC_ARM_REG_LR,0x08000001)
        u.emu_start(0x080e4e2d,0x08000000,count=100000)
        assert u.reg_read(UC_ARM_REG_PC)==0x08000000,'Original world draw loop did not return'
        shape=struct.unpack_from('<I',self.rom,0x25a2d4+kind*4)[0]-0x08000000
        table=struct.unpack_from('<H',self.rom,shape+8)[0]*2
        frame=0x08000000+shape+struct.unpack_from('<H',self.rom,shape+table)[0]*2
        return [entry for entry in self.queued if entry['frame']==frame]

def audit(rom,ram):
    native=NativeWorldObjects(rom,ram);report=[]
    for slot in range(10):
        entries=native.run(slot,0)
        assert len(entries)==1,(slot,'Missing original native draw')
        entry=entries[0];root=native.field-0x02000000;at=root+0xb988+slot*12
        assert (entry['x'],entry['y'],entry['palette'])==(120,80,0),(slot,entry)
        assert entry['tile']==struct.unpack_from('<H',ram,at+8)[0],(slot,'Original base tile')
        assert entry['priority']==2,(slot,'Original default priority')
        report.append(dict(slot=slot,kind=ram[at],frame=f"{entry['frame']:08x}",tile=entry['tile'],palette=0))
    assert native.run(9,0x10)==[],'Physical bit10 failed to omit tenth object'
    assert len(native.run(9,0,semantic_flags=0x10))==1,'Flags were read before native getter+0x10'
    assert native.run(0,0,dy=-8)[0]['priority']==0,'Below-player landmark priority'
    assert native.run(0,0,dy=8)[0]['priority']==2,'Above-player landmark priority'
    assert native.run(5,0,dy=-8)[0]['priority']==2,'Later object priority must remain2'
    print('PASS: ten original world-object frames, coordinates, palette/tile bases, physical flag gate and native priority branches')
    return report

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('rom',type=Path);parser.add_argument('ram',type=Path);parser.add_argument('--output',type=Path);args=parser.parse_args()
    report=audit(args.rom.read_bytes(),args.ram.read_bytes())
    if args.output:args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(report,indent=2)+'\n')
