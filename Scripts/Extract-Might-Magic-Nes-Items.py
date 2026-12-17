"""Extract and independently replay the original NES item-name loader."""
from pathlib import Path
import sys,json,struct,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'build/nes-audit-deps'))
from py65.devices.mpu6502 import MPU
D=ROOT/'build/might-magic-nes-053';full=(D/'rom/Might & Magic - Secret of the Inner Sanctum (USA).nes').read_bytes();assert hashlib.sha256(full).hexdigest()=='69975256290749f2d867f090d68cec3cc06c336ad102c8c738afa45ce7a69b44';prg=full[16:16+262144];glyphs=full[16+262144:]
punctuation={0x26:'+',0x27:'-',0x2d:"'",0x2e:'!',0x79:'&'}
def text(raw):return ''.join(chr(v+55) if 10<=v<=35 else str(v) if v<10 else ' ' if v==254 else punctuation[v] for v in raw)
# Character shapes were checked against the original first CHR page, retained privately.
m=[0]*65536;m[0xc000:]=prg[-16384:];m[0x8000:0xa000]=prg[14*8192:15*8192];rows=[];instructions=0;checks=0
for item in range(1,256):
 m[0x2a6]=item;c=MPU(memory=m,pc=0x8049);c.sp=0xfb;m[0x1fc]=0xff;m[0x1fd]=0xbf;n=0
 while c.pc!=0xc000:
  assert 0x8000<=c.pc<0xa000 and n<5000;c.step();n+=1
 raw=bytes(m[0x2ba:0x2ca]);assert 255 in raw;data=raw[:raw.index(255)];pointer=struct.unpack_from('<H',prg,14*8192+0xbd9+(item-1)*2)[0];assert raw==prg[14*8192+pointer-0x8000:14*8192+pointer-0x8000+16];checks+=1;record=bytes(m[0x2a8:0x2b3]);assert record==prg[14*8192+0xe4+(item-1)*11:14*8192+0xe4+item*11];checks+=1;instructions+=n;rows.append(dict(id=item,name=text(data),raw=list(data),record=record.hex(),namePointer=hex(pointer),nativeInstructions=n))
proof=dict(passed=True,count=255,checks=checks,nativeInstructions=instructions,sourceRomSha256=hashlib.sha256(full).hexdigest(),source='Original bank14 native8049 item loader,8050 name pointer table8bd9,8090 eleven-byte details80e4.',nativePunctuationGlyphs={hex(k):dict(character=v,sha256=hashlib.sha256(glyphs[k*16:k*16+16]).hexdigest()) for k,v in punctuation.items()},items=rows)
(D/'native-item-names.json').write_text(json.dumps(proof,indent=2)+'\n');print('PASS',checks,'native item name/detail checks across255 IDs')
