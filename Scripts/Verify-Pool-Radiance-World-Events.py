"""Compare wilderness event positions and quest conditions with the 6502 handlers."""
from pathlib import Path
import json,collections
ROOT=Path(__file__).resolve().parents[1];source=(ROOT/'Scripts/Verify-Pool-Radiance-Event-Control.py').read_text().split('for region in range(30):')[0];scope={'__file__':str(ROOT/'Scripts/Verify-Pool-Radiance-Event-Control.py')};exec(compile(source,'world-native-control','exec'),scope);model=scope['model'];native=scope['native'];F=model.F;ram=scope['ram'];sram=scope['sram'];cases=checks=0;fail=[];inputs=[];events=collections.Counter();flags=[0x76c7,0x76c8,0x76c6,0x76bb,0x76c9,0x76c5]
for mask in(0,63):
 for region in(25,26,27):
  for y in range(45):
   for x in range(48):
    for face in range(4):
     sim=model.Model(region,ram,sram);sim.ram[0x75d5]=x;sim.ram[0x75d6]=y;sim.ram[0x605]=face*2;sim.ram[0x606]=x;sim.ram[0x607]=y;sim.ram[0x7612:0x7632]=bytes(32)
     for i,flag in enumerate(flags):sim.ram[flag]=(128 if i==3 else 254)if mask&(1<<i)else 0
     try:
      expected,mem=native(region,1,sim);actual=sim.run(1);a=[(r['kind'],r['address'])for r in actual[:1]];b=[(r['kind'],r['address'])for r in expected];assert a==b,(a,b);checks+=1;events.update(a);inputs.append([region,x,y,face,mask,actual[0]['kind']if actual else'none',actual[0]['address']if actual else-1])
     except Exception as e:fail.append(dict(region=region,x=x,y=y,facing=face,mask=mask,error=str(e)))
     cases+=1
    if len(fail)>8:break
   if len(fail)>8:break
  (F/'native-events-research/world-control-progress.json').write_text(json.dumps(dict(mask=mask,region=region,cases=cases,checks=checks,failures=fail),indent=2)+'\n')
  if fail:break
 if fail:break
proof=dict(passed=not fail,cases=cases,checks=checks,nativeInstructions=scope['instructions'],worldWidth=48,worldHeight=45,facings=[0,1,2,3],questMasks=[0,63],originalWorldDirection='RAM0605 is the original direction times2, not terrain.',failures=fail,gameMemoryWrites=0,deviceInputs=0);(F/'native-events-research/world-control-native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');(F/'native-events-research/world-model-inputs.tsv').write_text('\n'.join('\t'.join(map(str,x))for x in inputs)+'\n');print(json.dumps(proof))
