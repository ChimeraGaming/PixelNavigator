"""Extract Monomyth's original region-section and per-map location labels."""
import hashlib,importlib.util,json,struct
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('native_text',ROOT/'Scripts/Extract-Unbound-Localization.py');text=importlib.util.module_from_spec(spec);spec.loader.exec_module(text)
ROM=ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba'
STAGE=ROOT/'build/monomyth-053/atlas/stage/games/pokemon_monomyth'
TABLE=0xA166AC

def main():
 b=ROM.read_bytes()
 if hashlib.sha256(b).hexdigest()!='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db':raise ValueError('Unsupported Monomyth ROM')
 sections={}
 for identifier in range(206):
  pointer=struct.unpack_from('<I',b,TABLE+identifier*8+4)[0]
  if pointer==0:continue
  if not 0x08000000<=pointer<0x0A000000:raise ValueError('Invalid native region name pointer')
  name=text.decode(b[pointer-0x08000000:pointer-0x08000000+300])
  sections[str(identifier)]=name
 cat=json.loads((STAGE/'native/catalog.json').read_bytes());names={}
 for key,row in cat['maps'].items():
  name=sections.get(str(row['regionSection']))
  if name:names[key]=name
 (STAGE/'maps/map_names.json').write_text(json.dumps(names,ensure_ascii=False,separators=(',',':')),encoding='utf8')
 (STAGE/'native/region_names.json').write_text(json.dumps({'schema':1,'table':TABLE+0x08000000,'sections':sections},ensure_ascii=False,separators=(',',':')),encoding='utf8')
 print(json.dumps({'regions':len(sections),'maps':len(names),'requestedMaps':{k:names[k]for k in['18:10','31:19','31:25','31:26']}}))

if __name__=='__main__':main()
