from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from extract_crystal_awakening import decompress
from crystal_menu_assets import raw_tiles
import struct
rom=Path('build/issues/crystal-game.gbc').read_bytes()
source=Path('build/crystal-awakening-reference/pokezelda-main')
raw=raw_tiles(source/'gfx/pokemon/bulbasaur/front.png')[:400]
column=b''.join(raw[(y*5+x)*16:(y*5+x+1)*16] for x in range(5) for y in range(5))
cache={}
for at in range(len(rom)-48):
    b=rom[at];p=struct.unpack_from('<H',rom,at+1)[0]
    if b>40 or not 0x4000<=p<0x8000:continue
    if any(rom[at+i*3]>40 or not 0x4000<=struct.unpack_from('<H',rom,at+i*3+1)[0]<0x8000 for i in range(1,8)):continue
    pos=(b+0x36)*0x4000+p-0x4000
    if pos in cache:good=cache[pos]
    else:
        try:data=decompress(rom,pos);good=data.startswith(raw) or data.startswith(column)
        except (IndexError,ValueError):good=False
        cache[pos]=good
    if good:print(hex(at),hex(pos),len(data),'column',data.startswith(column))
