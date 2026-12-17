"""Extract Monomyth 1.0's own creatures, portraits and battle metadata."""
import hashlib
import importlib.util
import io
import json
import struct
from pathlib import Path

from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
BUILD=ROOT/'build/monomyth-053'
OUT=BUILD/'dex/stage/games/pokemon_monomyth'


def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path);result=importlib.util.module_from_spec(spec);spec.loader.exec_module(result);return result


CHARS=module('monomyth_native_text',ROOT/'Scripts/Extract-Unbound-Localization.py').CHARS
Native=module('monomyth_native_decoder',ROOT/'Scripts/Monomyth-Native-Decode.py')


def u16(data,at):return struct.unpack_from('<H',data,at)[0]
def u32(data,at):return struct.unpack_from('<I',data,at)[0]
def pointer(data,at):
    value=u32(data,at)-0x08000000
    if not 0<=value<len(data):raise ValueError('Original data pointer outside ROM at %X'%at)
    return value


def text(data,at,limit=2048):
    result=[];pos=0;source=data[at:at+limit]
    while pos<len(source):
        if source[pos:pos+8]==bytes.fromhex('5556f919f91af91b'):
            result.append('Pokéblock');pos+=8;continue
        c=source[pos];pos+=1
        if c==255:return ' '.join(''.join(result).split())
        if c not in CHARS:raise ValueError('Unknown Monomyth text byte %02X at %X'%(c,at))
        result.append(CHARS[c])
    raise ValueError('Unterminated original text at %X'%at)


def lz(data,at):
    assert data[at]==16
    size=int.from_bytes(data[at+1:at+4],'little');pos=at+4;out=bytearray()
    while len(out)<size:
        flags=data[pos];pos+=1
        for bit in range(7,-1,-1):
            if len(out)>=size:break
            if flags&(1<<bit):
                a,b=data[pos:pos+2];pos+=2;length=(a>>4)+3;distance=((a&15)<<8|b)+1
                if distance>len(out):raise ValueError('Original palette LZ distance')
                for _ in range(length):out.append(out[-distance])
            else:out.append(data[pos]);pos+=1
    return bytes(out[:size])


def colors(data):
    if len(data)>32 or len(data)%2:raise ValueError('Original palette length')
    result=[]
    for i,value in enumerate(struct.unpack('<%dH'%(len(data)//2),data)):
        result.append(((value&31)*255//31,((value>>5)&31)*255//31,((value>>10)&31)*255//31,0 if i==0 else 255))
    return result


def portrait(raw,palette):
    assert len(raw)==2048
    pixels=[]
    for y in range(64):
        for x in range(64):
            tile=(y//8)*8+x//8;index=(raw[tile*32+(y%8)*4+(x%8)//2]>>((x&1)*4))&15
            if index>=len(palette):raise ValueError('Native picture references absent palette color')
            pixels.append(palette[index])
    image=Image.new('RGBA',(64,64));image.putdata(pixels);return image


def write_json(path,value):
    path.parent.mkdir(parents=True,exist_ok=True);path.write_text(json.dumps(value,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')


def main():
    rom=(BUILD/'rom/monomyth_v1_0.gba').read_bytes();assert hashlib.sha256(rom).hexdigest()==Native.SHA256
    decoder=Native.NativeDecoder(rom);entries=[];excluded=[];graphics=[]
    numbers={i:u16(rom,0x4f484a+(i-1)*2) for i in range(1,405)}
    names={i:('' if i==311 and numbers[i]==362 else text(rom,0x4e8bbc+i*11,11))for i in range(405)}
    ability_names={i:text(rom,0x4ee603+i*13,13)for i in range(212)}
    item_names={i:text(rom,0x9f15cc+i*32+6,14)for i in range(447)}
    moves=[]
    for i in range(680):
        row=0x4f17e0+i*16
        moves.append({'id':i,'name':text(rom,0x4e9d23+i*13,13),'effect':u16(rom,row),
                      'power':rom[row+2],'type':rom[row+3],'accuracy':rom[row+4],'pp':rom[row+5],
                      'secondaryChance':rom[row+6],'nativeBytes':rom[row:row+16].hex()})
    special=[];links=0
    for sid in range(1,405):
        number=numbers[sid]
        if not 1<=number<=361:
            excluded.append({'id':sid,'name':names[sid],'nativeDexNumber':number,
                             'nativeNameBytes':rom[0x4e8bbc+sid*11:0x4e8bbc+(sid+1)*11].hex()});continue
        row=0x4f6dbc+sid*24;dex=0x9d3798+number*40
        stats=rom[row:row+6];ability_ids=list(rom[row+20:row+23])
        entry={'id':sid,'nationalDex':number,'nativeDexNumber':number,'name':names[sid],
               'type1':rom[row+6],'type2':rom[row+7],'nativeType1':rom[row+6],'nativeType2':rom[row+7],
               'category':text(rom,dex,14),'height':u16(rom,dex+14),'weight':u16(rom,dex+16),
               'description':text(rom,pointer(rom,dex+20)), 'dexMetadataAvailable':True,
               'baseStats':dict(zip(['hp','attack','defense','speed','spAttack','spDefense'],stats)),
               'abilities':[ability_names[i]for i in dict.fromkeys(ability_ids)if i and ability_names[i]!='-------'],
               'nativeAbilityIds':ability_ids,'growthRate':rom[row+12],'catchRate':rom[row+8],
               'genderRatio':rom[row+9],'baseFriendship':rom[row+11],'evolutions':[]}
        for slot in range(8):
            method,param,target,unused=struct.unpack_from('<HHHH',rom,0x50010c+sid*64+slot*8)
            if method==0:continue
            assert unused==0 and 1<=target<=400 and 1<=numbers[target]<=361
            if method==4:label,condition='Level',str(param)
            elif method==1:label,condition='Friendship',''
            elif method==7:label,condition='Item',item_names[param]
            elif method==23:label,condition='Level up knowing',moves[param]['name']
            elif method==32:label,condition='Level up holding',item_names[param]
            elif method==27:label,condition='Item',item_names[param]+' (female)'
            elif method in (8,9,10):label,condition='Level',str(param)+'; '+{8:'Attack > Defense',9:'Attack = Defense',10:'Attack < Defense'}[method]
            elif method==25:
                assert param<206
                label,condition='Level up in',text(rom,pointer(rom,0xa166ac+param*8+4))
            elif method==33:label,condition='Level up in','specific areas of Old Pueblo or Old Bay Island'
            elif method==34:label,condition='Level up during','Sandstorm (field weather)'
            else:
                label,condition='Special',''
                special.append({'species':sid,'method':method,'parameter':param,'target':target})
            entry['evolutions'].append({'number':numbers[target],'name':names[target],'speciesId':target,
                                        'method':label,'parameter':condition,'nativeMethod':method,'nativeParameter':param})
            links+=1
        raw=decoder.decode(pointer(rom,0x49f718+sid*8));assert len(raw)%2048==0
        count=len(raw)//2048;entry['spriteFrames']=count
        for kind,table in [('',0x4880d0),('shiny/',0x488d80)]:
            palette_at=pointer(rom,table+sid*8);pal=colors(lz(rom,palette_at))
            for frame in range(count):
                name=f'battle_dex/{kind}{sid}.png' if frame==0 else f'battle_dex/frames/{kind}{sid}/{frame}.png'
                path=OUT/name;path.parent.mkdir(parents=True,exist_ok=True)
                portrait(raw[frame*2048:(frame+1)*2048],pal).save(path,format='PNG',optimize=True)
            graphics.append({'species':sid,'kind':kind,'frames':count,'picture':pointer(rom,0x49f718+sid*8),'palette':palette_at,
                             'decodedSha256':hashlib.sha256(raw).hexdigest()})
        entries.append(entry)
        if len(entries)%50==0:print('Extracted',len(entries),'native creature entries',flush=True)
    assert set(entry['nationalDex']for entry in entries)==set(range(1,362))
    write_json(OUT/'battle_dex/species.json',entries)
    write_json(OUT/'battle_dex/moves.json',moves)
    write_json(OUT/'battle_dex/native_abilities.json',ability_names)
    write_json(OUT/'battle_dex/native_experience.json',[[u32(rom,0x4f65d8+rate*404+level*4)for level in range(101)]for rate in range(5)])
    native_root=OUT/'native/creatures';native_root.mkdir(parents=True,exist_ok=True);raw_index={}
    for sid in range(405):
        row={}
        for view,table in [('front',0x49f718),('back',0x487428)]:
            raw=decoder.decode(pointer(rom,table+sid*8));name=f'{sid}-{view}.bin'
            (native_root/name).write_bytes(raw);row[view]=name;row[view+'Bytes']=len(raw)
        for kind,table in [('normal',0x4880d0),('shiny',0x488d80)]:
            raw=lz(rom,pointer(rom,table+sid*8));name=f'{sid}-{kind}.pal'
            (native_root/name).write_bytes(raw.ljust(32,b'\0'));row[kind]=name;row[kind+'SourceBytes']=len(raw)
        raw_index[str(sid)]=row
    write_json(native_root/'index.json',{'schema':1,'romSha256':Native.SHA256,'entries':raw_index})
    (native_root/'coats.bin').write_bytes(rom[0x489a30:0x489a30+405*168])
    proof={'romSha256':Native.SHA256,'creatureEntries':len(entries),'dexNumbers':361,'evolutionLinks':links,
           'excludedNonDexRecords':excluded,'specialEvolutionConditions':special,'moves':len(moves),'abilities':len(ability_names),
           'rawCreatureRecords':405,
           'tables':{'names':0x4e8bbc,'stats':0x4f6dbc,'dexEntries':0x9d3798,'dexNumbers':0x4f484a,
                     'frontPictures':0x49f718,'backPictures':0x487428,'normalPalettes':0x4880d0,'shinyPalettes':0x488d80,
                     'evolutions':0x50010c,'moveInfo':0x4f17e0,'moveNames':0x4e9d23,'experience':0x4f65d8},'graphics':graphics}
    write_json(OUT/'battle_dex/native_metadata_report.json',proof)
    write_json(BUILD/'dex/extraction-proof.json',proof)
    print(json.dumps({k:proof[k]for k in ['creatureEntries','dexNumbers','evolutionLinks','specialEvolutionConditions','moves','abilities']},indent=2))


if __name__=='__main__':main()
