"""Decode every original Dragon Wars area event and native bytecode branch."""
from pathlib import Path
import importlib.util,struct,json,collections
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
def word(b,a):return b[a]|b[a+1]<<8
ARITY=[1,1,1,1,1,2,2,2,0,2,1,1,1,0,0,1,1,1,2,0,0,0,2,2,2,1,1,2,0,0,2,0,2,0,0,2,2,0,4,-1,-1,4,-1,1,0,4,1,1,1,0,0,0,1,0,0,1,1,2,0,1,0,2,0,1,1,1,1,1,1,2,1,0,0,0,0,1,1,1,-1,-1,-1,1,0,1,0,0,2,2,0,0,0,1,0,1,2,0,1,0,8,2,0,2,1,1,0,1,1,1,0,0,0,1,0,0,0,0]
assert len(ARITY)==116
allareas=[];globalnodes={};freq=collections.Counter()
for area in range(32):
 bank=10 if area<15 else 11;index=area if area<15 else area-15;p=n.PRG[bank*16384:(bank+1)*16384]
 def at(a):
  assert 0x8000<=a<0xc000,(area,hex(a));return p[a-0x8000]
 def w(a):return at(a)|at(a+1)<<8
 cursor=w(0x8000+index*2);entries=[]
 for z in range(1000):
  if at(cursor)==255:break
  x,y,v=[at(cursor+i)for i in range(3)];pointer=cursor;cursor+=3;assert v>>4<=4
  triggers=[]
  for i in range(v&15):
   t,a,lo,hi=[at(cursor+j)for j in range(4)];cursor+=4;triggers.append(dict(type=t,argument=a,script=lo|hi<<8))
  entries.append(dict(address=pointer,x=x,y=y,facing=v>>4,triggers=triggers))
 else:raise ValueError('Original event count')
 nodes={};pending=[t['script']for e in entries for t in e['triggers']]
 while pending:
  pc=pending.pop()
  if pc in nodes:continue
  op=at(pc);assert op<116 or op==255,(area,hex(pc),op)
  if op==255:nodes[pc]=dict(address=pc,opcode=op,arguments=[],next=pc+1,branches=[]);continue
  length=ARITY[op]
  if op==39:length=5
  if op==40:length=9
  if op in (42,78,79,80):
   count=at(pc+1);assert 1<=count<=4,(area,hex(pc),count);length=1+3*count+6
  args=[at(pc+1+i)for i in range(length)];next=pc+1+length;branches=[]
  if op in (5,6,7,9):branches=[args[0]|args[1]<<8]
  if op in (39,40):branches=[args[i]|args[i+1]<<8 for i in range(1,len(args),2)]
  if op in (42,78,79,80):branches=[args[i]|args[i+1]<<8 for i in range(len(args)-6,len(args),2)]
  flow=branches+([]if op in (8,9,39,40,42,78,79,80)else[next]);
  assert all(0x8000<=v<0xc000 for v in flow),(area,hex(pc),op,args,[hex(v)for v in flow]);pending+=flow
  nodes[pc]=dict(address=pc,opcode=op,arguments=args,next=next,branches=branches);freq[op]+=1
 for k,v in nodes.items():
  key=f'{bank}:{k}';assert key not in globalnodes or globalnodes[key]==v;globalnodes[key]=v
 allareas.append(dict(id=area,bank=bank,events=entries,nodes=list(nodes.values())))
 print('area',area,'events',len(entries),'triggers',sum(len(e['triggers'])for e in entries),'nodes',len(nodes))
out=n.FOLDER/'native-events';out.mkdir(exist_ok=True);(out/'events.json').write_text(json.dumps(dict(areas=allareas,arity=ARITY),indent=2)+'\n');(out/'opcode-frequency.json').write_text(json.dumps(dict(sorted(freq.items())),indent=2)+'\n');print('Unique nodes',len(globalnodes),'ops',dict(sorted(freq.items())))
