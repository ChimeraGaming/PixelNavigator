"""Extract native room tables and CHR graphics from the decoded FMRE capture."""
import argparse, base64, json, struct, zipfile
from pathlib import Path

p=argparse.ArgumentParser()
p.add_argument('capture',type=Path)
p.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1])
args=p.parse_args()
ram=(args.capture/'0-ram.bin').read_bytes()
header=(args.capture/'0-header.bin').read_bytes()
assert header[12:16]==b'FMRE' and header[28]==0
assert len(ram)==0x40000
def half(at): return struct.unpack_from('<H',ram,at)[0]
def b64(data): return base64.b64encode(data).decode()
gfxsets={1:[3,4,5,6,25,22],2:[4,5,7,8,9,25,22],3:[5,10,11,12,13,14,26,28,25,22],4:[4,5,10,15,16,17,25,22],5:[4,5,10,18,19,25,22]}
common=[0,20,23,24,25,22]
regions=[]
entries={}
for bank in range(1,6):
    base=bank*0x4000-0x8000
    def byte(addr): return ram[base+addr]
    def ptr(addr): return half(base+addr)
    roomtable=ptr(0x959a); structures=ptr(0x959c); macros=ptr(0x959e)
    count=(structures-roomtable)//2
    assert 1<=count<=64
    rooms=[]; doors=[]; enemies=[]
    for number in range(count):
        pos=ptr(roomtable+number*2)
        default=byte(pos); pos+=1
        tiles=bytearray([255]*960+[default*0x55]*64)
        while byte(pos)<0xfd:
            origin,index,palette=byte(pos),byte(pos+1),byte(pos+2);pos+=3
            at=(origin>>4)*64+(origin&15)*2
            sp=ptr(structures+index*2); row=0
            while byte(sp)!=255:
                width=byte(sp)&15 or 16; start=(byte(sp)>>4)*2;sp+=1
                for x in range(width):
                    macro=byte(sp);sp+=1; target=at+row*64+start+x*2
                    for i,offset in enumerate((0,1,32,33)):
                        if target+offset<960: tiles[target+offset]=byte(macros+macro*4+i)
                    ty,tx=divmod(target,32); attribute_index=960+(ty//4)*8+tx//4
                    shift=((ty%4)//2)*4+((tx%4)//2)*2
                    if attribute_index<1024: tiles[attribute_index]=(tiles[attribute_index]&~(3<<shift))|(palette<<shift)
                row+=1
                assert row<32
        flags=0; spawns=[]
        if byte(pos)==0xfd:
            pos+=1
            for _ in range(50):
                kind=byte(pos)
                if kind==255: break
                if kind&15==2:
                    side=byte(pos+1)&0xf0
                    flags|=2 if side==0xa0 else 1 if side==0xb0 else 0
                if kind&15==1:
                    enemy,xy=byte(pos+1),byte(pos+2)
                    spawns.append([kind>>4,enemy,(xy&15)*16+12,(xy&240)+8])
                pos+=2 if kind&15 in (2,4) else 3
        rooms.append(b64(tiles));doors.append(flags);enemies.append(spawns)
        entries[f'rooms/{bank}_{number}.bin']=tiles
    gfx=bytearray(8192)
    for idx in common+gfxsets[bank]:
        at=0x1c000+0x6e0+idx*7
        sourcebank=ram[at];source=half(at+1);dest=half(at+3);length=half(at+5)
        sourceat=sourcebank*0x4000+source-0x8000
        assert 0<=sourceat and sourceat+length<=0x20000 and dest+length<=8192
        gfx[dest:dest+length]=ram[sourceat:sourceat+length]
    def frames(table,count,placement):
        result=[]
        for frame in range(count):
            at=ptr(table+frame*2);head=byte(at);place=ptr(placement+(head&15)*2)
            pieces=[];offsety=offsetx=pi=0;control=-1;at+=3
            radius=byte(at-2)
            for _ in range(128):
                tile=byte(at);at+=1
                if tile==255: break
                if tile==254: pi+=2;continue
                if tile==253: control=byte(at);at+=1;continue
                if tile==252:
                    offsety+=struct.unpack('b',bytes([byte(at)]))[0]
                    offsetx+=struct.unpack('b',bytes([byte(at+1)]))[0];at+=2;continue
                dy=struct.unpack('b',bytes([byte(place+pi)]))[0]
                dx=struct.unpack('b',bytes([byte(place+pi+1)]))[0];pi+=2
                pieces.append([dy,dx,tile,control,offsety,offsetx])
            else: raise ValueError('Invalid frame program')
            result.append({'head':head,'radius':radius,'pieces':pieces})
        return result
    frame1,frame2,placement=ptr(0x95a0),ptr(0x95a2),ptr(0x95a4)
    enemyframes=frames(frame1,128,placement)+frames(frame2,(placement-frame2)//2,placement)
    animation=ptr(0x95a6)
    initial=[byte(animation+byte(0x963b+i)) for i in range(32)]
    # Each area bank contains the shared object tables.
    objects=frames(0x860b,(0x86df-0x860b)//2,0x86df)
    pickups=[];row=ptr(0x9598);visited=set()
    while row!=0xffff:
        assert row not in visited;visited.add(row)
        y=byte(row);nextrow=ptr(row+1);column=row+3
        for _ in range(32):
            x=byte(column);nextcolumn=byte(column+1);at=column+2
            for _ in range(32):
                kind=byte(at)&15
                if kind==0: break
                if kind==2:
                    xy=byte(at+2);pickups.append([x,y,byte(at+1),(xy&15)*16+8,(xy&240)+8])
                at+={1:3,2:3,3:1,4:2,5:2,6:1,7:1,8:1,9:2,10:1}[kind]
            if nextcolumn==255: break
            column+=nextcolumn
        row=nextrow
    regions.append({'bank':bank,'name':['Brinstar','Norfair','Tourian','Kraid','Ridley'][bank-1],
                    'rooms':rooms,'doors':doors,'chr':b64(gfx),
                    'enemies':enemies,'frames':enemyframes,'objects':objects,'initial':initial,'pickups':pickups,
                    'health':list(ram[base+0x962b:base+0x963b])})
    entries[f'graphics/{bank}.bin']=gfx
catalog={'code':'FMRE','revision':0,'regions':regions}
catalogdata=json.dumps(catalog,separators=(',',':')).encode()
entries['catalog.json']=catalogdata
target=args.root/'Maps/GBA/metroid/metroid_classic_nes/usa-europe-rev0/metroid_classic_nes_maps_usa_europe_rev0_part01.zip'
target.parent.mkdir(parents=True,exist_ok=True)
with zipfile.ZipFile(target,'w',zipfile.ZIP_DEFLATED,compresslevel=9) as z:
    for name,data in entries.items(): z.writestr(name,data)
bundles=args.root/'Scripts/bundled-maps.json'
groups=json.loads(bundles.read_text(encoding='utf-8-sig'))
groups=[g for g in groups if g['game']!='metroid_classic_nes']
groups.append({'game':'metroid_classic_nes','archives':[target.relative_to(args.root).as_posix()], 'entries':['catalog.json']})
bundles.write_text(json.dumps(groups,separators=(',',':')),encoding='utf8')
print('Extracted',sum(len(r['rooms']) for r in regions),'original rooms and all five native CHR sets to',target)
