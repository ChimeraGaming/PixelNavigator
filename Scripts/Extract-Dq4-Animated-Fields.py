"""Preserve original DQ4 field-effect sequences and their native indexed artwork."""
from pathlib import Path
import struct,json,hashlib,importlib.util,io
import numpy as np
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];WORK=ROOT/'build/dq4-ps1-053';OUT=ROOT/'build/no-preview-053/dq4/animated-fields-stage'
sp=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Extract-Dq4-Native.py');native=importlib.util.module_from_spec(sp);sp.loader.exec_module(native)
def main():
 catalog={};images={};definitions=instances=sequences=quads=0;scenes={}
 for job in json.loads((WORK/'geometry-jobs.json').read_text()):
  b=Path(job['source']).read_bytes();_,textures,palettes,objects,sections,_=native.models(b,preserve_semi=True);ids=sorted({o['model']for o in objects if(o['flags']>>9)&7==3})
  if not ids:continue
  directory=native.table(b,sections[3],65535);models={}
  for model in ids:
   at=directory[model];count,frames,clut,tpage=struct.unpack_from('<4H',b,at);frames=sections[3]+frames*4;ti=tpage&63;pi=clut&0x7fff;depth=(tpage>>6)&3;assert depth in [0,1] and ti<len(textures) and pi<len(palettes)
   rows=[]
   for index in range(count):
    first,duration,pieces,cx,cy=struct.unpack_from('<HBBhh',b,at+8+index*8);framesRaw=b[frames+first*12:frames+(first+pieces)*12];assert len(framesRaw)==pieces*12;rows.append({'first':first,'duration':duration,'center':[cx,cy],'quads':framesRaw.hex()});sequences+=1;quads+=pieces
   max_u=max((min(255,raw[q]+raw[q+4]-1) for row in rows for raw in [bytes.fromhex(row['quads'])] for q in range(0,len(raw),12)),default=0);indices=native.indexed_page(textures,ti,depth,max_u);colors=np.asarray(palettes[pi][indices],dtype=np.uint8);signature=hashlib.sha256(struct.pack('<II',colors.shape[1],colors.shape[0])+colors.tobytes()).hexdigest()
   if signature not in images:
    output=io.BytesIO();Image.fromarray(colors).save(output,format='PNG',optimize=False);png=output.getvalue();path=OUT/'maps/animated_fields/textures'/(signature+'.png');path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(png);images[signature]={'width':colors.shape[1],'height':colors.shape[0],'file':'maps/animated_fields/textures/'+path.name,'sha256':hashlib.sha256(png).hexdigest(),'nativeRgbaSha256':hashlib.sha256(colors.tobytes()).hexdigest()}
   models[str(model)]={'headerOffset':at-sections[3],'frameTableOffset':frames-sections[3],'texture':signature,'frames':rows};definitions+=1
  instances+=sum((o['flags']>>9)&7==3 for o in objects);payload=(json.dumps({'version':1,'models':models},separators=(',',':'))+'\n').encode();key=hashlib.sha256(payload).hexdigest();path=OUT/'maps/animated_fields/definitions'/(key+'.json');path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(payload);scenes[job['key']]={'file':'maps/animated_fields/definitions/'+path.name,'sha256':key,'nativeMapId':job['mapId']}
  catalog[job['key']]=models
 exe=(WORK/'disc-files/SLPM_869.16').read_bytes();base=struct.unpack_from('<I',exe,24)[0]&0x1fffff;trig=exe[0xbaaa4-base+2048:0xbaaa4-base+2048+16384];assert len(trig)==16384;trigSha=hashlib.sha256(trig).hexdigest();assert trigSha=='b40c47b014ca8650c539760fd4c519cabce6f091628566ca0dd22318bb2c5b7a';(OUT/'maps/animated_fields/sincos.bin').write_bytes(trig)
 (OUT/'maps/animated_fields/catalog.json').write_text(json.dumps({'version':1,'scenes':scenes,'textures':images,'sincosSha256':trigSha},separators=(',',':'))+'\n')
 report={'passed':True,'scenes':len(scenes),'modelDefinitions':definitions,'authoredInstances':instances,'sequences':sequences,'nativeQuadPieces':quads,'nativeTexturePages':len(images),'output':str(OUT),'nativeGeometryResampled':False,'originalTexturePixelsRetained':True,'published':False};(ROOT/'build/no-preview-053/dq4/animated-field-extraction.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
if __name__=='__main__':main()
