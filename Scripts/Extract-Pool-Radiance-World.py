"""Verify the original wilderness terrain, quest replacements and native metatiles."""
from pathlib import Path
import importlib.util,json,hashlib,collections
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Pool-Radiance-Maps.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:524304];chr=rom[524304:];bank=prg[17*8192:18*8192];fixed=prg[63*8192:];terrain=bank[0x1510:0x1d80];meta=bank[0x1d80:0x1f80];attrs=bank[0x1f80:];assert len(terrain)==48*45 and len(meta)==128*4 and len(attrs)==128
flags=[0x76c7,0x76c8,0x76c6,0x76bb,0x76c9,0x76c5];special={(13,41):(0,0x6e),(19,37):(1,0x6d),(37,5):(2,0xee),(36,12):(3,0xf6),(16,29):(4,0xf6)};replacements=[dict(source=list(fixed[0xfe3:0xff5]),target=list(fixed[0xff5:0x1007])),dict(source=list(fixed[0x1007:0x1010]),target=list(fixed[0x1010:0x1019]))]
def tile(row,col,state):
 a=terrain[row*48+col]
 if (row,col)in special:
  flag,value=special[row,col]
  return value if state&(1<<flag)else a
 if state&32:
  pair=replacements[0 if row<33 else 1]
  for i in reversed(range(len(pair['source']))):
   if a==pair['source'][i]:return pair['target'][i]
 return a
checks=cases=0;mem=m.Memory(prg)
for state in range(64):
 for i,at in enumerate(flags):mem.ram[at]=(128 if at==0x76bb else 254)if state&(1<<i)else 0
 for row in range(45):
  for col in range(48):
   mem.ram[0x9e]=row*2;mem.ram[0x9f]=col*2;a=tile(row,col,state);c=m.run(mem,0xef53,a=terrain[row*48+col]);assert c.a==a,(state,row,col,c.a,a);cases+=1;checks+=1
for row in range(45):
 for col in range(48):
  mem.ram[2]=row;mem.ram[3]=col;mem.ram[0x33]=44;before=mem.ram[0x7600:0x7700].copy();c=m.run(mem,0xef16);assert mem.ram[0]==(tile(row,col,63)&128);assert mem.ram[0x33]==44;assert mem.ram[0x7600:0x7700]==before;checks+=3;cases+=1
# Run the original horizontal native tile renderer, capturing only its PPU transfer call.
from py65.devices.mpu6502 import MPU
renderChecks=renderInstructions=0
for state in (0,63):
 mem=m.Memory(prg)
 for i,flag in enumerate(flags):mem.ram[flag]=(128 if flag==0x76bb else 254)if state&(1<<i)else 0
 for row in range(45):
  for half in range(2):
   for start in (0,15,30):
    mem.ram[0x5d]=1;mem.ram[0x9c]=17;mem.ram[0x9d]=17;mem.ram[0x91:0x97]=[0x10,0xb5,0x80,0xbd,0x80,0xbf];mem.ram[0x98]=45;mem.ram[0x99]=48;mem.ram[0x9e]=row*2+half;mem.ram[0x9f]=start*2;writes=[]
    c=MPU(memory=mem,pc=0xd0d6);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
    for step in range(50000):
     if c.pc==0x5ffe:renderInstructions+=step;break
     if c.pc==0xf805:writes.append(mem.ram[0x36]);c.pc=(c.stPopWord()+1)&65535
     else:assert c.pc>=0x8000 and mem[c.pc]!=0,hex(c.pc);c.step()
    else:raise AssertionError('Native world renderer bound')
    expected=[meta[(tile(row,col,state)&127)*4+half*2+bit]for col in range(start,start+18)for bit in range(2)];assert writes==expected,(state,row,half,start,writes[:6],expected[:6]);renderChecks+=len(writes)
assert all(v in(0,85,170,255)for v in attrs)
palette=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors'];pal=list(prg[50*8192+0x681+4*16:50*8192+0x681+5*16]);assert len(pal)==16
# The native renderer loads palette4, background CHR pages45,46,28,44 and uses PPU pattern table1000.
pages=[45,46,28,44];art=Image.new('RGB',(16*16,8*16));out=F/'native-world';out.mkdir(exist_ok=True)
def metatile(code):
 code&=127;im=Image.new('RGB',(16,16));attr=attrs[code]
 for y in range(16):
  for x in range(16):
   t=meta[code*4+(y//8)*2+x//8];offset=pages[t//64]*1024+(t%64)*16;bit=7-x%8;v=((chr[offset+y%8]>>bit)&1)|(((chr[offset+y%8+8]>>bit)&1)<<1);p=palette[pal[0 if v==0 else(attr&3)*4+v]&63];im.putpixel((x,y),tuple(p))
 return im
for code in range(128):art.paste(metatile(code),((code%16)*16,(code//16)*16))
art.save(out/'original-metatiles.png');im=Image.new('RGB',(48*16,45*16))
for row in range(45):
 for col in range(48):im.paste(metatile(tile(row,col,0)),(col*16,row*16))
im.save(out/'world-initial.png');(out/'terrain.bin').write_bytes(terrain);(out/'metatiles.bin').write_bytes(meta);(out/'attributes.bin').write_bytes(attrs)
catalog=dict(version=1,width=48,height=45,cellPixels=16,rowRam=0x75d6,columnRam=0x75d5,wildernessRegions=[25,26,27],questFlags=flags,special=[dict(row=r,column=c,flagIndex=i,tile=v)for(r,c),(i,v)in special.items()],riverReplacements=replacements,chrPages=pages,palette=pal)
(out/'catalog.json').write_text(json.dumps(catalog,indent=2)+'\n');proof=dict(passed=True,cells=2160,questMasks=64,cases=cases,checks=checks,nativeInstructions=m.instructions,nativeGetters=['EF16..EF52','EF53..EFE2'],source='Original logical17 B510 terrain, BD80 metatiles and BF80 attributes; physical59 8AD3 renderer config; physical50 86C1 original palette.',sourceRomSha256=hashlib.sha256(rom).hexdigest(),terrainSha256=hashlib.sha256(terrain).hexdigest(),gameMemoryWrites=0,deviceInputs=0,nativeRenderer='D0D6..D198 with original EF53 world replacements',renderComponentChecks=renderChecks,renderInstructions=renderInstructions,originalAttributeQuadrantsVerified=True,remaining='Native regional event and live motion audits remain separate.')
(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
