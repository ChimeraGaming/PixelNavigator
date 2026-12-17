"""Original native stair prompts and transfer destinations, isolated host audit."""
from pathlib import Path
import json,hashlib,importlib.util,collections
ROOT=Path(__file__).resolve().parents[1];D=ROOT/'build/might-magic-nes-053'
spec=importlib.util.spec_from_file_location('research',ROOT/'Scripts/Research-Might-Magic-Nes-Rewards.py');R=importlib.util.module_from_spec(spec);spec.loader.exec_module(R)
from py65.devices.mpu6502 import MPU
R.UI.add(0xc288)
F=(D/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();assert hashlib.sha256(F).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';P=F[16:262160];RAM=(D/'native-session1/field-spawn.ram.bin').read_bytes();SRAM=(D/'native-session1/field-spawn.sram.bin').read_bytes();MAPS=(D/'native-maps/mazes.bin').read_bytes();META=(D/'native-maps/metadata.bin').read_bytes()
def text(m,at):
 out=[]
 for i in range(220):
  v=m[at+i]
  if v==255:
   if i and m[at+i-1]==255:break
   out.append('\n')
  else:out.append(chr(v+55)if 10<=v<=35 else chr(v+33)if 64<=v<=89 else chr(v+48)if v<10 else ' 'if v==254 else '?')
 return ''.join(out).strip()
def run(m,choice,menu=0):
 c=MPU(memory=m,pc=0xa186);c.sp=0xfb;m[0x1fc]=255;m[0x1fd]=0x4f;prompts=[];steps=0
 while c.pc!=0x5000:
  pc=c.pc
  if steps>=30000:return 'limit:'+hex(pc),steps,prompts
  if pc in R.UI and (pc!=0xa7b3 or m.banks[1]==29):
   if pc in [0xf8be,0xf8fb,0xf974]:
    value=text(m,c.a+256*c.x)
    if 'stair' in value.lower()or'ladder' in value.lower():prompts.append(dict(text=value,bank=m.banks[0],pointer=c.a+256*c.x))
   c.pc=c.stPopWord()+1
  elif pc==0xf905:m[0xf0]=choice;c.pc=c.stPopWord()+1
  elif pc==0xf943:m[0xf0]=1;c.pc=c.stPopWord()+1
  elif pc==0xd3a8:m[0x256]=menu;c.pc=c.stPopWord()+1
  elif pc==0xf96b:return 'battle',steps,prompts
  elif pc in [0xf1e0,0xe674,0xe1b7]:
   assert m[pc]==0xad and m[pc+1]==0x51 and m[pc+2]==0x61
   m[0x6151]=0;c.step()
  elif pc<0x8000 or m[pc]==0:return 'stop:'+hex(pc),steps,prompts
  else:c.step()
  steps+=1
 return 'returned',steps,prompts
rows={};stops=collections.Counter();paths=instructions=0
for level in range(1,56):
 layer=MAPS[(level-1)*512:level*512]
 for cell in range(256):
  if not layer[256+cell]&128:continue
  for face in range(4):
   for choice in [1,2]:
    m=R.Memory(P,RAM,SRAM,22);m[0x9d]=0;m[0x9e]=level;m[0x9f]=cell&15;m[0xa0]=cell>>4;m[0xa1]=cell;m[0xa2]=face;m[0xa3]=(face+1)&3;m[0xa4]=(face+2)&3;m[0xa5]=(face+3)&3;m[0xa6]=1;m[0xa7]=0;m.ram[0x6200:0x6400]=layer;m[0x61bc]=META[(level-1)*2];m[0x61bd]=META[(level-1)*2+1]
    before=bytes(m.ram[0x6f00:]);why,n,prompts=run(m,choice);paths+=1;instructions+=n;stops[why]+=1
    if not prompts:continue
    for prompt in prompts:
     key=(level,cell,face,prompt['bank'],prompt['pointer']);row=rows.setdefault(key,dict(level=level,x=cell&15,y=cell>>4,facing=face,prompt=prompt,choices=[]))
     row['choices'].append(dict(choice=choice,stop=why,pending=m[0x9d],x=m[0x9f],y=m[0xa0],inventoryUnchanged=bytes(m.ram[0x6f00:])==before))
# The remaining original stair is behind a named item and a second dialogue option.
for choice in [1,2]:
 level=21;cell=0x2e;face=1;layer=MAPS[(level-1)*512:level*512];m=R.Memory(P,RAM,SRAM,22)
 m[0x9d]=0;m[0x9e]=level;m[0x9f]=cell&15;m[0xa0]=cell>>4;m[0xa1]=cell;m[0xa2]=face;m[0xa3]=(face+1)&3;m[0xa4]=(face+2)&3;m[0xa5]=(face+3)&3;m[0xa6]=1;m[0xa7]=0;m.ram[0x6200:0x6400]=layer;m[0x61bc]=META[(level-1)*2];m[0x61bd]=META[(level-1)*2+1];m[0x6f31+6]=232
 why,n,prompts=run(m,choice,menu=1);instructions+=n;assert why=='returned'and any('Stairs going down' in v['text']for v in prompts),(why,prompts)
 prompt=next(v for v in prompts if 'Stairs going down' in v['text']);key=(level,cell,face,prompt['bank'],prompt['pointer']);row=rows.setdefault(key,dict(level=level,x=cell&15,y=cell>>4,facing=face,prompt=prompt,requiredItem=232,dialogueOption=2,choices=[]));row['choices'].append(dict(choice=choice,stop=why,pending=m[0x9d],x=m[0x9f],y=m[0xa0]))
 assert (m[0x9d],m[0x9f],m[0xa0])==((44,8,8)if choice==1 else(0,14,2))
proof=dict(researchOnly=True,sourceSha256=hashlib.sha256(F).hexdigest(),paths=paths,nativeInstructions=instructions,stops=stops,rows=list(rows.values()),deviceWrites=0)
(D/'native-stair-source.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(dict(paths=paths,nativeInstructions=instructions,sourceStairs=len(rows),stops=stops)))
for row in rows.values():print(row['level'],row['x'],row['y'],row['facing'],repr(row['prompt']['text']),row['choices'])
