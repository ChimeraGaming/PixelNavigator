"""Export original DQ5 GS additive material settings without changing artwork."""
from pathlib import Path
import argparse,importlib.util,json,struct,collections
spec=importlib.util.spec_from_file_location('scene',Path(__file__).with_name('Extract-Dq5-Scenes.py'));s=importlib.util.module_from_spec(spec);spec.loader.exec_module(s)
def alpha(data,at):
 lo,hi=struct.unpack_from('<QQ',data,at+176);n=lo&32767;nr=(lo>>60)&15;nr=nr or 16
 assert (lo>>58)&3==0 and n*nr==4
 regs={struct.unpack_from('<Q',data,at+200+j*16)[0]:struct.unpack_from('<Q',data,at+192+j*16)[0] for j in range(n*nr)}
 value=regs.get(0x42,regs.get(0x43));assert value in (0x42,0x44,0x48);return value

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('native',type=Path);p.add_argument('catalog',type=Path);p.add_argument('bindings',type=Path);p.add_argument('ram',type=Path);p.add_argument('output',type=Path);p.add_argument('--proof',type=Path,required=True);a=p.parse_args();catalog=json.loads(a.catalog.read_text());bindings=json.loads(a.bindings.read_text())['geometryInstanceNames'];scenes={};subtractive_scenes={};count=collections.Counter();all_values={}
 for row in catalog['scenes']:
  ident=row['scene'];fls=s.chain((a.native/'files/DATA/MAP'/(ident+'.chaindata.lz')).read_bytes())[0][1];values=[];selected={};subtractive={}
  for index,(_,mesh) in enumerate(s.scene_meshes(fls)):
   names=[];subtractive_names=[];material_values=[]
   for i in range(struct.unpack_from('<H',mesh,52)[0]):
    at=s.u32(mesh,s.u32(mesh,68)+i*4);value=alpha(mesh,at);name=mesh[at+16:at+48].split(b'\0')[0].decode();count[value]+=1;material_values.append((name,value))
    if value==0x48:names.append(name)
    elif value==0x42:subtractive_names.append(name)
   values.append(material_values)
   if names:selected[bindings[ident][index]]=names
   if subtractive_names:subtractive[bindings[ident][index]]=subtractive_names
  all_values[ident]=values
  if selected:scenes[ident]=selected
  if subtractive:subtractive_scenes[ident]=subtractive
 ram=a.ram.read_bytes();root=s.u32(ram,0x72b694);ident=ram[root+8:root+36].split(b'\0')[0].decode()+'_0';resources=s.u32(ram,root+68);verified=0
 for index,materials in enumerate(all_values[ident]):
  mesh=s.u32(ram,resources+index*4);table=s.u32(ram,mesh+68);assert struct.unpack_from('<H',ram,mesh+52)[0]==len(materials)
  for i,(name,value) in enumerate(materials):
   at=s.u32(ram,table+i*4);assert ram[at+16:at+48].split(b'\0')[0].decode()==name;assert alpha(ram,at)==value;verified+=1
 payload={'version':1,'additive':scenes,'subtractive':subtractive_scenes};a.output.parent.mkdir(parents=True,exist_ok=True);assert not a.output.exists();a.output.write_text(json.dumps(payload,separators=(',',':'))+'\n');proof={'passed':True,'nativeMaterials':sum(count.values()),'standard':count[0x44],'additive':count[0x48],'subtractive':count[0x42],'scenesWithAdditive':len(scenes),'liveShipMaterialsVerified':verified,'nativeRegisters':{'0x44':'(Cs-Cd)*As+Cd','0x48':'Cs*As+Cd','0x42':'Cd-Cs*As'},'pixelsChanged':False};a.proof.write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof))
if __name__=='__main__':main()
