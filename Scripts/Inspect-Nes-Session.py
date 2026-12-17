"""Isolated native NES session controlled through JSON on stdin."""
from pathlib import Path
import argparse,importlib.util,json,sys
spec=importlib.util.spec_from_file_location('native',Path(__file__).with_name('Test-FF3-Nes-Native.py'));native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)
p=argparse.ArgumentParser();p.add_argument('--rom',required=True);p.add_argument('--output',required=True);p.add_argument('--steps',required=True);a=p.parse_args();runner=native.MesenRunner(native.DEFAULT_TEST/'mesen_libretro.dll',a.rom,a.output)
def run(steps):
 for step in steps:
  if 'seekCursor' in step:
   runner.run(60,[])
   for trial in range(600):
    if runner.read(0x3d9,1)[0]==step['seekCursor']:break
    runner.run(1,['down'])
   else:raise RuntimeError('Native menu cursor did not reach target')
   runner.run(60,[])
  else:runner.run(step.get('frames',1),step.get('buttons',[]))
  if step.get('snapshot'):runner.capture(step['snapshot'])
 print(json.dumps(dict(frame=runner.frame,captures=len(runner.trace))),flush=True)
try:
 run(json.loads(Path(a.steps).read_text()))
 for line in sys.stdin:
  command=json.loads(line)
  if command.get('finish'):break
  run(json.loads(Path(command['file']).read_text()) if 'file' in command else command['steps'])
finally:runner.finish()
