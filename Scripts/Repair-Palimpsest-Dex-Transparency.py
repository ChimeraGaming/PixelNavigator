"""Restore Palimpsest sprite alpha from verified original palette-index masks."""
import argparse
import hashlib
import io
import json
import struct
import sys
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from importlib.machinery import SourceFileLoader
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
ROM_MD5='ea5208b43b1e9d6f5ce70772e4d3d5fe'
SPECIES_INFO=0x38E458
SPECIES_STRIDE=252
Helpers=SourceFileLoader('dex_transparency_helpers',str(ROOT/'Scripts/Repair-Hearth-Dex.py')).load_module()


class NativeDecoder:
    def __init__(self,rom):
        from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_HOOK_CODE
        from unicorn.arm_const import UC_CPU_ARM_TI925T
        import unicorn.arm_const as registers
        self.rom,self.reg=rom,registers
        self.uc=Uc(UC_ARCH_ARM,UC_MODE_THUMB)
        self.uc.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
        for address,size in [(0x08000000,0x2000000),(0x02000000,0x40000),(0x03000000,0x8000)]:
            self.uc.mem_map(address,size)
        self.uc.mem_write(0x08000000,rom)
        for begin,end in [(0x080E46E0,0x080E46E0),(0x080E4740,0x080E4740),
                          (0x080ACFCC,0x080ACFCC),(0x080ACDB2,0x080ACDB5)]:
            self.uc.hook_add(UC_HOOK_CODE,self.service,begin=begin,end=end)
        self.cache={}
        self.heap=0x02020000

    def service(self,uc,address,size,user):
        reg=self.reg
        if address==0x080E46E0:
            allocated=self.heap
            self.heap+=(uc.reg_read(reg.UC_ARM_REG_R0)+3)&~3
            if self.heap>=0x0203E000:
                raise ValueError('Native sprite scratch allocation is too large')
            uc.reg_write(reg.UC_ARM_REG_R0,allocated)
            uc.reg_write(reg.UC_ARM_REG_PC,uc.reg_read(reg.UC_ARM_REG_LR))
        elif address==0x080E4740:
            uc.reg_write(reg.UC_ARM_REG_PC,uc.reg_read(reg.UC_ARM_REG_LR))
        elif address==0x080ACFCC:
            raise ValueError('Native decompressor rejected the original asset')
        elif address in (0x080ACDB2,0x080ACDB4):
            uc.ctl_remove_cache(0x0300017C,0x03008000)

    def decode(self,at):
        if at in self.cache:
            return self.cache[at]
        header=Helpers.word(self.rom,at)
        mode,size=header&15,((header>>4)&0x3FFF)*4
        if mode not in (2,3,5,6) or size not in (2048,4096):
            raise ValueError('Unexpected native Palimpsest picture header')
        reg,uc=self.reg,self.uc
        self.heap=0x02020000
        uc.mem_write(0x02000000,bytes(0x40000))
        uc.mem_write(0x03000000,bytes(0x8000))
        uc.mem_write(0x03000000,self.rom[0x167D868:0x167D868+0x17C])
        uc.ctl_remove_cache(0x03000000,0x03008000)
        uc.reg_write(reg.UC_ARM_REG_R0,at+0x08000000)
        uc.reg_write(reg.UC_ARM_REG_R1,at+0x08000008)
        uc.reg_write(reg.UC_ARM_REG_R2,0x02004000)
        uc.reg_write(reg.UC_ARM_REG_SP,0x03007E00)
        uc.reg_write(reg.UC_ARM_REG_LR,0x0203F001)
        uc.emu_start(0x080AC3F9,0x0203F000,count=4000000)
        if uc.reg_read(reg.UC_ARM_REG_PC)!=0x0203F000:
            raise ValueError('Native picture decompression did not return')
        result=bytes(uc.mem_read(0x02004000,size))
        self.cache[at]=result
        return result


def indices(graphics):
    result=[]
    for y in range(64):
        for x in range(64):
            tile=(y//8)*8+x//8
            result.append((graphics[tile*32+(y%8)*4+(x%8)//2]>>((x&1)*4))&15)
    return result


def repair(rom_path,input_path,output_path):
    rom=rom_path.read_bytes()
    if len(rom)!=0x2000000 or hashlib.md5(rom).hexdigest()!=ROM_MD5:
        raise ValueError('This extractor supports only verified Palimpsest version1.2')
    if [Helpers.word(rom,at) for at in (0x1C8,0x1CC,0x1D0)]!=[0x0967D868,0x03000000,0x0300017C]:
        raise ValueError('Native IWRAM initialization differs from this profile')
    decoder=NativeDecoder(rom)
    replacements={}
    checked,changed,alpha_changes=0,0,0
    palette_differences=[]
    with ZipFile(input_path) as package:
        catalog=json.loads(package.read('battle_dex/species.json'))
        if len(catalog)!=1299:
            raise ValueError('Unexpected native Palimpsest catalog size')
        for entry in catalog:
            species_id=entry['id']
            row=SPECIES_INFO+species_id*SPECIES_STRIDE
            present=[('battle_dex/%d.png'%species_id,0x60),
                     ('battle_dex/shiny/%d.png'%species_id,0x64)]
            present=[value for value in present if value[0] in package.namelist()]
            if not present:
                continue
            front=decoder.decode(Helpers.pointer(rom,row+0x58))
            mask=indices(front[:2048])
            for name,field in present:
                palette=struct.unpack_from('<16H',rom,Helpers.pointer(rom,row+field))
                original=Image.open(io.BytesIO(package.read(name))).convert('RGBA')
                if original.size!=(64,64):
                    raise ValueError('Native sprite dimensions differ: '+name)
                pixels=list(original.get_flattened_data())
                by_index={}
                different_native_color=False
                for i,(pixel,color_index) in enumerate(zip(pixels,mask)):
                    previous=by_index.setdefault(color_index,pixel[:3])
                    if previous!=pixel[:3]:
                        raise ValueError('Existing picture does not match the full native palette-index pattern: '+name)
                    native_color=(pixel[0]>>3)|((pixel[1]>>3)<<5)|((pixel[2]>>3)<<10)
                    if color_index!=0 and native_color!=palette[color_index]:
                        different_native_color=True
                if different_native_color:
                    palette_differences.append(name)
                corrected=[pixel[:3]+(0 if color_index==0 else 255,)
                           for pixel,color_index in zip(pixels,mask)]
                differing=sum(a[3]!=b[3] for a,b in zip(pixels,corrected))
                if differing:
                    original.putdata(corrected)
                    replacements[name]=Helpers.png(original)
                    changed+=1
                    alpha_changes+=differing
                checked+=1
            if checked%200==0:
                print('Verified native Palimpsest sprite masks:',checked,flush=True)
        report={'gameId':'pokemon_palimpsest','romMd5':ROM_MD5,
                'speciesInfoOffset':SPECIES_INFO,'speciesInfoStride':SPECIES_STRIDE,
                'nativeDecompressor':0x080AC3F9,'frontPictureField':0x58,
                'normalPaletteField':0x60,'shinyPaletteField':0x64,
                'verifiedExistingPictures':checked,'correctedPictures':changed,
                'changedAlphaPixels':alpha_changes,'transparentPaletteIndex':0,
                'existingRgbColorsPreserved':True,
                'nativePatternVerifiedPictures':checked,
                'existingPaletteDifferences':palette_differences}
        replacements['battle_dex/transparency_report.json']=json.dumps(report,indent=2).encode('utf-8')
        output_path.parent.mkdir(parents=True,exist_ok=True)
        temporary=output_path.with_suffix(output_path.suffix+'.tmp')
        untouched={}
        with ZipFile(temporary,'w',ZIP_DEFLATED,compresslevel=6) as output:
            for info in package.infolist():
                data=replacements.pop(info.filename,None)
                if data is None:
                    data=package.read(info.filename)
                    untouched[info.filename]=hashlib.sha256(data).hexdigest()
                output.writestr(info,data)
            for name,data in replacements.items():
                output.writestr(name,data)
    with ZipFile(temporary) as output:
        for name,expected in untouched.items():
            if hashlib.sha256(output.read(name)).hexdigest()!=expected:
                raise ValueError('An unrelated package entry changed')
        if output.testzip() is not None:
            raise ValueError('Output package failed its integrity check')
    temporary.replace(output_path)
    print(json.dumps(dict(report,output=str(output_path),untouchedEntries=len(untouched),
                          sha256=hashlib.sha256(output_path.read_bytes()).hexdigest())),flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom',type=Path,required=True)
    parser.add_argument('--input',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--unicorn-path',type=Path)
    args=parser.parse_args()
    if args.unicorn_path:
        sys.path.insert(0,str(args.unicorn_path.resolve()))
    repair(args.rom,args.input,args.output)


if __name__=='__main__':
    main()
