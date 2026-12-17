"""Compare Monomyth portraits with independently captured native battle VRAM."""
import hashlib
import importlib.util
import json
import struct
from pathlib import Path

from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
BUILD=ROOT/'build/monomyth-053'
ASSETS=BUILD/'dex/stage/games/pokemon_monomyth'


def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path);result=importlib.util.module_from_spec(spec);spec.loader.exec_module(result);return result


def main():
    native=load('monomyth_verified_decoder',ROOT/'Scripts/Monomyth-Native-Decode.py')
    extractor=load('monomyth_verified_assets',ROOT/'Scripts/Extract-Monomyth-Dex.py')
    rom=(BUILD/'rom/monomyth_v1_0.gba').read_bytes();decoder=native.NativeDecoder(rom)
    entries=json.loads((ASSETS/'battle_dex/species.json').read_bytes())
    assert len(entries)==399 and len({e['id']for e in entries})==399
    assert {e['nationalDex']for e in entries}==set(range(1,362))
    assert all(e['dexMetadataAvailable'] and e['category'] and e['description'] and e['height']>0 and e['weight']>0 for e in entries)
    images=0
    for entry in entries:
        for kind in ('','shiny/'):
            for frame in range(entry['spriteFrames']):
                path=ASSETS/(f"battle_dex/{kind}{entry['id']}.png" if frame==0 else f"battle_dex/frames/{kind}{entry['id']}/{frame}.png")
                with Image.open(path)as image:
                    image.load();assert image.size==(64,64)and image.mode=='RGBA'
                images+=1
    proofs=[]
    def native_call(address,args,stack=()):
        cpu,reg=decoder.uc,decoder.reg;sp=0x03007e00
        cpu.reg_write(reg.UC_ARM_REG_SP,sp)
        for register,value in zip([reg.UC_ARM_REG_R0,reg.UC_ARM_REG_R1,reg.UC_ARM_REG_R2,reg.UC_ARM_REG_R3],args):cpu.reg_write(register,value)
        for i,value in enumerate(stack):cpu.mem_write(sp+i*4,struct.pack('<I',value))
        cpu.reg_write(reg.UC_ARM_REG_LR,0x0203f001);cpu.emu_start(address|1,0x0203f000,count=500000)
        assert cpu.reg_read(reg.UC_ARM_REG_PC)==0x0203f000
        return cpu.reg_read(reg.UC_ARM_REG_R0)
    for species,table,expected_at in [(94,0x49f718,0x124c0),(173,0x487428,0x13e40)]:
        source=struct.unpack_from('<I',rom,table+species*8)[0];raw=decoder.decode(source)[:2048]
        for file in sorted((BUILD/'emulator/battle-start').glob('*-vram.bin')):
            vram=file.read_bytes();assert vram[expected_at:expected_at+2048]==raw,(species,file.name)
            palette_file=file.with_name(file.name.replace('-vram.bin','-palette.bin'))
            memory=palette_file.read_bytes();matches=[]
            ram=file.with_name(file.name.replace('-vram.bin','-ewram.bin')).read_bytes()
            iram=file.with_name(file.name.replace('-vram.bin','-iwram.bin')).read_bytes()
            decoder.uc.mem_write(0x02000000,ram);decoder.uc.mem_write(0x03000000,iram);decoder.uc.ctl_remove_cache(0x03000000,0x03008000)
            at=0x25b60 if species==94 else 0x25908;record=ram[at:at+100];decoder.uc.mem_write(0x10000100,record)
            assert native_call(0x080576f0,[0x10000100,11,0])==species
            decoder.uc.mem_write(0x10000100,record);coat=native_call(0x080576f0,[0x10000100,92,0])
            decoder.uc.mem_write(0x10000100,record);extra=native_call(0x080576f0,[0x10000100,93,0])
            pid,ot=struct.unpack_from('<II',record);shiny=native_call(0x0805d2d4,[ot,pid,species,coat])
            base=0x488d80 if shiny else 0x4880d0
            palette=extractor.lz(rom,struct.unpack_from('<I',rom,base+species*8)[0]-0x08000000).ljust(32,b'\0')
            decoder.uc.mem_write(0x10000000,palette);native_call(0x0805da20,[0x10000000,species,ot,pid],[coat,extra])
            transformed=bytes(decoder.uc.mem_read(0x10000000,32))
            for bank in range(16):
                if memory[512+bank*32:512+(bank+1)*32]==transformed:matches.append({'variant':'native coat','bank':bank})
            unfaded=[bank for bank in range(16)if ram[0x39c80+512+bank*32:0x39c80+512+(bank+1)*32]==transformed]
            assert unfaded,(species,file.name,'Native coat palette does not match original unfaded palette')
            proofs.append({'species':species,'view':'front'if table==0x49f718 else'back','capture':file.stem,
                           'vramOffset':expected_at,'matchingBytes':2048,'paletteMatches':matches,
                           'sourceSha256':hashlib.sha256(raw).hexdigest(),'nativeCoat':coat,'nativeExtra':extra,
                           'nativePaletteSha256':hashlib.sha256(transformed).hexdigest(),'nativeUnfadedBanks':unfaded,
                           'hardwarePaletteFlashing':not bool(matches)})
    assert len(proofs)==12
    assert any(row['paletteMatches']for row in proofs if row['species']==94)
    assert any(row['paletteMatches']for row in proofs if row['species']==173)
    report={'passed':True,'creatures':399,'dexNumbers':361,'imagesDecoded':images,
            'nativeBattleComparisons':proofs,'nativeSpriteBytesCompared':sum(p['matchingBytes']for p in proofs)}
    (BUILD/'dex/verification.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in report.items()if k!='nativeBattleComparisons'},indent=2))


if __name__=='__main__':main()
