"""Compare exported palette timing to three captured native GPU CLUTs."""
import importlib.util,json,struct,zlib
from pathlib import Path
import numpy as np
root=Path(__file__).resolve().parents[2];data=root/'build/issues/bof3'
spec=importlib.util.spec_from_file_location('geometry',root/'Scripts/Export-Bof3-Geometry.py')
geometry=importlib.util.module_from_spec(spec);spec.loader.exec_module(geometry)
disc=geometry.rebuild.discmod.Disc(data/'game.bin')
row=next(r for r in json.loads((data/'files.json').read_text()) if Path(r['name']).stem=='AREA008')
parts=geometry.maps.gpu.chunks(disc.read(row['lba'],row['size']));disc.stream.close()
model=next(d for a,f,d in parts if a==0x80104000)
cycle=next(c for c in geometry.cycles(model,geometry.maps.materials(parts)) if c[2][0][1:3]==(483,96))
def decode(file):
    blob=file.read_bytes();assert blob[:8]==b'#RZIPv\x01#';at=20;raw=bytearray()
    while at<len(blob):
        size=struct.unpack_from('<I',blob,at)[0];at+=4;raw+=zlib.decompress(blob[at:at+size]);at+=size
    assert len(raw)==struct.unpack_from('<Q',blob,12)[0];return raw
for n,file in enumerate(['water-gpu.state','water-gpu2.state','water-gpu3.state'],1):
    raw=decode(data/file);vram=np.frombuffer(raw,dtype='<u2',count=512*1024,offset=raw.find(b'GPU-VRAM')+8).reshape(512,1024)
    clock=struct.unpack_from('<I',raw,0x1b6a+0x143e6c)[0];tick=clock%cycle[0]
    candidates=[s for s in cycle[2] if s[0]<=tick];step=max(candidates,key=lambda s:s[0]) if candidates else cycle[2][-1]
    assert np.array_equal(step[3],vram[483,96:112]),(n,clock,tick)
    assert np.all((step[3]&0x8000)!=0),n
    print(f'PASS GPU snapshot {n}: clock={clock}, cycle tick={tick}, original palette matches all 16 GPU colors and STP bits')
assert geometry.maps.blend(0xf680b100)==112
print('PASS native water texture: semi-transparent, additive quarter blend; 4 original palette phases')
