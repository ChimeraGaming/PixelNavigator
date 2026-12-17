"""Verify original maze information messages in an isolated native 6502 VM."""
from pathlib import Path
import importlib.util,json,hashlib
ROOT=Path(__file__).resolve().parents[1];D=ROOT/'build/bards-tale-nes-053'
spec=importlib.util.spec_from_file_location('base',ROOT/'Scripts/Verify-Bards-Tale-Reward-Lifetime.py');base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
full=(D/"rom/Bard's Tale, The (USA).nes").read_bytes();assert hashlib.sha256(full).hexdigest()=='546fd0d39630ff5f34963c64e733f74de295e4de393172a5bbfd68f34d635e08'
rom=full[16:];ram=(D/'device-native-454/town-two.ram.bin').read_bytes();sram=(D/'device-native-454/town-two.sram.bin').read_bytes();source=json.loads((D/'native-events.json').read_text());checks=0;instructions=0;rows=[]
def decode(raw):
 chars={128:' ',206:'.',207:',',208:"'",209:'!',210:'?',212:'-',232:':',229:' '}
 return ''.join(chr(v-0x9a+65) if 0x9a<=v<=0xb3 else chr(v-0xb4+97) if 0xb4<=v<=0xcd else chr(v-0x90+48) if 0x90<=v<=0x99 else '\n' if v==1 else chars.get(v,f'[{v:02x}]') for v in raw)
def execute(n,start,stop,trace=False):
 global instructions
 n.cpu.pc=start;steps=0;glyphs=[];hooked=[]
 while n.cpu.pc!=stop:
  assert n.cpu.pc>=0x8000 and steps<500000,(hex(n.cpu.pc),steps)
  if trace and n.cpu.pc==0xe151:glyphs.append(n.m[n.m[0x21]+256*n.m[0x22]])
  if trace and n.cpu.pc==0xe0a4 and n.m[n.m[0x21]+256*n.m[0x22]] in (1,2):glyphs.append(1)
  if n.cpu.pc==0xc533:n.select(n.m[0x59]);n.cpu.pc=n.cpu.stPopWord()+1
  elif n.cpu.pc in (0xd2db,0xdc17,0xe281,0xc2ef,0xc2fc):hooked.append(n.cpu.pc);n.cpu.pc=n.cpu.stPopWord()+1
  else:n.cpu.step()
  steps+=1
 instructions+=steps
 return glyphs,hooked
for level in source:
 for event in level['events']:
  kind=event['type']&127
  if kind not in (1,16):continue
  n=base.Native(rom,ram,sram);n.m[0x202]=level['level'];n.m[0x2e0]=event['param'];n.m[0x708a]=1;n.m[0x59]=0
  party=bytes(n.m[0x6a9b:0x6b9d]);glyphs,hooks=execute(n,0xd54b if kind==1 else 0xdba5,0xd580,True)
  text=decode(glyphs).strip();assert text and '[' not in text,(level['level'],event,text);assert bytes(n.m[0x6a9b:0x6b9d])==party;checks+=2
  # Independently repeat actual original per-level pointer and dictionary expansion at other speeds.
  for speed in (3,27):
   other=base.Native(rom,ram,sram);other.m[0x202]=level['level'];other.m[0x2e0]=event['param'];other.m[0x708a]=speed
   again,_=execute(other,0xd54b if kind==1 else 0xdba5,0xd580,True);assert again==glyphs;checks+=1
  rows.append(dict(level=level['level'],x=event['x'],y=event['y'],eventType=event['type'],param=event['param'],nativeText=text,nativeGlyphs=bytes(glyphs).hex(),nativeHandler=hex(0xd54b if kind==1 else 0xdba5),source='Original per-level message lookup and original dictionary text engine, glyph writes traced at E151',inventoryUnchanged=True))
fixtures=D/'information-fixtures';fixtures.mkdir(exist_ok=True)
for level in range(16):
 n=base.Native(rom,ram,sram);n.m[0x203]=255;n.load(level);n.m[0x372]=0;n.m[0x74]=28;n.capture(fixtures/f'level{level}-before')
 for row in rows:
  if row['level']!=level:continue
  assert n.cell(row['x'],row['y'])!=0;checks+=1
  if row['eventType']&128:
   n.m[0x2b9]=row['y'];n.m[0x2ba]=row['x'];n.m[0x260]=4;n.run(0xcb80,0xcbd8);n.m[0x2df]=n.m[0x2e1];n.run(0xd293,0xd2b6);assert n.cell(row['x'],row['y'])==0;checks+=1
 n.capture(fixtures/f'level{level}-entered')
proof=dict(passed=True,checks=checks,original6502Instructions=instructions,records=rows,count=len(rows),scope='Native original event text only. Graphics preparation and input waits bypassed privately. Original lookup, compressed word expansion and glyph engine execute; repeated at three native text speeds. No claim bits, item grants or live game writes inferred.')
(D/'native-information-proof.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps({k:proof[k] for k in ['passed','checks','original6502Instructions','count']}));
