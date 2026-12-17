"""Fill missing native enemy entries without assigning unrelated sprite art."""
import json,re,struct,importlib.util
from pathlib import Path
from PIL import Image

def main():
    root=Path('build/issues/bof3');assets=Path('Assets/app-assets/games/breath_of_fire_iii/battle_dex')
    catalog=json.loads((assets/'enemies.json').read_text());native=json.loads((root/'native-enemies.json').read_text())
    normalize=lambda text:re.sub('[^a-z0-9]','',text.lower())
    known={normalize(e['key']) for e in catalog['enemies']};ram=(root/'hidden-item-ram.bin').read_bytes()
    tables=((0x1c8964,18),(0x1c90dc,24),(0x1c98a4,22),(0x1c9e7c,20));rates={1:100/256,2:100/128,3:100/64,4:100/32,5:100/8,6:50.,7:100.}
    def reward(record,at):
        item,category,code=struct.unpack_from('<BBH',record,at)
        if category>=4 or code not in rates:return None
        base,stride=tables[category];name=ram[base+item*stride:base+item*stride+12].split(b'\0')[0].replace(b'\xff',b' ').replace(b'\x8e',b"'").decode('ascii')
        return dict(name=name,ratePercent=rates[code])
    # Torch uses Area 120's animated geometry rather than an enemy descriptor.
    def load(name,file):
        spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file));value=importlib.util.module_from_spec(spec);spec.loader.exec_module(value);return value
    maps=load('maps','Extract-Bof3-Maps.py');discmod=load('disc','Inspect-Bof3-Disc.py')
    disc=discmod.Disc(root/'game.bin')
    row=next(r for r in json.loads((root/'files.json').read_text()) if Path(r['name']).stem=='AREA120')
    parts=maps.gpu.chunks(disc.read(row['lba'],row['size']));disc.stream.close()
    model=next(b for a,f,b in parts if a==0x80104000);vram=maps.materials(parts)
    # The six-frame crossed flame quad starts at (77,17), native texture word 0xbf809111.
    import numpy as np
    uv,pixels,palette,shade=maps.texture(model,vram,0xbf809111)
    colors=np.zeros((len(palette),4),dtype=np.uint8)
    colors[:,0]=(palette&31)*255//31;colors[:,1]=((palette>>5)&31)*255//31;colors[:,2]=((palette>>10)&31)*255//31
    colors[:,3]=np.where(palette!=0,255,0)
    torch=Image.fromarray(colors[pixels]).crop((int(uv[:,0].min()),int(uv[:,1].min()),int(uv[:,0].max()+1),int(uv[:,1].max()+1)))
    torch.crop(torch.getbbox()).save(assets/'enemies/torch.png')
    candidates=json.loads((root/'enemy-figure-candidates.json').read_text());added=[];updated=0
    for name,value in native.items():
        key=normalize(name)
        record=bytes.fromhex(value['record']);drop=reward(record,48);steal=reward(record,44);sprite=''
        matches=[e for e in catalog['enemies'] if normalize(e['key'])==key]
        if matches:
            for entry in matches:
                entry.update(level=value['level'],zenny=value['zenny'],experience=value['experience'],
                             drops=[] if drop is None else [drop],steal=steal,source='original-USA-enemy-record')
                if name=='Torch':entry.update(sprite='torch.png',spriteVerified=True,spriteSource='original-USA-AREA120-flame')
            updated+=1
            continue
        if name=='ToxicMan':
            image=Image.open(root/'rebuilt/maps'/candidates[name][0]['frame']['file']);sprite='toxicman.png';image.save(assets/'enemies'/sprite)
        if name in ('Garr','Nina'):
            image=Image.open(assets/'party'/(name.lower()+'.png')).transpose(Image.Transpose.FLIP_LEFT_RIGHT)
            sprite=key+'.png';image.save(assets/'enemies'/sprite)
        catalog['enemies'].append(dict(key=key,name=name,level=value['level'],zenny=value['zenny'],experience=value['experience'],
                                      drops=[] if drop is None else [drop],steal=steal,learnableSkills=['Not mapped'],sprite=sprite,
                                      source='original-USA-enemy-record',spriteVerified=bool(sprite)))
        added.append(name)
    (assets/'enemies.json').write_text(json.dumps(catalog,indent=2)+'\n')
    missing=[n for n,v in native.items() if normalize(n) not in {normalize(e['key']) for e in catalog['enemies']}]
    unresolved=[e['name'] for e in catalog['enemies'] if e.get('spriteVerified') is False]
    report=dict(nativeNames=len(native),missingEntries=missing,addedEntries=added,updatedEntries=updated,unresolvedSprites=unresolved)
    (root/'enemy-catalog-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(report)

if __name__=='__main__':main()
