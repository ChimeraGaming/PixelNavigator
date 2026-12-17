"""Extract native Monomyth actors, items and icons without cross-game artwork."""
import hashlib,importlib.util,io,json,struct
from collections import Counter
from pathlib import Path
import numpy as np
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('monomyth_maps',ROOT/'Scripts/Extract-Monomyth-Maps.py');maps=importlib.util.module_from_spec(spec);spec.loader.exec_module(maps)
spec=importlib.util.spec_from_file_location('text_tools',ROOT/'Scripts/Extract-Unbound-Localization.py');text=importlib.util.module_from_spec(spec);spec.loader.exec_module(text)
spec=importlib.util.spec_from_file_location('actor_decoder',ROOT/'Scripts/Monomyth-Actor-Decode.py');actor_decoder=importlib.util.module_from_spec(spec);spec.loader.exec_module(actor_decoder)
GRAPHICS_TABLE=0x93BF90
GRAPHICS_COUNT=592
PALETTE_START=0x93C8D0
PALETTE_END=0x93D8C8
ITEM_TABLE=0x9F15CC
ITEM_COUNT=447
ITEM_ICONS=0xAAFA00

def colors(raw):
 words=np.frombuffer(raw,dtype='<u2');out=np.stack([(words&31)*255//31,((words>>5)&31)*510//63,((words>>10)&31)*255//31,np.full(len(words),255)],axis=-1).astype(np.uint8);out[0,3]=0
 return out

def tile_image(raw,width,height,palette):
 if len(raw)<width*height//2:raise ValueError('Incomplete native frame')
 nib=np.frombuffer(raw[:width*height//2],dtype=np.uint8).reshape(height//8,width//8,8,4)
 pixels=np.stack([nib&15,nib>>4],axis=-1).reshape(height//8,width//8,8,8).transpose(0,2,1,3).reshape(height,width)
 return palette[pixels]

NATIVE_PICKUP_SCRIPT=0x082AA3E1
NATIVE_PICKUP_BYTES=bytes.fromhex('23350a09081a00800d801a01800100090103')

def extract_pickups(b,objects,existing,items):
 placed={key:[dict(row)for row in rows if row.get('kind')!='pickup']for key,rows in existing.items()}
 u=lambda at:struct.unpack_from('<I',b,at)[0]
 p=lambda at:u(at)-0x08000000
 h=lambda at:struct.unpack_from('<H',b,at)[0]
 if b[NATIVE_PICKUP_SCRIPT-0x08000000:NATIVE_PICKUP_SCRIPT-0x08000000+len(NATIVE_PICKUP_BYTES)]!=NATIVE_PICKUP_BYTES:raise ValueError('Native Monomyth pickup script changed')
 unknown=[];count=0;shared=0;graphics=Counter();flags=Counter()
 for key,actors in objects.items():
  for actor in actors:
   address=actor['script'];script=address-0x08000000
   if address==NATIVE_PICKUP_SCRIPT:
    group,number=map(int,key.split(':'));groups=p(0x86EED8+group*4);header=p(groups+number*4);events=p(header+4);templates=p(events+4)
    index=actor['localId']-1;template=templates+index*24
    if not 0<=index<b[events]or b[template]!=actor['localId']:raise ValueError('Native pickup local ID/index mismatch at '+key)
    # Original08090A34 reads this exact halfword intoVAR_800D. The shared
    # script copies it toVAR_8000 and calls native item-pickup standard1.
    item_id=h(template+14);shared+=1
   elif actor['graphicsId']==59:
    marker=b[script:script+32].find(b'\x1a\x00\x80')if 0<=script<len(b)-32 else -1
    item_id=h(script+marker+3)if marker>=0 else 0
   else:continue
   if not 0<item_id<ITEM_COUNT:
    unknown.append({'map':key,'localId':actor['localId'],'script':address});continue
   placed.setdefault(key,[]).append({'kind':'pickup','x':actor['x'],'y':actor['y'],'itemId':item_id,'name':items[str(item_id)]['name'],'flag':actor['flag'],'localId':actor['localId'],'graphicsId':actor['graphicsId'],'script':address})
   count+=1;graphics[actor['graphicsId']]+=1;flags['persistent'if actor['flag']else'always-visible']+=1
 for rows in placed.values():
  for item in rows:item['name']=items.get(str(item['itemId']),{}).get('name',item.get('name',''))
 return placed,{'pickups':count,'sharedNativePickupScriptCount':shared,'pickupGraphics':dict(graphics),'pickupFlags':dict(flags),'unresolvedPickups':unknown}

def metadata_overlay():
 b=maps.ROM.read_bytes()
 if hashlib.sha256(b).hexdigest()!=maps.SHA256:raise ValueError('Unsupported Monomyth ROM')
 base=maps.STAGE
 objects=json.loads((base/'battle_dex/map_objects.json').read_text(encoding='utf8'))
 previous=json.loads((base/'battle_dex/map_items.json').read_text(encoding='utf8'))
 items=json.loads((base/'items/catalog.json').read_text(encoding='utf8'))
 placed,report=extract_pickups(b,objects,previous,items)
 output=ROOT/'build/monomyth-native-menus-053/stage/games/pokemon_monomyth/battle_dex/map_items.json';output.parent.mkdir(parents=True,exist_ok=True)
 raw=json.dumps(placed,ensure_ascii=False,separators=(',',':')).encode('utf8');output.write_bytes(raw)
 report.update({'sourceRomSha256':maps.SHA256,'output':str(output),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),'previousPickups':sum(row.get('kind')=='pickup'for rows in previous.values()for row in rows),'map32:2':placed.get('32:2',[])})
 (ROOT/'build/monomyth-native-menus-053/map-items-overlay-report.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8')
 print(json.dumps(report,ensure_ascii=False),flush=True)

def main():
 b=maps.ROM.read_bytes()
 if hashlib.sha256(b).hexdigest()!=maps.SHA256:raise ValueError('Unsupported Monomyth ROM')
 out=maps.Extractor(b,maps.STAGE);u=lambda a:struct.unpack_from('<I',b,a)[0];p=lambda a:u(a)-0x8000000;h=lambda a:struct.unpack_from('<H',b,a)[0]
 decoder=actor_decoder.ActorDecoder(b)
 palettes={};palette_sources={}
 for at in range(PALETTE_START,PALETTE_END,8):
  tag=h(at+4);source=p(at)
  if tag not in palettes:
   palettes[tag]=colors(b[source:source+32]);palette_sources[tag]=source
 frame_tables=sorted({p(p(GRAPHICS_TABLE+gid*4)+28)for gid in range(GRAPHICS_COUNT)if p(GRAPHICS_TABLE+gid*4)>=0})
 index={};details={};skipped=[]
 for gid in range(GRAPHICS_COUNT):
  info=p(GRAPHICS_TABLE+gid*4)
  if info<0:
   skipped.append({'id':gid,'reason':'null native graphics entry'});continue
  tag=h(info+2);width,height=h(info+8),h(info+10)
  dynamic_palette=tag not in palettes
  if dynamic_palette:skipped.append({'id':gid,'reason':f'native dynamic palette {tag:X}'})
  if width%8 or height%8 or width>128 or height>128 or not width or not height:raise ValueError(f'Invalid dimensions {gid}: {width}x{height}')
  frames=p(info+28);frame_size=width*height//2;allframes=[]
  end=next((v for v in frame_tables if v>frames),0x936CBC)
  frame_count=min(64,max(0,(end-frames)//8))
  for n in range(frame_count):
   row=frames+n*8;source=p(row);size=h(row+4)
   if not 0<=source<len(b)-frame_size or (size!=frame_size and not(size>=0xFF00 and (size&255)<b[source+3])):break
   raw=decoder.decode(source,size&255,frame_size)if size>=0xFF00 else b[source:source+frame_size]
   allframes.append({'source':source,'bytes':frame_size,'index':size&255 if size>=0xFF00 else 0,'data':raw})
  if not allframes:
   skipped.append({'id':gid,'reason':'no native frame array'});continue
  if not dynamic_palette:
   image=tile_image(allframes[0]['data'],width,height,palettes[tag])
   path=out.png(image,'objects/sprites')
   index[str(gid)]={'file':path,'width':width,'height':height}
  details[str(gid)]={'info':info+0x8000000,'paletteTag':tag,'palette':out.content('native/actor_palettes','bin',b[palette_sources[tag]:palette_sources[tag]+32])if not dynamic_palette else None,'width':width,'height':height,'frames':[{'file':out.content('native/actor_frames','bin',f['data']),'address':f['source']+0x8000000,'index':f['index']}for f in allframes],'animations':u(info+20)}
 out.json('overworld_sprites/index.json',index)
 out.json('native/actors.json',{'schema':1,'graphicsTable':GRAPHICS_TABLE+0x8000000,'count':GRAPHICS_COUNT,'graphics':details,'unavailable':skipped})
 items={};report_items=[]
 for identifier in range(ITEM_COUNT):
  at=ITEM_TABLE+identifier*32
  name=text.decode(b[at+6:at+20]) if identifier!=330 else 'Pok\u00e9block Case'
  if 133<=identifier<=193:name=text.decode(b[0x9F8F5C+identifier*28:0x9F8F5C+identifier*28+7])+' Berry'
  try:description=text.decode(b[p(at+28):p(at+28)+512])
  except ValueError:description=''
  gfx=maps.helpers.decompress(b,p(ITEM_ICONS+identifier*8));pal=maps.helpers.decompress(b,p(ITEM_ICONS+identifier*8+4))
  if len(gfx)!=288 or len(pal)!=32:raise ValueError(f'Invalid icon {identifier}')
  image=tile_image(gfx,24,24,colors(pal))
  icon=out.png(image,'items/icons')
  items[str(identifier)]={'id':identifier,'name':name,'price':h(at+4),'pocket':b[at+3]>>3,'description':description,'icon':icon}
  report_items.append({'id':identifier,'name':name,'bytes':b[at:at+6].hex()})
 out.json('items/catalog.json',items)
 out.json('battle_dex/items.json',items)
 # Item IDs come from this game's script bytecode. Keep unresolved dynamic scripts
 # explicit rather than inferring their rewards from stock Emerald.
 objects=json.loads((out.out/'battle_dex/map_objects.json').read_bytes());placed={k:[v for v in rows if v.get('kind')!='pickup']for k,rows in json.loads((out.out/'battle_dex/map_items.json').read_bytes()).items()};candidates=Counter();pickup_count=0;unknown=[]
 for key,actors in objects.items():
  for actor in actors:
   script=actor['script']-0x8000000
   if not 0<=script<len(b)-20:continue
   native=b[script:script+32]
   marker=native.find(b'\x1a\x00\x80')
   if marker>=0:
    item_id=h(script+marker+3)
    if 0<item_id<ITEM_COUNT:candidates[actor['graphicsId']]+=1
 placed,pickup_report=extract_pickups(b,objects,placed,items);pickup_count=pickup_report['pickups'];unknown=pickup_report['unresolvedPickups']
 out.json('battle_dex/map_items.json',placed)
 report={'actors':len(index),'frameRecords':sum(len(row['frames'])for row in details.values()),'items':len(items),'pickups':pickup_count,'pickupGraphicsEvidence':dict(candidates),'unresolvedPickups':unknown,'unavailableActors':skipped}
 out.json('native/actor_item_extraction.json',report)
 print(json.dumps({k:len(v)if isinstance(v,list)else v for k,v in report.items()}),flush=True)

if __name__=='__main__':
 import argparse
 parser=argparse.ArgumentParser();parser.add_argument('--metadata-overlay',action='store_true');args=parser.parse_args()
 if args.metadata_overlay:metadata_overlay()
 else:main()
