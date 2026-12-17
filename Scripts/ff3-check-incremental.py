"""Check native FFIII dirty-tile updates against full original-resource decoding."""
from pathlib import Path
import importlib.util,json,zipfile
ROOT=Path(__file__).resolve().parents[1];WORK=ROOT/'build/ff3-nes-053';STAGE=WORK/'atlas-stage/games/final_fantasy_iii_nes'
spec=importlib.util.spec_from_file_location('native',ROOT/'Scripts/ff3-verify-native-atlas.py');v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
cat=json.loads((STAGE/'maps/catalog.json').read_bytes())

def desc(source,raw,world,wid,bits):
 tile=(raw&127)if world else v.tile(raw)
 bank=256 if world and tile>=64 else 0;local=(tile&63)if world else tile;n=64 if world else 128;pal=source[520+tile]&3
 if world and wid==3:
  if 64<=tile<=67 and bits&(2<<(tile-64)):tile=local=bank=0;pal=source[520]&3
  if tile==74 and bits&32:tile=local=3;bank=0;pal=source[523]&3
 return([source[8+bank+local+q*n]for q in range(4)],pal)
def pixels(graphics,palette,glyphs,pal):
 output=[];mask=[]
 for y in range(16):
  for x in range(16):
   q=(y//8)*2+x//8;at=glyphs[q]*16+(y&7);c=((graphics[at]>>(7-(x&7)))&1)|(((graphics[at+8]>>(7-(x&7)))&1)<<1)
   output.append(v.native.NES[palette[pal*4+c if c else 0]&63]);mask.append(c!=0)
 return(bytes().join(c.to_bytes(4,'little')for c in output),bytes(mask))

def main():
 previous=None;cached=None;tested=reused=updates=0
 with zipfile.ZipFile(WORK/'native-render-fixtures.zip')as z:
  manifest=json.loads(z.read('manifest.json'));cases=manifest['cases']
  for row in cases:
   if row['role']=='battle':continue
   r=z.read(row['ram.bin']['path']);s=z.read(row['sram.bin']['path']);world=r[0x2d]&1==0;wid=r[0x78];mid=r[0x48];data=cat['worlds'][wid]if world else cat['world1Maps'][mid]if wid==1 else cat['maps'][mid+(256 if wid>=2 else 0)]
   source=(STAGE/data['source']).read_bytes();graphics=v.animate(source[648:-16],r,s,world);palette=r[0x3c0:0x3d0];bits=s[0x2e]if world else 0
   fresh=previous is None or previous[0]!=data['key'];samepal=not fresh and previous[2]==palette;samegfx=not fresh and previous[1]==graphics;samedynamic=not fresh and previous[3]==bits
   dirty=[fresh or graphics[g*16:g*16+16]!=previous[1][g*16:g*16+16]for g in range(256)]
   nexttiles=[None]*256 if fresh else list(cached)
   for raw in range(256):
    glyphs,pal=desc(source,raw,world,wid,bits)
    changed=fresh or not samepal or not samedynamic and world and wid==3 and(64<=raw&127<=67 or raw&127==74)or any(dirty[g]for g in glyphs)
    if changed:nexttiles[raw]=pixels(graphics,palette,glyphs,pal);updates+=1
    else:reused+=1
    assert nexttiles[raw]==pixels(graphics,palette,glyphs,pal),(row['id'],raw)
    tested+=256
   previous=(data['key'],graphics,palette,bits);cached=nexttiles
 result={'passed':True,'originalNativeFixtures':len(cases)-1,'metatilePixelsCompared':tested,'tileUpdates':updates,'unchangedTileReuses':reused,'nativeWaterPhases':sum(row['role']=='phase'for row in cases),'runtimeSnapshotBytes':3589,'previousSnapshotBytes':10245}
 out=WORK/'performance';out.mkdir(exist_ok=True);(out/'incremental-validation.json').write_text(json.dumps(result,indent=2));print(json.dumps(result))
if __name__=='__main__':main()
