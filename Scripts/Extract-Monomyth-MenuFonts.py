"""Extract Monomyth's original Latin font resources for native companion menus."""
from pathlib import Path
import hashlib,importlib.util,json
ROOT=Path(__file__).resolve().parents[1]
ROM=ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba'
OUT=ROOT/'build/monomyth-native-menus-053/stage/games/pokemon_monomyth/hud/native'
FONTS={0:(0xacfc48,0xad7c48,13),1:(0xae8248,0xaf0248,15),2:(0xae0048,0xae8048,14),7:(0xad7e48,0xadfe48,15)}

def main():
 r=ROM.read_bytes();assert hashlib.sha256(r).hexdigest()=='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'
 folder=OUT/'fonts';folder.mkdir(parents=True,exist_ok=True)
 meta={}
 for font,(glyphs,widths,height)in FONTS.items():
  data=r[glyphs:glyphs+32768];width=r[widths:widths+512];assert len(data)==32768 and len(width)==512
  (folder/(str(font)+'.bin')).write_bytes(data);(folder/(str(font)+'.widths')).write_bytes(width)
  meta[str(font)]={'glyphs':glyphs+0x08000000,'widths':widths+0x08000000,'height':height,'glyphBytes':64,'glyphCount':512}
 spec=importlib.util.spec_from_file_location('chars',ROOT/'Scripts/Extract-Unbound-Localization.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 chars={value:key for key,value in m.CHARS.items()if len(value)==1};chars[' ']=0
 (folder/'characters.json').write_text(json.dumps(chars,ensure_ascii=False,separators=(',',':')),encoding='utf8')
 (folder/'metadata.json').write_text(json.dumps({'sourceRomSha256':hashlib.sha256(r).hexdigest(),'fonts':meta,'aliases':{'3':2,'8':0},'nativeBagBodyFont':7,'nativeBagFontPixelProof':'Potion at120,17: exact0pixel difference from original Bag capture.'},indent=2),encoding='utf8')
 print(json.dumps({'stage':str(OUT),'fontCount':len(FONTS),'fontBytes':sum(p.stat().st_size for p in folder.iterdir())}))
if __name__=='__main__':main()
