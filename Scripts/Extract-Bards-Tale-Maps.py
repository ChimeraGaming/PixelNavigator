"""Verify all native Bard's Tale maze layers using its original 6502 loader."""
from pathlib import Path
import sys,struct,hashlib,json,argparse
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU

def load(rom,level):
 memory=[0]*65536;memory[0x8000:0xc000]=rom[16+0x4000:16+0x8000];memory[0xc000:]=rom[-16384:];memory[0x202]=level;cpu=MPU(memory=memory,pc=0x8052);steps=0
 while cpu.pc!=0x80d9:
  if steps>=500000 or cpu.pc<0x8000:raise ValueError('Native loader control flow')
  cpu.step();steps+=1
 return bytes(memory[0x7d80:0x8000]),steps

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('rom',type=Path);p.add_argument('capture',type=Path);p.add_argument('output',type=Path);a=p.parse_args();rom=a.rom.read_bytes()
 if hashlib.sha256(rom).hexdigest()!='546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08':raise ValueError('Exact supplied USA ROM required')
 bank=rom[16+0x4000:16+0x8000];table=[struct.unpack_from('<H',bank,0xdc+i*2)[0] for i in range(16)]
 if table!=[0x80fc+i*128 for i in range(16)]:raise ValueError('Native maze table bounds')
 maps=[];proof=[]
 for level in range(16):
  data,steps=load(rom,level);wall=bank[table[level]-0x8000:table[level]-0x8000+128]
  if data[:128]!=wall:raise ValueError('Original loader collision mismatch')
  maps.append(data);proof.append(dict(id=level,bytes=len(data),nativeInstructions=steps,sha256=hashlib.sha256(data).hexdigest(),collisionPointer=hex(table[level])))
 actual=a.capture.read_bytes()[0x1d80:0x2000];differences=[i for i,(x,y) in enumerate(zip(maps[0],actual)) if x!=y]
 if maps[0][:128]!=actual[:128]:raise ValueError('Native town collision capture mismatch')
 a.output.mkdir(parents=True,exist_ok=True);payload=b''.join(maps);(a.output/'mazes.bin').write_bytes(payload)
 catalog=dict(version=1,game='bards_tale_nes',width=16,height=16,levels=16,bytesPerLevel=640,layerAddresses=['0x7d80','0x7e00','0x7e80','0x7f00','0x7f80'],sourceRomSha256=hashlib.sha256(rom).hexdigest(),sha256=hashlib.sha256(payload).hexdigest(),nativeEventTypesNotNamed=True);(a.output/'catalog.json').write_text(json.dumps(catalog,separators=(',',':'))+'\n')
 result=dict(passed=True,maps=proof,capturedTownCollisionMatches=True,allTownLayerDifferences=differences,nativeLoader='bank1:0x8052..0x80d9',packedBitDecoder='0xeb1e',objectLayerDecoder='0xd4ff',cellLookup='0xcb80',cellLayout='row is RAM0x7b, column is RAM0x7c. Even column high nibble, odd column low nibble. Collision bits E1 W2 S4 N8.',liveGameInputs=0,liveRamWrites=0,scope='Original source map layers. No unverified event meanings, item names or collection flags are inferred. Runtime mutations must use current native RAM.')
 (a.output/'native-proof.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(dict(passed=True,levels=16,bytes=len(payload),capturedTownLayerDifferences=len(differences),nativeInstructions=sum(r['nativeInstructions'] for r in proof))))
if __name__=='__main__':main()
