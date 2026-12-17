"""Package private native Bag image references for production-widget verification."""
from pathlib import Path
import hashlib,json,struct,zipfile
ROOT=Path(__file__).resolve().parents[1];CAP=ROOT/'build/monomyth-053/native-bag';OUT=ROOT/'build/monomyth-native-menus-053/bag-ui-reference.zip'

def case(name,prefix,**state):
 path=CAP/prefix;ew=Path(str(path)+'-ewram.bin').read_bytes();iw=Path(str(path)+'-iwram.bin').read_bytes();u=lambda a:struct.unpack_from('<I',ew,a-0x2000000)[0];h=lambda a:struct.unpack_from('<H',ew,a-0x2000000)[0]
 sb1=struct.unpack_from('<I',iw,0x1240)[0];sb2=struct.unpack_from('<I',iw,0x1244)[0];key=h(sb2+0x40);pockets=[]
 for pocket in range(8):
  pointer=u(0x203c18c+pocket*8);count=u(0x203c190+pocket*8);assert count<=64
  items=[]
  for n in range(count):
   item=h(pointer+n*4);quantity=h(pointer+n*4+2)^key
   if item:assert item<447 and quantity>0;items.append({'id':item,'quantity':quantity})
  pockets.append(items)
 result={'id':name,'pocket':ew[0x3d839],'pockets':pockets,'registered':[h(sb1+0x49a)]+[h(sb1+0x3b56+n*2)for n in range(1,8)],'source':str(path.relative_to(ROOT)).replace('\\','/'),'provenance':'controlled original-renderer UI input'if prefix.startswith(('controlled/','berries/'))else'natural private gameplay inputs','image':Path(str(path)+'.png').read_bytes()};oam=Path(str(path)+'-oam.bin').read_bytes();arrows=[]
 for n in range(128):
  a,c,d=struct.unpack_from('<HHH',oam,n*8)
  if(d&1023)==432 and(a&255)==8:arrows.append(c&511)
 if len(arrows)==2:
  result['arrowOffset']=min(arrows)-21;assert max(arrows)==91-result['arrowOffset']
  result['arrowPoseSource']='Original title-arrow OAM x positions '+str(sorted(arrows))
 result.update(state);return result

def main():
 rows=[]
 for pocket in range(8):rows.append(case('natural-pouch-'+str(pocket),'pocket-'+str(pocket)))
 for pocket in range(8):rows.append(case('sample-pouch-'+str(pocket),'controlled/pocket-'+str(pocket)));rows.append(case('sample-context-'+str(pocket),'controlled/context-'+str(pocket),context=2 if pocket==5 else 0))
 for name,prefix,fields in [('medicine-context','actions/medicine-action',{'context':0}),('ball-context','ball/ball-action',{'context':0}),('quantity','toss/quantity',{'tossStage':1,'tossQuantity':1,'tossMaximum':2}),('confirm','toss/confirm',{'tossStage':2,'tossQuantity':1,'tossMaximum':2}),('move-source','reorder/selected',{'moveFrom':0}),('move-end','reorder/move-down',{'moveFrom':0,'cursor':1}),('registered','register/registered',{}),('registered-context','register/registered-context',{'context':0})]:rows.append(case(name,prefix,**fields))
 for item in range(332,391):rows.append(case('tm-'+str(item),'controlled/item-'+str(item)));rows.append(case('tm-context-'+str(item),'controlled/item-'+str(item)+'-context',context=0))
 for item in range(133,194):rows.append(case('berry-row-'+str(item),'controlled/item-'+str(item)));rows.append(case('berry-tag-'+str(item),'berries/berry-'+str(item),berry=item))
 images={}
 for row in rows:
  raw=row.pop('image');digest=hashlib.sha256(raw).hexdigest();path='images/'+digest+'.png';images[path]=raw;row['image']=path;row['sha256']=digest
 manifest={'schema':1,'gameId':'pokemon_monomyth','sourceRomSha256':'9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db','cases':rows}
 OUT.parent.mkdir(parents=True,exist_ok=True)
 with zipfile.ZipFile(OUT,'w',zipfile.ZIP_DEFLATED)as z:
  z.writestr('manifest.json',json.dumps(manifest,ensure_ascii=False,separators=(',',':')))
  for path,raw in sorted(images.items()):z.writestr(path,raw)
 print(json.dumps({'path':str(OUT),'cases':len(rows),'uniqueImages':len(images),'nativePixels':len(rows)*240*160,'bytes':OUT.stat().st_size,'sha256':hashlib.sha256(OUT.read_bytes()).hexdigest()}))
if __name__=='__main__':main()
