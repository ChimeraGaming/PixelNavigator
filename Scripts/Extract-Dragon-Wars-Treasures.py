"""Extract treasure groups and check that their collection flags are independent."""
from pathlib import Path
import importlib.util,json,hashlib
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
p=n.PRG[16384:32768];names=n.PRG[5*16384:6*16384]
def word(at):return p[at-0x8000]|p[at-0x7fff]<<8
def name(base,index):
 raw=names[base-0x8000+index*16:base-0x8000+(index+1)*16].split(b'\xff')[0]
 return ''.join(chr(65+v-177)if 177<=v<=202 else chr(v)if 48<=v<=57 else {176:' ',161:'.',138:'!',139:'?',207:"'",213:'"',212:'-',205:',',206:':',214:'-'}.get(v,chr(0xe000+v))for v in raw)
count=(word(0xb317)-0xb317)//2;assert count==95;groups=[]
for id in range(count):
 ptr=word(0xb317+id*2);cursor=ptr;rows=[]
 if ptr<0x8000:
  groups.append(dict(id=id,pointer=ptr,dynamic=True,entries=[]));continue
 while p[cursor-0x8000]!=255:
  item=p[cursor-0x8000];cursor+=1
  if item==236:
   lo,hi,flag=p[cursor-0x8000:cursor-0x8000+3];cursor+=3;flags=[flag];amount=lo|hi<<8
  elif item in (176,177,137):
   qty=p[cursor-0x8000];cursor+=1;flags=list(p[cursor-0x8000:cursor-0x8000+qty]);cursor+=qty;amount=qty
  else:flags=[p[cursor-0x8000]];cursor+=1;amount=1
  base=0x69c0 if id<44 else 0x69e0 if id<93 else 0x6af4
  rows.append(dict(item=item,name=name(0x8000,item),amount=amount,gold=item==236,claims=[dict(address=base+v//8 if v!=255 else -1,mask=1<<(v&7) if v!=255 else 0,bit=v)for v in flags]))
 groups.append(dict(id=id,pointer=ptr,entries=rows))
assert max(g['pointer']for g in groups)<0xbe45
base=n.Memory(bank=1);checks=instructions=0
for g in groups:
 if g.get('dynamic'):continue
 for scenario in ('unclaimed','first-per-stack','all-claimed'):
  m=base.copy();expected=[]
  for item in g['entries']:
   claims=item['claims'];active=[]
   for i,c in enumerate(claims):
    marked=c['bit']!=255 and (scenario=='all-claimed'or scenario=='first-per-stack'and i==0)
    if marked:
     m.ram[0xbb]=g['id'];cpu,steps=n.run(m,0xd073,a=c['bit']);instructions+=steps;assert m.ram[c['address']]&c['mask'];checks+=1
    else:active.append(i)
   if active:expected.append([item['item'],item['amount']&255,(item['amount']>>8)&255,claims[0]['bit']]if item['gold']else[item['item'],0 if claims[0]['bit']==255 else len(active),0,len(claims)-len(active)if item['item']in(176,177,137)else claims[0]['bit']])
  m.ram[0xbb]=g['id']
  try:cpu,steps=n.run(m,0xad30)
  except Exception as e:raise ValueError((g['id'],scenario,g))from e
  instructions+=steps;actual=[m.ram[0x6010+i*4:0x6014+i*4]for i in range(m.ram[0x6008])];assert actual==expected,(g['id'],scenario,actual,expected);checks+=1+len(actual)*4;assert bool(m.ram[0x600]&1)==(not expected);checks+=1
# Prove full inventory predicate and exact normal accepted grant separately in private memory.
f=n.FOLDER/'native-session-2';party=n.Memory(bank=1,ram=(f/'field-step.ram.bin').read_bytes(),sram=(f/'field-step.sram.bin').read_bytes());accepted=full=0
for g in groups:
 for item in g['entries']:
  if len(item['claims'])!=1 or item['item']==236 or item['claims'][0]['bit']==255:continue
  claim=item['claims'][0]
  for filled in (False,True):
   m=party.copy();m.ram[0x6100+0x28:0x6100+0x40]=[0 if filled else 255]*24;m.ram[0xa2]=0;cpu,steps=n.run(m,0xd5f2);instructions+=steps;assert bool(m.ram[0x600]&1)==filled;checks+=1
   if filled:full+=1;continue
   m.ram[0xd2]=claim['bit'];m.ram[0xbb]=g['id'];m.ram[0xd9:0xdc]=[item['item'],1,0]
   def ret(c,m):c.pc=(c.stPopWord()+1)&65535
   hooks={v:ret for v in (0xafb9,0xb1e7,0xb29b,0xb01d,0xf733,0xf774,0xf786,0xf79b,0xf7ad,0xf7bf,0xf7d1,0xf236,0xed7f,0xed95)}
   cpu,steps=n.run(m,0xb008,hooks=hooks);instructions+=steps;assert m.ram[0x6128]==item['item'];assert m.ram[claim['address']]&claim['mask'];checks+=2;accepted+=1
out=n.FOLDER/'native-events';(out/'treasures.json').write_text(json.dumps(dict(groups=groups),indent=2)+'\n');(out/'names.json').write_text(json.dumps(dict(areas=[name(0x9600,i)for i in range(32)],items=[name(0x8000,i)for i in range(256)],enemies=[name(0x9800,i)for i in range(256)]),indent=2)+'\n')
proof=dict(passed=True,groups=count,stacks=sum(len(g['entries'])for g in groups),independentItems=sum(len(e['claims'])for g in groups for e in g['entries']),checks=checks,nativeInstructions=instructions,acceptedNativeGrants=accepted,fullInventoryPredicates=full,nativeSources=['B317 table and AD30 original pending treasure builder','D065 independent native claim predicate and D073 accepted claim setter','D5F2 free inventory predicate','B008 accepted grant and D815 original item descriptor'],privateMemoryOnly=True,gameMemoryWrites=0)
(out/'treasure-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
