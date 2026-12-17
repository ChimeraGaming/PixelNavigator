"""Original AREA sprite descriptors, animation records, VRAM texels and CLUTs."""
import importlib.util
from pathlib import Path
import struct
import numpy as np
from PIL import Image,ImageDraw

spec=importlib.util.spec_from_file_location('maps',Path(__file__).with_name('Extract-Bof3-Maps.py'))
maps=importlib.util.module_from_spec(spec);spec.loader.exec_module(maps)


def pose(vram, programs, descriptor, program=0, record=0):
    key,palette,page,vbase,mode,index=struct.unpack('<HHBBBB',descriptor)
    start=maps.word(programs,index*4)
    block=programs[start:]
    count=maps.half(block,0)//2
    if program>=count: raise ValueError('Program outside descriptor block')
    anim=maps.half(block,program*2)
    records,steps=block[anim:anim+2]
    pointers=anim+2+steps*2
    if record>=records: record=0
    frame=pointers+maps.half(block,pointers+record*2)
    if mode==0: colors=vram[480+(palette>>4),(palette&15)*16:(palette&15)*16+16];depth=4
    elif mode==1: colors=vram[480+palette,:256];depth=8
    elif mode==2: colors=vram[480+(palette>>3),(palette&7)*32:(palette&7)*32+32];depth=8
    else: raise ValueError('Unknown palette mode')
    words=vram[:256,page*64:page*64+(64 if depth==4 else 128)]
    texels=((words[...,None]>>np.arange(4 if depth==4 else 2)*depth)&((1<<depth)-1)).reshape(256,256)
    rgba=np.zeros((len(colors),4),dtype=np.uint8)
    rgba[:,0]=(colors&31)*255//31;rgba[:,1]=((colors>>5)&31)*255//31;rgba[:,2]=((colors>>10)&31)*255//31
    rgba[:,3]=np.where(colors!=0,255,0)
    atlas=Image.fromarray(rgba[np.where(texels<len(colors),texels,0)])
    canvas=Image.new('RGBA',(256,256))
    for i in range(block[frame]):
        flags,x,y,u,v=struct.unpack_from('<BbbBB',block,frame+1+i*5)
        width,height=((flags&3)+1)*8,(((flags>>2)&3)+1)*8
        v=(v+vbase)&255
        piece=atlas.crop((u,v,u+width,v+height))
        if flags&128:piece=piece.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        canvas.alpha_composite(piece,(128+x,192+y))
    bounds=canvas.getbbox()
    if not bounds:raise ValueError('Empty sprite')
    return canvas.crop(bounds),dict(originX=128-bounds[0],originY=192-bounds[1],records=records,programs=count)


def extract(parts):
    descriptors=next((b for a,f,b in parts if a==0x800e3800),None)
    programs=next((b for a,f,b in parts if a==0x800d3800),None)
    if not descriptors or not programs:return []
    vram=maps.materials(parts)
    # Field CLUT uploads are outside the terrain palette block.
    for a,f,b in parts:
        if f==0 and a==0x80033800:
            rows=np.frombuffer(b,dtype='<u2').reshape(-1,256);vram[480:480+len(rows),:256]=rows
    result=[]
    for n in range(descriptors[0]):
        descriptor=descriptors[4+n*8:12+n*8]
        result.append((struct.unpack_from('<H',descriptor)[0],descriptor,vram,programs))
    return result


if __name__=='__main__':
    root=Path('build/issues/bof3');output=root/'field-sprites';output.mkdir(parents=True,exist_ok=True)
    parts=maps.gpu.chunks((root/'disc/BIN/WORLD00/AREA007.EMI').read_bytes())
    sheet=Image.new('RGBA',(700,480),(36,44,52,255));draw=ImageDraw.Draw(sheet)
    for i,(key,desc,vram,programs) in enumerate(extract(parts)):
        for p in (0,4):
            try:
                image,meta=pose(vram,programs,desc,p)
                image.save(output/f'007_{key}_{p}.png')
                x=i%7*100;y=i//7*230+(0 if p==0 else 110)
                draw.text((x,y),f'{key} p{p}',fill='white')
                image=image.resize((image.width*2,image.height*2),Image.Resampling.NEAREST)
                sheet.alpha_composite(image,(x,y+16))
            except Exception as e:print(key,p,e)
    sheet.save(output/'preview.png')
