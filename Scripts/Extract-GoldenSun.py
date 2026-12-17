"""Extract original AGSE revision 0 field resources from a supplied ROM.

The ROM's own decompression routines run in a local ARM emulator. No ROM is
distributed with the package. Output is indexed sprite pixels and field data.
"""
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
    def file(index): return u32(0x320000 + index * 4)
    def decompress(address, routine=0x08002544):
        cpu.mem_write(0x02000000, bytes(0x10000))
        n = call(routine, address, 0x02000000)
        if n > 0x10000: raise ValueError('Invalid decompressed size')
        return bytes(cpu.mem_read(0x02000000, n))
    output.mkdir(parents=True, exist_ok=True)
    frames = {}; sizes = {}; skipped = []; fields = []; maps = []
    with zipfile.ZipFile(output / 'resources.zip', 'w', zipfile.ZIP_DEFLATED) as archive:
        # The final bytes in the decomp's broad data block are not MapData.
        for index in range(186):
            refs = struct.unpack_from('<6H', rom, 0x13784+index*12)
            address = file(refs[0]+0x128)
            if not 0x08000000 <= address < 0x08800000: continue
            header = rom[address-0x08000000:address-0x08000000+60]
            cpu.mem_write(0x02000000, bytes(0x40000))
            n = call(0x08002544, address+struct.unpack_from('<I',header,0x24)[0],0x02010001)
            call(0x0800f9f5,n)
            meta = bytes(cpu.mem_read(0x02020000,n-1))
            call(0x08002544,address+struct.unpack_from('<I',header,0x2c)[0],0x02010000)
            cpu.mem_write(0x02000000,bytes(cpu.mem_read(0x02010000,0x8000)))
            call(0x0800a37c,0x02018000,0x02010000,0x02000000)
            grid = bytes(cpu.mem_read(0x02010000,0x10000))
            archive.writestr(f'fields/{index}/header.bin', header)
            archive.writestr(f'fields/{index}/grid.bin',grid)
            archive.writestr(f'fields/{index}/metatiles.bin',meta)
            archive.writestr(f'fields/{index}/palette.bin',decompress(file(refs[1]+0x128)))
            for layer in range(3): archive.writestr(f'fields/{index}/tiles-{layer+1}.bin',decompress(file(refs[layer+2]+0x128),0x08002808))
            fields.append(index)
        for index in range((0x9f810-0x9f1a8)//8):
            script, area, kind, field, extra = struct.unpack_from('<HBBHH',rom,0x9f1a8+index*8)
            maps.append(dict(id=index, script=script, area=area, type=kind, field=field))
        # Scan each original graphics pointer table; animation records delimit
        # tables, and only valid field sprite formats are expanded here.
        for sprite in range(512):
            info=rom[0x185024+sprite*20:0x185024+sprite*20+20]
            width,height,fmt=info[0],info[1],info[10]
            gfx=u32(0x185024+sprite*20+12)
            if not width or not height or width*height>16384 or not 0x08000000<=gfx<0x08800000: continue
            sizes[str(sprite)]=dict(width=width,height=height,format=fmt)
            for frame in range(256):
                address=u32(gfx-0x08000000+frame*4)
                if not 0x08000000<=address<0x08800000: break
                key=f'{address:08x}'
                if key in frames: continue
                try:
                    cpu.mem_write(0x02000000,bytes(0x20000))
                    if fmt==1:
                        n=call(0x08002544,address,0x02000000)
                        if n != width*height: continue
                    else:
                        if fmt==3:
                            stream=call(0x0800a97d,address,0x02010000)
                        else: stream=address
                        call(0x08009bb8,stream,0x02000000,0)
                    pixels=bytes(cpu.mem_read(0x02000000,width*height))
                    # Sparse draw streams cannot write beyond their canvas.
                    if bytes(cpu.mem_read(0x02000000+width*height,128)) != bytes(128): continue
                    archive.writestr(f'sprites/{key}.bin',pixels)
                    frames[key]=dict(width=width,height=height)
                except Exception: skipped.append(dict(sprite=sprite,frame=frame,address=key))
        archive.writestr('sprite-colorswaps.bin',rom[0x91b8:0x9bb8])
        catalog=dict(romSha1=hashlib.sha1(rom).hexdigest(),maps=maps,fields=fields,sprites=sizes,frames=frames)
        archive.writestr('catalog.json',json.dumps(catalog,separators=(',',':')))
    (output/'extraction-report.json').write_text(json.dumps(dict(fields=len(fields),maps=len(maps),frames=len(frames),skipped=skipped),indent=2))
    print(f'{len(fields)} field resources, {len(maps)} map IDs, {len(frames)} sprite frames; {len(skipped)} unsupported frame candidates',flush=True)

if __name__ == '__main__':
    parser=argparse.ArgumentParser();parser.add_argument('rom',type=Path);parser.add_argument('output',type=Path)
    args=parser.parse_args();extract(args.rom,args.output)
