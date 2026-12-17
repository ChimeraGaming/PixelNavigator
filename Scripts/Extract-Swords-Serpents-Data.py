"""Reproduce original item, spell, lock, encounter and claim tables from the cartridge."""
from pathlib import Path
import json,hashlib
ROOT=Path(__file__).resolve().parents[1];F=ROOT/'build/swords-serpents-nes-053';rom=next(F.glob('*.nes')).read_bytes();assert hashlib.sha256(rom).hexdigest()=='99f939e6f62a4b89cff8449dc68e8b2861bdc3e7edfab2dd47fc23b2e8547fbb';prg=rom[16:];b6=prg[6*16384:7*16384];fixed=prg[7*16384:];b3=prg[3*16384:4*16384]
items=[];spells=[];locks=[]
for i in range(61):
 r=b6[i*22:(i+1)*22];items.append(dict(id=i,name=r[:12].decode('ascii').strip(),bytes=list(r)))
for i in range(16):
 r=b6[0x53e+i*21:0x53e+(i+1)*21];spells.append(dict(id=i,name=r[:12].decode('ascii').strip(),bytes=list(r)))
p=0x21ad
while b6[p]!=255:
 level,x,y,face,flag=b6[p:p+5];locks.append(dict(level=level,x=x,y=y,facing=face,flagAddress=0x2a0+flag,required=255));p+=5
assert len(locks)==15
levels=[]
for level in range(16):
 ptr=int.from_bytes(fixed[0x24f2+2*level:0x24f4+2*level],'little');count=b3[ptr-0x8000];enemies=[]
 for i in range(count):
  r=b3[ptr-0x8000+1+i*16:ptr-0x8000+17+i*16];enemies.append(dict(id=i,model=(r[0]&15)*2,palette=r[0]>>4,hp=r[4],bytes=list(r)))
 levels.append(dict(level=level,pointer=ptr,enemies=enemies))
assert sum(len(x['enemies'])for x in levels)==83
claims=[];p=0x3a7e
while b3[p]!=255:
 level,xy=b3[p:p+2];index=len(claims);counter=index&255;claims.append(dict(index=index,level=level,x=xy>>4,y=xy&15,address=0x2a9+(counter>>3),mask=1<<(counter&7),nativeCounter=counter));p+=2
assert len(claims)==259
outputs={'native-item-lock-source.json':dict(itemRecords=items,spellRecords=spells,lockedDoors=locks),'native-enemy-source.json':dict(levels=levels),'native-claim-source.json':dict(rows=claims,sourceBank=3,sourceAddress=0xba7e,counterBits=8)}
for name,data in outputs.items():
 path=F/name
 if path.exists():assert json.loads(path.read_text())==data,('Original data changed',name)
 path.write_text(json.dumps(data,indent=2)+'\n')
print(json.dumps(dict(items=len(items),spells=len(spells),locks=len(locks),encounters=83,claimPoints=len(claims),sourceRomSha256=hashlib.sha256(rom).hexdigest())))
