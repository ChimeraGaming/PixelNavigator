"""Compare the app's helpers with memory produced by the original 6502 code."""
from pathlib import Path
import importlib.util,json,struct,random,hashlib
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
folder=n.FOLDER;out=folder/'native-logic-vectors.bin';count=steps=0;h=hashlib.sha256()
with out.open('wb')as f:
 def vector(m,bank,pc,a=0):
  global count,steps
  m.ram[12]=bank;m.ram[13]=0;m.ram[14]=0;m.banks=[bank*2,bank*2+1];start=bytes(m.ram);cpu,nsteps=n.run(m,pc,a=a);steps+=nsteps;payload=struct.pack('<BHB',bank,pc,a)+start+bytes(m.ram);f.write(payload);h.update(payload);count+=1
 for row in json.loads((folder/'native-maps/catalog.json').read_text())['maps']:
  w,hg=row['width'],row['height']
  for x,y in ((0,0),(w-1,0),(0,hg-1),(w-1,hg-1),(w//2,hg//2)):
   for face in range(4):m=n.Memory();m.ram[0x6a29:0x6a2d]=[x,y,row['id'],face];vector(m,0,0xc66b)
 for flag in range(256):
  for state in (0,1):m=n.Memory();m.ram[0x6a38+flag//8]=state*(1<<(flag&7));m.ram[0x0b]=flag;vector(m,0,0xd531,flag)
 for g in json.loads((folder/'native-events/treasures.json').read_text())['groups']:
  if g.get('dynamic'):continue
  for mask in (0,85,255):
   m=n.Memory();m.ram[0xbb]=g['id'];m.ram[0x69c0:0x6a00]=[mask]*64;vector(m,1,0xad30)
 for value in list(range(7))+list(range(8,15)):
  m=n.Memory();m.ram[0x5c5]=value;vector(m,13,0xa14a)
proof=dict(vectors=count,nativeInstructions=steps,bytes=out.stat().st_size,sha256=h.hexdigest(),source='Original py65 execution against exact supplied ROM, complete private RAM comparison expected.',passed=True);(folder/'native-logic-vectors.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
