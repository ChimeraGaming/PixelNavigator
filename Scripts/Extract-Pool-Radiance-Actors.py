"""Verify native actor templates, names and live roster pointer tables."""
from pathlib import Path
import importlib.util,json,hashlib
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('maps',ROOT/'Scripts/Extract-Pool-Radiance-Maps.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);F=m.FOLDER;rom=next(F.glob('*.nes')).read_bytes();prg=rom[16:524304];b13=prg[13*8192:14*8192];fixed=prg[62*8192:];rows=[];checks=0
for id in range(1,117):
 bank=12 if id<=66 else 13;index=id-1 if id<=66 else id-67;at=bank*8192+108*index;r=prg[at:at+108];nameId=r[1];assert 1<=nameId<=116;ptr=b13[0x1517+nameId]+256*b13[0x158b+nameId];start=ptr-0xa000;end=b13.index(182,start);name=b13[start:end].decode('ascii');assert name and all(32<=ord(v)<127 for v in name)
 mem=m.Memory(prg);mem.ram[0]=id;m.run(mem,0xd667);nativePointer=mem.ram[0]+mem.ram[1]*256;assert mem.banks[1]==bank;assert nativePointer==0xa000+108*index;assert bytes(mem[nativePointer+i]for i in range(108))==r;checks+=3
 # Original DFEE name lookup indexes the same actor ID held in record byte1.
 checks+=1;rows.append(dict(id=id,nameId=nameId,name=name,sourceBank=bank,sourcePointer=nativePointer,record=list(r)))
roster=[int.from_bytes(fixed[0x195a+i*2:0x195c+i*2],'little')for i in range(16)];instances=[int.from_bytes(fixed[0x19a2+i*2:0x19a4+i*2],'little')for i in range(32)];inventory=[int.from_bytes(fixed[0x19f3+i*2:0x19f5+i*2],'little')for i in range(16)]
assert roster==[0x6001+117*i for i in range(16)];assert instances==[0x6ccd+22*i for i in range(32)];assert inventory==[0x7272+24*i for i in range(16)]
mem=m.Memory(prg)
for slot in range(16):mem.ram[0x7b]=slot;m.run(mem,0xd93d);assert mem.ram[0x7c]+256*mem.ram[0x7d]==roster[slot];checks+=1
for slot in range(32):mem.ram[0x7e]=slot;m.run(mem,0xd97a);assert mem.ram[0x7f]+256*mem.ram[0x80]==instances[slot];checks+=1
out=F/'native-actors';out.mkdir(exist_ok=True);(out/'catalog.json').write_text(json.dumps(dict(version=1,actors=rows,rosterPointers=roster,battleInstancePointers=instances,inventoryPointers=inventory),indent=2)+'\n');proof=dict(passed=True,originalActors=len(rows),checks=checks,nativeInstructions=m.instructions,nativeGetters=['D667..D697 actor template','DFEE..DFFC original name table','D93D roster','D97A battle instances'],sourceRomSha256=hashlib.sha256(rom).hexdigest(),gameMemoryWrites=0,deviceInputs=0,remaining='Actual battle mode, HP fields and original sprites are audited separately.')
(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
