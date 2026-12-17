"""Decode original BOF3 party sprite programs, packed 5-bit cells and palettes."""
import importlib.util
from pathlib import Path
import struct
import json
from PIL import Image,ImageDraw

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
field=load('field','Extract-Bof4-Field-Party.py')
battle=load('battle','Extract-Bof4-Party.py')
maps=load('maps','Extract-Bof4-Maps.py')

def word(data,at):return struct.unpack_from('<I',data,at)[0]
def half(data,at):return struct.unpack_from('<H',data,at)[0]

def pose(bank,dispatch=0,metadata=False,record=None,mirror=True):
    images,palettes,animations,lookup=struct.unpack_from('<4I',bank)
    image_id,program,flip=bank[lookup+dispatch*3:lookup+dispatch*3+3]
    if image_id>=word(bank,images)//4 or program>=half(bank,animations)//2:raise ValueError('Dispatch outside sprite tables')
    at=images+word(bank,images+image_id*4)
    width,height,mode=struct.unpack_from('<HHI',bank,at)
    size=width*2*height
    if mode==1:
        raw=[];pos=at+8
        while len(raw)<size:
            packed=word(bank,pos);pos+=4
            raw.extend((packed>>shift)&31 for shift in (0,5,10,16,21,26))
        raw=bytes(raw[:size])
    elif mode==2:raw=battle.texture(bank,at)[0]
    else:raise ValueError('Unexpected sprite texture mode '+str(mode))
    count=word(bank,palettes)//4
    colors=[]
    for p in range(count):
        start=palettes+word(bank,palettes+p*4)
        for index,color in enumerate(struct.unpack_from('<32H',bank,start)):
            colors.append(((color&31)*255//31,((color>>5)&31)*255//31,((color>>10)&31)*255//31,255 if index else 0))
    atlas=Image.new('RGBA',(width*2,height));atlas.putdata([colors[i] if i<len(colors) else (0,0,0,0) for i in raw])
    anim=animations+half(bank,animations+program*2)
    records,steps=bank[anim:anim+2]
    pointers=anim+2+steps*2
    record_id=(bank[anim+3] if steps else 0) if record is None else record
    if record_id>=records:raise ValueError('Animation record outside table')
    frame=pointers+half(bank,pointers+record_id*2)
    canvas=Image.new('RGBA',(256,256))
    for i in range(bank[frame]):
        flags,x,y,u,v=struct.unpack_from('<BbbBB',bank,frame+1+i*5)
        w,h=((flags&3)+1)*8,(((flags>>2)&3)+1)*8
        if u+w>atlas.width or v+h>atlas.height:raise ValueError('Sprite piece outside texel band')
        piece=atlas.crop((u,v,u+w,v+h))
        if flags&128:piece=piece.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        canvas.alpha_composite(piece,(128+x,192+y))
    bounds=canvas.getbbox()
    if bounds is None:raise ValueError('Empty sprite')
    image=canvas.crop(bounds)
    flip=flip if mirror else 0
    if flip:image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    if metadata:
        origin=128-bounds[0]
        return image,dict(originX=image.width-origin if flip else origin,originY=192-bounds[1])
    return image

def main():
    root=Path('build/issues/bof3');out=root/'party/poses';out.mkdir(parents=True,exist_ok=True)
    sheet=Image.new('RGBA',(720,900),(25,30,35,255));draw=ImageDraw.Draw(sheet)
    for g,group in enumerate(('012','034','056','247','578')):
        emi=(root/f'disc/BIN/BPLCHAR/BPLD{group}.EMI').read_bytes()
        data=next(field.decompress(d) for a,f,d in maps.chunks(emi) if a==0x8003b800 and f==1)
        for index in range(word(data,0)//4):
            bank=data[word(data,index*4):]
            for n,dispatch in enumerate((0,4,6)):
                try:
                    image=pose(bank,dispatch);image.save(out/f'{group}_{index}_{dispatch}.png')
                    x=index*240+n*75;y=g*180
                    draw.text((x,y),f'{group} b{index} d{dispatch}',fill='white')
                    image=image.resize((image.width*2,image.height*2),Image.Resampling.NEAREST)
                    sheet.alpha_composite(image,(x,y+25))
                except Exception as e:print(group,index,dispatch,str(e))
    sheet.save(root/'party/party-preview.png')
    destination=Path('Assets/app-assets/games/breath_of_fire_iii/battle_dex/party')
    for name,key in {'ryu':'012_0_4','nina':'012_1_4','garr':'012_2_4','teepo':'034_1_4','rei':'034_2_4',
                     'momo':'056_1_4','peco':'056_2_4','ryu_adult':'247_2_4','nina_adult':'578_2_4'}.items():
        (destination/(name+'.png')).write_bytes((out/(key+'.png')).read_bytes())
    discmod=load('disc','Inspect-Bof3-Disc.py');disc=discmod.Disc(root/'game.bin');signatures={}
    for row in json.loads((root/'files.json').read_text()):
        if '/BPLD' not in row['name'] and '/BPLU' not in row['name']:continue
        group=Path(row['name']).stem[4:]
        chunks=[field.decompress(b) for a,f,b in maps.chunks(disc.read(row['lba'],row['size'])) if a==0x8003b800 and f==1]
        if not chunks:continue
        data=chunks[-1]
        for index,char in enumerate(group):
            start=word(data,index*4);signature=data[start:start+64].hex()
            signatures.setdefault(signature,[])
            if char not in signatures[signature]:signatures[signature].append(char)
    (destination/'banks.json').write_text(json.dumps(signatures,indent=2)+'\n')
    field_destination=root/'rebuilt/maps/rendering/sprites/party';field_destination.mkdir(parents=True,exist_ok=True)
    party_meta={}
    files={r['name'].lstrip('/'):r for r in json.loads((root/'files.json').read_text())}
    for name,(group,index) in {'ryu':('034',0),'nina':('012',1),'garr':('012',2),'teepo':('034',1),'rei':('034',2),
                             'momo':('056',1),'peco':('056',2),'ryu_adult':('247',2),'nina_adult':('578',2)}.items():
        row=files[f'BIN/PLCHAR/PL{group}.EMI']
        data=next(field.decompress(b) for a,f,b in maps.chunks(disc.read(row['lba'],row['size'])) if a==0x8003b800 and f==1)
        bank=data[word(data,index*4):]
        for direction in range(8):
            image,origin=pose(bank,direction,True);file=f'rendering/sprites/party/{name}_{direction}.png'
            image.save(root/'rebuilt/maps'/file);party_meta[f'{name}:{direction}']=dict(origin,file=file)
    (field_destination/'catalog.json').write_text(json.dumps(party_meta,separators=(',',':'))+'\n')

if __name__=='__main__':main()
