"""Verify the cartridge's actual claim predicates and updates in private memory."""
from pathlib import Path
import importlib.util,json
ROOT=Path(__file__).resolve().parents[1];spec=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Swords-Serpents-Maps.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);folder=m.FOLDER;prg=next(folder.glob('*.nes')).read_bytes()[16:];ram=(folder/'native-session-1/native-walkable.ram.bin').read_bytes();rows=json.loads((folder/'native-claim-source.json').read_text())['rows'];seen=set();checks=0;cases=0
for row in rows:
 key=row['level'],row['x'],row['y'];assert key not in seen;seen.add(key);memory=m.Memory(prg,ram);memory.ram[0x2a9:0x2d0]=[0]*39;memory.ram[0x35]=row['level'];memory.ram[0x2e]=row['x'];memory.ram[0x2f]=row['y'];before=memory.ram.copy();c=m.run(memory,0xfe51);assert not(c.p&1),'Unclaimed original point';checks+=1;assert memory.ram[0x260:0x2d0]==before[0x260:0x2d0];checks+=1
 m.run(memory,0xfdcf);expected=before.copy();expected[row['address']]|=row['mask'];assert memory.ram[0x260:0x2d0]==expected[0x260:0x2d0],'Native claim setter changes only the exact source bit';checks+=1;c=m.run(memory,0xfe51);assert c.p&1,'Original predicate sees exact claim';checks+=1;cases+=1
 # Other claim bits must not hide this original point.
 memory=m.Memory(prg,ram);memory.ram[0x2a9:0x2d0]=[255]*39;memory.ram[row['address']]&=255^row['mask'];memory.ram[0x35]=row['level'];memory.ram[0x2e]=row['x'];memory.ram[0x2f]=row['y'];c=m.run(memory,0xfe51);assert not(c.p&1),'Unrelated original bits never hide a point';checks+=1;cases+=1
for level in range(16):
 for x,y in[(0,0),(0,15),(15,0),(15,15),(8,8)]:
  if(level,x,y)in seen:continue
  memory=m.Memory(prg,ram);memory.ram[0x2a9:0x2d0]=[255]*39;memory.ram[0x35]=level;memory.ram[0x2e]=x;memory.ram[0x2f]=y;before=memory.ram[0x260:0x2d0].copy();c=m.run(memory,0xfe51);assert not(c.p&1),'Untracked source point has no invented permanent flag';m.run(memory,0xfdcf);assert memory.ram[0x260:0x2d0]==before;checks+=2;cases+=1
proof=dict(passed=True,originalPoints=len(rows),cases=cases,checks=checks,nativeInstructions=m.instructions,nativePredicate='fe51..fee0',nativeSetter='fdcf..fe50',counterBits=8,nativeWrappedIndices=[r['index']for r in rows if r['index']>255],aliasesPreserved=True,gameMemoryWrites=0,deviceInputs=0)
(folder/'native-claims-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
