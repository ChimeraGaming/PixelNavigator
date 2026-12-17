"""Check available Pokemon map pictures and every alias without modifying assets.

A uniform image is recorded for inspection, not automatically called corrupt:
some ROMs contain unused maps or build rooms dynamically at runtime.
"""
import argparse,hashlib,io,json
from pathlib import Path
from zipfile import ZipFile
from PIL import Image
ROOT=Path(__file__).resolve().parents[2]
def main():
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--output',type=Path,required=True);args=parser.parse_args()
 output=args.output.resolve();assert output.is_relative_to(ROOT/'build')
 profiles=json.loads((ROOT/'build/audit-inventory/pokemon-device-inventory.json').read_text())['profiles'];available={x['id'] for x in profiles if x['availableForBootAudit'] and (x['id'].startswith('pokemon_') or x['id']=='mariomon')}
 groups=json.loads((ROOT/'Scripts/bundled-maps.json').read_text());report=[]
 grouped={x['game'] for x in groups}
 for game in sorted(available-grouped):
  paths=sorted((ROOT/'Maps').glob('*/pokemon/'+game+'/*/*.zip'))
  groups.append({'game':game,'archives':[p.relative_to(ROOT).as_posix() for p in paths]})
 for group in groups:
  game=group['game']
  if game not in available:continue
  data={};archives=[]
  for relative in group['archives']:
   path=ROOT/relative;archives.append({'path':relative,'sha256':hashlib.sha256(path.read_bytes()).hexdigest()})
   with ZipFile(path) as z:
    for name in z.namelist():
     if name.startswith('maps/') and name.endswith('.png') or name=='map_aliases.json':
      raw=z.read(name)
      if name in data and raw!=data[name]:raise ValueError('Conflicting picture '+game+'/'+name)
      data[name]=raw
  aliases=json.loads(data.get('map_aliases.json',b'{"aliases":{}}'))['aliases'];missing=[{'path':k,'picture':v} for k,v in aliases.items() if v not in data];corrupt=[];uniform=[];black=[];dimensions={}
  pictures={k:v for k,v in data.items() if k.endswith('.png')}
  active=set(aliases.values())|{n for n in pictures if not n.startswith('maps/content_') and n not in aliases}
  for name,raw in sorted(pictures.items()):
   try:
    im=Image.open(io.BytesIO(raw));im.load();dimensions[name]=list(im.size);rgb=im.convert('RGB')
    if len(rgb.getcolors(2) or [])==1:
     uniform.append(name)
     if rgb.getextrema()==((0,0),(0,0),(0,0)):black.append(name)
   except Exception as ex:corrupt.append({'path':name,'error':str(ex)})
  active_black=sorted(active.intersection(black));report.append({'game':game,'archives':archives,'pictures':len(pictures),'logicalMaps':len(aliases) or len(active),'activePictures':len(active),'unusedPictures':len(set(pictures)-active),'missingAliases':missing,'corruptPictures':corrupt,'activeBlackPictures':active_black,'blackLogicalMaps':[k for k,v in aliases.items() if v in active_black],'activeUniformPictures':sorted(active.intersection(uniform)),'dimensions':dimensions})
  print(game+': '+str(len(pictures))+' pictures, '+str(len(missing))+' missing aliases, '+str(len(corrupt))+' corrupt, '+str(len(active_black))+' active black',flush=True)
 if {x['game'] for x in report}!=available:raise ValueError('An available game was omitted')
 output.parent.mkdir(parents=True,exist_ok=True);output.write_text(json.dumps({'scope':'All available Pokemon map pack pictures and aliases. Live coverage is recorded separately.','games':report},indent=2))
 if any(x['missingAliases'] or x['corruptPictures'] for x in report):raise SystemExit(1)
if __name__=='__main__':main()
