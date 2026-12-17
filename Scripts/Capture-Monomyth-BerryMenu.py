"""Capture original Berry Tag UI in an isolated, non-persistent emulator fixture.

Only transient selected-item/context fields are changed. Inventory and save data
are never changed, and this helper has no device or network access.
"""
import argparse,ctypes as C,importlib.util,json,struct
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('replay',ROOT/'build/monomyth-053/Replay-Monomyth.py');module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)

def main():
 parser=argparse.ArgumentParser();parser.add_argument('--first',type=int,default=133);parser.add_argument('--last',type=int,default=193);args=parser.parse_args()
 output=ROOT/'build/monomyth-053/native-bag/berries';replay=module.MonomythReplay(ROOT/'build/monomyth-053/emulator/mgba_libretro.dll',ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba',output)
 def transient(address,data):
  for region in replay.regions:
   if region['start']<=address and address+len(data)<=region['start']+region['length']:
    C.memmove(region['ptr']+region['offset']+address-region['start'],data,len(data));return
  raise ValueError('Transient UI field is unavailable')
 try:
  for item in range(args.first,args.last+1):
   replay.load_state(ROOT/'build/monomyth-053/native-bag/actions/medicine-action.state')
   pointer=struct.unpack('<I',replay.read(0x0203d830,4))[0]
   transient(0x0203d864,struct.pack('<H',item));transient(pointer+0x824,b'\x09')
   replay.run(8,['a']);replay.run(240,[]);replay.capture('berry-'+str(item))
 finally:replay.finish()
 (output/'provenance.json').write_text(json.dumps({'kind':'isolated original-renderer UI fixture','transientFields':['0203D864 selected item ID','bag heap+0824 first context action = Check Tag'],'inventoryChanged':False,'saveWritten':False,'berryIds':list(range(args.first,args.last+1))},indent=2))
 print('Captured original Berry Tag UI fixtures',args.first,args.last)
if __name__=='__main__':main()
