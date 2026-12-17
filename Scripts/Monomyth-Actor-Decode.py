"""Run Monomyth's original indexed actor decoder in private ARM memory."""
import importlib.util,struct
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('monomyth_native',ROOT/'Scripts/Monomyth-Native-Decode.py');native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)

class ActorDecoder:
    def __init__(self,rom):
        from unicorn import UC_HOOK_MEM_WRITE
        self.native=native.NativeDecoder(rom)
        self.rom=rom;self.cache={}
        self.uc=self.native.uc;self.reg=self.native.reg
        self.uc.mem_map(0x04000000,0x1000)
        self.uc.hook_add(UC_HOOK_MEM_WRITE,self.dma,begin=0x040000DC,end=0x040000DF)
    def dma(self,uc,access,address,size,value,user):
        if value&0x80000000:
            source,dest=struct.unpack('<II',uc.mem_read(0x040000D4,8))
            count=value&65535;unit=4 if value&0x04000000 else 2
            if not 0<count*unit<=32768:raise ValueError('Native actor DMA exceeds bound')
            uc.mem_write(dest,bytes(uc.mem_read(source,count*unit)))
    def decode(self,source,frame,size):
        if source>=0x08000000:source-=0x08000000
        key=(source,frame,size)
        if key in self.cache:return self.cache[key]
        if not 0<=source<len(self.rom)-4 or not 0<=frame<self.rom[source+3]:raise ValueError('Invalid native actor frame')
        uc,r=self.uc,self.reg
        uc.mem_write(0x0203E000,self.rom[0x1C4284:0x1C44E8])
        uc.ctl_remove_cache(0x0203E000,0x0203E264)
        uc.mem_write(0x10000000,bytes(0x10000))
        uc.reg_write(r.UC_ARM_REG_R0,source+0x08000000)
        uc.reg_write(r.UC_ARM_REG_R1,0x10000000)
        uc.reg_write(r.UC_ARM_REG_R2,frame)
        uc.reg_write(r.UC_ARM_REG_SP,0x03007E00)
        uc.reg_write(r.UC_ARM_REG_LR,0x0203F001)
        uc.emu_start(0x0203E000,0x0203F000,count=1000000)
        if uc.reg_read(r.UC_ARM_REG_PC)!=0x0203F000:raise ValueError('Native actor decoder did not return')
        result=bytes(uc.mem_read(0x10000000,size))
        self.cache[key]=result
        return result
