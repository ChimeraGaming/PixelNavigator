"""Audit every native field material and write independent cutaway expectations."""
import importlib.util,json,collections
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location('export',Path(__file__).with_name('Export-Bof4-Geometry.py'))
e=importlib.util.module_from_spec(spec);spec.loader.exec_module(e)
r=Path('build/issues/bof4');catalog=json.loads((r/'rebuilt/maps/catalog.json').read_text());files=json.loads((r/'files.json').read_text());result={};invalid=[];totals=collections.Counter()
with (r/'game.iso').open('rb') as disc:
 for area in sorted({x['areaKey'] for x in catalog['maps'] if not x['runtimeDependent']}):
  f=next(f for f in files if f['name']=='/BIN/WORLD/AREA%s.EMI;1'%area);disc.seek(f['lba']*2048);parts=e.t.chunks(disc.read(f['size']));m=next(b for a,f,b in parts if a==0x80069800);pages,pal=e.t.materials(parts)
  expected={"floors":[],"scenes":[]};masks={}
  for kind,n,func in [('floor',m[0],e.t.geometry),('scene',m[3],e.t.scenery)]:
   for i in range(n):
    kept=0
    for xyz,uv,colors,page,pi,flags in func(m,i):
     totals['polygons']+=1
     if pi<0 or pi*16+(256 if page&128 else 16)>len(pal):
      # Slot zero has no field CLUT. It is a native unused or runtime material,
      # not a missing extracted texture page.
      invalid.append(dict(area=area,kind=kind,index=i,page=page,palette=pi,vertices=xyz.tolist(),uv=uv.tolist()))
      totals['undefinedMaterial']+=1
      assert page==0 and pi==-32,(area,page,pi)
      continue
     shade=tuple(np.stack((colors&31,(colors>>5)&31,(colors>>10)&31),axis=-1).max(0)>0)
     lo=uv.min(0).astype(int);hi=uv.max(0).astype(int)
     material=(page,pi,tuple(lo),tuple(hi),shade)
     if material not in masks:
      tex=pages[page][np.ix_(np.arange(lo[1],hi[1]+1)&255,np.arange(lo[0],hi[0]+1)&255)]
      raw=pal[pi*16+tex];rgb=np.stack((raw&31,(raw>>5)&31,(raw>>10)&31),axis=-1)
      masks[material]=not np.any(rgb*shade)
     if masks[material]:totals['black'+kind.title()+'Masks']+=1;continue
     kept+=1;totals['visiblePolygons']+=1
    expected['floors' if kind=='floor' else 'scenes'].append(kept)
  result[area]=expected
out=r/'all-map-audit';out.mkdir(exist_ok=True)
(out/'expectations.json').write_text(json.dumps(result,separators=(',',':')))
(out/'native-materials.json').write_text(json.dumps(dict(totals=totals,undefined=invalid),indent=2))
print('PASS: independent original-disc material audit, %d areas: %s'%(len(result),dict(totals)),flush=True)
