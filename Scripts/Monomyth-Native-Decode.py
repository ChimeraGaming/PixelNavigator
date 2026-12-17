"""Run Monomyth 1.0's own graphics decoder in isolated ARM memory."""
import hashlib
import struct
import sys
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
PRIVATE=ROOT/'build/monomyth-053'
SHA256='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'
for dependencies in (PRIVATE/'python',PRIVATE/'atlas/deps'):
    if dependencies.is_dir():sys.path.insert(0,str(dependencies))


class NativeDecoder:
    def __init__(self,rom,iwram=None):
        from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB,UC_HOOK_CODE
        import unicorn.arm_const as reg
        if hashlib.sha256(rom).hexdigest()!=SHA256:raise ValueError('Monomyth 1.0 ROM fingerprint differs')
        self.rom=rom;self.reg=reg;self.cache={};self.heap=0x02020000
        self.iwram=iwram if iwram is not None else (PRIVATE/'emulator/wake/opening-scene-iwram.bin').read_bytes()
        if len(self.iwram)!=0x8000:raise ValueError('Original IWRAM helper capture must have 32768 bytes')
        self.uc=Uc(UC_ARCH_ARM,UC_MODE_THUMB);self.uc.ctl_set_cpu_model(reg.UC_CPU_ARM_TI925T)
        for at,size in [(0x08000000,0x2000000),(0x02000000,0x40000),(0x03000000,0x8000),(0x10000000,0x10000)]:self.uc.mem_map(at,size)
        self.uc.mem_write(0x08000000,rom)
        for at in (0x08001124,0x08001284,0x08001470):self.uc.hook_add(UC_HOOK_CODE,self.service,begin=at,end=at)
    def service(self,uc,address,size,user):
        r=self.reg
        if address in (0x08001124,0x08001284):
            requested=uc.reg_read(r.UC_ARM_REG_R0);allocated=self.heap;self.heap+=(requested+3)&~3
            if requested>0x1e000 or self.heap>0x0203e000:raise ValueError('Native graphics scratch allocation exceeds bound')
            uc.reg_write(r.UC_ARM_REG_R0,allocated)
        uc.reg_write(r.UC_ARM_REG_PC,uc.reg_read(r.UC_ARM_REG_LR))
    def decode(self,address):
        offset=address-0x08000000 if address>=0x08000000 else address
        if offset in self.cache:return self.cache[offset]
        if not 0<=offset<len(self.rom)-8:raise ValueError('Native graphics pointer is outside ROM')
        header=struct.unpack_from('<I',self.rom,offset)[0];size=((header>>4)&0x3fff)*4
        if not 0<size<=0x10000:raise ValueError('Native decoded graphics size exceeds output bound')
        uc,r=self.uc,self.reg;self.heap=0x02020000
        uc.mem_write(0x02000000,bytes(0x40000));uc.mem_write(0x03000000,self.iwram);uc.mem_write(0x10000000,bytes(0x10000))
        uc.ctl_remove_cache(0x03000000,0x03008000)
        uc.reg_write(r.UC_ARM_REG_R0,offset+0x08000000);uc.reg_write(r.UC_ARM_REG_R1,0x10000000);uc.reg_write(r.UC_ARM_REG_R2,0)
        uc.reg_write(r.UC_ARM_REG_SP,0x03007e00);uc.reg_write(r.UC_ARM_REG_LR,0x0203f001)
        uc.emu_start(0x08252a81,0x0203f000,count=4000000)
        if uc.reg_read(r.UC_ARM_REG_PC)!=0x0203f000:raise ValueError('Original graphics decoder did not return')
        raw=bytes(uc.mem_read(0x10000000,size));self.cache[offset]=raw;return raw
