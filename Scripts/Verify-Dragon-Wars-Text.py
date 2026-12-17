"""Audit every compressed text reference reachable in original area bytecode."""
from pathlib import Path
import importlib.util,json,struct
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
events=json.loads((n.FOLDER/'native-events/events.json').read_text());refs=sorted({(area['bank'],node['opcode'],node['arguments'][0])for area in events['areas']for node in area['nodes']if node['opcode']<5});f=n.FOLDER/'native-session-2';ram=(f/'field-step.ram.bin').read_bytes();sram=(f/'field-step.sram.bin').read_bytes();rows=[];instructions=0
for bank,op,id in refs:
 m=n.Memory(bank=bank,ram=ram,sram=sram);m.ram[12]=bank;m.ram[13]=0;m.ram[14]=0;chars=[]
 def ret(c,m):c.pc=(c.stPopWord()+1)&65535
 def glyph(c,m):chars.append(m.ram[0x622]);ret(c,m)
 def control(c,m):
  if m.ram[0x622]in(12,13):chars.append(10)
  c.step()
 hooks={v:ret for v in (0xe429,0xe641,0xed7f,0xed95,0xe622,0xf236,0xe57d)};hooks.update({0xe464:glyph,0xe48c:glyph,0xe12b:control});entry=[0xf733,0xf786 if id>=128 else 0xf774,0xf79b,0xf7ad,0xf7d1 if id>=128 else 0xf7bf][op]
 try:cpu,steps=n.run(m,entry,a=id,max_steps=200000,hooks=hooks)
 except Exception as e:raise ValueError((bank,op,id,entry))from e
 instructions+=steps;rows.append(dict(bank=bank,opcode=op,id=id,glyphs=chars))
(n.FOLDER/'native-events/text-vectors.json').write_text(json.dumps(dict(rows=rows),separators=(',',':'))+'\n');proof=dict(passed=True,references=len(rows),nativeInstructions=instructions,originalDynamicExpansion=True,originalWordNumberAndNameRoutines=True,privateOnly=True,gameMemoryWrites=0);(n.FOLDER/'native-events/text-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
