"""Audit every original FF2 normal terrain resource and its authored tile references."""
import argparse
import importlib.util
import json
import struct
from pathlib import Path
from PIL import Image

spec=importlib.util.spec_from_file_location('probe',Path(__file__).with_name('Probe-DawnOfSoulsFF2.py'))
probe=importlib.util.module_from_spec(spec);spec.loader.exec_module(probe)

def audit(rom,terrain,world=None):
    codec=probe.NativeCodec(rom);catalog=json.loads((terrain/'catalog.json').read_text());count=0;mirrored=0;transparent_omissions=0
    for map_id in range(1,393):
        record=struct.unpack_from('<42H',rom,0x24a2a8+map_id*84)
        tsa=probe.resource_pointer(rom,0x247d94,record[32]&0x7fff)
        references=set()
        for layer,(table,index) in enumerate([(0x2499f4,33),(0x249e4c,34),(0x249540,35)]):
            expected=codec.decode(probe.resource_pointer(rom,table,record[index]&0x7fff))
            assert len(expected)==4608,(map_id,layer,'decoded dimensions')
            if record[index]&0x8000:
                expected=b''.join(expected[y*96:y*96+96][x:x+2] for y in range(48) for x in range(94,-1,-2));mirrored+=1
            actual=(terrain/f'ff2_{map_id:03d}-layer{layer}.bin').read_bytes()
            assert actual==expected,(map_id,layer,'native grid or horizontal transform')
            if layer<2:
                for tile in set(struct.unpack('<2304H',actual)):
                    references.update(struct.unpack_from('<4H',rom,tsa+(tile&0x3fff)*8))
            count+=1
        for entry in references:
            graphic=entry&1023;slot=graphic//64
            assert record[slot]!=0xffff,(map_id,slot,'referenced unloaded graphics')
            if record[16+(entry>>12)]==0xffff:
                chunk=codec.decode(probe.resource_pointer(rom,0x247eb4,record[slot]))
                assert not any(chunk[(graphic%64)*32:(graphic%64+1)*32]),(map_id,entry,'nontransparent retained palette dependency')
                transparent_omissions+=1
        with Image.open(terrain/f'ff2_{map_id:03d}.png') as image:assert image.size==(768,768),(map_id,'full native image size')
        metadata=catalog['maps'][str(map_id)];bounds=metadata['contentBounds']
        if bounds:assert 0<=bounds[0]<bounds[2]<=768 and 0<=bounds[1]<bounds[3]<=768,(map_id,'content bounds')
    if world:
        metadata=json.loads((world/'catalog.json').read_text())['maps']['0']
        assert set(metadata['variantFiles'])==set(map(str,range(8)))
        for profile,name in metadata['variantFiles'].items():
            with Image.open(world/name) as image:assert image.size==(4096,4096),(profile,'world size')
    print(f'PASS: {count} native normal grids, {mirrored} mirrored grid selectors, all392 full maps; {transparent_omissions} omitted palette references are fully transparent')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('rom',type=Path);parser.add_argument('terrain',type=Path);parser.add_argument('--world',type=Path);args=parser.parse_args()
    audit(args.rom.read_bytes(),args.terrain,args.world)
