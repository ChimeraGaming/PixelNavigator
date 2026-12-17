"""Native enemy OAM/background layouts and original CHR, with measured core palette."""
from pathlib import Path
import sys,json,struct,hashlib,ctypes as C,importlib.util
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];sys.path[:0]=[str(ROOT/'build/nes-audit-deps'),str(ROOT/'Scripts')]
from py65.devices.mpu6502 import MPU
from importlib.machinery import SourceFileLoader
R=SourceFileLoader('mm_art_memory',str(ROOT/'Scripts/Research-Might-Magic-Nes-Rewards.py')).load_module()
N=SourceFileLoader('mm_art_core',str(ROOT/'Scripts/Test-FF3-Nes-Native.py')).load_module()
D=ROOT/'build/might-magic-nes-053';out=Path(sys.argv[1]) if len(sys.argv)>1 else D/'native-battle-art';out.mkdir(parents=True,exist_ok=True);full=next((D/'rom').glob('*.nes')).read_bytes();assert hashlib.sha256(full).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';prg=full[16:16+262144];chrdata=full[16+262144:];rows=json.loads((D/'native-enemies.json').read_text())['enemies']
# Original default palette is a byte-identical table in both Mesen binaries.
import zipfile
core=(N.DEFAULT_TEST/'mesen_libretro.dll').read_bytes();assert hashlib.sha256(core).hexdigest()=='8fbd3cba80a7c922165fa0d7f752a2ed2d37f4685a33e53ad8b16d55618ce207'
base=2701728;table=core[base:base+256];archive=zipfile.ZipFile(ROOT/'build/ff3-nes-053/core-audit/mesen_libretro_android.so.zip');android=archive.read(next(n for n in archive.namelist() if n.endswith('.so')));assert android.find(table)>=0
palette=[tuple(table[i*4:i*4+3][::-1]) for i in range(64)];assert palette[0x30]==(255,254,255) and palette[0x19]==(56,135,0)
(out/'palette.json').write_text(json.dumps(dict(source='Original Mesen static default palette, identical Android table',hostOffset=base,androidOffset=android.find(table),hostCoreSha256=hashlib.sha256(core).hexdigest(),androidCoreSha256=hashlib.sha256(android).hexdigest(),colors=palette),indent=2)+'\n')
ram=(D/'device-evidence-452/orc.ram.bin').read_bytes();sram=(D/'device-evidence-452/orc.sram.bin').read_bytes();checks=steps=0;proof=[]
UI={0xc29f,0xd0a8,0xe17f,0xc496,0xf217,0xf1d8,0xc272}
def load(graphic):
 global steps
 m=R.Memory(prg,ram,sram,16);m[0x3d4]=graphic;c=MPU(memory=m,pc=0x803d);c.sp=0xfb;m[0x1fc]=255;m[0x1fd]=79;n=0
 while c.pc!=0x5000:
  assert n<40000,(graphic,hex(c.pc))
  if c.pc in UI:c.pc=c.stPopWord()+1
  else:c.step()
  n+=1
 steps+=n;return m

def tile(image,x,y,at,pal,attrs=0):
 raw=chrdata[at:at+16];assert len(raw)==16
 for yy in range(8):
  for xx in range(8):
   value=((raw[yy]>>(7-xx))&1)|(((raw[yy+8]>>(7-xx))&1)<<1)
   if value: image.putpixel((x+(7-xx if attrs&64 else xx),y+(7-yy if attrs&128 else yy)),tuple(palette[pal[value]&63])+(255,))
for row in rows:
 g=row['record'][16];ptr=struct.unpack_from('<H',prg,16*8192+0x236+g*2)[0];at=16*8192+ptr-0x8000;m=load(g);first=prg[at];record=prg[at:at+18];checks+=1
 if first!=255:
  image=Image.new('RGBA',(64,64));assert bytes(m.ram[0x616d:0x617d])==record[2:18]
  for i in range(64):
   tileid=m[0x6b01+i*4];attrs=m[0x6b02+i*4];tile(image,(i%8)*8,(i//8)*8,(first&254)*1024+tileid*16,record[2+(attrs&3)*4:6+(attrs&3)*4],attrs);checks+=1
  kind='original64-sprite OAM grid'
 else:
  width=112 if g<91 else 256;image=Image.new('RGBA',(width,96));start=at+18;columns=14 if g<91 else 32;data=prg[start:start+columns*12];attributes=prg[start+columns*12:start+columns*12+24];assert len(data)==columns*12
  for y in range(12):
   for x in range(columns):
    tilex=x+9 if g<91 else x;tileid=m[0x6500+y*32+tilex];assert tileid==data[y*columns+x];attr=m[0x6848+(y//4)*8+tilex//4];assert attr==attributes[(y//4)*8+tilex//4];palindex=(attr>>((2 if y%4>=2 else 0)*2+(2 if tilex%4>=2 else 0)))&3;pal=bytes(m.ram[0x615d+palindex*4:0x6161+palindex*4]);bank=m[0x619b+tileid//64];tile(image,x*8,y*8,bank*1024+(tileid%64)*16,pal);checks+=3
  kind='original background tile grid'
 image.save(out/('%03d.png'%row['id']));proof.append(dict(id=row['id'],name=row['name'],graphic=g,kind=kind,width=image.width,height=image.height,sha256=hashlib.sha256((out/('%03d.png'%row['id'])).read_bytes()).hexdigest()))
# Independently check the actual current Orc tile IDs, palette and attributes against native renderer.
m=load(rows[9]['record'][16]);assert bytes(m.ram[0x616d:0x617d])==sram[0x16d:0x17d]
for i in range(64):assert m[0x6b01+i*4]==sram[0xb01+i*4] and m[0x6b02+i*4]==sram[0xb02+i*4]
result=dict(passed=True,sourceRomSha256=hashlib.sha256(full).hexdigest(),checks=checks,nativeInstructions=steps,enemyCount=len(rows),originalPaletteCore=hashlib.sha256(core).hexdigest(),actualOrcOamAndPaletteMatched=True,art=proof);(out/'proof.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items() if k!='art'}))
