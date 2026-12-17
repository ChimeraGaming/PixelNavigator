"""Verify CrystalKey's native party prerequisite and reward branch privately."""
from pathlib import Path
import json,sys,importlib.util
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('lifetime',Path(__file__).with_name('Verify-Bards-Tale-Reward-Lifetime.py'));mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
def main():
 d=ROOT/'build/bards-tale-nes-053';rom=(d/"rom/Bard's Tale, The (USA).nes").read_bytes()[16:];ram=(d/'native-session3/field-step2.ram.bin').read_bytes();sram=(d/'native-session3/field-step2.sram.bin').read_bytes();source=json.loads((d/'native-unique-item-proof.json').read_text());events=json.loads((d/'native-events.json').read_text());event=[e for e in events[8]['events'] if (e['type']&127)==14];assert event==[dict(y=9,x=7,type=14,param=16)];checks=0;cases=[]
 for count in range(1,7):
  for owner in range(-1,count):
   for consent in [0,1]:
    n=mod.Native(rom,ram,sram);n.select(5);n.m[0x202]=8;n.m[0x5c]=count
    for base in [0x6a9b,0x6ac6,0x6af1,0x6b1c,0x6b47,0x6b72]:n.m[base+0x23:base+0x2b]=[0]*8
    if owner>=0:n.m[0x6a9b+43*owner+0x23+7]=55
    n.cpu.pc=0x98f5;steps=0
    while n.cpu.pc not in [0xd5b5,0xdb8f]:
     assert n.cpu.pc>=0x8000 and steps<5000
     if n.cpu.pc in [0xd54b,0xe7b8,0xe82c,0xecd2]:
      if n.cpu.pc==0xe82c:n.m[0x61]=consent
      n.cpu.pc=(n.cpu.stPopWord()+1)&65535
     else:n.cpu.step()
     steps+=1
    allowed=owner>=0 and consent==0;assert (n.cpu.pc==0xd5b5)==allowed;assert n.m[0x2a7]==(54 if allowed else 0);checks+=2
    cases.append(dict(party=count,eyeOwner=owner,consent=consent==0,eligible=allowed,nativeInstructions=steps))
 source['sourceLocations'].append(dict(level=8,x=7,y=9,eventType=14,itemId=54,eventNibblesClearBeforeReward=False,prerequisiteItemId=55,nativeHandler='bank5:0x98f5..0x99f8',nativePrerequisite='Party inventory scan0x99a2..0x99b8 checks rawCrystalEye55, then consent0 required to begin fixed reward battle'))
 source['sourceLocations'].sort(key=lambda row:row['level']);source['sourceRevision']=2;source['additionalPrerequisiteProof']='crystal-key-prerequisite-proof.json';(d/'native-reward-source-r2.json').write_text(json.dumps(source,indent=2)+'\n')
 (d/'crystal-key-prerequisite-proof.json').write_text(json.dumps(dict(passed=True,checks=checks,cases=cases,uiStubs='Original dialogue/text drawing calls return deterministic private yes/no input. Native reward/prerequisite branch instructions execute unchanged; stop at battle entry or exit.',liveRamWrites=0,deviceInputs=0),indent=2)+'\n');print(json.dumps(dict(passed=True,checks=checks,reward=source['sourceLocations'][-2],sourceRewardCount=len(source['sourceLocations']))))
if __name__=='__main__':main()
