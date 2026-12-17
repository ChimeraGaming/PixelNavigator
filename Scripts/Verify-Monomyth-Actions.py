"""Run Monomyth's original routines to check companion action fixtures."""
from pathlib import Path
import importlib.util,json,struct,hashlib
ROOT=Path(__file__).resolve().parents[1];BASE=ROOT/'build/monomyth-053';OUT=BASE/'state/action-oracle';OUT.mkdir(parents=True,exist_ok=True)
spec=importlib.util.spec_from_file_location('native',ROOT/'Scripts/Monomyth-Native-Decode.py');native=importlib.util.module_from_spec(spec);spec.loader.exec_module(native)
rom=(BASE/'rom/monomyth_v1_0.gba').read_bytes();decoder=native.NativeDecoder(rom);cpu=decoder.uc;r=decoder.reg
fixture=BASE/'emulator/leave-center/town';ram=fixture.with_name(fixture.name+'-ewram.bin').read_bytes();iram=fixture.with_name(fixture.name+'-iwram.bin').read_bytes();natural=ram[0x25908:0x25908+100]

def reset():cpu.mem_write(0x02000000,ram);cpu.mem_write(0x03000000,iram)
def call(address,args,stack=()):
 sp=0x03007e00
 for reg,value in zip([r.UC_ARM_REG_R0,r.UC_ARM_REG_R1,r.UC_ARM_REG_R2,r.UC_ARM_REG_R3],args):cpu.reg_write(reg,value)
 cpu.reg_write(r.UC_ARM_REG_SP,sp);cpu.reg_write(r.UC_ARM_REG_LR,0x0203f001)
 for i,value in enumerate(stack):cpu.mem_write(sp+i*4,struct.pack('<I',value))
 cpu.emu_start(address|1,0x0203f000,count=2000000)
 assert cpu.reg_read(r.UC_ARM_REG_PC)==0x0203f000
 return cpu.reg_read(r.UC_ARM_REG_R0)
def setfield(field,value):cpu.mem_write(0x10000200,struct.pack('<I',value));call(0x08057f9c,[0x10000100,field,0x10000200])

cases=[];before=[];after=[]
for item in list(range(32,49))+list(range(53,59))+[63,64,65,66]+list(range(133,140))+[141,142]:
 for variant in range(4):
  reset();raw=bytearray(natural);struct.pack_into('<H',raw,86,[1,0,19,9][variant]);struct.pack_into('<I',raw,80,[0xff,0x80,0,0x88][variant]);cpu.mem_write(0x10000100,bytes(raw))
  if item in [53,54,55,56,138]:
   for move in range(4):setfield(17+move,0 if variant<3 else move+1)
   raw=bytearray(cpu.mem_read(0x10000100,100))
  result=call(0x08059d68,[0x10000100,item,0,1]);updated=bytes(cpu.mem_read(0x10000100,100))
  cases.append([item,1,result]);before.append(bytes(raw));after.append(updated)
(OUT/'medicine-before.bin').write_bytes(b''.join(before));(OUT/'medicine-after.bin').write_bytes(b''.join(after));(OUT/'medicine.tsv').write_text('\n'.join('\t'.join(map(str,row))for row in cases)+'\n')
# Native shiny predicate and SetMonData prove the exact coat field write for all PID shuffle orders.
records=(BASE/'state/oracle/records.bin').read_bytes();shinyBefore=[];shinyAfter=[];shinyRows=[]
for i in range(len(records)//100):
 reset();raw=records[i*100:(i+1)*100];cpu.mem_write(0x10000100,raw);species=call(0x080576f0,[0x10000100,11,0]);pid,ot=struct.unpack_from('<II',raw);coat=(pid^(pid>>8)^(pid>>16)^(pid>>24))&15;coat=1 if coat==0 else 14 if coat==15 else coat
 setfield(92,coat);updated=bytes(cpu.mem_read(0x10000100,100));recognized=call(0x0805d2d4,[ot,pid,species,coat]);shinyBefore.append(raw);shinyAfter.append(updated);shinyRows.append([species,coat,recognized])
(OUT/'shiny-before.bin').write_bytes(b''.join(shinyBefore));(OUT/'shiny-after.bin').write_bytes(b''.join(shinyAfter));(OUT/'shiny.tsv').write_text('\n'.join('\t'.join(map(str,row))for row in shinyRows)+'\n')
# Native inventory operations, including duplicate stacks and the split eight-slot register array.
inventory_before=[];inventory_after=[];inventory_rows=[]
def prepare_items(items):
 reset();decoder.heap=0x02001000
 for item,amount in items:assert call(0x080d74f0,[item,amount])==1
 return bytes(cpu.mem_read(0x02000000,0x40000))
def inventory_case(action,item,function,first=0,second=0):
 before=bytes(cpu.mem_read(0x02000000,0x40000));result=call(function,[item]);after=bytes(cpu.mem_read(0x02000000,0x40000));inventory_before.append(before);inventory_after.append(after);inventory_rows.append([action,item,first,second,result])
for item,amount in [(32,100),(133,100),(133,999)]:
 prepare_items([(32,2),(4,6),(item,amount)]);inventory_case('move_free',item,0x080d8258);inventory_case('move_back',item,0x080d836c)
prepare_items([(item,2)for item in [32,4,133,33,34,35,36,37,38,39]])
for item in [32,4,133,33,34,35,36,37,38,32,38,4,4]:inventory_case('register',item,0x081f3b54)
(OUT/'inventory-before.bin').write_bytes(b''.join(inventory_before));(OUT/'inventory-after.bin').write_bytes(b''.join(inventory_after));(OUT/'inventory.tsv').write_text('\n'.join('\t'.join(map(str,row))for row in inventory_rows)+'\n')
proof={'romSha256':hashlib.sha256(rom).hexdigest(),'nativeMedicineRoutine':'08059D68','nativeSetMonData':'08057F9C','nativeShinyPredicate':'0805D2D4','medicineCases':len(cases),'nativeShinyCases':len(shinyRows),'nativeInventoryCases':len(inventory_rows),'inputFixture':str(fixture),'actualGameWrites':0}
(OUT/'oracle.json').write_text(json.dumps(proof,indent=2));print(json.dumps(proof,indent=2))
