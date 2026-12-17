"""Decode the original AGSE enemy graphics using the cartridge's routines."""
from pathlib import Path
import argparse, hashlib, json, struct, sys, zipfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'build/golden-sun/python-libs'))
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_ARM
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC, UC_ARM_REG_CPSR

def extract(source, output):
    rom = source.read_bytes()
    if hashlib.sha1(rom).hexdigest() != '5c4695205413df7db52b9a184815a07783999971':
        raise ValueError('Expected original Golden Sun USA revision 0')
    cpu = Uc(UC_ARCH_ARM, UC_MODE_ARM)
    for address, size in ((0x08000000, 0x800000), (0x02000000, 0x40000), (0x03000000, 0x10000), (0x0a000000, 0x1000)):
        cpu.mem_map(address, size)
    cpu.mem_write(0x08000000, rom)
    def call(pc, *args):
        cpu.reg_write(UC_ARM_REG_CPSR, 0x13)
        cpu.reg_write(UC_ARM_REG_SP, 0x0300fe00)
        cpu.reg_write(UC_ARM_REG_LR, 0x0a000000)
        for reg, value in zip((UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2), args): cpu.reg_write(reg, value)
        cpu.emu_start(pc, 0x0a000000, count=10000000)
        if cpu.reg_read(UC_ARM_REG_PC) != 0x0a000000: raise ValueError('Decoder exceeded instruction limit')
        return cpu.reg_read(UC_ARM_REG_R0)
    def u32(offset): return struct.unpack_from('<I', rom, offset)[0]
    catalog = dict(enemies={}, sprites={}, items={})
    for item in range(269):
        call(0x08015570,0x02000000,0x182+item)
        text=[]
        for char in range(96):
            value=call(0x08015430,0x02000000)
            if value==0: break
            if 32<=value<=126: text.append(chr(value))
        catalog['items'][str(item)]=''.join(text)
    for enemy in range(8, 172):
        sprite, anim, flags, height = struct.unpack_from('<HBBI', rom, 0xc7420+enemy*8)
        catalog['enemies'][str(enemy)] = dict(sprite=sprite, swap=(flags>>1)&15)
    output.parent.mkdir(parents=True, exist_ok=True)
    count = 0
    with zipfile.ZipFile(output, 'w', zipfile.ZIP_DEFLATED) as archive:
        for offset in range(0x12fa0, 0x1307c, 4):
            file_id, sprite = struct.unpack_from('<HH', rom, offset)
            if sprite == 0: break
            width, height = rom[0x185024+sprite*20:0x185024+sprite*20+2]
            address = u32(0x320000+file_id*4)
            cpu.mem_write(0x02000000, bytes(0x40000))
            size = call(0x08002544, address, 0x02010000)
            if not 4 <= size <= 0x10000: raise ValueError('Invalid graphics size')
            blob = bytes(cpu.mem_read(0x02010000, size))
            frames = []
            for frame in range(256):
                at = struct.unpack_from('<I', blob, frame*4)[0]
                if at == 0: break
                if not 0 < at < size: raise ValueError('Invalid graphics frame offset')
                cpu.mem_write(0x02000000, bytes(0x10000))
                call(0x08009bb8, 0x02010000+at, 0x02000000, 0)
                if bytes(cpu.mem_read(0x02000000+width*height, 128)) != bytes(128): raise ValueError('Graphics exceeded canvas')
                archive.writestr(f'sprites/{sprite}/{frame}.bin', bytes(cpu.mem_read(0x02000000, width*height)))
                frames.append(frame); count += 1
            catalog['sprites'][str(sprite)] = dict(width=width, height=height, frames=frames)
        archive.writestr('catalog.json', json.dumps(catalog, separators=(',', ':')))
        archive.writestr('colorswaps.bin', rom[0x91b8:0x9bb8])
    print(f"Decoded {count} frames across {len(catalog['sprites'])} native battle sprites", flush=True)

if __name__ == '__main__':
    parser=argparse.ArgumentParser(); parser.add_argument('rom',type=Path); parser.add_argument('output',type=Path)
    args=parser.parse_args(); extract(args.rom,args.output)
