"""Compare live menu tiles with the emulator's 160 by 144 image."""
import argparse
import json
from collections import Counter
from pathlib import Path
import numpy as np
from PIL import Image

parser=argparse.ArgumentParser()
parser.add_argument('frame',type=Path)
parser.add_argument('screen',type=Path)
parser.add_argument('--colors',type=Path)
args=parser.parse_args()
read=lambda name:(args.frame/(name+'.bin')).read_bytes()
tiles,attrs,vram,bank1,pal,objects=map(read,('tiles','attributes','vram','vram1','palettes','objects'))
assert len(tiles)==len(attrs)==360 and len(vram)==len(bank1)==8192
words=np.zeros((144,160),dtype=np.uint16)
shades=np.zeros_like(words)
priority=np.zeros_like(words,dtype=bool)
def tile(bank,at,x,y):return ((bank[at+y*2]>>(7-x))&1)|(((bank[at+y*2+1]>>(7-x))&1)<<1)
def color(index):return int.from_bytes(pal[index*2:index*2+2],'little')&32767
for cell,(code,attr) in enumerate(zip(tiles,attrs)):
    at=4096+(code if code<128 else code-256)*16
    bank=bank1 if attr&8 else vram
    for y in range(8):
        for x in range(8):
            sy,sx=cell//20*8+y,cell%20*8+x
            shade=tile(bank,at,7-x if attr&32 else x,7-y if attr&64 else y)
            words[sy,sx]=color((attr&7)*4+shade);shades[sy,sx]=shade;priority[sy,sx]=bool(attr&128)
occupied=np.zeros_like(words,dtype=bool)
for sprite in range(40):
    y,x,code,attr=objects[sprite*4:sprite*4+4];y-=16;x-=8
    if x<=-8 or x>=160 or y<=-8 or y>=144:continue
    bank=bank1 if attr&8 else vram
    for py in range(8):
        for px in range(8):
            sy,sx=y+py,x+px
            if not(0<=sx<160 and 0<=sy<144):continue
            shade=tile(bank,code*16,7-px if attr&32 else px,7-py if attr&64 else py)
            if not shade or occupied[sy,sx]:continue
            occupied[sy,sx]=True
            if shades[sy,sx] and (priority[sy,sx] or attr&128):continue
            words[sy,sx]=color(32+(attr&7)*4+shade)
screen=Image.open(args.screen).convert('RGB');assert screen.size==(1240,1080)
native=np.array([[screen.getpixel((int(20+(x+.5)*7.5),int((y+.5)*7.5))) for x in range(160)] for y in range(144)])
valid=np.ones((144,160),dtype=bool);valid[110:119,154:160]=False
observed={}
for word in np.unique(words):
    counts=Counter(map(tuple,native[(words==word)&valid]));
    if counts:observed[int(word)]=[int(v) for v in counts.most_common(1)[0][0]]
if args.colors:
    values=json.loads(args.colors.read_text()) if args.colors.exists() else {}
    values.update({str(k):v for k,v in observed.items()});args.colors.parent.mkdir(parents=True,exist_ok=True)
    args.colors.write_text(json.dumps(values,indent=2)+'\n')
rendered=np.array(Image.open(args.frame/'native160.png').convert('RGB'))
match=np.all(native==rendered,axis=2)
print(json.dumps({'pixels':int(valid.sum()),'matching':int(np.count_nonzero(match&valid)),'different':int(np.count_nonzero(~match&valid)),'observedColors':observed}))
