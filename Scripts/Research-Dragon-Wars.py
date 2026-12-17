"""Run the Dragon Wars prototype in an isolated host session with normal inputs."""
from pathlib import Path
import argparse,importlib.util,json,hashlib,sys
from PIL import Image
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--game',choices=['dragon-wars'],required=True);p.add_argument('--output',required=True);a=p.parse_args();folder=ROOT/'build'/(a.game+'-nes-053');proof=json.loads((folder/'download-verification.json').read_text());rom=Path(proof['path']);assert hashlib.sha256(rom.read_bytes()).hexdigest()==proof['sha256'];out=(ROOT/a.output).resolve();assert out.is_relative_to(folder.resolve())and not out.exists(),'Fresh private session only'
s=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Test-FF3-Nes-Native.py');n=importlib.util.module_from_spec(s);s.loader.exec_module(n);n.BUTTONS.update({'y':1,'x':9,'l':10,'r':11});r=n.MesenRunner(n.DEFAULT_TEST/'mesen_libretro.dll',rom,out)
def capture(name):
 assert name.replace('-','').replace('_','').isalnum(),'Private capture label';base=out/name;ram=r.read(0,2048);base.with_suffix('.ram.bin').write_bytes(ram);mapped=all(any(x['start']<=a<x['start']+x['length'] for x in r.regions) for a in range(0x6000,0x8000,256))
 if mapped:base.with_suffix('.sram.bin').write_bytes(r.read(0x6000,8192))
 r.save_state(base.with_suffix('.native-state.bin'))
 if r.picture:
  data,w,h,pitch,fmt=r.picture;im=Image.frombytes('RGB',(w,h),data,'raw','BGRX'if fmt==1 else 'BGR;16'if fmt==2 else 'BGR;15',pitch);im.save(base.with_suffix('.png'))
 row=dict(frame=r.frame,name=name,ramSha256=hashlib.sha256(ram).hexdigest(),mappedSram=mapped);base.with_suffix('.json').write_text(json.dumps(row,indent=2)+'\n');r.trace.append(row)
def command(c):
 for step in c.get('steps',[]):
  assert 0<step.get('frames',1)<=3600,'Bounded normal input';r.run(step.get('frames',1),step.get('buttons',[]))
  if step.get('snapshot'):capture(step['snapshot'])
 result=dict(frame=r.frame,captures=len(r.trace),core=r.info)
 if c.get('diagnostics'):result['options']={str(k):str(v) for k,v in r.options.items()};result['memoryRegions']=[{k:v for k,v in x.items()if k!='ptr'}for x in r.regions]
 if c.get('read'):
  result['reads']=[dict(address=x[0],bytes=list(r.read(x[0],x[1])))for x in c['read']if 0<=x[0]<65536 and 0<x[1]<=256]
 print(json.dumps(result),flush=True)
try:
 command(dict(steps=[dict(frames=360,snapshot='native-title')]))
 for line in sys.stdin:
  try:c=json.loads(line)
  except json.JSONDecodeError:print('{"rejected":"Use short JSON or a private command file"}',flush=True);continue
  if c.get('finish'):break
  if 'file'in c:
   path=(ROOT/c['file']).resolve();assert path.is_relative_to(folder.resolve());c=json.loads(path.read_text(encoding='utf-8-sig'))
  try:
   with (out/"normal-input-history.jsonl").open("a",encoding="utf-8")as history:history.write(json.dumps(c)+"\n")
   command(c)
  except Exception as e:print(json.dumps(dict(rejected=str(e),sessionPreserved=True)),flush=True)
finally:
 r.finish();(out/'session-proof.json').write_text(json.dumps(dict(ended=True,privateHostOnly=True,game=a.game,romSha256=proof['sha256'],oldStatesLoaded=0,deviceInputs=0,gameMemoryWrites=0),indent=2)+'\n')
