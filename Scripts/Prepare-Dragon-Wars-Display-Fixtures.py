"""Private display fixtures from captured field RAM and original battle initializer."""
from pathlib import Path
import importlib.util,json
s=importlib.util.spec_from_file_location('n',Path(__file__).with_name('Dragon-Wars-Native.py'));n=importlib.util.module_from_spec(s);s.loader.exec_module(n)
f=n.FOLDER/'native-session-2';out=n.FOLDER/'private-fixtures';out.mkdir(exist_ok=True);r=(f/'field-step.ram.bin').read_bytes();ss=(f/'field-step.sram.bin').read_bytes()
for name,ram,sram in [('field',r,ss),('title',(f/'native-title-later.ram.bin').read_bytes(),(f/'native-title-later.sram.bin').read_bytes())]:(out/(name+'.ram.bin')).write_bytes(ram);(out/(name+'.sram.bin')).write_bytes(sram)
m=n.Memory(ram=r,sram=ss)
for i in range(4):
 at=0x6050+i*16;m.ram[at]=[2,3,7,8][i];m.ram[at+7]=i+1;m.ram[at+8]=i+1
cpu,a=n.run(m,0xc616);m.banks=[24,25];m.ram[12]=12;cpu,b=n.run(m,0xbc35);cpu,c=n.run(m,0xbc7e);m.ram[0x5f2]=255
for i in range(4,7):
 src=m.ram[0x6160:0x61c0];m.ram[0x6100+96*i:0x6160+96*i]=src;m.ram[0x6158+96*i:0x6160+96*i]=[0xb1+i]+[255]*7
(out/'battle.ram.bin').write_bytes(bytes(m.ram[:2048]));(out/'battle.sram.bin').write_bytes(bytes(m.ram[0x6000:0x8000]));(out/'proof.json').write_text(json.dumps(dict(privateFixtureOnly=True,source='Captured normal field plus exact original C616, BC35 and BC7E. Synthetic seven-member display fixture only. No emulator RAM written.',nativeInstructions=a+b+c,liveWrites=0),indent=2)+'\n')
