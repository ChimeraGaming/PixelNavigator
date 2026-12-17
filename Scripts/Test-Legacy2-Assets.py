"""Check extracted flight circles and room blending against captured GBA pixels."""
from pathlib import Path
import json, struct, zipfile
import numpy as np
from PIL import Image

root=Path(__file__).resolve().parent.parent
capture=root/'build/issues/log2'
assets=root/'Assets/app-assets/games/dragon_ball_z_legacy_of_goku_ii'
catalog=json.loads((capture/'extracted/maps/catalog.json').read_text())
sprites=json.loads((assets/'sprites/catalog.json').read_text())
circles=0;areas=0
for area in catalog['maps']:
 image=np.asarray(Image.open(capture/'extracted'/area['file']).convert('RGBA'))
 if area['flightCircles']:areas+=1
 for circle in area['flightCircles']:
  art=sprites['objects'][circle['record']]
  original=np.asarray(Image.open(assets/art['file']).convert('RGBA'))
  x=circle['x']-area['originX'];y=circle['y']-area['originY']
  actual=image[y:y+art['height'],x:x+art['width']]
  opaque=original[:,:,3]>0
  assert actual.shape==original.shape and np.array_equal(actual[opaque],original[opaque]),circle['record']
  circles+=1
assert (circles,areas)==(22,18),(circles,areas)

# Both chest states must use the original pixels uploaded by the native game.
rom=(capture/'log2.gba').read_bytes()
for name,actor,key in [('chest',0x3bf70,'08698a60'),('openchest',0x3bfa4,'08698a48')]:
 ram=(capture/f'{name}-ram.bin').read_bytes();obj=(capture/f'{name}-obj.bin').read_bytes()
 tile=struct.unpack_from('<H',ram,actor+0xe)[0]
 original=np.asarray(Image.open(assets/sprites['objects'][key]['file']).convert('RGBA'))
 h,w=original.shape[:2];indices=obj[tile*32:tile*32+w*h]
 expected=np.zeros_like(original)
 for y in range(h):
  for x in range(w):
   index=indices[((y//8)*(w//8)+x//8)*64+(y%8)*8+x%8]
   color=struct.unpack_from('<H',rom,0x1da6c8+index*2)[0]
   expected[y,x]=[((color>>shift)&31)*255//31 for shift in [0,5,10]]+[255 if index else 0]
 assert np.array_equal(original,expected),f'{name} sprite differs from native graphics'

# The book uses a linear ROM resource, uploaded as tiles by the native pickup.
ram=(capture/'book-ram.bin').read_bytes();obj=(capture/'book-obj.bin').read_bytes()
palette=(capture/'book-pal.bin').read_bytes()[512:]
tile=struct.unpack_from('<H',ram,0x3a7c4+0xc)[0]
original=np.asarray(Image.open(assets/sprites['pickups']['086ae644']['file']).convert('RGBA'))
h,w=original.shape[:2];indices=obj[tile*32:tile*32+w*h];expected=np.zeros_like(original)
for y in range(h):
 for x in range(w):
  index=indices[((y//8)*(w//8)+x//8)*64+(y%8)*8+x%8]
  color=struct.unpack_from('<H',palette,index*2)[0]
  expected[y,x]=[((color>>shift)&31)*255//31 for shift in [0,5,10]]+[255 if index else 0]
assert np.array_equal(original[:,:,3],expected[:,:,3]) and np.array_equal(original[expected[:,:,3]>0],expected[expected[:,:,3]>0]),'Book pickup differs from captured native graphics'
assert len(sprites['pickups'])==97
assert all(art.get('kind')=='item' for art in sprites['pickups'].values())
closed={'08606070','08608fb8','08623650','08627220','0863a314','0864c4f8','08698a60'}
assert {key for key,art in sprites['objects'].items() if art.get('kind')=='item'}==closed
assert all(sprites['objects'][key].get('kind')!='item' for key in ['08606088','0864c4e0','08698a48','0868c774'])

# Native number sprites preserve character color and match hardware OAM placement.
doorRam=(capture/'leveldoor-ram.bin').read_bytes();doorIram=(capture/'leveldoor-iram.bin').read_bytes()
doorObjects=(capture/'leveldoor-obj.bin').read_bytes();doorPalette=(capture/'leveldoor-pal.bin').read_bytes()[512:]
doorOam=(capture/'leveldoor-oam.bin').read_bytes()
camera=struct.unpack_from('<2i',doorIram,0x109c);tick=struct.unpack_from('<I',doorIram,0xe20)[0]&255
bob=struct.unpack_from('<i',rom,0x7fd104+tick*4)[0]>>14
for actor in [0x3a840,0x3a820]:
 tile=struct.unpack_from('<H',doorRam,actor+0xc)[0]
 for index in set(doorObjects[tile*32:tile*32+512])-{0}:
  color=struct.unpack_from('<H',doorPalette,index*2)[0]
  rgba=(255<<24)|((color&31)*255//31<<16)|(((color>>5)&31)*255//31<<8)|((color>>10)&31)*255//31
  assert rgba==sprites['palette'][index],'Door color differs from original native palette'
 if actor==0x3a840:
  record=struct.unpack_from('<I',doorRam,actor+0x14)[0]-0x08000000
  x,y=struct.unpack_from('<2H',rom,record);expected=(x-16,y-8+bob)
  found=[]
  for entry in range(128):
   a0,a1,a2=struct.unpack_from('<3H',doorOam,entry*8)
   if (a2&1023)==tile and (a0&0x300)!=0x200:found.append(((a1&511)+camera[0],(a0&255)+camera[1]))
  assert found==[expected],(found,expected)

vram=(capture/'house-vram.bin').read_bytes()
io=(capture/'house-io.bin').read_bytes()
palette=(capture/'house-pal.bin').read_bytes()
iram=(capture/'house-iram.bin').read_bytes()
word=lambda data,at:struct.unpack_from('<H',data,at)[0]
pointer=struct.unpack_from('<I',iram,0x10e0)[0]
area=next(m for m in catalog['maps'] if int(m['descriptor'],16)==pointer)
mapImage=np.asarray(Image.open(capture/'extracted'/area['file']).convert('RGBA'))
colors=np.array([[(word(palette,n*2)>>shift)&31 for shift in [0,5,10]] for n in range(256)],dtype=np.uint16)
blend=word(io,0x50);eva=min(16,word(io,0x52)&31);evb=min(16,(word(io,0x52)>>8)&31)
assert (area['blend'],area['eva'],area['evb'])==(blend,eva,evb)
pixels=np.zeros((160,240,4),dtype=np.uint8)
previous=np.zeros((160,240,3),dtype=np.uint16)
owner=np.full((160,240),-1,dtype=np.int32)
for layer in sorted(range(4),key=lambda n:(word(io,8+n*2)&3,n),reverse=True):
 control=word(io,8+layer*2);scrollX=word(io,16+layer*4);scrollY=word(io,18+layer*4)
 assert control&128,'Expected native 8bpp field layer'
 screen=((control>>8)&31)*2048;tiles=((control>>2)&3)*16384
 indices=np.zeros((160,240),dtype=np.uint8)
 for y in range(160):
  for x in range(240):
   a=(scrollX+x)&255;b=(scrollY+y)&255
   tile=word(vram,screen+(b//8*32+a//8)*2);tx=a%8;ty=b%8
   if tile&1024:tx=7-tx
   if tile&2048:ty=7-ty
   indices[y,x]=vram[tiles+(tile&1023)*64+ty*8+tx]
 mask=indices>0;raw=colors[indices];result=raw.copy()
 if ((blend>>6)&3)==1 and blend&(1<<layer):
  second=mask & (owner>=0) & (((blend>>(8+np.maximum(owner,0)))&1)!=0)
  result[second]=np.minimum(31,(raw[second]*eva+previous[second]*evb)//16)
 pixels[mask,:3]=(result[mask]*255//31).astype(np.uint8);pixels[mask,3]=255
 previous[mask]=raw[mask];owner[mask]=layer
cameraX,cameraY=struct.unpack_from('<2i',iram,0x109c)
x=cameraX-area['originX'];y=cameraY-area['originY']
actual=mapImage[y:y+160,x:x+240]
visible=pixels[:,:,3]>0
assert actual.shape==pixels.shape
different=np.any(actual[:,:,:3]!=pixels[:,:,:3],axis=2)&visible
assert not different.any(),f'Room blending differs at {int(different.sum())} pixels'
archive=root/'Maps/GBA/dragon_ball_z/dragon_ball_z_legacy_of_goku_ii/usa-rev0/dragon_ball_z_legacy_of_goku_ii_maps_usa.zip'
# The native Mode 7 terrain controller keeps nine original chunks around the
# flyer. Compare the flat world map with those decoded chunks, uploaded tiles
# and the current palette independently of the extractor's decompressor.
worldRam=(capture/'world-ram.bin').read_bytes();worldVram=(capture/'world-vram.bin').read_bytes();worldPal=(capture/'world-pal.bin').read_bytes()
world=next(m for m in catalog['maps'] if m['descriptor']=='085c0814')
assert (world['originX'],world['originY'],world['width'],world['height'])==(0,0,4096,3328)
worldImage=np.asarray(Image.open(capture/'extracted'/world['file']).convert('RGBA'))
controller=worldRam.find(struct.pack('<II',0x08023e7c,0x085be7b8));assert controller>=0
colors=np.array([[((struct.unpack_from('<H',worldPal,n*2)[0]>>shift)&31)*255//31 for shift in [0,5,10]]+[255] for n in range(256)],dtype=np.uint8)
tiles=np.frombuffer(worldVram[:16384],dtype=np.uint8).reshape(256,8,8)
animated=set()
for animation in world['animations']:animated.update(range(animation['destination'],animation['destination']+animation['tiles']))
worldPixels=0
for slot in range(9):
 index=struct.unpack_from('<i',worldRam,controller+0x2c+slot*4)[0];assert index>=0
 ids=np.frombuffer(worldRam[controller+0x58+slot*1024:controller+0x58+(slot+1)*1024],dtype=np.uint8).reshape(32,32)
 expected=colors[tiles[ids]].transpose(0,2,1,3,4).reshape(256,256,4)
 x=(index%16)*256;y=(index//16)*256
 stable=np.repeat(np.repeat(~np.isin(ids,list(animated)),8,axis=0),8,axis=1)
 assert np.array_equal(worldImage[y:y+256,x:x+256][stable],expected[stable]),f'World terrain differs from native chunk {index}'
 worldPixels+=int(stable.sum())
with zipfile.ZipFile(archive) as package:
 assert package.testzip() is None
 assert len(package.namelist())==336
 assert all(name.startswith('maps/') and name.endswith(('.json','.png')) for name in package.namelist())
 assert package.read(world['file'])==(capture/'extracted'/world['file']).read_bytes()
print(f'World terrain: {worldPixels} static pixels in nine native terrain-cache chunks match uploaded graphics/palette; animated tiles use an original first frame; complete 4096x3328 world packaged')
print(f'{circles} original flight circles in {areas} maps: exact artwork and placement pixels; chest/book sprites and level-door colors/position match native graphics; {int(visible.sum())} room pixels match native layer priority and blending; map ZIP CRC and scope passed')
