"""Deduplicate identical sprite frames and losslessly compress original map images."""
from concurrent.futures import ThreadPoolExecutor
import hashlib,json
from pathlib import Path
from PIL import Image

def compress(job):
    source,destination=job
    with Image.open(source) as image:
        original=image.convert('RGBA')
        original.save(destination,'WEBP',lossless=True,method=3,exact=True)
        with Image.open(destination) as decoded:
            if original.tobytes()!=decoded.convert('RGBA').tobytes():raise ValueError('Lossless verification failed: '+str(source))
    return source.stat().st_size,destination.stat().st_size

def main():
    root=Path('build/issues/bof3/rebuilt/maps');rendering=root/'rendering'
    frames=rendering/'sprites/frames';frames.mkdir(exist_ok=True)
    sources={};replace={};jobs=[]
    for path in (rendering/'sprites').glob('[0-9][0-9][0-9]/*.png'):
        digest=hashlib.sha256(path.read_bytes()).hexdigest()[:32]
        target=f'rendering/sprites/frames/{digest}.webp'
        replace[path.relative_to(root).as_posix()]=target
        if digest not in sources:sources[digest]=path;jobs.append((path,root/target))
    referenced=set()
    for area in json.loads((rendering/'catalog.json').read_text())['areas']:
        for room in area['rooms']:
            referenced.add(room['file'])
            referenced.update(layer['file'] for layer in room.get('layers',[]))
    for relative in sorted(referenced):
        path=root/relative
        if path.suffix.lower()!='.png':continue
        target=path.with_suffix('.webp');replace[path.relative_to(root).as_posix()]=target.relative_to(root).as_posix();jobs.append((path,target))
    total_before=total_after=0
    with ThreadPoolExecutor(max_workers=6) as pool:
        for i,(before,after) in enumerate(pool.map(compress,jobs)):
            total_before+=before;total_after+=after
            if(i+1)%200==0:print('Lossless map compression',i+1,'/',len(jobs),flush=True)
    for path in list((rendering/'sprites').glob('*.json'))+[rendering/'catalog.json']:
        text=path.read_text()
        # Replace full JSON string tokens, never arbitrary path substrings.
        value=json.loads(text)
        def rewrite(item):
            if isinstance(item,dict):return {k:rewrite(v) for k,v in item.items()}
            if isinstance(item,list):return [rewrite(v) for v in item]
            return replace.get(item,item) if isinstance(item,str) else item
        path.write_text(json.dumps(rewrite(value),separators=(',',':'))+'\n')
    report=dict(originalSpriteFrames=len(sources)+len(replace)-len(jobs),uniqueSpriteFrames=len(sources),
                compressedImages=len(jobs),beforeBytes=total_before,afterBytes=total_after,losslessVerified=True)
    (root.parent.parent/'compression-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(report,flush=True)

if __name__=='__main__':main()
