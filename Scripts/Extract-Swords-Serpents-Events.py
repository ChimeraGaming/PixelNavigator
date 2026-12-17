"""Extract native event records and verify the actual first-match dispatcher."""
from pathlib import Path
import importlib.util,json,collections,hashlib
ROOT=Path(__file__).resolve().parents[1];s=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Swords-Serpents-Maps.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
from py65.devices.mpu6502 import MPU
F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:];ram=(F/'native-session-1/native-walkable.ram.bin').read_bytes();bank5=prg[5*16384:6*16384];bank6=prg[6*16384:7*16384];claims={(x['level'],x['x'],x['y']):x for x in json.loads((F/'native-claim-source.json').read_text())['rows']}
def message(bank,p):
 b=prg[bank*16384:(bank+1)*16384];base=0xc000 if bank==7 else 0x8000;count=b[p-base];assert 0<count<=24,(bank,hex(p),count);texts=[]
 for i in range(count):
  at=int.from_bytes(b[p-base+1+i*2:p-base+3+i*2],'little')-base;assert 0<=at<len(b)-2
  end=b.index(0,at+2);line=b[at+2:end].decode('ascii');assert all(32<=ord(x)<127 for x in line);texts.append(line)
 return '\n'.join(texts)
def first_native(level,x,y):
 mem=m.Memory(prg,ram);mem.ram[0x35]=level;mem.ram[0x2e]=x;mem.ram[0x2f]=y;c=MPU(memory=mem,pc=0xf710);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
 for n in range(20000):
  if c.pc==0xf77a:return(mem.ram[0xfb],(mem.ram[0xfc]|mem.ram[0xfd]<<8)-1,n)
  if c.pc==0x5ffe:return(None,None,n)
  assert c.pc>=0x8000 and mem[c.pc]!=0; c.step()
 raise AssertionError(('Native dispatcher bound',level,x,y))
def main():
 kinds={0:'Information',1:'Information',2:'Teleporter',3:'Zoom tube',4:'Stairway',5:'Item',6:'Spell',7:'Encounter',8:'Armory',9:'Temple',10:'Unlock door',11:'Trap',12:'Lock switch',13:'Magic fountain',14:'Black crystal temple',15:'Broken pole',16:'Zoom tube',17:'Experience reward',18:'',19:'Ruby treasure',20:'Ruby sword',21:'Teleporter',22:'Serpent',23:'Pole puzzle',24:'Teleporter',255:''}
 floors=[];sourceRecords=checks=instructions=0;shadowed=0;types=collections.Counter()
 for level in range(16):
  ptr=int.from_bytes(bank5[0x20ea+2*level:0x20ec+2*level],'little');entries=[];first={}
  while bank5[ptr-0x8000:ptr-0x8000+3]!=b'\xff\xff\xff':
   xy=bank5[ptr-0x8000];p=int.from_bytes(bank5[ptr-0x8000+1:ptr-0x8000+3],'little');typ=bank5[p-0x8000];e=dict(x=xy>>4,y=xy&15,pointer=p,type=typ,bytes=list(bank5[p-0x8000+1:p-0x8000+15]));entries.append(e);first.setdefault((e['x'],e['y']),e);ptr+=3;assert len(entries)<256
  sourceRecords+=len(entries);shadowed+=len(entries)-len(first);out=[]
  for y in range(16):
   for x in range(16):
    typ,p,n=first_native(level,x,y);instructions+=n;expected=first.get((x,y));assert(typ,p)==((expected['type'],expected['pointer'])if expected else(None,None));checks+=1
  for e in first.values():
   typ=e['type'];v=e['bytes'];title=kinds[typ]
   if not title:continue
   row=dict(x=e['x'],y=e['y'],type=typ,sourcePointer=e['pointer'],parameters=v[:8],name=title);types[typ]+=1
   if typ in(0,1):row['text']=message(5,e['pointer']+1)
   if typ==5:
    if v[0]==255:row.update(name=str(v[1]+256*v[2])+' gold',gold=v[1]+256*v[2])
    else:assert v[0]<61;row.update(name=bank6[v[0]*22:v[0]*22+12].decode('ascii').strip(),itemId=v[0],inventoryDuplicateCheck=True)
   if typ==6:assert v[0]<16;row.update(name=bank6[0x53e+v[0]*21:0x53e+v[0]*21+12].decode('ascii').strip(),spellId=v[0])
   if typ in(2,3,4,21):assert v[0]<16 and v[1]<16 and v[2]<16;row['destination']=[v[0],v[1],v[2]];row['confirmationRequired']=typ==4
   if typ==10:row.update(lockAddress=0x2a0+v[0],lockValue=255)
   if typ==11:assert v[0]<6;row.update(text=message(6,int.from_bytes(bank6[0x31cd+v[0]*2:0x31cf+v[0]*2],'little')),damage=v[1],repeatable=True)
   if typ==12:row.update(lockAddress=0x2a0+v[0],lockMask=v[1],lockSequence=v[2])
   if typ==7:row.update(enemyId=v[0],enemyCount=v[1],randomType=v[0]==255)
   if typ in(0,1,5,6,7,15):
    claim=claims.get((level,e['x'],e['y']))
    if claim:row.update(claimAddress=claim['address'],claimMask=claim['mask'])
   out.append(row)
  floors.append(dict(id=level,events=out))
 out=F/'native-events';out.mkdir(exist_ok=True);catalog=dict(version=1,levels=floors);(out/'catalog.json').write_text(json.dumps(catalog,indent=2)+'\n');proof=dict(passed=True,levels=16,sourceRecords=sourceRecords,shadowedNativeRecords=shadowed,ignoredNoninteractiveTypes=[18,255],reachableMarkers=sum(len(x['events'])for x in floors),nativeDispatchChecks=checks,nativeInstructions=instructions,types=dict(types),sourceRomSha256=hashlib.sha256(rom).hexdigest(),source='Original bank5 coordinate table and F710..F965 first-match dispatcher. No handler mutations or invented events.',deviceInputs=0,gameMemoryWrites=0);(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
