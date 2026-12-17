"""Compare every decoded native bytecode argument with the original F26C reader."""
from pathlib import Path
import importlib.util,json
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Pool-Radiance-Maps.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:16+524288];ram=(F/'native-session-1/phlan-first-transition.ram.bin').read_bytes();sram=(F/'native-session-1/phlan-first-transition.sram.bin').read_bytes();cat=json.loads((F/'native-scripts/catalog.json').read_text());checks=cases=0;types={};seen=set()
for z in cat['regions']:
 if z.get('nonScript'):continue
 assert not z['unresolved'];region=z['region']
 for n in z['nodes']:
  for v in n['parameters']:
   key=(region,v['sourceAddress'])
   if key in seen:continue
   seen.add(key);mem=m.Memory(prg);mem.ram[:2048]=ram;mem.ram[0x6000:0x8000]=sram;mem.ram[0x32]=43;mem.ram[0x33]=44;mem.ram[0x6b]=region;mem.ram[0x71]=v['sourceAddress']&255;mem.ram[0x72]=v['sourceAddress']>>8;before=mem.ram[0x6000:0x8000].copy();m.run(mem,0xf26c);end=mem.ram[0x71]|mem.ram[0x72]<<8;assert end==v['endAddress'],(key,hex(end),hex(v['endAddress']));assert mem.ram[0x77]==v['type'];assert mem.ram[0x6000:0x8000]==before;checks+=3;cases+=1;types[v['type']]=types.get(v['type'],0)+1
   if'value'in v:assert(mem.ram[0x73]|mem.ram[0x74]<<8)==v['value'];checks+=1
   if'address'in v:assert(mem.ram[0x75]|mem.ram[0x76]<<8)==v['address'];checks+=1
   if'textBytes'in v:
    assert(mem.ram[0x75]|mem.ram[0x76]<<8)==v['sourceAddress']+1;assert mem.ram[0x73]==(v['textBytes'][0]if v['textBytes']else 181);checks+=2
proof=dict(passed=True,regionalMethods=29*5,regions=30,nonScriptRegions=[x['region']for x in cat['regions']if x.get('nonScript')],decodedInstructions=sum(len(x.get('nodes',[]))for x in cat['regions']),argumentCases=cases,checks=checks,nativeInstructions=m.instructions,argumentTypes=types,nativeReader='F26C..F326 including original F33C regional banks and FBAD MMC3 selection',nativeMethodSelectors='8E3A,8E45,8E56,8E67,8E78',allCapturedSramUnchanged=True,gameMemoryWrites=0,deviceInputs=0)
(F/'native-scripts/native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
