"""Repair the verified Dreamstone catalog from its own original ROM assets."""
import argparse
import hashlib
import io
import json
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from importlib.machinery import SourceFileLoader
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM_MD5 = '9accb8a1e8cec1c263575679aa0de502'
SPECIES_INFO = 0x7B0160
SPECIES_STRIDE = 260
TYPE_NAMES = 0x531B78
Helpers = SourceFileLoader('dex_asset_helpers',str(ROOT/'Scripts/Repair-Hearth-Dex.py')).load_module()
Graphics = SourceFileLoader('native_lz_graphics',str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()


def repair(rom_path, input_path, output_path, verify_old_backs):
    rom = rom_path.read_bytes()
    if len(rom) != 0x2000000 or hashlib.md5(rom).hexdigest() != ROM_MD5:
        raise ValueError('This extractor supports only the verified Dreamstone ROM')
    if [Helpers.text(rom,TYPE_NAMES+i*40,40) for i in range(21)] != Helpers.NATIVE_TYPE_NAMES:
        raise ValueError('Native Dreamstone type numbering differs from this profile')
    cache = {}
    def graphics(at):
        if at not in cache:
            cache[at] = Graphics.decompress(rom,at)
        return cache[at]
    def colors(row,field):
        data=graphics(Helpers.pointer(rom,row+field))
        if not 0 < len(data) <= 32 or len(data)%2:
            raise ValueError('Expected an original picture palette of up to 16 colors')
        return Helpers.palette(data+bytes(32-len(data))),len(data)//2
    replacements = {}
    checked_backs, changed_national, frame_count = 0,0,0
    with ZipFile(input_path) as package:
        species = json.loads(package.read('battle_dex/species.json'))
        if len(species) != 1522:
            raise ValueError('Unexpected Dreamstone catalog size')
        for index, entry in enumerate(species):
            species_id = entry['id']
            if not 1 <= species_id <= 1523:
                raise ValueError('Unexpected native species ID')
            row = SPECIES_INFO+species_id*SPECIES_STRIDE
            native_types = list(rom[row+6:row+8])
            if any(value not in range(1,20) for value in native_types):
                raise ValueError('Unsupported native type needs a verified display mapping')
            native_name = Helpers.text(rom,row+0x2C,13)
            normalize = lambda value:value.replace('♀','').replace('♂','').replace(':','')
            if normalize(native_name) != normalize(entry['name']):
                raise ValueError('Catalog identity differs from native SpeciesInfo row %d' % species_id)
            (normal, normal_count), (shiny, shiny_count) = colors(row,0x60),colors(row,0x64)
            front_at, back_at = Helpers.pointer(rom,row+0x58),Helpers.pointer(rom,row+0x5C)
            front,back = graphics(front_at),graphics(back_at)
            maximum_index=max(max(byte&15,byte>>4) for byte in front+back)
            if maximum_index >= min(normal_count,shiny_count):
                raise ValueError('A picture uses a color absent from its original palette')
            if verify_old_backs:
                original_back = Helpers.sprite(back[:2048],normal)
                old_image=Image.open(io.BytesIO(package.read('battle_dex/%d.png' % species_id))).convert('RGBA')
                if Helpers.visible_difference(original_back,old_image):
                    raise ValueError('Old sprite is not the verified back picture for species %d' % species_id)
                checked_backs+=1
            if len(front) not in (2048,4096):
                raise ValueError('Native picture does not contain complete 64 by 64 frames')
            frames=len(front)//2048
            frame_count+=frames
            for frame in range(frames):
                data=front[frame*2048:(frame+1)*2048]
                for kind,palette in [('',normal),('shiny/',shiny)]:
                    name='battle_dex/%s%d.png' % (kind,species_id) if frame==0 else 'battle_dex/frames/%s%d/%d.png' % (kind,species_id,frame)
                    replacements[name]=Helpers.png(Helpers.sprite(data,palette))
            national=Helpers.half(rom,row+0x3C)
            changed_national+=entry['nationalDex']!=national
            entry.update({'name':native_name,'nationalDex':national,
                          'type1':native_types[0]-1,'type2':native_types[1]-1,
                          'nativeType1':native_types[0],'nativeType2':native_types[1],
                          'spriteFrames':frames,'category':Helpers.text(rom,row+0x1F,13),
                          'description':Helpers.text(rom,Helpers.pointer(rom,row+0x4C),2048)})
            if (index+1)%200==0:
                print('Verified Dreamstone species %d / %d' % (index+1,len(species)),flush=True)
        replacements['battle_dex/species.json']=json.dumps(species,ensure_ascii=False,separators=(',',':')).encode('utf-8')
        report=json.loads(package.read('battle_dex/extraction_report.json'))
        report['dexRepair']={'romMd5':ROM_MD5,'speciesInfoOffset':SPECIES_INFO,
                             'speciesInfoStride':SPECIES_STRIDE,'nativeTypeNameOffset':TYPE_NAMES,
                             'nativeTypeNameStride':40,'typeNormalization':'native ID minus one',
                             'nationalDexField':0x3C,'nationalDexCorrections':changed_national,
                             'frontPictureField':0x58,'backPictureField':0x5C,
                             'normalPaletteField':0x60,'shinyPaletteField':0x64,
                             'categoryField':0x1F,'descriptionPointerField':0x4C,
                             'compression':'original LZ77','backPictureMatches':checked_backs,
                             'normalFrontPictures':len(species),'shinyFrontPictures':len(species),
                             'frontFrames':frame_count,'spriteBackground':'transparent palette index zero'}
        replacements['battle_dex/extraction_report.json']=json.dumps(report,ensure_ascii=False,indent=2).encode('utf-8')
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
            for name,data in sorted(replacements.items()):
                output.writestr(name,data)
    with ZipFile(temporary) as output:
        for name,expected in untouched.items():
            if hashlib.sha256(output.read(name)).hexdigest()!=expected:
                raise ValueError('An unrelated package entry changed')
        if output.testzip() is not None:
            raise ValueError('Output package failed its integrity check')
    temporary.replace(output_path)
    print(json.dumps({'output':str(output_path),'species':len(species),
                      'originalBackMatches':checked_backs,'frontFrames':frame_count,
                      'nationalDexCorrections':changed_national,'untouchedEntries':len(untouched),
                      'sha256':hashlib.sha256(output_path.read_bytes()).hexdigest()}),flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom',type=Path,required=True)
    parser.add_argument('--input',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--verify-old-backs',action='store_true')
    args=parser.parse_args()
    repair(args.rom,args.input,args.output,args.verify_old_backs)


if __name__=='__main__':
    main()
