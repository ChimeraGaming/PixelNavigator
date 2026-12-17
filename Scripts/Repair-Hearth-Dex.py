"""Repair Hearth 0.1.22 Dex assets using that ROM's original graphics and tables.

The native ROM decompressor runs in a local ARM emulator. It uses the original
IWRAM code copied by the ROM startup routine, with a private scratch allocator.
No running emulator, game RAM, save data or downloaded artwork is used.
"""
import argparse
import hashlib
import io
import json
import struct
import sys
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from PIL import Image

ROM_MD5 = '136ad124515896e9e219d7c1a2faa9ca'
SPECIES_INFO = 0x75893C
SPECIES_STRIDE = 272
TYPE_NAMES = 0x3C9474
TYPE_STRIDE = 40
NATIVE_TYPE_NAMES = ['None', 'Normal', 'Fighting', 'Flying', 'Poison', 'Ground',
                     'Rock', 'Bug', 'Ghost', 'Steel', '???', 'Fire', 'Water',
                     'Grass', 'Electric', 'Psychic', 'Ice', 'Dragon', 'Dark',
                     'Fairy', 'Stellar']
ROOT = Path(__file__).resolve().parents[1]


def word(data, at):
    return struct.unpack_from('<I', data, at)[0]


def half(data, at):
    return struct.unpack_from('<H', data, at)[0]


def pointer(data, at):
    result = word(data, at) - 0x08000000
    if not 0 <= result <= len(data)-32:
        raise ValueError('Native asset pointer is outside the verified ROM')
    return result


def text(data, at, limit=100):
    from importlib.machinery import SourceFileLoader
    if not hasattr(text, 'chars'):
        text.chars = SourceFileLoader('hearth_text', str(ROOT / 'Scripts/Extract-Unbound-Localization.py')).load_module().CHARS
    result = []
    for value in data[at:at+limit]:
        if value == 255:
            return ''.join(result)
        if value not in text.chars:
            raise ValueError('Unknown native text byte %02X at %X' % (value, at))
        result.append(text.chars[value])
    raise ValueError('Unterminated native text at %X' % at)


def palette(data):
    result = []
    for i, value in enumerate(struct.unpack('<16H', data)):
        result.append(((value & 31)*255//31, ((value >> 5) & 31)*255//31,
                       ((value >> 10) & 31)*255//31, 0 if i == 0 else 255))
    return result


def sprite(data, colors):
    if len(data) != 2048:
        raise ValueError('A native 64 by 64 picture frame must have 2048 bytes')
    pixels = []
    for y in range(64):
        for x in range(64):
            tile = (y//8)*8+x//8
            value = (data[tile*32+(y%8)*4+(x%8)//2] >> ((x&1)*4)) & 15
            pixels.append(colors[value])
    image = Image.new('RGBA', (64, 64))
    image.putdata(pixels)
    return image


def png(image):
    output = io.BytesIO()
    image.save(output, format='PNG', optimize=True)
    return output.getvalue()


class NativeDecoder:
    def __init__(self, rom):
        from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_HOOK_CODE
        from unicorn.arm_const import UC_CPU_ARM_TI925T
        import unicorn.arm_const as registers
        self.reg = registers
        self.rom = rom
        self.uc = Uc(UC_ARCH_ARM, UC_MODE_THUMB)
        self.uc.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
        for address, size in [(0x08000000,0x2000000), (0x02000000,0x40000),
                              (0x03000000,0x8000)]:
            self.uc.mem_map(address,size)
        self.uc.mem_write(0x08000000,rom)
        for begin, end in [(0x08165800,0x08165800), (0x08165860,0x08165860),
                           (0x080F525C,0x080F525C), (0x080F502C,0x080F5033)]:
            self.uc.hook_add(UC_HOOK_CODE,self.service,begin=begin,end=end)
        self.cache = {}
        self.heap = 0x02020000

    def service(self, uc, address, size, user):
        reg = self.reg
        if address == 0x08165800:
            requested = uc.reg_read(reg.UC_ARM_REG_R0)
            allocated = self.heap
            self.heap += (requested+3) & ~3
            if self.heap >= 0x0203E000:
                raise ValueError('Native sprite scratch allocation is too large')
            uc.reg_write(reg.UC_ARM_REG_R0,allocated)
            uc.reg_write(reg.UC_ARM_REG_PC,uc.reg_read(reg.UC_ARM_REG_LR))
        elif address == 0x08165860:
            uc.reg_write(reg.UC_ARM_REG_PC,uc.reg_read(reg.UC_ARM_REG_LR))
        elif address == 0x080F525C:
            raise ValueError('Native decompressor rejected the original asset')
        elif address in (0x080F502C,0x080F502E,0x080F5030,0x080F5032):
            # The ROM replaces executable scratch code between decode stages.
            uc.ctl_remove_cache(0x030008A4,0x03008000)

    def decode(self, at):
        if at in self.cache:
            return self.cache[at]
        header = word(self.rom,at)
        mode, size = header & 15, ((header >> 4) & 0x3FFF)*4
        if mode not in (2,3,5,6) or size not in (2048,4096):
            raise ValueError('Unexpected native Hearth picture header at %X' % at)
        reg, uc = self.reg, self.uc
        self.heap = 0x02020000
        uc.mem_write(0x02000000,bytes(0x40000))
        uc.mem_write(0x03000000,bytes(0x8000))
        # This source/destination/length is stored in the ROM startup literals.
        uc.mem_write(0x03000000,self.rom[0x19511C0:0x19511C0+0x8A4])
        uc.ctl_remove_cache(0x03000000,0x03008000)
        uc.reg_write(reg.UC_ARM_REG_R0,at+0x08000000)
        uc.reg_write(reg.UC_ARM_REG_R1,at+0x08000008)
        uc.reg_write(reg.UC_ARM_REG_R2,0x02004000)
        uc.reg_write(reg.UC_ARM_REG_SP,0x03007E00)
        uc.reg_write(reg.UC_ARM_REG_LR,0x0203F001)
        uc.emu_start(0x080F45D1,0x0203F000,count=4000000)
        if uc.reg_read(reg.UC_ARM_REG_PC) != 0x0203F000:
            raise ValueError('Native sprite decompression did not return')
        result = bytes(uc.mem_read(0x02004000,size))
        self.cache[at] = result
        return result


def visible_difference(first, second):
    return sum(a[3] != b[3] or a[3] != 0 and a[:3] != b[:3]
               for a, b in zip(first.get_flattened_data(),second.get_flattened_data()))


def repair(rom_path, input_path, output_path, verify_old_backs):
    rom = rom_path.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError('This extractor supports only the verified Hearth 0.1.22 ROM')
    if pointer(rom,0x1BC) != SPECIES_INFO:
        raise ValueError('Native SpeciesInfo table does not match this profile')
    if [text(rom,TYPE_NAMES+i*TYPE_STRIDE,TYPE_STRIDE) for i in range(21)] != NATIVE_TYPE_NAMES:
        raise ValueError('Native type numbering does not match this profile')
    decoder, replacements = NativeDecoder(rom), {}
    checked_backs, changed_national, frame_count = 0, 0, 0
    with ZipFile(input_path) as package:
        species = json.loads(package.read('battle_dex/species.json'))
        if len(species) != 1471:
            raise ValueError('Unexpected Hearth catalog size')
        for index, entry in enumerate(species):
            species_id = entry['id']
            if not 1 <= species_id <= 1537:
                raise ValueError('Unexpected native species ID')
            row = SPECIES_INFO+species_id*SPECIES_STRIDE
            native_types = list(rom[row+6:row+8])
            if any(value not in range(1,20) for value in native_types):
                raise ValueError('An unsupported native type needs a separate verified display mapping')
            native_name = text(rom,row+0x2C,13)
            if native_name.replace('♀','').replace('♂','').replace(':','') != entry['name'].replace('♀','').replace('♂','').replace(':',''):
                raise ValueError('Catalog identity differs from native SpeciesInfo row %d' % species_id)
            normal = palette(rom[pointer(rom,row+0x6C):pointer(rom,row+0x6C)+32])
            shiny = palette(rom[pointer(rom,row+0x70):pointer(rom,row+0x70)+32])
            front_at, back_at = pointer(rom,row+0x64),pointer(rom,row+0x68)
            if verify_old_backs:
                original_back = sprite(decoder.decode(back_at)[:2048],normal)
                old_image = Image.open(io.BytesIO(package.read('battle_dex/%d.png' % species_id))).convert('RGBA')
                if visible_difference(original_back,old_image):
                    raise ValueError('Old sprite is not the verified original back picture for species %d' % species_id)
                checked_backs += 1
            front = decoder.decode(front_at)
            frames = len(front)//2048
            frame_count += frames
            for frame in range(frames):
                data = front[frame*2048:(frame+1)*2048]
                for kind, colors in [('',normal),('shiny/',shiny)]:
                    name = 'battle_dex/%s%d.png' % (kind,species_id) if frame == 0 else 'battle_dex/frames/%s%d/%d.png' % (kind,species_id,frame)
                    replacements[name] = png(sprite(data,colors))
            national = half(rom,row+0x48)
            changed_national += entry['nationalDex'] != national
            entry.update({'name':native_name, 'nationalDex':national, 'type1':native_types[0]-1,
                          'type2':native_types[1]-1, 'nativeType1':native_types[0],
                          'nativeType2':native_types[1], 'spriteFrames':frames,
                          'category':text(rom,row+0x1F,13),
                          'description':text(rom,pointer(rom,row+0x58),2048)})
            if (index+1) % 100 == 0:
                print('Verified Hearth species %d / %d' % (index+1,len(species)),flush=True)
        replacements['battle_dex/species.json'] = json.dumps(species,ensure_ascii=False,separators=(',',':')).encode('utf-8')
        report = json.loads(package.read('battle_dex/extraction_report.json'))
        report['dexRepair'] = {'romMd5':ROM_MD5,'speciesInfoOffset':SPECIES_INFO,
                              'speciesInfoStride':SPECIES_STRIDE,'nativeTypeNameOffset':TYPE_NAMES,
                              'nativeTypeNameStride':TYPE_STRIDE,'typeNormalization':'native ID minus one',
                              'nationalDexField':0x48,'nationalDexCorrections':changed_national,
                              'frontPictureField':0x64,'backPictureField':0x68,
                              'normalPaletteField':0x6C,'shinyPaletteField':0x70,
                              'categoryField':0x1F,'descriptionPointerField':0x58,
                              'nativeDecompressor':0x080F45D1,'iwramRomSource':0x099511C0,
                              'backPictureMatches':checked_backs,'normalFrontPictures':len(species),
                              'shinyFrontPictures':len(species),'frontFrames':frame_count,
                              'spriteBackground':'transparent palette index zero'}
        replacements['battle_dex/extraction_report.json'] = json.dumps(report,ensure_ascii=False,indent=2).encode('utf-8')
        output_path.parent.mkdir(parents=True,exist_ok=True)
        temporary = output_path.with_suffix(output_path.suffix+'.tmp')
        untouched = {}
        with ZipFile(temporary,'w',ZIP_DEFLATED,compresslevel=6) as output:
            for info in package.infolist():
                data = replacements.pop(info.filename,None)
                if data is None:
                    data = package.read(info.filename)
                    untouched[info.filename] = hashlib.sha256(data).hexdigest()
                output.writestr(info,data)
            for name, data in sorted(replacements.items()):
                output.writestr(name,data)
    with ZipFile(temporary) as output:
        for name, expected in untouched.items():
            if hashlib.sha256(output.read(name)).hexdigest() != expected:
                raise ValueError('An unrelated package entry changed')
        if output.testzip() is not None:
            raise ValueError('Output package failed its integrity check')
    temporary.replace(output_path)
    print(json.dumps({'output':str(output_path),'species':len(species),
                      'originalBackMatches':checked_backs,'frontFrames':frame_count,
                      'nationalDexCorrections':changed_national,'untouchedEntries':len(untouched),
                      'sha256':hashlib.sha256(output_path.read_bytes()).hexdigest()}),flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom',type=Path,required=True)
    parser.add_argument('--input',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--unicorn-path',type=Path)
    parser.add_argument('--verify-old-backs',action='store_true')
    args = parser.parse_args()
    if args.unicorn_path:
        sys.path.insert(0,str(args.unicorn_path.resolve()))
    repair(args.rom,args.input,args.output,args.verify_old_backs)


if __name__ == '__main__':
    main()
