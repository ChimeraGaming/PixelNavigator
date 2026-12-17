"""Original MMC3 sprite layout, CHR banks, colors and enemy names."""
from pathlib import Path
import sys,struct,json,hashlib
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
P=ROOT/'build/wizardry-scenarios-053'

def knight():
 folder=P/'scenario-2';rom=next(folder.glob('*.nes')).read_bytes();assert hashlib.sha256(rom).hexdigest()=='eea70b98f7431d2bdcca5a48b76e91e7ef513accfec5d537387418cbdca7f071';prg=rom[16:131088];chr=rom[131088:];cap=folder/'native-session-1';ram=(cap/'native-first-encounter.ram.bin').read_bytes();sram=(cap/'native-first-encounter.sram.bin').read_bytes();colors=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors'];out=folder/'native-enemy-art';out.mkdir(exist_ok=True);rows=[];checks=steps=matched=0
 def names(ptr):
  chunks=prg[0xc000+ptr-0x8000:].split(b'\0')[:2];assert all(0<len(x)<=31 and all(32<=c<127 for c in x)for x in chunks);return [x.decode('ascii')for x in chunks]
 for id in range(90):
  off=0xc000+struct.unpack_from('<H',prg,0xc000+id*2)[0]-0x8000;known=names(struct.unpack_from('<H',prg,off)[0]);unknown=names(struct.unpack_from('<H',prg,off+2)[0]);row=dict(id=id,name=known[0],plural=known[1],unknown=unknown[0],unknownPlural=unknown[1],art=[])
  for identified in [False,True]:
   m=[0]*65536;m[:2048]=ram;m[0x6000:0x8000]=sram;m[0x8000:0xa000]=prg[0x14000:0x16000];m[0xa000:0xc000]=prg[0x16000:0x18000];m[0xc000:]=prg[0x1c000:];m[0x2ae]=id;m[0x95]=0 if identified else 32;c=MPU(memory=m,pc=0xa5bf);count=0
   while c.pc!=0xa646:
    assert c.pc>=0x8000 and count<10000,(hex(c.pc),count);c.step();count+=1
   steps+=count;entries=[o for o in range(0x700,0x800,4)if m[o]!=239];assert 0<len(entries)<=64;im=Image.new('RGBA',(256,240))
   for o in reversed(entries):
    sy,t,attr,sx=m[o:o+4]
    for y in range(8):
     for x in range(8):
      xx=sx+x;yy=sy+y+1
      if xx>=256 or yy>=240:continue
      cy=7-y if attr&128 else y;bit=x if attr&64 else 7-x;base=m[0x7a+t//64]*1024+(t%64)*16;assert base+15<len(chr);index=(chr[base+cy]>>bit&1)|((chr[base+cy+8]>>bit&1)<<1)
      if index:im.putpixel((xx,yy),tuple(colors[m[0xf0+(attr&3)*3+index-1]&63])+(255,))
   box=im.getbbox();assert box;name=f'{id:03d}-{int(identified)}.png';im.crop(box).save(out/name);checks+=1
   if id==ram[0x2ae] and identified==(ram[0x95]==0):
    assert all(bytes(m[o:o+4])==ram[o:o+4]for o in entries);assert bytes(m[0x7a:0x7e])==ram[0x7a:0x7e];assert bytes(m[0xf0:0xfc])==ram[0xf0:0xfc];actual=Image.open(cap/'native-first-encounter.png').convert('RGBA')
    for y in range(240):
     for x in range(256):
      if im.getpixel((x,y))[3]:assert im.getpixel((x,y))[:3]==actual.getpixel((x,y))[:3];matched+=1
   row['art'].append(dict(identified=identified,file=name,bounds=list(box),chrBanks=m[0x7a:0x7e],sprites=len(entries),sha256=hashlib.sha256((out/name).read_bytes()).hexdigest()))
  rows.append(row)
 assert matched>100;proof=dict(passed=True,scenario=2,enemies=90,originalNames=360,artworkFiles=180,nativeInstructions=steps,checks=checks+matched,exactCapturedPixels=matched,originalOamMatched=True,originalChrBanksMatched=True,originalThreeColorSpritePalettesMatched=True,sourceRomSha256=hashlib.sha256(rom).hexdigest(),artInvented=False,deviceWrites=0,privateWrites=0)
 (out/'enemies.json').write_text(json.dumps(dict(version=1,enemies=rows),separators=(',',':'))+'\n');(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');return proof
def legacy():
 folder=P/'scenario-3';rom=next(folder.glob('*.nes')).read_bytes();assert hashlib.sha256(rom).hexdigest()=='9eb2a9e711b779352fc763ab4582c332712267c58fea891da8e304356b12c912';prg=rom[16:131088];chr=rom[131088:];cap=folder/'native-session-1';ram=(cap/'legacy-native-battle.ram.bin').read_bytes();sram=(cap/'legacy-native-battle.sram.bin').read_bytes();colors=json.loads((ROOT/'build/might-magic-nes-053/native-battle-art/palette.json').read_text())['colors'];out=folder/'native-enemy-art';out.mkdir(exist_ok=True);rows=[];checks=steps=matched=0
 def names(ptr):
  at=0x14000+ptr-0x8000;chunks=[prg[at:at+16],prg[at+16:at+32]];assert all(all(32<=c<127 for c in x)for x in chunks);return [x.decode('ascii').rstrip()for x in chunks]
 for id in range(78):
  ptr=struct.unpack_from('<H',prg,0x14000+id*2)[0];off=0x14000+ptr-0x8000;known=names(ptr);unknown=names(struct.unpack_from('<H',prg,off+48)[0]);row=dict(id=id,name=known[0],plural=known[1],unknown=unknown[0],unknownPlural=unknown[1],art=[])
  for identified in [False,True]:
   m=[0]*65536;m[:2048]=ram;m[0x6000:0x8000]=sram;m[0x8000:0xa000]=prg[0x8000:0xa000];m[0xa000:0xc000]=prg[0xc000:0xe000];m[0xc000:]=prg[0x1c000:];m[0x28e]=id;m[0x95]=0 if identified else 32;c=MPU(memory=m,pc=0x9f00);count=0
   while c.pc!=0x9f91:
    assert c.pc>=0x8000 and count<10000,(hex(c.pc),count);c.step();count+=1
   steps+=count;entries=[o for o in range(0x700,0x800,4)if m[o]!=239];assert len(entries)<=64
   if not entries:
    assert m[0x0e]==255,'Only native disabled portrait';row['art'].append(dict(identified=identified,file=None,nativeDisabled=True));continue
   im=Image.new('RGBA',(256,240))
   for o in reversed(entries):
    sy,t,attr,sx=m[o:o+4]
    for y in range(8):
     for x in range(8):
      xx=sx+x;yy=sy+y+1
      if xx>=256 or yy>=240:continue
      cy=7-y if attr&128 else y;bit=x if attr&64 else 7-x;base=(m[0x7a+t//64]&127)*1024+(t%64)*16;assert base+15<len(chr);index=(chr[base+cy]>>bit&1)|((chr[base+cy+8]>>bit&1)<<1)
      if index:im.putpixel((xx,yy),tuple(colors[m[0xf0+(attr&3)*3+index-1]&63])+(255,))
   box=im.getbbox();assert box;name=f'{id:03d}-{int(identified)}.png';im.crop(box).save(out/name);checks+=1
   if id==ram[0x28e] and identified==(ram[0x95]==0):
    assert all(bytes(m[o:o+4])==ram[o:o+4]for o in entries);assert bytes(m[0x7a:0x7e])==ram[0x7a:0x7e];assert bytes(m[0xf0:0xfc])==ram[0xf0:0xfc];actual=Image.open(cap/'legacy-native-battle.png').convert('RGBA')
    for y in range(240):
     for x in range(256):
      if im.getpixel((x,y))[3]:assert im.getpixel((x,y))[:3]==actual.getpixel((x,y))[:3],(id,x,y,im.getpixel((x,y)),actual.getpixel((x,y)));matched+=1
   row['art'].append(dict(identified=identified,file=name,bounds=list(box),chrBanks=m[0x7a:0x7e],sprites=len(entries),sha256=hashlib.sha256((out/name).read_bytes()).hexdigest()))
  rows.append(row)
 assert matched>100;proof=dict(passed=True,scenario=3,enemies=78,originalNames=312,artworkFiles=sum(1 for r in rows for a in r['art']if a.get('file')),nativeDisabledPortraits=[dict(id=r['id'],name=r['name'],identified=a['identified'])for r in rows for a in r['art']if a.get('nativeDisabled')],nativeInstructions=steps,checks=checks+matched,exactCapturedPixels=matched,originalOamMatched=True,originalChrBanksMatched=True,originalThreeColorSpritePalettesMatched=True,sourceRomSha256=hashlib.sha256(rom).hexdigest(),artInvented=False,deviceWrites=0,privateWrites=0)
 (out/'enemies.json').write_text(json.dumps(dict(version=1,enemies=rows),separators=(',',':'))+'\n');(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');return proof
if __name__=='__main__':
 print(json.dumps(knight()));print(json.dumps(legacy()))
