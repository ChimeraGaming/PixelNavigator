"""Verify the original stair image-direction flag and transfer records."""
from pathlib import Path
import json,importlib.util
ROOT=Path(__file__).resolve().parents[1];D=ROOT/'build/bards-tale-nes-053'
spec=importlib.util.spec_from_file_location('E',ROOT/'Scripts/Verify-Bards-Tale-Events.py');E=importlib.util.module_from_spec(spec);spec.loader.exec_module(E)
rows=[];checks=0
for level in E.events:
 for event in level['events']:
  kind=event['type']&127
  if kind not in [5,18,21]:continue
  row=next(v for v in E.records if v['level']==level['level']and v['x']==event['x']and v['y']==event['y'])
  if kind==5:
   flag=row['nativeTableRecord'][0];assert flag in [0,1];n=E.setup(level['level'],event);E.run(n,0xd948,0x8e68);assert n.m[0x2e0]==(3 if flag==0 else 17);up=flag==0;checks+=2
  else:up=kind==18
  row=dict(row,up=up,name='Stairs up'if up else'Stairs down',code='U'if up else'D');rows.append(row)
assert len(rows)==29
proof=dict(passed=True,checks=checks+1,routes=rows,nativeDirection='Original bank3:8e52 selects stair view3 for record flag0, view17 for flag1. Source ground exits and reciprocal dungeon/tower routes independently agree. Town18 enters tower, town21 enters below ground.',deviceInputs=0,deviceWrites=0)
(D/'native-stair-directions-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(passed=True,checks=checks+1,stairs=len(rows),up=sum(v['up']for v in rows),down=sum(not v['up']for v in rows))))
