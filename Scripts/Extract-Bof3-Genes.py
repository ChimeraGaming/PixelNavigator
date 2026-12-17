"""Locate original gene-gated crystal spawns in USA v1.1 area scripts."""
import importlib.util,json
from pathlib import Path

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file));value=importlib.util.module_from_spec(spec);spec.loader.exec_module(value);return value
discmod=load('disc','Inspect-Bof3-Disc.py');maps=load('maps','Extract-Bof3-Maps.py')

def main():
    root=Path('build/issues/bof3');disc=discmod.Disc(root/'game.bin');catalog={}
    names={1:'Frost',2:'Thunder',4:'Radiance',5:'Force',7:'Eldritch',8:'Miracle',9:'Gross',10:'Thorn',11:'Reverse',12:'Mutant',13:'???',14:'Trance',15:'Failure'}
    for row in json.loads((root/'files.json').read_text()):
        if not Path(row['name']).stem.startswith('AREA'):continue
        area=int(Path(row['name']).stem[4:])
        overlay=next((b for a,f,b in maps.gpu.chunks(disc.read(row['lba'],row['size'])) if a==0x801f2c00),None)
        if overlay is None:continue
        for gene,name in names.items():
            needle=bytes((0xf1,0x10,gene));at=overlay.find(needle)
            if at<0:continue
            spawn=overlay[at+3:at+20]
            if len(spawn)!=17 or spawn[0]>>4:raise ValueError(f'Gene {name}: unexpected spawn instruction')
            item=dict(kind='gene',x=spawn[7],y=spawn[9],name=name+' Gene',flag=(0x145548-0x144fc4)*8+gene,
                      container='gene',geneId=gene,source='native-gene-owned-condition')
            catalog.setdefault(f'{area:03}',[]).append(item)
    count=sum(map(len,catalog.values()))
    if count!=13:raise ValueError(f'Expected 13 crystal genes, found {count}')
    out=Path('Assets/app-assets/games/breath_of_fire_iii/items/genes.json');out.write_text(json.dumps(catalog,indent=2)+'\n')
    print('Original gene crystals:',count,'Thorn:',catalog['054'])

if __name__=='__main__':main()
