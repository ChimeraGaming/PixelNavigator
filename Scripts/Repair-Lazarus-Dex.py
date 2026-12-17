"""Repair Lazarus v2 Dex data and front pictures from the exact original ROM."""
import argparse,hashlib,io,json,struct
from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
from importlib.machinery import SourceFileLoader
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
ROM_MD5='65581ef54ca858242db11429f469295f'
SPECIES_INFO=0xC7A338
SPECIES_STRIDE=212
TYPE_NAMES=0x57225C
Helpers=SourceFileLoader('lazarus_dex_helpers',str(ROOT/'Scripts/Repair-Hearth-Dex.py')).load_module()
Graphics=SourceFileLoader('lazarus_dex_lz',str(ROOT/'Scripts/extract_unbound_menu_assets.py')).load_module()

def repair(rom_path,input_path,output_path,verify_old_backs):
    rom=rom_path.read_bytes()
    if hashlib.md5(rom).hexdigest()!=ROM_MD5 or Helpers.word(rom,0x1BC)!=0x08000000+SPECIES_INFO:
        raise ValueError('Expected exact Lazarus v2 cartridge and original SpeciesInfo pointer')
    if [Helpers.text(rom,TYPE_NAMES+i*40,40) for i in range(21)]!=Helpers.NATIVE_TYPE_NAMES:
        raise ValueError('Original Lazarus type table differs')
    cache={}
    def graphic(at):
        if at not in cache:cache[at]=Graphics.decompress(rom,at)
        return cache[at]
    def palette(row,field):
        raw=graphic(Helpers.pointer(rom,row+field))
        if len(raw)<2 or len(raw)>32 or len(raw)%2:raise ValueError('Original palette has invalid length')
        colors=[]
        for i,value in enumerate(struct.unpack('<%dH'%(len(raw)//2),raw)):
            colors.append(((value&31)*255//31,((value>>5)&31)*255//31,((value>>10)&31)*255//31,0 if i==0 else 255))
        return colors
    replacements={};checked=0;frames_total=0;female_count=0;female_frames=0
    with ZipFile(input_path) as package:
        species=json.loads(package.read('battle_dex/species.json'))
        for entry in species:
            sid=entry['id'];row=SPECIES_INFO+sid*SPECIES_STRIDE
            native_name=Helpers.text(rom,row+44,13)
            aliases={668:('Pyroar','Pyroar♂'),772:('Type Null','Type: Null'),1540:('Pyroar','Pyroar♀')}
            if native_name.casefold()!=entry['name'].casefold() and aliases.get(sid)!=(entry['name'],native_name):
                raise ValueError('Catalog name differs from original SpeciesInfo row %d'%sid)
            native_types=list(rom[row+6:row+8])
            if any(t not in range(1,20) for t in native_types):raise ValueError('Unsupported original creature type')
            normal,shiny=palette(row,0x68),palette(row,0x70)
            front=graphic(Helpers.pointer(rom,row+0x58));back=graphic(Helpers.pointer(rom,row+0x60))
            if len(front) not in (2048,4096) or len(back)<2048:raise ValueError('Original picture has incomplete frames')
            if verify_old_backs:
                old=Image.open(io.BytesIO(package.read('battle_dex/%d.png'%sid))).convert('RGBA')
                if Helpers.visible_difference(Helpers.sprite(back[:2048],normal),old):
                    raise ValueError('Existing portrait differs from original back picture for %d'%sid)
                checked+=1
            frames=len(front)//2048;frames_total+=frames
            for frame in range(frames):
                for kind,colors in [('',normal),('shiny/',shiny)]:
                    name='battle_dex/%s%d.png'%(kind,sid) if frame==0 else 'battle_dex/frames/%s%d/%d.png'%(kind,sid,frame)
                    replacements[name]=Helpers.png(Helpers.sprite(front[frame*2048:(frame+1)*2048],colors))
            if Helpers.word(rom,row+0x5C):
                female=graphic(Helpers.pointer(rom,row+0x5C))
                if len(female) not in (2048,4096):raise ValueError('Original female picture has incomplete frames')
                count=len(female)//2048;female_count+=1;female_frames+=count;entry['femaleSpriteFrames']=count
                fp=palette(row,0x6C) if Helpers.word(rom,row+0x6C) else normal
                sp=palette(row,0x74) if Helpers.word(rom,row+0x74) else shiny
                for frame in range(count):
                    for kind,colors in [('female/',fp),('shiny/female/',sp)]:
                        name='battle_dex/%s%d.png'%(kind,sid) if frame==0 else 'battle_dex/frames/%s%d/%d.png'%(kind,sid,frame)
                        replacements[name]=Helpers.png(Helpers.sprite(female[frame*2048:(frame+1)*2048],colors))
            national=Helpers.half(rom,row+0x3C)
            if national!=entry['nationalDex']:raise ValueError('Original Dex number differs from existing authored number')
            entry.update(name=native_name,type1=native_types[0]-1,type2=native_types[1]-1,nativeType1=native_types[0],nativeType2=native_types[1],
                         spriteFrames=frames,category=Helpers.text(rom,row+0x1F,13),height=Helpers.half(rom,row+0x3E),
                         weight=Helpers.half(rom,row+0x40),description=Helpers.text(rom,Helpers.pointer(rom,row+0x4C),2048))
        replacements['battle_dex/species.json']=json.dumps(species,ensure_ascii=False,separators=(',',':')).encode('utf-8')
        report=json.loads(package.read('battle_dex/extraction_report.json'))
        report['dexRepair']={'romMd5':ROM_MD5,'speciesInfoOffset':SPECIES_INFO,'speciesInfoStride':SPECIES_STRIDE,
            'nameField':44,'typeFields':[6,7],'nativeTypeNameOffset':TYPE_NAMES,'nativeTypeNameStride':40,
            'typeNormalization':'native ID minus one','nationalDexField':0x3C,'categoryField':0x1F,'heightField':0x3E,
            'weightField':0x40,'descriptionPointerField':0x4C,'frontPictureField':0x58,'backPictureField':0x60,
            'normalPaletteField':0x68,'shinyPaletteField':0x70,'backPictureMatches':checked,
            'normalFrontPictures':len(species),'shinyFrontPictures':len(species),'frontFrames':frames_total,
            'femaleFrontPictures':female_count,'femaleFrontFrames':female_frames,'spriteBackground':'transparent palette index zero',
            'limits':['Native menu layout and portrait animation timing are not established by asset extraction','Runtime female/form picture selection remains unverified']}
        replacements['battle_dex/extraction_report.json']=json.dumps(report,ensure_ascii=False,indent=2).encode('utf-8')
        untouched={};temporary=output_path.with_suffix(output_path.suffix+'.tmp')
        with ZipFile(temporary,'w',ZIP_DEFLATED,compresslevel=6) as out:
            for info in package.infolist():
                data=replacements.pop(info.filename,None)
                if data is None:data=package.read(info.filename);untouched[info.filename]=hashlib.sha256(data).hexdigest()
                out.writestr(info,data)
            for name,data in sorted(replacements.items()):out.writestr(name,data)
    with ZipFile(temporary) as out:
        for name,sha in untouched.items():
            if hashlib.sha256(out.read(name)).hexdigest()!=sha:raise ValueError('An unrelated package entry changed')
        if out.testzip() is not None:raise ValueError('Package failed CRC validation')
    temporary.replace(output_path)
    print(json.dumps({'output':str(output_path),'species':len(species),'originalBackMatches':checked,
        'frontFrames':frames_total,'femalePictures':female_count,'unchangedEntries':len(untouched),
        'sha256':hashlib.sha256(output_path.read_bytes()).hexdigest()}),flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom',type=Path,required=True);parser.add_argument('--input',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True);parser.add_argument('--verify-old-backs',action='store_true')
    a=parser.parse_args();repair(a.rom,a.input,a.output,a.verify_old_backs)
