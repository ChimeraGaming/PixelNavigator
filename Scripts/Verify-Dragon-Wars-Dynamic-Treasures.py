"""Prove both original reclaimed-inventory treasure lists and their native flags."""
from pathlib import Path
import importlib.util,json
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
f=n.FOLDER/'private-fixtures';m=n.Memory(bank=6,ram=(f/'battle.ram.bin').read_bytes(),sram=(f/'battle.sram.bin').read_bytes());m.ram[12]=6;m.ram[13]=m.ram[14]=0;m.ram[0x6af4:0x6b14]=[0]*32
for i in range(7):
 at=0x6100+i*96;m.ram[at+7:at+9]=[10+i,0];m.ram[at+0x28:at+0x40]=[255]*24;m.ram[at+0x28:at+0x30]=[108,0,176,0,176,0,137,0]
def ret(c,m):c.pc=(c.stPopWord()+1)&65535
def bankCall(c,m):
 if c.a==0xce:ret(c,m)
 else:c.step()
cpu,steps=n.run(m,0xb7f9,hooks={0xee59:bankCall,0xed7f:ret,0xed95:ret,0xf5ef:ret,0xf7fa:ret});count=checks=0;records=[]
for group,ptr in ((93,0x6a40),(94,0x6aa8)):
 mm=m.copy();mm.banks=[2,3];mm.ram[12]=1;mm.ram[0xbb]=group;cpu,add=n.run(mm,0xad30);steps+=add;pending=[mm.ram[0x6010+i*4:0x6014+i*4]for i in range(mm.ram[0x6008])];assert pending and any(r[0]==108 for r in pending)and any(r[0]==176 for r in pending)and any(r[0]==137 for r in pending);checks+=4
 rows=[];cursor=ptr
 while m.ram[cursor]!=255:
  id=m.ram[cursor];cursor+=1
  if id==236:lo,hi,flag=m.ram[cursor:cursor+3];cursor+=3;flags=[flag]
  elif id in(176,177,137):nflags=m.ram[cursor];cursor+=1;flags=m.ram[cursor:cursor+nflags];cursor+=nflags
  else:flags=[m.ram[cursor]];cursor+=1
  for flag in flags:
   mm.ram[0xbb]=group;cpu,add=n.run(mm,0xd073,a=flag);steps+=add;assert mm.ram[0x6af4+flag//8]&(1<<(flag&7));checks+=1;count+=1
  rows.append(dict(item=id,flags=flags))
 mm.ram[0xbb]=group;cpu,add=n.run(mm,0xad30);steps+=add;assert mm.ram[0x6008]==0 and mm.ram[0x600]&1;checks+=2;records.append(dict(group=group,ramPointer=ptr,originalPending=pending,rows=rows))
proof=dict(passed=True,dynamicGroups=2,checks=checks,individualClaims=count,nativeInstructions=steps,source='Original B7F9 reclaimed party inventory producer; AD30 native pending list; D073 actual collection flags. Both original SRAM lists, not invented item locations.',privateFixtureOnly=True,liveWrites=0,records=records);(n.FOLDER/'native-events/dynamic-treasure-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:v for k,v in proof.items()if k!='records'}))
