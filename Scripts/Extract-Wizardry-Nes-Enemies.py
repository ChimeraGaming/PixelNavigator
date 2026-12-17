"""Extract Wizardry original enemy records and native OAM/CHR portraits without replacement art."""
from pathlib import Path
import sys,json,hashlib,struct
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-nes-053';sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
rom=(P/'original/Wizardry - Proving Grounds of the Mad Overlord (USA).nes').read_bytes();assert hashlib.sha256(rom).hexdigest()=='193a68e9d5629cf454a040a38bbe106580f8cf3363060973a55d75de987339e4';prg=rom[16:131088];chrdata=rom[131088:]
ram=(P/'native-research3/native-murphy-combat.ram.bin').read_bytes();sram=(P/'native-research3/native-murphy-combat.sram.bin').read_bytes();palette=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors']
out=P/'native-enemy-art';out.mkdir(exist_ok=True);rows=[];checks=steps=0
for enemy in range(101):
 record=prg[0x14000+enemy*128:0x14000+(enemy+1)*128];names=[]
 for at in (0,16,32,48):
  length=record[at];assert 1<=length<=15,(enemy,at,length);name=record[at+1:at+1+length].decode('ascii');assert all(32<=ord(c)<127 or ord(c) in (30,31) for c in name),(enemy,at,repr(name));names.append(name.replace(chr(30),' of ').replace(chr(31),' '));checks+=1
 row=dict(id=enemy,unknown=names[0],unknownPlural=names[1],name=names[2],plural=names[3],originalRecord=list(record[:111]),art=[])
 for known in (0,1):
  m=[0]*65536;m[:2048]=ram;m[0x6000:0x8000]=sram;m[0x8000:0xc000]=prg[0xc000:0x10000];m[0xc000:]=prg[-16384:];m[0x7ad2]=enemy;m[0x238]=known;c=MPU(memory=m,pc=0x8000);c.sp=0xfd;m[0x1fe]=0xfd;m[0x1ff]=0x5f;n=0
  while c.pc!=0x5ffe:
   assert 0x8000<=c.pc<=0x80c6 and n<6000,(enemy,known,hex(c.pc));c.step();n+=1
  steps+=n;checks+=1;count=m[0x1a];assert count>=4 and count%4==0,(enemy,count);image=Image.new('RGBA',(256,240));bank=m[0x44];assert 0<=bank<32
  for at in reversed(range(0x704,0x700+count,4)):
   sy,t,attr,sx=m[at:at+4]
   for y in range(8):
    for x in range(8):
     px=sx+x;py=sy+y+1
     if px>=256 or py>=240:continue
     cy=7-y if attr&128 else y;bit=x if attr&64 else 7-x;o=bank*4096+t*16;v=((chrdata[o+cy]>>bit)&1)|(((chrdata[o+cy+8]>>bit)&1)<<1)
     if v:image.putpixel((px,py),tuple(palette[m[0x70+(attr&3)*4+v]&63])+(255,))
  box=image.getbbox();assert box,(enemy,known);file=f'{enemy:03d}-{known}.png';image.crop(box).save(out/file);row['art'].append(dict(known=bool(known),file=file,bounds=list(box),chrBank=bank,oamBytes=count-4,sha256=hashlib.sha256((out/file).read_bytes()).hexdigest()))
  if enemy==77 and known:
   assert bytes(m[0x704:0x700+count])==ram[0x704:0x700+count],'Native captured OAM equality';assert bytes(m[0x70:0x80])==ram[0x70:0x80] and bank==ram[0x44],'Native captured palette and bank';actual=Image.open(P/'native-research3/native-murphy-combat.png').convert('RGBA');points=matched=0
   for y in range(box[1],box[3]):
    for x in range(box[0],box[2]):
     if image.getpixel((x,y))[3]:points+=1;assert image.getpixel((x,y))[:3]==actual.getpixel((x,y))[:3],(x,y,image.getpixel((x,y)),actual.getpixel((x,y)));matched+=1
   checks+=matched;assert points>100;captureMatch=dict(pixels=matched,originalOamMatched=True,originalPaletteMatched=True,originalChrBankMatched=True)
 rows.append(row)
proof=dict(passed=True,sourceSha256=hashlib.sha256(rom).hexdigest(),enemyCount=len(rows),nativeInstructions=steps,checks=checks,lookup='Original PRG bank3:8000..80c6 with each real enemy ID and native identification flag; original CHR and Mesen palette',actualMurphyCapture=captureMatch,artInvented=False,liveRamWrites=0,enemies=rows)
(out/'catalog.json').write_text(json.dumps(proof,separators=(',',':'))+'\n');(P/'native-enemy-art-proof.json').write_text(json.dumps({k:v for k,v in proof.items()if k!='enemies'},indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='enemies'}))
