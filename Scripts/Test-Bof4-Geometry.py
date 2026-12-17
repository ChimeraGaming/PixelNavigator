"""Validate camera geometry coverage, original texture pages and native polygons."""
import importlib.util
import json
import struct
import zipfile
from pathlib import Path
import numpy as np

spec=importlib.util.spec_from_file_location('export',Path(__file__).with_name('Export-Bof4-Geometry.py'))
export=importlib.util.module_from_spec(spec);spec.loader.exec_module(export)
root=Path('build/issues/bof4')
catalog=json.loads((root/'rebuilt/maps/catalog.json').read_text())
files=json.loads((root/'files.json').read_text())
areas={e['areaKey'] for e in catalog['maps'] if not e['runtimeDependent']}
paths=list((root/'rebuilt/maps/geometry').glob('*.bin'))
assert {p.stem for p in paths}==areas and len(areas)==372
polygons=0
with (root/'game.iso').open('rb') as disc:
    for path in paths:
        source=next(f for f in files if f['name']=='/BIN/WORLD/AREA%s.EMI;1'%path.stem)
        disc.seek(source['lba']*2048)
        parts=export.t.chunks(disc.read(source['size']))
        model=next(b for a,f,b in parts if a==0x80069800)
        pages,palette=export.t.materials(parts)
        data=path.read_bytes();offset=24
        magic,textures,colors,floors,scenes,props=struct.unpack_from('<4s5I',data)
        assert magic==b'BFV2' and floors==model[0] and scenes==model[3]
        assert np.array_equal(np.frombuffer(data[offset:offset+colors*2],dtype='<u2'),palette)
        offset+=colors*2
        used=set()
        for _ in range(textures):
            page,width,height=struct.unpack_from('<3I',data,offset);offset+=12
            assert page not in used and width>0 and height>0;used.add(page)
            pixels=np.frombuffer(data[offset:offset+width*height],dtype='uint8').reshape(height,width);offset+=width*height
            assert np.array_equal(pixels,pages[page]),(path,page)
        def group(expected=None):
            global offset,polygons
            count,=struct.unpack_from('<I',data,offset);offset+=4;polygons+=count
            if expected is not None:assert count==len(expected)
            for index in range(count):
                n,page,pal,flags=struct.unpack_from('<2IiI',data,offset);offset+=16
                assert n in (3,4) and page in used
                rows=[]
                for _ in range(n):
                    rows.append(struct.unpack_from('<3f2BH',data,offset));offset+=16
                if expected is not None:
                    xyz,uv,color,epage,epal,eflags=expected[index]
                    assert (page,pal,flags)==(epage,epal,eflags)
                    assert np.array_equal(np.array(rows)[:,:3],xyz)
                    assert np.array_equal(np.array(rows)[:,3:5],uv.astype(int)&255)
                    assert np.array_equal(np.array(rows)[:,5],color)
        for i in range(floors):group(export.t.geometry(model,i))
        for i in range(scenes):
            floor,=struct.unpack_from('<I',data,offset);offset+=4
            assert floor==model[export.t.u32(model,0xc4+i*4)]
            count,=struct.unpack_from('<I',data,offset);offset+=4
            linked=list(struct.unpack_from('<%dI'%count,data,offset));offset+=count*4
            assert linked==export.rebuild.linked_scenes(model,i)
            group(export.t.scenery(model,i))
        ids=set()
        for _ in range(props):
            model_id,=struct.unpack_from('<I',data,offset);offset+=4
            assert model_id not in ids;ids.add(model_id);group()
        assert offset==len(data),path
        for e in catalog['maps']:
            if e['areaKey']==path.stem:
                assert all(0<=n<floors for n in e['layerOrder']),e['key']
        if path.stem=='E015':assert ids=={5,6}
entries=set()
for path in (root/'rebuilt-zips').glob('*.zip'):
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None
        for name in z.namelist():
            assert name not in entries;entries.add(name)
            if name.startswith('maps/geometry/'):
                assert z.read(name)==(root/'rebuilt'/name).read_bytes()
assert all('maps/geometry/'+p.name in entries for p in paths)
print('PASS: all 372 native geometry banks, %d original polygons, exact original texture pages/palettes, linked scenes, all rebuilt layout references and ZIP CRC/coverage.'%polygons)
