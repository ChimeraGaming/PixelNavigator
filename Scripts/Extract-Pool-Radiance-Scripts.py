"""Catalogue the original regional bytecode, typed values and native opcode targets."""
from pathlib import Path
import json,collections,hashlib
ROOT=Path(__file__).resolve().parents[1];F=ROOT/'build/pool-radiance-nes-053';rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:16+524288];fixed=prg[63*8192:];engine=prg[59*8192:60*8192];translate=list(fixed[0x1bd6:0x1c16]);argcounts=list(fixed[0x1043:0x107f])+[1,0];handlers=[engine[0xec1+i]+256*engine[0xeff+i]for i in range(62)];rows=[];errors=[];totals=collections.Counter()
def main():
 for region in range(30):
  logical=fixed[0x134b+region];physical=translate[logical];high=engine[0xea3+region];data=prg[physical*8192:(physical+1)*8192]+prg[translate[logical+1]*8192:(translate[logical+1]+1)*8192]
  if high<0x80 or high>=0xc0:rows.append(dict(region=region,entry=high*256,logicalBank=logical,nonScript=True));continue
  nodes={};pending=[high*256+i*4 for i in range(5)];bad=[]
  def byte(at):
   assert 0x8000<=at<0xc000,('regional address',hex(at));return data[at-0x8000]
  def value(at):
   start=at;t=byte(at);at+=1
   if t==0:v=byte(at);at+=1;result=dict(type=t,value=v)
   elif t==2:v=byte(at)+256*byte(at+1);at+=2;result=dict(type=t,value=v)
   elif t in(1,3)or t&128 and t!=128:v=byte(at)+256*byte(at+1);at+=2;result=dict(type=t,address=v)
   elif t==128:
    raw=[]
    while byte(at)!=181:raw.append(byte(at));at+=1;assert len(raw)<2048
    at+=1;result=dict(type=t,textBytes=raw,text=''.join(chr(v)if 32<=v<127 else'\n'if v==182 else ''for v in raw))
   else:raise AssertionError(('native value type',hex(start),t))
   result['sourceAddress']=start;result['endAddress']=at
   return result,at
  def literal(v):
   if 'value'in v:return v['value']
   if v.get('type')==1 and 0x8000<=v['address']<0xc000:return byte(v['address'])
   return None
  def instruction(at):
   start=at;op=byte(at);at+=1;assert op<62,('native opcode',hex(start),op);params=[]
   if op in(21,37,38,43):
    for i in range(3 if op==21 else 2):v,at=value(at);params.append(v)
    count=literal(params[-1]);assert count is not None and count<32,('variable parameter count',hex(start),count)
    for i in range(count):v,at=value(at);params.append(v)
   else:
    for i in range(argcounts[op]):v,at=value(at);params.append(v)
   return dict(address=start,opcode=op,handler=handlers[op],parameters=params,next=at)
  while pending:
   at=pending.pop()
   if at in nodes:continue
   try:
    n=instruction(at);nodes[at]=n;op=n['opcode'];totals[op]+=1
    if op in(1,2):
     target=n['parameters'][0].get('address');assert target and 0x8000<=target<0xc000,('dynamic target',hex(at),n['parameters']);pending.append(target)
     if op==2:pending.append(n['next'])
    elif op in(37,38):
     for v in n['parameters'][2:]:
      target=v.get('address')
      if target and 0x8000<=target<0xc000:pending.append(target)
     pending.append(n['next'])
    elif op in(0,19,32,56):pass
    elif op in range(22,28):
     pending.append(n['next']);skip=instruction(n['next']);pending.append(skip['next']);n['skipNext']=skip['next']
    else:pending.append(n['next'])
   except(Exception)as e:bad.append(dict(address=at,error=str(e)))
   assert len(nodes)<7000
  out=dict(region=region,entry=high*256,logicalBank=logical,physicalBank=physical,entryMethods=[high*256+i*4 for i in range(5)],nodes=[nodes[k]for k in sorted(nodes)],unresolved=bad);rows.append(out);errors.extend(dict(region=region,**x)for x in bad)
 out=F/'native-scripts';out.mkdir(exist_ok=True);(out/'catalog.json').write_text(json.dumps(dict(version=1,regions=rows,opcodeArgumentCounts=argcounts,opcodeHandlers=handlers),indent=2)+'\n');(out/'extraction-audit.json').write_text(json.dumps(dict(complete=not errors,sourceRomSha256=hashlib.sha256(rom).hexdigest(),regions=len(rows),nativeOpcodeCounts=dict(totals),nodes=sum(len(x.get('nodes',[]))for x in rows),unresolved=errors,nativeSources=['F23F bytecode runner','F26C typed native value reader','F043 native skip argument counts','8EA3 regional entry table','F34B regional logical bank table','8EC1 and 8EFF opcode vectors']),indent=2)+'\n');print(json.dumps(dict(regions=len(rows),nodes=sum(len(x.get('nodes',[]))for x in rows),unresolved=len(errors),firstErrors=errors[:12])))
if __name__=='__main__':main()
