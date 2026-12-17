"""Inventory every original feature record, including unimplemented geometry classes."""
import importlib.util,json,struct
from collections import Counter
from pathlib import Path

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    value=importlib.util.module_from_spec(spec);spec.loader.exec_module(value);return value

maps=load('maps','Extract-Bof3-Maps.py');discmod=load('disc','Inspect-Bof3-Disc.py')
root=Path('build/issues/bof3');disc=discmod.Disc(root/'game.bin');areas=[];total=Counter();pending=Counter()
logic={0x12,0x14,0x16,0x18,0x1a,0x1c,0x20,0x23,0x24,0x25,0x26,0x2c}
for row in json.loads((root/'files.json').read_text()):
    if not Path(row['name']).stem.startswith('AREA'):continue
    identifier=int(Path(row['name']).stem[4:]);parts=maps.gpu.chunks(disc.read(row['lba'],row['size']))
    model=next(b for a,f,b in parts if a==0x80104000);at=maps.half(model,36)*4;end=maps.half(model,42)*4;counts=Counter();missing=Counter()
    while at and at<end:
        col,column,size,kind=model[at:at+4]
        if not size:break
        finish=at+size*4;pos=at+4
        if finish>end:raise ValueError('Feature group boundary')
        while pos<finish:
            condition,words,typ=struct.unpack_from('<HBB',model,pos)
            if not words:break
            if pos+words*4>finish:raise ValueError('Feature record boundary')
            counts[f'{typ:02x}']+=1
            if typ not in set(range(0,10))|{0x10}|set(range(0x3f,0x47))|logic and (words>1 or typ==0x0f):missing[f'{typ:02x}']+=1
            pos+=words*4
        at=finish
    total.update(counts);pending.update(missing)
    areas.append(dict(id=identifier,featureRecords=dict(counts),pendingGeometryRecords=dict(missing)))
disc.stream.close()
report=dict(areas=len(areas),renderedTypes=[f'{i:02x}' for i in range(10)]+['10']+[f'{i:02x}' for i in range(0x3f,0x47)],staticFrameTypes=['10'],featureRecords=dict(total),
            pendingGeometryRecords=dict(pending),areasWithPendingGeometry=sum(bool(a['pendingGeometryRecords']) for a in areas),areaAudit=areas,
            otherPending=['Runtime object meshes and movers','Texture swaps and non-CLUT GPU patches','Native camera perspective and translation','Save journal and inn interaction classification'])
(root/'feature-audit.json').write_text(json.dumps(report,indent=2)+'\n')
print('Feature audit:',len(areas),'areas,',report['areasWithPendingGeometry'],'with additional geometry classes',dict(pending))
