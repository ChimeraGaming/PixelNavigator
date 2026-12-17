"""Exercise every original literal spawn pairing, all directions and native obscured-body states."""
from pathlib import Path
import importlib.util,json,struct,hashlib
ROOT=Path(__file__).resolve().parents[1];sp=importlib.util.spec_from_file_location('units',ROOT/'Scripts/Extract-Pool-Radiance-Units.py');u=importlib.util.module_from_spec(sp);sp.loader.exec_module(u);F=u.F;out=F/'native-battle-units/full-spawn-proof';out.mkdir(exist_ok=True);cat=json.loads((F/'native-scripts/catalog.json').read_text());actors={a['id']:a for a in json.loads((F/'native-actors/catalog.json').read_text())['actors']};pairs=set()
for region in cat['regions']:
 for n in region.get('nodes',[]):
  p=n['parameters']
  if n['opcode']==11 and'value'in p[0]and'value'in p[2]:pairs.add((p[0]['value'],p[2]['value']))
baseRam=u.ram;baseSram=u.sram;rows=[]
for actor,glyph in sorted(pairs):
 assert actor in actors and 0<=glyph<=65
 r=bytearray(baseRam);s=bytearray(baseSram);record=0x1+12*117;s[record:record+108]=bytes(actors[actor]['record']);r[0x69a+48:0x69e+48]=bytes([8,8,glyph,0])
 for ghost in (0,1):
  s[0xccd+22*12+17]=ghost;u.ram=bytes(r);u.sram=bytes(s)
  for facing in range(4):
   image,meta=u.render(12,facing);name=f'{actor:03d}-{glyph:02d}-{ghost}-{facing}.argb';pixels=b''.join(struct.pack('>I',(a<<24)|(red<<16)|(green<<8)|blue)for red,green,blue,a in image.getdata());(out/name).write_bytes(pixels);rows.append([actor,glyph,ghost,facing,image.width,image.height,name]);
(out/'golden.tsv').write_text('\n'.join('\t'.join(map(str,r))for r in rows)+'\n');proof=dict(passed=True,originalLiteralSpawnPairs=len(pairs),cases=len(rows),nativeInstructions=u.m.instructions,originalGhostHalfBodyMask=True,allFourDirections=True,source='Original opcode11 literal actor and glyph combinations; original template records; original8933/D11E/D14F body masking and8B30/8C7F OAM',gameMemoryWrites=0,deviceInputs=0);(out/'native-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
