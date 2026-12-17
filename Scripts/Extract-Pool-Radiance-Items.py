"""Extract and verify the native item templates, equipment labels and reward groups."""
from pathlib import Path
import importlib.util,json,hashlib
ROOT=Path(__file__).resolve().parents[1];s=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Pool-Radiance-Maps.py');m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
from py65.devices.mpu6502 import MPU
F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:524304];itemBank=prg[54*8192:55*8192];nameBank=prg[55*8192:56*8192];lootBank=prg[53*8192:54*8192];battle=prg[3*8192:4*8192];items=[];groups=[];checks=instructions=0
for id in range(226):
 r=itemBank[id*23:(id+1)*23];mem=m.Memory(prg);m.run(mem,0xdb1a,a=id);assert bytes(mem.ram[0x71a0:0x71b7])==r;checks+=1
 # Original EC6B equipment-label renderer, with display-only text and frame-wait hooks.
 mem.ram[0x7181]=id;mem.banks[0]=55;mem.ram[0x32]=39;c=MPU(memory=mem,pc=0x9b62);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f];ptr=None
 for i in range(1000):
  if c.pc==0x5ffe:instructions+=i;break
  if c.pc in(0xc9de,0xf7aa):
   if c.pc==0xc9de:ptr=mem.ram[0]+256*mem.ram[1]
   c.pc=(c.stPopWord()+1)&65535
  else:assert c.pc>=0x8000 and mem[c.pc]!=0;c.step()
 else:raise AssertionError('Native item label bound')
 index=nameBank[0x1b78+id];expected=nameBank[0x1c5a+index]+256*nameBank[0x1c7a+index];assert ptr==expected;checks+=1;at=ptr-0x8000;end=nameBank.index(182,at);name=nameBank[at:end].decode('ascii');assert all(32<=ord(ch)<127 for ch in name);mem=m.Memory(prg);mem.banks[0]=49;mem.ram[0x32]=33;mem.ram[0x7181]=id;mem.ram[0x7182]=7;c=MPU(memory=mem,pc=0x8000);c.sp=0xfd;mem.ram[0x1fe:0x200]=[0xfd,0x5f];nativeName=[]
 for i in range(10000):
  if c.pc==0x5ffe:instructions+=i;break
  if c.pc in(0xcaf9,0xcae2,0xf7aa):
   if c.pc==0xcae2:nativeName.append(mem.ram[0x36])
   c.pc=(c.stPopWord()+1)&65535
  else:assert c.pc>=0x8000 and mem[c.pc]!=0;c.step()
 else:raise AssertionError(('Native full item name bound',id))
 names=prg[49*8192:50*8192];expected=[]
 if id:
  for part in reversed(r[:3]):
   if not part:continue
   ptr=names[0x34e+part]+256*names[0x3d6+part];at=ptr-0x8000;end=names.index(13,at);expected+=list(names[at:end])
 assert nativeName==expected,('Original item name components',id,nativeName,expected);checks+=1
 display=''.join(chr(v)if 32<=v<127 else '[icon '+str(v)+']'for v in nativeName)
 items.append(dict(id=id,nativeLabel=name,identifiedName=display,identifiedNameBytes=nativeName,sourcePointer=0xa000+id*23,record=list(r)))
for id in range(1,155):
 ptr=lootBank[0x1860+id]+256*lootBank[0x18fb+id];assert 0xa000<=ptr<0xc000;at=ptr-0xa000;entries=[]
 for i in range(100):
  raw=lootBank[at];at+=1
  if raw==0:break
  if raw==254:charges,item=lootBank[at:at+2];at+=2;assert item<226;entries.append(dict(kind='fixed',itemId=item,charges=charges))
  elif raw==255:group=lootBank[at];at+=1;assert group<42;entries.append(dict(kind='random',nativeGroup=group))
  elif raw==240:index=lootBank[at];at+=1;assert index<7;entries.append(dict(kind='resource',nativeResourceIndex=index,itemId=battle[0x1104+index]))
  else:assert raw<226;entries.append(dict(kind='fixed',itemId=raw))
 else:raise AssertionError(('Native loot length',id))
 mem=m.Memory(prg);mem.banks=[3,53];mem.ram[0x32]=3;mem.ram[0x33]=37;mem.ram[0x7268]=id;m.run(mem,0x9190);assert mem.ram[0xef]+256*mem.ram[0xf0]==ptr;checks+=1;groups.append(dict(id=id,sourcePointer=ptr,sourceBytes=list(lootBank[ptr-0xa000:at]),entries=entries))
random=[]
for id in range(1,42):
 ptr=lootBank[0x165b+id]+256*lootBank[0x1684+id];assert 0xa000<=ptr<0xc000;at=ptr-0xa000;rows=[]
 for i in range(64):
  threshold,target=lootBank[at:at+2];rows.append(dict(threshold=threshold,target=target));at+=2
  if threshold>=100:break
 else:raise AssertionError(('Native random loot bound',id))
 random.append(dict(id=id,sourcePointer=ptr,entries=rows))
for group in groups:
 for entry in group['entries']:
  if'itemId'in entry:entry['nativeLabel']=items[entry['itemId']]['identifiedName']
out=F/'native-items';out.mkdir(exist_ok=True);(out/'catalog.json').write_text(json.dumps(dict(version=1,items=items,rewardGroups=groups,randomTables=random,sourceLogicalBanks=dict(items=38,labels=39,rewards=37)),indent=2)+'\n');proof=dict(passed=True,originalItems=len(items),nativeRewardGroups=len(groups),nativeRandomTables=len(random),checks=checks,nativeInstructions=m.instructions+instructions,nativeSources=['Physical49 8000 full identified name with native icons and modifiers','DB1A original23-byte item loader','EC6B / physical55 9B62 exact equipment label','physical3 9190 original reward pointer getter','physical3 91A6 native reward stream','physical3 90C7 original random reward tables'],sourceRomSha256=hashlib.sha256(rom).hexdigest(),gameMemoryWrites=0,deviceInputs=0,originalFullNameComponents=True,remaining='Native reward grants, random outcomes and independent event claim predicates require separate audit.')
(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof));print(json.dumps([dict(id=i['id'],label=i['nativeLabel'])for i in items[140:161]]))
