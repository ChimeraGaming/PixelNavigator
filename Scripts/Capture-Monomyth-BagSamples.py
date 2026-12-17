"""Capture isolated original Bag renderers with transient UI sample descriptors.

The sample descriptor never aliases a SaveBlock. It supplies static renderer
inputs only; no inventory, ROM or persisted save is changed.
"""
from pathlib import Path
import argparse,importlib.util,ctypes as C,struct,json
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('replay',ROOT/'build/monomyth-053/Replay-Monomyth.py');module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)

def main():
 parser=argparse.ArgumentParser();parser.add_argument('--complete',action='store_true');args=parser.parse_args()
 folder=ROOT/'build/monomyth-053/native-bag/controlled'
 replay=module.MonomythReplay(ROOT/'build/monomyth-053/emulator/mgba_libretro.dll',ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba',folder)
 def transient(address,data):
  for region in replay.regions:
   if region['start']<=address and address+len(data)<=region['start']+region['length']:
    C.memmove(region['ptr']+region['offset']+address-region['start'],data,len(data));return
  raise ValueError('Unmapped transient UI buffer')
 samples=[(0,95),(1,32),(2,4),(3,194),(4,332),(5,133),(6,320),(7,32)]
 if args.complete:samples.extend((4,item)for item in range(332,391));samples.extend((5,item)for item in range(133,194))
 try:
  for index,(pocket,item)in enumerate(samples):
   replay.load_state(ROOT/('build/monomyth-053/native-bag/pocket-'+str((pocket-1)%8)+'.state'))
   sb1=struct.unpack('<I',replay.read(0x03001240,4))[0];sb2=struct.unpack('<I',replay.read(0x03001244,4))[0]
   key=struct.unpack('<H',replay.read(sb2+0x40,2))[0]
   before1=replay.read(sb1,0x3d88);before2=replay.read(sb2,0xf0)
   data=b''.join(struct.pack('<HH',item if n==0 else 0,((999 if pocket==5 else 2)if n==0 else 0)^key)for n in range(64))
   transient(0x02018000,data);transient(0x0203c18c+pocket*8,struct.pack('<I',0x02018000))
   replay.run(8,['right']);replay.run(120,[])
   prefix='pocket-'+str(pocket)if index<8 else'item-'+str(item)
   replay.capture(prefix)
   if index<8:replay.save_state(folder/(prefix+'.state'))
   if pocket==4 or index<8:
    replay.run(8,['a']);replay.run(90,[]);replay.capture('context-'+str(pocket)if index<8 else'item-'+str(item)+'-context')
   # Ordinary Bag remembers the most recently selected pouch in its save state.
   # The isolated fixture never writes it to SRAM or to any save file.
 finally:replay.finish()
 (folder/'provenance.json').write_text(json.dumps({'kind':'original-renderer transient UI descriptor fixture','samples':samples,'changedFields':['EWRAM UI descriptor0203C18C+pocket*8 pointer','isolated UI sample buffer02018000'],'saveInventoryChanged':False,'saveFileWritten':False},indent=2),encoding='utf8')
 print('Captured original Bag UI samples:',len(samples))
if __name__=='__main__':main()
