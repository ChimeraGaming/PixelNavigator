"""Start an isolated Wizardry session without loading saves or accessing a device."""
from pathlib import Path
import importlib.util,json,sys,ctypes as C,hashlib,argparse
ROOT=Path(__file__).resolve().parents[1];P=ROOT/'build/wizardry-nes-053'
parser=argparse.ArgumentParser();parser.add_argument('--output',required=True);args=parser.parse_args();out=(ROOT/args.output).resolve();assert out.is_relative_to(P.resolve()) and not out.exists(),'Use a fresh private Wizardry output directory, never an ended session'
sp=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Test-FF3-Nes-Native.py');n=importlib.util.module_from_spec(sp);sp.loader.exec_module(n);rom=P/'original/Wizardry - Proving Grounds of the Mad Overlord (USA).nes';assert hashlib.sha256(rom.read_bytes()).hexdigest()=='193a68e9d5629cf454a040a38bbe106580f8cf3363060973a55d75de987339e4'
r=n.MesenRunner(n.DEFAULT_TEST/'mesen_libretro.dll',rom,out);writes=[]
def command(a):
 for w in a.get('privateWrites',[]):
  address=w['address'];data=bytes(w['bytes']);assert 0<=address and address+len(data)<=0x800 or 0x6000<=address and address+len(data)<=0x8000
  region=next(z for z in r.regions if z['start']<=address and address+len(data)<=z['start']+z['length']);assert not region['select'] and not region['disconnect']
  C.memmove(region['ptr']+region['offset']+address-region['start'],data,len(data));writes.append(dict(address=address,bytes=list(data),frame=r.frame))
 for s in a.get('steps',[]):
  r.run(s.get('frames',1),s.get('buttons',[]))
  if s.get('snapshot'):r.capture(s['snapshot'])
 print(json.dumps(dict(frame=r.frame,pose=list(r.read(0x3b,4)),party=r.read(0x7def,1)[0],mode=r.read(0x7dee,1)[0],captures=len(r.trace),privateWrites=len(writes))),flush=True)
try:
 command(dict(steps=[dict(frames=360,snapshot='native-title')]))
 for line in sys.stdin:
  try:a=json.loads(line)
  except json.JSONDecodeError:
   print(json.dumps(dict(rejected='Invalid terminal JSON. Use a short file command.')),flush=True);continue
  if a.get('finish'):break
  if 'file' in a:
   source=(ROOT/a['file']).resolve();assert source.is_relative_to(P.resolve());a=json.loads(source.read_text(encoding='utf-8-sig'))
  command(a)
finally:
 r.finish();(out/'private-writes.json').write_text(json.dumps(dict(privateOnly=True,deviceWrites=0,oldStatesLoaded=0,writes=writes),indent=2)+'\n')
