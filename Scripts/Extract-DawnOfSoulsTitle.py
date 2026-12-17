"""Extract original title-selection layers from an isolated native ROM replay."""
import argparse
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
from PIL import Image

DIMENSIONS=(((8,8),(16,16),(32,32),(64,64)),((16,8),(32,8),(32,16),(64,32)),((8,16),(8,32),(16,32),(32,64)))

def colors(data):
    return [tuple(((value>>shift)&31)*255//31 for shift in (0,5,10))+(255,) for value in struct.unpack('<512H',data)]

def background(vram,palette,io,bg):
    control=struct.unpack_from('<H',io,8+bg*2)[0]
    assert not control&0xc080,'Expected original 4bpp 256-square title layer'
    tiles=((control>>2)&3)*0x4000;screen=((control>>8)&31)*0x800
    image=Image.new('RGBA',(240,160))
    for y in range(160):
        for x in range(240):
            tile=struct.unpack_from('<H',vram,screen+((y//8)*32+x//8)*2)[0]
            sx=(x&7)^(7 if tile&1024 else 0);sy=(y&7)^(7 if tile&2048 else 0)
            value=(vram[tiles+(tile&1023)*32+sy*4+sx//2]>>((sx&1)*4))&15
            if value:image.putpixel((x,y),palette[(tile>>12)*16+value])
    return image

def objects(vram,palette,oam,banks):
    image=Image.new('RGBA',(240,160))
    for index in reversed(range(128)):
        a,b,c,_=struct.unpack_from('<4H',oam,index*8)
        if a&0x300==0x200 or c>>12 not in banks:continue
        assert not a&0x3f00,'Expected ordinary native 4bpp title objects'
        width,height=DIMENSIONS[a>>14][b>>14];left,top=b&511,a&255
        if left>=256:left-=512
        if top>=160:top-=256
        for y in range(height):
            for x in range(width):
                sx=width-1-x if b&0x1000 else x;sy=height-1-y if b&0x2000 else y
                tile=(c&1023)+(sy//8)*32+sx//8
                value=(vram[0x10000+tile*32+(sy&7)*4+(sx&7)//2]>>((sx&1)*4))&15
                if value and 0<=left+x<240 and 0<=top+y<160:
                    image.putpixel((left+x,top+y),palette[256+(c>>12)*16+value])
    return image

def extract(captures,output,rom_sha):
    output.mkdir(parents=True,exist_ok=True);selections={};shared=None
    for prefix in captures:
        ram=Path(str(prefix)+'-ewram.bin').read_bytes();choice=struct.unpack_from('<I',ram,0x2388)[0]
        assert ram[0x1f20]==1 and struct.unpack_from('<I',ram,0x1f24)[0]==0x08edebb8
        assert struct.unpack_from('<I',ram,0x2378)[0]==0x082974f0 and choice in (0,1,2)
        vram=Path(str(prefix)+'-vram.bin').read_bytes();io=Path(str(prefix)+'-io.bin').read_bytes()
        palette=colors(Path(str(prefix)+'-palette.bin').read_bytes());oam=Path(str(prefix)+'-oam.bin').read_bytes()
        assert struct.unpack_from('<H',io)[0]&0x47==0,'Expected native mode0/2D OBJ mapping'
        panel=objects(vram,palette,oam,{0,1,2,3,9}).crop((49,63,193,119))
        assert panel.getbbox()==(4,4,141,53)
        filename=f'selection-{choice}.png';panel.save(output/filename);selections[str(choice)]={'file':filename,'name':('Final Fantasy I','Final Fantasy II','Bestiary')[choice]}
        layers=[background(vram,palette,io,bg) for bg in range(4)]
        prompt=Image.alpha_composite(layers[2],layers[3]).crop((4,132,236,156))
        arrows=objects(vram,palette,oam,{8})
        images={'crystals.png':layers[1],'heading.png':layers[0].crop((4,3,108,28)),
                'prompt.png':prompt,'left.png':arrows.crop((26,81,50,105)), 'right.png':arrows.crop((193,81,217,105))}
        if shared is None:
            shared=images
            for name,image in images.items():image.save(output/name)
        else:
            for name,image in images.items():
                if name not in ('left.png','right.png'):assert image.tobytes()==shared[name].tobytes(),name
    assert set(selections)=={'0','1','2'}
    catalog={'romSha256':rom_sha,'selections':selections,'source':'Original native title BG layers and OAM pieces; rear panels omitted',
             'files':{p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(output.glob('*.png'))}}
    (output/'catalog.json').write_text(json.dumps(catalog,indent=2)+'\n',encoding='utf-8')
    print('Extracted eight original PNGs and all three title selections')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('rom',type=Path);parser.add_argument('output',type=Path);parser.add_argument('captures',nargs=3,type=Path);args=parser.parse_args()
    sha=hashlib.sha256(args.rom.read_bytes()).hexdigest();assert sha=='05137e12553f973460858ef7cb1bb490bbf808ff1cea1258032c781969205ec2'
    extract(args.captures,args.output,sha)
