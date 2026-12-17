"""Targeted FF2 actor-state audit using original Thumb code and disposable RAM.

Only BIOS texture decompression is skipped; geometry/resource/frame selectors
execute from the original ROM. This never accesses a device or modifies saves.
"""
import argparse
import json
import struct
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[3]/'Tools/pylibs'))
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_HOOK_INTR
from unicorn.arm_const import *

class NativeActors:
    def __init__(self, rom, ram):
        self.rom = rom
        self.ram = ram
        word = lambda at: struct.unpack_from('<I', ram, at)[0]
        self.field = word(word(0x1f1c)-0x02000000+16)
        self.position = word(self.field-0x02000000+0x1562c)
        self.u = Uc(UC_ARCH_ARM, UC_MODE_THUMB)
        self.u.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
        for address, size in [(0x08000000,0x1000000),(0x02000000,0x40000),
                              (0x03000000,0x8000),(0x04000000,0x1000),
                              (0x05000000,0x1000),(0x06000000,0x20000),(0x07000000,0x1000)]:
            self.u.mem_map(address,size)
        self.u.mem_write(0x08000000,rom)
        self.u.hook_add(UC_HOOK_INTR,self.bios)
        self.reset()
    def reset(self):
        self.u.mem_write(0x02000000,self.ram)
    def bios(self,u,number,unused):
        pc=u.reg_read(UC_ARM_REG_PC)
        swi=bytes(u.mem_read(pc-2,2))[0]
        if swi==6:
            a,b=u.reg_read(UC_ARM_REG_R0),u.reg_read(UC_ARM_REG_R1)
            a=a if a<0x80000000 else a-0x100000000
            b=b if b<0x80000000 else b-0x100000000
            assert b,'Native division by zero'
            q=abs(a)//abs(b)
            if (a<0)!=(b<0):q=-q
            for register,value in [(UC_ARM_REG_R0,q),(UC_ARM_REG_R1,a-q*b),(UC_ARM_REG_R3,abs(q))]:
                u.reg_write(register,value&0xffffffff)
        elif swi not in (0x11,0x12):
            raise AssertionError(('Unexpected BIOS call',swi,hex(pc)))
        # BIOS LZ graphics uploads have no bearing on the audited actor fields.
    def call(self,function,*arguments):
        for register,value in zip((UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_R3),arguments):
            self.u.reg_write(register,value)
        self.u.reg_write(UC_ARM_REG_SP,0x03007ff0)
        self.u.reg_write(UC_ARM_REG_LR,0x08000001)
        self.u.emu_start(function|1,0x08000000,count=500000)
        assert self.u.reg_read(UC_ARM_REG_PC)==0x08000000,hex(self.u.reg_read(UC_ARM_REG_PC))
    def word(self,address):return struct.unpack('<I',self.u.mem_read(address,4))[0]
    def half(self,address):return struct.unpack('<H',self.u.mem_read(address,2))[0]


def audit(rom,ram,output):
    native=NativeActors(rom,ram)
    u=native.u
    constructor_cases=0
    for padding in [0xffffff00,0x40837400,0,0x12345600,0x80000000]:
        target=0x0203e000
        u.mem_write(target,struct.pack('<II',padding|0x7f,0x22222222))
        native.call(0x08014ae8,target)
        assert native.word(target)==padding
        assert native.word(target+4)==0x08edc468
        constructor_cases+=1
    initializer_cases=0
    # The initializer is shared by lead, normal NPC and late/Soul Rebirth slots.
    for slot in (0,1,19,20,23):
        actor=native.position+0x44+slot*0x34
        for resource in range(100):
            u.mem_write(actor,bytes([0x22])*0x34)
            native.call(0x080def1c,actor,resource)
            assert native.half(actor)==resource
            assert native.half(actor+0x1c)==native.half(actor+0x1e)==0
            assert u.mem_read(actor+9,1)==b'\x02'
            initializer_cases+=1
    shapes=[struct.unpack_from('<I',rom,0x243398+index*4)[0] for index in range(100)]
    assert len(set(shapes))==100
    vehicle_cases=[]
    for mode in range(10):
        native.reset()
        actor=native.position+0x44
        u.mem_write(native.field+0x15be8,b'\0')
        u.mem_write(native.position+0x2c,bytes([mode]))
        u.mem_write(actor+0x2c,b'\0')
        u.mem_write(actor+0x2e,b'\x01')
        native.call(0x080e3c60,native.field,actor,mode)
        wanted={4:81,5:83,6:84,7:82,8:82,9:86}.get(mode,0)
        shape=native.word(native.field+0x8378)
        frame=native.word(native.field+0x849c)
        palette=u.mem_read(native.field+0xb809,1)[0]
        expected_palette=10 if mode==6 else 9 if mode>=4 else 8
        assert shape==shapes[wanted],(mode,hex(shape),wanted)
        assert native.half(actor)==0,'Vehicle replacement unexpectedly changed logical actor identity'
        assert u.mem_read(actor+0x2f,1)==b'\x08','Actor palette unexpectedly updated'
        assert palette==expected_palette,(mode,palette,expected_palette)
        table=shape+native.half(shape+8)*2
        frames={shape+native.half(table+index*2)*2 for index in range(native.half(shape+4))}
        assert frame in frames,(mode,hex(frame),[hex(value) for value in frames])
        vehicle_cases.append(dict(mode=mode,logicalId=0,effectiveId=wanted,shape=f'{shape:08x}',
                                  frame=f'{frame:08x}',actorPalette=8,publishedPalette=palette))
        if output:
            output.mkdir(parents=True,exist_ok=True)
            (output/f'mode-{mode}-ewram.bin').write_bytes(bytes(u.mem_read(0x02000000,0x40000)))
    return dict(globalConstructorPaddingCases=constructor_cases,initializerCases=initializer_cases,offsetsExplicitlyZeroInitialized=True,
                distinctDefaultShapes=100,completeNativeVehicleUpdateCases=vehicle_cases,
                scope='Original Thumb code with BIOS texture uploads skipped; private copied RAM only')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('rom',type=Path)
    p.add_argument('ram',type=Path)
    p.add_argument('--output',type=Path)
    args=p.parse_args()
    report=audit(args.rom.read_bytes(),args.ram.read_bytes(),args.output)
    if args.output:(args.output/'audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
