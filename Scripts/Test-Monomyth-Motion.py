"""Read-only regression of the shipped cartridge's exact camera conversion."""
from pathlib import Path
import hashlib,json,struct,sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'build/monomyth-053/atlas/deps'))
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_ARM
from unicorn.arm_const import *

def half(b,a):return struct.unpack_from('<h',b,a)[0]
def word(b,a):return struct.unpack_from('<I',b,a)[0]
def actor_position(e,iw,index):
 save=word(iw,0x1240)-0x02000000;x,y=struct.unpack_from('<hh',e,save+4)
 at=0x38280+index*36;slot=e[at+35];native=0x214d0+slot*68
 subx,suby=struct.unpack_from('<ii',e,0x38270);totaly,totalx=struct.unpack_from('<hh',e,0x38278)
 ax=totalx+subx-(16 if subx>0 else -16 if subx<0 else 0);ay=totaly+suby-(16 if suby>0 else -16 if suby<0 else 0)
 center=struct.unpack_from('<b',e,native+41)[0]
 return(x-7+(half(e,native+32)-8+ax+half(e,native+36))/16,
        y-7+(half(e,native+34)-16-center+ay+half(e,native+38))/16)

def main():
 rom=(ROOT/'build/monomyth-053/rom/monomyth_v1_0.gba').read_bytes()
 source_hash=hashlib.sha256(rom).hexdigest();assert source_hash=='9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'
 uc=Uc(UC_ARCH_ARM,UC_MODE_ARM);uc.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
 uc.mem_map(0x08000000,0x02000000);uc.mem_write(0x08000000,rom)
 uc.mem_map(0x02000000,0x40000);uc.mem_map(0x03000000,0x8000)
 uc.mem_write(0x03001240,struct.pack('<I',0x02010000))
 cases=0
 for sx,sy in [(0,0),(4,5),(120,62),(20,173)]:
  for subx,suby in [(0,0)]+[(n,0)for n in range(-15,16)if n]+[(0,n)for n in range(-15,16)if n]:
   for tx,ty in [(0,0),(112,-96),(-320,240),(32704,-32704)]:
    mapx,mapy=sx+11,sy+12
    uc.mem_write(0x02010004,struct.pack('<hh',sx,sy));uc.mem_write(0x02038270,struct.pack('<ii',subx,suby));uc.mem_write(0x02038278,struct.pack('<hh',ty,tx))
    for reg,val in [(UC_ARM_REG_R0,mapx),(UC_ARM_REG_R1,mapy),(UC_ARM_REG_R2,0x0203e000),(UC_ARM_REG_R3,0x0203e002),(UC_ARM_REG_SP,0x03007e00),(UC_ARM_REG_LR,0x0203f001)]:uc.reg_write(reg,val)
    uc.emu_start(0x080876fd,0x0203f000,count=500)
    ox,oy=struct.unpack('<hh',uc.mem_read(0x0203e000,4))
    ax=tx+subx-(16 if subx>0 else -16 if subx<0 else 0);ay=ty+suby-(16 if suby>0 else -16 if suby<0 else 0)
    # Native destination halfwords wrap; recover the native signed coordinate delta.
    vx=struct.unpack('<h',struct.pack('<H',(ox+ax)&65535))[0];vy=struct.unpack('<h',struct.pack('<H',(oy+ay)&65535))[0]
    assert(vx,vy)==((mapx-sx)*16,(mapy-sy)*16),(sx,sy,subx,suby,tx,ty,ox,oy,vx,vy)
    cases+=1
 motion=[]
 for p in sorted((ROOT/'build/monomyth-053/emulator/movement').glob('held-right-*-ewram.bin')):
  e=p.read_bytes();iw=p.with_name(p.name.replace('-ewram.bin','-iwram.bin')).read_bytes();wx,wy=actor_position(e,iw,0)
  expected=4+half(e,0x3824c)/16
  assert(wx,wy)==(expected,5),(p.name,wx,wy,expected)
  motion.append({'fixture':p.stem,'x':wx,'y':wy,'targetX':half(e,0x38290)-7})
 stationary=0;filtered=0
 for p in (ROOT/'build/monomyth-053/emulator').rglob('*-ewram.bin'):
  iwpath=p.with_name(p.name.replace('-ewram.bin','-iwram.bin'))
  if not iwpath.exists():continue
  e=p.read_bytes();iw=iwpath.read_bytes();save=word(iw,0x1240)-0x02000000
  if not 0<=save<0x3ffc0 or e[0x20601]&2:continue
  group,number=e[save+8:save+10];subx,suby=struct.unpack_from('<ii',e,0x38270)
  if abs(subx)>=16 or abs(suby)>=16:continue
  for index in range(16):
   at=0x38280+index*36
   if not e[at]&1 or e[at+1]&0x20 or tuple(e[at+9:at+11])!=(number,group):continue
   slot=e[at+35]
   if slot>=64:continue
   native=0x214d0+slot*68
   if e[native+62]&3!=3 or half(e,native+46)!=index:filtered+=1;continue
   cx,cy,px,py=struct.unpack_from('<4h',e,at+16)
   if(cx,cy)!=(px,py):continue
   wx,wy=actor_position(e,iw,index);ex=cx-7+half(e,native+36)/16;ey=cy-7+half(e,native+38)/16
   assert abs(wx-ex)<=.063 and abs(wy-ey)<=.063,(str(p),index,wx,wy,ex,ey)
   stationary+=1
 result={'passed':True,'sourceRomSha256':source_hash,'nativeCartridgeInverseCases':cases,'nativeRoutine':'080876FC','heldMovementFrames':motion,'stationaryActors':stationary,'nonFieldSpriteReusesRejected':filtered,'method':'Original cartridge Thumb conversion executed in isolated Unicorn; natural gameplay capture coordinates without extrapolation.'}
 out=ROOT/'build/monomyth-053/atlas/motion-validation.json';out.write_text(json.dumps(result,indent=2))
 print(json.dumps({k:v for k,v in result.items()if k!='heldMovementFrames'}));print('held movement frames',len(motion))
if __name__=='__main__':main()
