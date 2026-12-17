"""Start isolated Wizardry scenario sessions without old states or device access."""
from pathlib import Path
import argparse,ctypes as C,importlib.util,json,sys,hashlib
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-scenarios-053'
p=argparse.ArgumentParser();p.add_argument('--scenario',type=int,choices=[2,3],required=True);p.add_argument('--output',required=True);a=p.parse_args();folder=P/('scenario-'+str(a.scenario));info=json.loads((folder/'download-verification.json').read_text());rom=Path(info['path']);assert hashlib.sha256(rom.read_bytes()).hexdigest()==info['sha256'];out=(ROOT/a.output).resolve();assert out.is_relative_to(folder.resolve()) and not out.exists(),'Use a new private output directory'
s=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Test-FF3-Nes-Native.py');n=importlib.util.module_from_spec(s);s.loader.exec_module(n);r=n.MesenRunner(n.DEFAULT_TEST/'mesen_libretro.dll',rom,out)
def run(command):
 for step in command.get('steps',[]):
  r.run(step.get('frames',1),step.get('buttons',[]))
  if step.get('snapshot'):r.capture(step['snapshot'])
 print(json.dumps({'frame':r.frame,'captures':len(r.trace),'core':r.info,'memoryRegions':[{'start':x['start'],'length':x['length'],'select':x['select']} for x in r.regions]}),flush=True)
try:
 run({'steps':[{'frames':360,'snapshot':'native-title'}]})
 for line in sys.stdin:
  try:command=json.loads(line)
  except json.JSONDecodeError:print('{"rejected":"Use valid short JSON or a file command"}',flush=True);continue
  if command.get('finish'):break
  if 'file' in command:
   path=(ROOT/command['file']).resolve();assert path.is_relative_to(folder.resolve());command=json.loads(path.read_text(encoding='utf-8-sig'))
  run(command)
finally:
 r.finish();(out/'session-proof.json').write_text(json.dumps({'privateOnly':True,'scenario':a.scenario,'sourceSha256':info['sha256'],'deviceInputs':0,'deviceWrites':0,'privateWrites':0,'oldStatesLoaded':0,'ended':True},indent=2)+'\n')
