"""Check Party glyph positions against the game's renderer with execution limits.

Checks opaque glyph pixels, not a whole-view equivalence claim.
"""
from pathlib import Path
import importlib.util,json,numpy as np
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
s=importlib.util.spec_from_file_location('party',ROOT/'Scripts/Extract-Monomyth-PartyMenu.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
fonts=m.NEW/'stage/games/pokemon_monomyth/hud/native/fonts';chars=json.loads((fonts/'characters.json').read_text(encoding='utf-8'))
def text(value,font,fg,shadow):
 raw=(fonts/(str(font)+'.bin')).read_bytes();widths=(fonts/(str(font)+'.widths')).read_bytes();width=sum(widths[chars[c]]for c in value);out=Image.new('RGBA',(width+16,16));left=0
 for character in value:
  code=chars[character];image=Image.new('RGBA',(16,16));pixels=[]
  for y in range(16):
   for x in range(16):
    at=code*64+((y//8)*2+x//8)*16+(y%8)*2;v=((raw[at]|raw[at+1]<<8)>>((7-x%8)*2))&3;pixels.append(fg if v==1 else shadow if v==2 else(0,0,0,0))
  image.putdata(pixels);out.alpha_composite(image,(left,0));left+=widths[code]
 return np.array(out.crop((0,0,width,16)))
ink=(57,48,65,255);shade=(197,218,213,255);white=(255,250,255,255);teal=(8,170,156,255)
cases=[(0,'Aaaa',40,0,ink,shade),(0,'004',58,29,white,ink),(0,'Crackliss',58,46,white,ink),(0,'Aaaaaaa',58,81,white,ink),(0,'56405',58,97,white,ink),(0,'None',139,111,ink,shade),(1,'9',76,30,white,ink),(1,'19',179,23,ink,shade),(1,'19',200,23,ink,shade),(1,'/',191,23,ink,shade),(1,'153',218,118,ink,shade),(1,'Blaze',15,133,ink,(49,226,189,255)),(2,'Constrict',8,20,ink,shade),(2,'35',136,21,white,teal),(2,'35',154,21,white,teal)]
proof=[];total=0
for page,value,x,y,fg,shadow in cases:
 bg,*_=m.layers(m.BUILD/f'native-party/captures/summary-{page}');native=np.array(bg[0]);render=text(value,1,fg,shadow);h,w,_=render.shape;mask=render[:,:,3]>0;different=int(np.count_nonzero(np.any(native[y:y+h,x:x+w][mask]!=render[mask],axis=1)));count=int(np.count_nonzero(mask));total+=count;proof.append(dict(page=page,text=value,x=x,top=y,font=1,opaquePixels=count,differentPixels=different));assert different==0,(page,value,different)
report=dict(passed=True,scope='Opaque native glyph pixels at the current companion Summary coordinates; not a whole-view pixel equivalence claim',cases=proof,opaquePixels=total,gameWrites=0,sourceRomSha256=m.SHA)
out=m.NEW/'party-position-proof.json';out.write_text(json.dumps(report,indent=2),encoding='utf-8');print(json.dumps(dict(passed=True,cases=len(proof),opaquePixels=total,differentPixels=0)))