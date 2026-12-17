"""Verify the cartridge's unique-item inventory predicate in an isolated 6502 VM."""
from pathlib import Path
import sys,json,struct,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU

def main():
 d=ROOT/'build/bards-tale-nes-053';rom=(d/"rom/Bard's Tale, The (USA).nes").read_bytes()[16:];bank=rom[0xc000:0x10000];fixed=rom[-0x4000:];ids=list(bank[0x1a36:0x1a3c]);party=list(struct.unpack_from('<6H',fixed,0x3785));names=rom[0x8000:0xc000];table=struct.unpack_from('<H',names,0x1a)[0];checks=0;out=[]
 for item in ids:
  ptr=struct.unpack_from('<H',names,table-0x8000+item*2)[0]-0x8000;end=names.index(1,ptr);raw=names[ptr:end];label=''.join(chr(v-0x9a+65) if 0x9a<=v<=0xb3 else chr(v-0xb4+97) if 0xb4<=v<=0xcd else '.' if v==0xce else ' ' if v==0x80 else '?' for v in raw);assert '?' not in label
  for count in range(1,7):
   for owner in range(-1,count):
    m=[0]*65536;m[0x8000:0xc000]=bank;m[0xc000:]=fixed;m[0x5c]=count;m[0x2a7]=item
    if owner>=0:m[party[owner]+0x23+7]=item
    before=m.copy();cpu=MPU(memory=m,pc=0x98d6);n=0
    while cpu.pc!=0x99f4:
     assert cpu.pc>=0x8000 and n<10000;cpu.step();n+=1
    inventory=[m[p+0x23:p+0x2b] for p in party[:count]];expected=1
    assert sum(slots.count(item) for slots in inventory)==expected
    if owner<0:assert m[party[0]+0x23]==item
    else:assert all(m[p+0x23:p+0x2b]==before[p+0x23:p+0x2b] for p in party[:count])
    checks+=1
  out.append(dict(id=item,nativeName=label,rawNameTiles=raw.hex(),namePointer=hex(ptr+0x8000)))
 events=json.loads((d/'native-events.json').read_text());grants={17:88,27:55,28:58,32:57,34:56};locations=[]
 for level in events:
  for e in level['events']:
   if (e['type']&127) in grants:locations.append(dict(level=level['level'],x=e['x'],y=e['y'],eventType=e['type'],itemId=grants[e['type']&127],eventNibblesClearBeforeReward=bool(e['type']&128)))
 proof=dict(passed=True,checks=checks,nativeGrant='bank3:0x98d6..0x99f4',nativeNameLookup='0xdd23;bank2table0x9c00',uniqueItemIds=ids,partyPointers=[hex(p) for p in party],inventoryOffset='0x23..0x2a',names=out,sourceLocations=locations,scope='Actual native unique-item duplicate predicate verified privately for1..6party members, last inventory slot and absent items. No live RAM writes. High-bit event nibble clearing occurs before combat/dialogue and is NOT certified as an actual claim flag. No item markers deployed yet.')
 (d/'native-unique-item-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(passed=True,checks=checks,names=out,sourceLocations=locations)))
if __name__=='__main__':main()
