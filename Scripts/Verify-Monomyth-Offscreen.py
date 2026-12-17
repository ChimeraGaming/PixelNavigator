"""Verify offscreen actors against original template lookup on captured native RAM."""
from pathlib import Path
import importlib.util, json, struct, hashlib, sys
ROOT=Path(__file__).resolve().parents[1]
OUT=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else ROOT/'build/monomyth-native-menus-053/live-field-final'
rom=(ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba').read_bytes()
ram=(OUT/'0-ram.bin').read_bytes(); iram=(OUT/'0-iram.bin').read_bytes()
spec=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Monomyth-Native-Decode.py')
native=importlib.util.module_from_spec(spec); spec.loader.exec_module(native)
d=native.NativeDecoder(rom,iram); uc,reg=d.uc,d.reg
uc.mem_write(0x02000000,ram); uc.mem_write(0x03000000,iram)
save=struct.unpack_from('<I',iram,0x1240)[0]; at=save-0x02000000
group,mapid=ram[at+8:at+10]; x,y=struct.unpack_from('<hh',ram,at+4)
assert struct.unpack_from('<I',ram,0x2061c)[0]==0x08076c7d, 'Capture must be native field, not Party/Bag UI'
ep=struct.unpack_from('<I',ram,0x38214)[0]-0x08000000; count=rom[ep]
active={ram[0x38280+n*36+8] for n in range(16) if ram[0x38280+n*36]&1}
actors=json.loads((ROOT/'build/monomyth-053/atlas/stage/games/pokemon_monomyth/native/actors.json').read_text())['graphics']
rows=[]; checks=0
for n in range(count):
 t=ram[at+0x1144+n*24:at+0x1144+(n+1)*24]; local=t[0]
 uc.reg_write(reg.UC_ARM_REG_SP,0x03007d00); uc.reg_write(reg.UC_ARM_REG_LR,0x0203f001)
 for r,v in zip([reg.UC_ARM_REG_R0,reg.UC_ARM_REG_R1,reg.UC_ARM_REG_R2],[local,mapid,group]):uc.reg_write(r,v)
 uc.emu_start(0x08082e79,0x0203f000,count=100000)
 assert uc.reg_read(reg.UC_ARM_REG_R0)==save+0x1144+n*24; checks+=1
 flag=struct.unpack_from('<H',t,20)[0]
 hidden=flag!=0 and bool(ram[at+0x18c4+flag//8]&(1<<(flag&7)))
 gfx=struct.unpack_from('<H',t,2)[0]; xx,yy=struct.unpack_from('<hh',t,4)
 if local not in active and not hidden and gfx<592 and xx>=0 and yy>=0:
  rows.append({'local':local,'graphics':gfx,'x':xx,'y':yy,'flag':flag})
assert {r['local'] for r in rows}=={3,4,6,7,8,9,10,22}; checks+=1
assert not any(r['local'] in (5,21) for r in rows); checks+=1
assert active=={2,255}; checks+=1
for row in rows:
 data=actors[str(row['graphics'])]; assert data['frames'] and data['palette']; checks+=1
proof={'passed':True,'checks':checks,'originalLookupRoutine':'08082E78','romSha256':hashlib.sha256(rom).hexdigest(),'nativeGroup':group,'nativeMap':mapid,'player':[x,y],'nativeTemplateOffset':'1144','capacity':80,'templateCount':count,'activeLocalIds':sorted(active),'restoredOffscreenActors':rows,'collectedLocal5RemainsHidden':True,'removedLocal21RemainsHidden':True,'expectedActorLocalIds':sorted(active|{r['local'] for r in rows}),'captureSha256':{name:hashlib.sha256((OUT/name).read_bytes()).hexdigest() for name in ('0-ram.bin','0-iram.bin','0-pal.bin','0-vram.bin','0-oam.bin','0-io.bin')},'actualGameWrites':0}
(OUT/'offscreen-proof.json').write_text(json.dumps(proof,indent=2))
print('PASS',checks,'original native offscreen checks; restores locals',','.join(str(row['local']) for row in rows))
