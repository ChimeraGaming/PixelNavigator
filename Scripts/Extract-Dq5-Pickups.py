"""Extract native DQ5 cabin pickup registrations and their original cast positions."""
from pathlib import Path
import importlib.util,struct,json,hashlib,argparse
spec=importlib.util.spec_from_file_location('scene',Path(__file__).with_name('Extract-Dq5-Scenes.py'));scene=importlib.util.module_from_spec(spec);spec.loader.exec_module(scene)

def extract(data):
 if data[:4]!=b'ACST':raise ValueError('Native cast script required')
 count=scene.u32(data,32);code=scene.u32(data,36);start=0x130
 if count>1024 or start+count*64!=code or code>=len(data):raise ValueError('Native cast table bounds')
 out=[]
 for at in range(code,len(data)-8):
  if data[at:at+2]!=b'\x82\x00':continue
  actor=struct.unpack_from('<H',data,at+2)[0];kind=data[at+4];flag,item=struct.unpack_from('<HH',data,at+5)
  if actor>=count or kind!=0 or not 0<flag<10240 or item>1023:continue
  row=start+actor*64;pos=struct.unpack_from('<3f',data,row+8);scale=struct.unpack_from('<3f',data,row+32)
  if any(not (-100000<v<100000) for v in pos):raise ValueError('Native pickup position')
  out.append(dict(actor=actor,kind=kind,flagBank=0,flag=flag,item=item,x=pos[0],y=pos[1],z=pos[2],scale=list(scale),scriptOffset=at))
 return out

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('output',type=Path);a=p.parse_args();source=a.native/'files/DATA/MAP/snb1a.chaindata.lz';blob=source.read_bytes();cast=dict(scene.chain(blob,allow_truncated_script=True))[2];rows=extract(cast)
 # Labels match the supplied English gameplay captures and the verified original item IDs.
 names={0xa2:'Medicinal herb',0xaf:'Seed of defense'}
 if {(r['actor'],r['flag'],r['item']) for r in rows}!={(2,0x16c4,0xaf),(3,0x16c3,0xa2)}:raise ValueError('Cabin pickup registration differs')
 for r in rows:r['label']=names[r['item']]
 doc=dict(version=1,fields={'snb1a':rows},sourceSha256=hashlib.sha256(blob).hexdigest(),scope='Two original cabin pickup registrations. Seed claim independently compared in captures07/08; herb bit corroborated in captures01/05. Other areas pending.')
 a.output.parent.mkdir(parents=True,exist_ok=True);a.output.write_text(json.dumps(doc,indent=2)+'\n');print(json.dumps(doc,indent=2))
if __name__=='__main__':main()
