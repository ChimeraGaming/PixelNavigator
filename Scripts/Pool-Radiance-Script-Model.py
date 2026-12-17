"""Read-only original regional script model for bounded native event research."""
from pathlib import Path
import json,collections,importlib.util,gzip,os
sp=importlib.util.spec_from_file_location("native",Path(__file__).resolve().parent/"Extract-Pool-Radiance-Maps.py");native=importlib.util.module_from_spec(sp);sp.loader.exec_module(native)
from py65.devices.mpu6502 import MPU
ROOT=Path(__file__).resolve().parents[1];F=ROOT/'build/pool-radiance-nes-053';rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:524304];fixed=prg[63*8192:];translation=fixed[0x1bd6:0x1c16];catalog=json.loads((F/'native-scripts/catalog.json').read_text());regions={x['region']:x for x in catalog['regions']};nodeCache={i:{n['address']:n for n in r.get('nodes',[])}for i,r in regions.items()};layoutCatalog=json.loads((F/'native-maps/catalog.json').read_text());maps=(F/'native-maps/mazes.bin').read_bytes();layouts={x['id']:maps[x['payloadOffset']:x['payloadOffset']+1024]for x in layoutCatalog['levels']}
nativeVectors=[];vectorKeys=set();collect=os.environ.get('PN_COLLECT_NATIVE')=='1'
class Model:
 def __init__(self,region,ram,sram):
  self.region=regions[region];self.nodes=nodeCache[region];self.ram=bytearray(32768);self.ram[:2048]=ram;self.ram[0x6000:]=sram;self.ram[0x6b]=region;logical=self.region['logicalBank'];self.data=prg[translation[logical]*8192:(translation[logical]+1)*8192]+prg[translation[logical+1]*8192:(translation[logical+1]+1)*8192];self.eq=False;self.ge=False;self.path=[];self.output=[];self.unsupported=collections.Counter();self.random=False
 def read(self,at):return self.data[at-0x8000]if 0x8000<=at<0xc000 else fixed[at-0xe000]if at>=0xe000 else prg[62*8192+at-0xc000]if at>=0xc000 else self.ram[at]
 def value(self,v):
  if'value'in v:return v['value']
  if'textBytes'in v:return v['sourceAddress']+1
  at=v['address'];return self.read(at)+(256*self.read((at+1)&65535)if v['type']==3 else 0)
 def target(self,v):return v.get('address',v.get('sourceAddress',0)+1)
 def set(self,v,n):
  at=self.target(v);assert at<0x8000,('Read-only original script target',hex(at));self.ram[at]=n&255
  if v['type']>=2:self.ram[(at+1)&32767]=(n>>8)&255
 def compare(self,a,b):self.eq=a==b;self.ge=a>=b
 def nativeCell(self):
  x,y,f=self.ram[0x600:0x603];data=layouts.get(self.ram[0x6c])
  if data is None:return
  cell=y*16+x;front=((y+[-1,0,1,0][f])&15)*16+((x+[0,1,0,-1][f])&15);self.ram[0x603]=(data[(f//2)*256+cell]>>(4 if f%2==0 else 0))&15;self.ram[0x604]=data[512+cell];self.ram[0x609]=data[512+front]
 def nativeHandler(self,n,randomValue):
  before=bytes(self.ram);mem=native.Memory(prg);mem.ram[:]=list(self.ram);mem.ram[0x32]=43;mem.ram[0x33]=44;pc=n['address']+1;mem.ram[0x71]=pc&255;mem.ram[0x72]=pc>>8;c=MPU(memory=mem,pc=n['handler']);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f]
  for step in range(200000):
   if c.pc==0x5ffe:
    self.ram[:]=bytes(mem.ram);self.eq=bool(mem.ram[0xac]&2);self.ge=bool(mem.ram[0xac]&1)
    key=(self.region['region'],n['address'],tuple(self.value(v)for v in n['parameters']))
    if collect and key not in vectorKeys and len(nativeVectors)<1024:
     vectorKeys.add(key);folder=F/'native-events-research/native-helper-vectors';folder.mkdir(exist_ok=True,parents=True);index=len(nativeVectors);(folder/f'{index:04d}-before.gz').write_bytes(gzip.compress(before,mtime=0));(folder/f'{index:04d}-after.gz').write_bytes(gzip.compress(bytes(mem.ram),mtime=0));nativeVectors.append(dict(index=index,region=self.region['region'],sourceAddress=n['address'],handler=n['handler'],opcode=n['opcode'],randomValue=randomValue,lowBank=mem.banks[0],highBank=mem.banks[1]))
    return
   assert c.pc>=0x8000 and mem[c.pc]!=0,('Native model handler',n['opcode'],hex(c.pc))
   if n['opcode']==52 and c.pc==0x8d8b:c.pc=(c.stPopWord()+1)&65535;continue
   if c.pc==0xfc2a:
    self.random=True;bound=mem.ram[0]+256*mem.ram[1];value=min(randomValue,max(0,bound-1));mem.ram[0]=value&255;mem.ram[1]=value>>8;c.pc=(c.stPopWord()+1)&65535
   else:c.step()
  raise AssertionError(('Native handler bound',n['opcode'],hex(c.pc)))
 def run(self,method=1,stopText=True,randomValue=1,start=None):
  pc=self.region['entry']+method*4 if start is None else start;stack=[];seen=collections.Counter()
  if method==0:self.ram[0x7144]=0
  for step in range(5000):
   if pc not in self.nodes:raise AssertionError(('Native node missing',self.region['region'],hex(pc)))
   n=self.nodes[pc];op=n['opcode'];p=n['parameters'];self.path.append(pc);pc=n['next'];seen[(n['address'],bytes(self.ram[0x500:0x510]),bytes(self.ram[0x7138:0x713c]))]+=1
   if seen[(n['address'],bytes(self.ram[0x500:0x510]),bytes(self.ram[0x7138:0x713c]))]>8:return self.output
   v=[self.value(x)for x in p]
   if op==0:return self.output
   elif op==1:pc=self.target(p[0])
   elif op==2:stack.append(pc);pc=self.target(p[0])
   elif op==3:
    if p[0]['type']&128:
     a=self.target(p[0]);b=self.target(p[1]);i=0
     while i<256 and self.read(a+i)==self.read(b+i)and self.read(a+i)!=181:i+=1
     self.compare(self.read(a+i),self.read(b+i))
    else:self.compare(v[0],v[1])
   elif op in(4,5,6,7):
    result=(v[0]+v[1])if op==4 else v[1]-v[0]if op==5 else v[0]//(v[1]&255)if op==6 and(v[1]&255)else 65535 if op==6 else (v[0]&255)*(v[1]&255);self.set(p[2],result&65535)
   elif op==8:self.random=True;self.set(p[1],min(v[0],randomValue))
   elif op==9:
    if p[0]['type']&128:
     a=self.target(p[0]);b=self.target(p[1]);i=0
     while i<256:
      value=self.read(a+i);self.ram[b+i]=value;i+=1
      if value==181:break
    else:self.set(p[1],v[0])
   elif op in(15,16,21,49,51,58,60,61):pass
   elif op==12:
    self.ram[0x88]=(v[0]-1)&255;self.ram[0x89]=min(randomValue,2)if v[1]>=128 else v[1];self.ram[0x87]=(v[2]-1)&255;self.ram[0x8d]=self.ram[0x89]|128
   elif op==13:
    if self.ram[0x89]:self.ram[0x89]-=1
    self.ram[0x8d]=self.ram[0x89]|128
   elif op==14:
    if v[0]<128:self.ram[0x87]=(v[0]-1)&255;self.ram[0x89]=0
    elif self.ram[0x87]<128:self.ram[0x87]=255;self.ram[0x8d]=0
   elif op==28:
    for i in range(12,16):self.ram[0x6001+117*i]=0
    for i in range(12,32):self.ram[0x6ccd+22*i]=0
   elif op in(17,18):
    text=p[0].get('text','')
    if not text and'address'in p[0]:
     at=p[0]['address'];out=[]
     for i in range(2048):
      b=self.read(at+i)
      if b==181:break
      out.append(chr(b)if 32<=b<127 else'\n'if b==182 else'')
     text=''.join(out)
    if text.strip():
     self.output.append(dict(kind='text',text=text.strip(),address=n['address'],random=self.random))
     if stopText:return self.output
   elif op==19:
    if not stack:return self.output
    pc=stack.pop()
   elif op==20:
    self.compare(v[0],v[1])
    if self.eq:self.compare(v[2],v[3])
   elif 22<=op<=27:
    yes=self.eq if op==22 else not self.eq if op==23 else not self.ge if op==24 else self.ge and not self.eq if op==25 else not self.ge or self.eq if op==26 else self.ge
    if not yes:pc=n['skipNext']
   elif op in(10,11,29,30,34,35,50,52,54,59):self.nativeHandler(n,randomValue)
   elif op==31:self.set(p[1],self.target(p[0]))
   elif op==40:self.output.append(dict(kind='resourceChange',address=n['address'],values=v));return self.output
   elif op==44:self.output.append(dict(kind='nativeConversation',address=n['address'],parameters=p));return self.output
   elif op==46:self.output.append(dict(kind='hazard',address=n['address'],values=v));return self.output
   elif op==57:self.output.append(dict(kind='partyChoice',address=n['address'],parameters=p));return self.output
   elif op==41:self.output.append(dict(kind='nativeConversation',address=n['address'],parameters=p));return self.output
   elif op==32:self.output.append(dict(kind='region',target=v[0],address=n['address']));return self.output
   elif op==33:
    if v[0]<128:self.ram[0x6c]=v[0]
   elif op==36:self.output.append(dict(kind='battle',address=n['address'],random=self.random));return self.output
   elif op in(37,38):
    if v[0]<v[1]:
     if op==38:stack.append(pc)
     pc=self.target(p[2+v[0]])
   elif op==39:self.output.append(dict(kind='nativeLoot',values=v,address=n['address']));return self.output
   elif op==42:self.set(p[2],self.read((self.target(p[0])+v[1])&65535))
   elif op==43:self.output.append(dict(kind='choice',options=[x.get('text','')for x in p[2:]],address=n['address']));return self.output
   elif op==45:
    target=self.target(p[0])
    if target==0x8018:self.nativeCell()
    elif target in(0x801e,0x802d):self.output.append(dict(kind='nativeTravel',target=target,address=n['address']));return self.output
    elif target in(0xc003,0xc00f,0xc01e,0xc012,0xc015,0xc018,0xc01b):pass
    else:self.unsupported[f'native-{target:04x}']+=1;return self.output
   elif op in(47,48):
    result=(v[0]&v[1]if op==47 else v[0]|v[1])&255;self.set(p[2],result);self.eq=result==0;self.ge=(p[1]['sourceAddress']&255)+p[1]['endAddress']-p[1]['sourceAddress']>=256
   elif op==53:
    at=(self.target(p[1])+v[2])&65535;self.set(dict(type=p[2]['type'],address=at),v[0])
   elif op==55:
    if v[0]<128:self.ram[0x6d]=v[0]
    if v[1]<128:self.ram[0x70]=v[1]
    # The third native environment argument is read and discarded.
   elif op==56:return self.output
   else:self.unsupported[str(op)]+=1;return self.output
  raise AssertionError(('Native script bound',self.region['region'],hex(pc)))
def main():
 ram=(F/'native-session-1/phlan-first-transition.ram.bin').read_bytes();sram=(F/'native-session-1/phlan-first-transition.sram.bin').read_bytes();rows=[];inputs=[];unknown=collections.Counter();queries=0
 for region in range(30):
  if regions[region].get('nonScript'):continue
  for y in range(16):
   for x in range(16):
    for face in range(4):
     for method in(0,1,3):
      model=Model(region,ram,sram);model.ram[0x6c]=region if region in layouts else 0;model.ram[0x600:0x603]=bytes([x,y,face]);model.ram[0x7612:0x7632]=bytes(32);model.ram[0x7152]=1 if method==3 else 0;model.nativeCell()
      try:result=model.run(method)
      except Exception as e:unknown[str(e)]+=1;continue
      unknown.update(model.unsupported);queries+=1;inputs.append((region,x,y,face,method,result[0]["kind"]if result else "none",result[0]["address"]if result else -1,model.ram[0x7144]))
      if result:rows.append(dict(region=region,x=x,y=y,facing=face,method=method,result=result,path=model.path))
 out=F/'native-events-research';out.mkdir(exist_ok=True);
 (out/'model-inputs.tsv').write_text('\n'.join('\t'.join(map(str,row))for row in inputs)+'\n')
 if collect:(out/'native-helper-vectors/catalog.json').write_text(json.dumps(nativeVectors,indent=2)+'\n')
 (out/'catalog.json').write_text(json.dumps(dict(queries=queries,rows=rows),indent=2)+'\n');(out/'model-audit.json').write_text(json.dumps(dict(queries=queries,rows=len(rows),unresolved=dict(unknown),researchOnly=True,gameMemoryWrites=0,deviceInputs=0),indent=2)+'\n');print(json.dumps(dict(queries=queries,rows=len(rows),unresolved=dict(unknown))))
if __name__=='__main__':main()
