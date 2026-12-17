"""Export item labels from the verified translated disc IMPR table."""
from pathlib import Path
import argparse,hashlib,json,struct

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('output',type=Path);p.add_argument('--ram',type=Path,required=True);p.add_argument('--proof',type=Path,required=True);a=p.parse_args()
 name='DATA/BTL/btldata.dat';blob=(a.native/'files'/name).read_bytes();digest=hashlib.sha256(blob).hexdigest();manifest=json.loads((a.native/'manifest.json').read_text());entry=next(e for e in manifest['entries'] if e['name']==name)
 if digest!=entry['sha256']:raise ValueError('Native source checksum')
 count=struct.unpack_from('<I',blob,0)[0];sections={i:struct.unpack_from('<II',blob,16+8*i) for i in range(count)};start,size=sections[1];table=blob[start:start+size]
 if table[:4]!=b'IMPR':raise ValueError('Native item table')
 begin,end=struct.unpack_from('<II',table,4)
 if begin!=32 or end>len(table) or (end-begin)//160!=260 or (end-begin)%160:raise ValueError('Native item count')
 ram=a.ram.read_bytes();raw=table[begin:end]
 if ram[0x7526e0:0x7526e0+len(raw)]!=raw:raise ValueError('Live item definition table differs from disc')
 def label(raw):
  raw=raw.split(b'\0')[0];out=''
  for ch in raw:
   if ch in (0xa6,0xac,0xaf):out+={0xa6:"'",0xac:'-',0xaf:' '}[ch]
   elif 32<=ch<=126:out+=chr(ch)
   else:raise ValueError('Unsupported native item character')
  if not out:raise ValueError('Empty native item label')
  return out[0].upper()+out[1:]
 labels=[label(raw[i*160+24:i*160+48]) for i in range(260)]
 doc=dict(version=1,sourceSha256=digest,names=labels);a.output.parent.mkdir(parents=True,exist_ok=True);a.output.write_text(json.dumps(doc,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf8')
 proof=dict(passed=True,items=260,source=name,sourceSha256=digest,ramSha256=hashlib.sha256(ram).hexdigest(),nativeTableAddress='0x7526e0',recordStride=160,entireTableMatches=True,outputSha256=hashlib.sha256(a.output.read_bytes()).hexdigest(),gameInputs=0,ramWrites=0)
 a.proof.parent.mkdir(parents=True,exist_ok=True);a.proof.write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
