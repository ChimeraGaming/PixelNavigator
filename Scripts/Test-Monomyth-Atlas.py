"""Check Monomyth map assets against native emulator fixtures and catalog references."""
from pathlib import Path
import json,struct
import numpy as np
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
STAGE=ROOT/'build/monomyth-053/atlas/stage/games/pokemon_monomyth'
SIZES={0:[(8,8),(16,16),(32,32),(64,64)],1:[(16,8),(32,8),(32,16),(64,32)],2:[(8,16),(8,32),(16,32),(32,64)]}

def actor_mask(prefix):
    oam=Path(str(prefix)+'-oam.bin').read_bytes();vram=Path(str(prefix)+'-vram.bin').read_bytes();mask=np.zeros((160,240),bool)
    for at in range(0,1024,8):
        a0,a1,a2=struct.unpack_from('<HHH',oam,at)
        if a0&0x300==0x200 or a0>>14==3:continue
        if a0&0x100:raise AssertionError('Affine actors require explicit native fixture support')
        w,h=SIZES[a0>>14][a1>>14]
        x,y=a1&511,a0&255
        if x>=256:x-=512
        if y>=160:y-=256
        if a0&0x2000:continue
        for py in range(h):
            sy=h-1-py if a1&0x2000 else py
            for px in range(w):
                sx=w-1-px if a1&0x1000 else px
                tx=(sx//8)+(sy//8)*(w//8)
                address=0x10000+(a2&1023)*32+tx*32+(sy%8)*4+(sx%8)//2
                if not 0<=address<len(vram):continue
                color=(vram[address]>>(4*(sx%2)))&15
                if color and 0<=x+px<240 and 0<=y+py<160:mask[y+py,x+px]=True
    return mask

def main():
    catalog=json.loads((STAGE/'native/catalog.json').read_bytes());aliases=json.loads((STAGE/'map_aliases.json').read_bytes())['aliases'];checks=0
    for key,row in catalog['maps'].items():
        w,h=row['width'],row['height'];assert Image.open(STAGE/row['file']).size==(w*16,h*16);assert (STAGE/row['cells']).stat().st_size==w*h*2;assert (STAGE/row['tileset']).stat().st_size==59904
        assert all((STAGE/path).is_file()for path in row['layers']);g,m=key.split(':');assert aliases[f'maps/map_{g}_{m}.png']==row['file'];checks+=7
    results=[]
    for name,key,ox,oy in [('wake/opening-scene','1:0',48,-8),('npc-close/npc-close','1:1',0,-40),('stair-cross/next-room','1:1',0,40)]:
        prefix=ROOT/'build/monomyth-053/emulator'/name;native=np.array(Image.open(str(prefix)+'.png').convert('RGB'));source=np.array(Image.open(STAGE/catalog['maps'][key]['file']).convert('RGB'));expected=np.zeros((160,240,3),np.uint8)
        x0,x1=max(0,ox),min(240,ox+source.shape[1]);y0,y1=max(0,oy),min(160,oy+source.shape[0]);expected[y0:y1,x0:x1]=source[y0-oy:y1-oy,x0-ox:x1-ox];mask=actor_mask(prefix);difference=np.any(expected!=native,axis=2)&~mask;count=int(difference.sum())
        results.append({'fixture':name,'map':key,'nativeBackgroundPixels':int((~mask).sum()),'mismatchedPixels':count,'nativeActorPixels':int(mask.sum())});assert count==0,results[-1];checks+=int((~mask).sum())
    report={'passed':True,'checks':checks,'maps':len(catalog['maps']),'nativeFixtures':results};(ROOT/'build/monomyth-053/atlas/validation.json').write_text(json.dumps(report,indent=2),encoding='utf8');print(json.dumps(report))

if __name__=='__main__':main()
