"""Private FF2 table and fresh-game probe. Does not access a device or write ROM/save files."""
import argparse
import ctypes as c
import hashlib
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image, ImageChops

spec=importlib.util.spec_from_file_location('replay',Path(__file__).with_name('Replay-DawnOfSouls.py'))
replay=importlib.util.module_from_spec(spec);spec.loader.exec_module(replay)

class BootCore:
    def __init__(self,rom,core_path,output,state=None):
        self.output=output;output.mkdir(parents=True,exist_ok=True)
        self.frame=0;self.button=-1;self.format=0;self.last_rgb=None;self.memory=[];self.samples=[]
        self.core=c.CDLL(str(core_path));core=self.core
        self.rom=rom.read_bytes();self.rom_buffer=c.create_string_buffer(self.rom)
        self.directory=c.create_string_buffer(str(output.resolve()).encode())
        @replay.Environment
        def environment(command,data):
            command&=0xffff
            if command in (9,31):c.cast(data,c.POINTER(c.c_char_p))[0]=c.cast(self.directory,c.c_char_p);return True
            if command==36:
                mapping=c.cast(data,c.POINTER(replay.MemoryMap)).contents
                self.memory=[(int(mapping.descriptors[i].start),int(mapping.descriptors[i].ptr or 0)+int(mapping.descriptors[i].offset),int(mapping.descriptors[i].length)) for i in range(mapping.count)]
                return True
            if command==10:self.format=c.cast(data,c.POINTER(c.c_int))[0];return self.format in (0,1,2)
            return False
        @replay.Video
        def video(data,width,height,pitch):
            if not data:return
            raw=c.string_at(data,pitch*height)
            if self.format==1:
                px=np.frombuffer(raw,dtype='<u4').reshape(height,pitch//4)[:,:width]
                self.last_rgb=np.stack(((px>>16)&255,(px>>8)&255,px&255),axis=-1).astype(np.uint8)
            else:
                px=np.frombuffer(raw,dtype='<u2').reshape(height,pitch//2)[:,:width]
                shifts=(11,5,0) if self.format==2 else (10,5,0);masks=(31,63,31) if self.format==2 else (31,31,31)
                self.last_rgb=np.stack(tuple(((px>>shift)&mask)*255//mask for shift,mask in zip(shifts,masks)),axis=-1).astype(np.uint8)
        @replay.Audio
        def audio(left,right):pass
        @replay.AudioBatch
        def audio_batch(samples,count):return count
        @replay.InputPoll
        def poll():pass
        @replay.InputState
        def input_state(port,device,index,control):return int(device==1 and control==self.button)
        self.callbacks=(environment,video,audio,audio_batch,poll,input_state)
        for name,callback,kind in [('environment',environment,replay.Environment),('video_refresh',video,replay.Video),('audio_sample',audio,replay.Audio),('audio_sample_batch',audio_batch,replay.AudioBatch),('input_poll',poll,replay.InputPoll),('input_state',input_state,replay.InputState)]:
            fn=getattr(core,'retro_set_'+name);fn.argtypes=[kind];fn(callback)
        core.retro_init()
        core.retro_load_game.argtypes=[c.POINTER(replay.GameInfo)];core.retro_load_game.restype=c.c_bool
        core.retro_serialize_size.restype=c.c_size_t
        core.retro_unserialize.argtypes=[c.c_void_p,c.c_size_t];core.retro_unserialize.restype=c.c_bool
        core.retro_serialize.argtypes=[c.c_void_p,c.c_size_t];core.retro_serialize.restype=c.c_bool
        info=replay.GameInfo(str(rom).encode(),c.cast(self.rom_buffer,c.c_void_p),len(self.rom),None)
        if not core.retro_load_game(c.byref(info)):raise ValueError('Core rejected ROM')
        if state:
            payload=replay.state_payload(state.read_bytes());self.payload=c.create_string_buffer(payload)
            if not core.retro_unserialize(self.payload,len(payload)):raise ValueError('Core rejected local state')
    def run(self,button,frames):
        self.button=replay.BUTTONS[button]
        for _ in range(frames):self.core.retro_run();self.frame+=1
        self.button=-1
        sample=self.sample();self.samples.append(sample);print('Frame',self.frame,button,frames,sample,flush=True)
    def sample(self):
        matches=[(p,n) for a,p,n in self.memory if a==0x02000000]
        result={'frame':self.frame}
        if not matches:return result
        data=c.string_at(matches[0][0],matches[0][1]);word=lambda at:struct.unpack_from('<I',data,at)[0]
        try:
            if word(0x1f24)!=0x08edc468:return result
            game=word(0x1f1c)+16-0x02000000;field=word(game)-0x02000000
            position=word(field+0x1562c)-0x02000000
            result.update(part=2,field=hex(field+0x02000000),mapId=struct.unpack_from('<H',data,field+0x14db6)[0],
                          x=(struct.unpack_from('<H',data,position+0x24)[0]>>4)+8,
                          y=(struct.unpack_from('<H',data,position+0x26)[0]>>4)+8)
        except (IndexError,struct.error):pass
        return result
    def capture(self,name):
        if self.last_rgb is not None:Image.fromarray(self.last_rgb).save(self.output/(name+'.png'))
        labels={0x02000000:'ewram',0x03000000:'iwram',0x04000000:'io',0x05000000:'palette',0x06000000:'vram',0x07000000:'oam'}
        for address,pointer,length in self.memory:
            if address in labels:(self.output/(name+'-'+labels[address]+'.bin')).write_bytes(c.string_at(pointer,length))
        size=self.core.retro_serialize_size();snapshot=c.create_string_buffer(size)
        if self.core.retro_serialize(snapshot,size):(self.output/(name+'-native.state')).write_bytes(snapshot.raw)
        (self.output/(name+'.json')).write_text(json.dumps(self.sample(),indent=2)+'\n')
    def close(self):self.core.retro_unload_game();self.core.retro_deinit()

def layout_header(rom,offset):
    if offset<0 or offset+4>len(rom) or rom[offset]!=0x10:return None
    size=int.from_bytes(rom[offset+1:offset+4],'little')
    if not 16<=size<=0x80008:return None
    out=bytearray();source=offset+4
    try:
        while len(out)<8:
            flags=rom[source];source+=1
            for bit in range(8):
                if len(out)>=8:break
                if flags&(0x80>>bit):
                    a,b=rom[source:source+2];source+=2;count=(a>>4)+3;distance=(((a&15)<<8)|b)+1
                    if distance>len(out):return None
                    for _ in range(count):out.append(out[-distance])
                else:out.append(rom[source]);source+=1
    except (IndexError,ValueError):return None
    kind,width,height=struct.unpack_from('<IHH',out)
    if kind not in (0,1) or not 1<=width<=512 or not 1<=height<=512:return None
    if size!=((8+width*height*2+3)&~3):return None
    return {'kind':kind,'width':width,'height':height,'decodedBytes':size}

def scan(rom):
    candidates={};headers={}
    for offset in range(0,len(rom)-32,4):
        pointer,tileset,mode=struct.unpack_from('<III',rom,offset)
        if not 0x08000000<=pointer<0x09000000 or tileset>=128 or mode>2:continue
        resource=pointer-0x08000000
        if resource not in headers:headers[resource]=layout_header(rom,resource)
        if headers[resource]:candidates[offset]={'offset':offset,'layoutOffset':resource,'tileset':tileset,'mode':mode,**headers[resource]}
    runs=[]
    for offset in sorted(candidates):
        if offset-32 in candidates:continue
        row=[];current=offset
        while current in candidates:row.append(candidates[current]);current+=32
        if len(row)>=4:runs.append({'table':hex(offset),'count':len(row),'records':row})
    return runs


class NativeCodec:
    """Run the ROM's own common resource decoder on an ARMv4T CPU."""
    def __init__(self,rom):
        import sys
        sys.path.insert(0,str(Path(__file__).resolve().parents[3]/'Tools/pylibs'))
        from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB
        from unicorn.arm_const import UC_CPU_ARM_TI925T
        self.u=Uc(UC_ARCH_ARM,UC_MODE_THUMB);self.u.ctl_set_cpu_model(UC_CPU_ARM_TI925T)
        self.u.mem_map(0x08000000,0x1000000);self.u.mem_write(0x08000000,rom)
        self.u.mem_map(0x02000000,0x40000);self.rom=rom;self.cache={}
    def decode(self,offset):
        if offset in self.cache:return self.cache[offset]
        from unicorn.arm_const import UC_ARM_REG_SP,UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_LR,UC_ARM_REG_PC
        size=struct.unpack_from('<I',self.rom,offset)[0]>>8
        if self.rom[offset]!=0x70 or not 0<size<=0x20000:raise ValueError(f'Invalid resource {offset:X}')
        u=self.u;u.mem_write(0x02000000,bytes(0x40000));u.reg_write(UC_ARM_REG_SP,0x0203fff0)
        u.reg_write(UC_ARM_REG_R0,0x08000000+offset);u.reg_write(UC_ARM_REG_R1,0x02001000)
        u.reg_write(UC_ARM_REG_LR,0x08000001);u.emu_start(0x08011815,0x08000000,count=50000000)
        if u.reg_read(UC_ARM_REG_PC)!=0x08000000:raise ValueError(f'Decoder did not return for {offset:X}')
        out=bytes(u.mem_read(0x02001000,size));self.cache[offset]=out;return out

def resource_pointer(rom,table,index):
    pointer=struct.unpack_from('<I',rom,table+index*4)[0]-0x08000000
    if not 0<=pointer<len(rom):raise ValueError('Invalid FF2 resource pointer')
    return pointer

def render_metatile(rom,codec,map_id,tile_id):
    """Render one original FF2 16-pixel metatile, with palette index zero transparent."""
    record=0x24a2a8+map_id*84;ids=struct.unpack_from('<42H',rom,record)
    graphics=bytearray(0x8000);palette=bytearray(512)
    for slot,index in enumerate(ids[:16]):
        if index!=0xffff:graphics[slot*0x800:(slot+1)*0x800]=codec.decode(resource_pointer(rom,0x247eb4,index))
    for slot,index in enumerate(ids[16:32]):
        if index!=0xffff:
            pointer=resource_pointer(rom,0x2484a8,index);palette[slot*32:(slot+1)*32]=rom[pointer:pointer+32]
    colors=[tuple((((color>>shift)&31)<<3)|(((color>>shift)&31)>>2) for shift in (0,5,10))+(255,) for color in struct.unpack('<256H',palette)]
    tsa=resource_pointer(rom,0x247d94,ids[32]&0x7fff);image=Image.new('RGBA',(16,16));pixels=image.load()
    for corner,entry in enumerate(struct.unpack_from('<4H',rom,tsa+(tile_id&0x3fff)*8)):
        graphic=entry&1023;bank=entry>>12
        for y in range(8):
            for x in range(8):
                sx=7-x if entry&0x400 else x;sy=7-y if entry&0x800 else y
                value=graphics[graphic*32+sy*4+sx//2];value=(value>>(4*(sx&1)))&15
                if value:pixels[(corner&1)*8+x,(corner>>1)*8+y]=colors[bank*16+value]
    return image


def world_terrain(rom,codec,variant=0):
    """Render the native two-layer world, including coordinate-dependent texture banks."""
    if not 0<=variant<8:raise ValueError('Invalid native FF2 world profile')
    graphics=bytearray(0x8000)
    base=codec.decode(0x5bed7c)[8:]
    graphics[:len(base)]=base
    overlay=bytearray(codec.decode(0x5c2c60)[8:])
    overlay.extend(graphics[0x4000:0x4680]);overlay.extend(overlay[0x300:0x600])
    if variant&1:overlay[0xf00:0x1300]=bytes(0x400)
    if not variant&4:overlay[0x1300:0x1580]=bytes(0x280)
    if variant&2:
        graphics[0x4680:0x4bc0]=codec.decode(0x5c317c)[8:]
        graphics[0x2000:0x2080]=codec.decode(0x5c3390)[8:]
        overlay[0x600:0xf00]=codec.decode(0x5c33d0)[8:]
        overlay[0x1580:0x1880]=codec.decode(0x5c3760)[8:]
    graphics[0x7fc0:0x8000]=bytes(64)
    palette=bytearray(512);palette[:0x120]=rom[0x5c1fec:0x5c210c];palette[:2]=bytes(2)
    colors=[]
    for color in struct.unpack('<256H',palette):
        colors.append(tuple((((color>>shift)&31)<<3)|(((color>>shift)&31)>>2) for shift in (0,5,10)))
    grid=np.frombuffer(rom[0x8a89f8:0x8c89f8],dtype='<u2').reshape(256,256)
    image=Image.new('RGBA',(4096,4096),colors[0]+(255,));cache={}
    for y in range(256):
        for x in range(256):
            cell=int(grid[y,x])
            region=0 if y<=41 else 1 if y<=129 and x<=84 else 2 if y<=129 and x<=122 else 3 if y<=129 else 4
            key=(region,cell)
            if key not in cache:
                front=bytearray(graphics[0x4000:0x8000])
                if region==0:front[:0x300]=overlay[:0x300]
                elif region in (1,2,3):
                    front[:0x300]=overlay[0x600:0x900]
                    second=0x300 if region==1 else 0x1580 if region==2 else 0xc00
                    front[0x300:0x600]=overlay[second:second+0x300]
                else:front[:0x680]=overlay[0xf00:0x1580]
                tile=Image.new('RGBA',(16,16));pixels=tile.load()
                for table,index,chars in [(0x25239c,cell>>8,graphics),(0x252468,cell&255,front)]:
                    mapped=struct.unpack_from('<H',rom,table+index*2)[0]
                    for corner,graphic in enumerate(rom[0x88cc10+mapped*4:0x88cc14+mapped*4]):
                        for py in range(8):
                            for px in range(8):
                                color=chars[graphic*64+py*8+px]
                                if color:pixels[(corner&1)*8+px,(corner>>1)*8+py]=colors[color]+(255,)
                cache[key]=tile
            image.alpha_composite(cache[key],(x*16,y*16))
    return image,{'contentBounds':[0,0,4096,4096],'mapId':0,'width':4096,'height':4096,'recordOffset':0x24a2a8,
                  'layoutOffset':0x24a2a8,'worldVariant':variant,'worldGridOffset':0x8a89f8,'worldTsaOffset':0x88cc10},[grid.tobytes()],bytes(graphics),bytes(palette)


def map_terrain(rom,codec,map_id):
    if not 0<=map_id<393:raise ValueError('Invalid FF2 map ID')
    if map_id==0:return world_terrain(rom,codec)
    record=0x24a2a8+map_id*84
    ids=struct.unpack_from('<42H',rom,record)
    layers=[]
    for table,index in [(0x2499f4,33),(0x249e4c,34),(0x249540,35)]:
        layer=codec.decode(resource_pointer(rom,table,ids[index]&0x7fff))
        if ids[index]&0x8000:layer=np.frombuffer(layer,dtype='<u2').reshape(48,48)[:,::-1].copy().tobytes()
        layers.append(layer)
    side=256 if map_id==0 else 48
    if any(len(layer)!=side*side*2 for layer in layers):raise ValueError(f'Unexpected FF2 map dimensions for {map_id}')
    graphics=bytearray(0x8000);palette=bytearray(512)
    for slot,index in enumerate(ids[:16]):
        if index!=0xffff:
            chunk=codec.decode(resource_pointer(rom,0x247eb4,index))
            if len(chunk)!=0x800:raise ValueError('Unexpected FF2 tile chunk size')
            graphics[slot*0x800:(slot+1)*0x800]=chunk
    for slot,index in enumerate(ids[16:32]):
        if index!=0xffff:
            pointer=resource_pointer(rom,0x2484a8,index)
            palette[slot*32:(slot+1)*32]=rom[pointer:pointer+32]
    tsa=resource_pointer(rom,0x247d94,ids[32]&0x7fff)
    colors=[]
    for color in struct.unpack('<256H',palette):
        colors.append(tuple((((color>>shift)&31)<<3)|(((color>>shift)&31)>>2) for shift in (0,5,10)))
    image=Image.new('RGBA',(side*16,side*16),colors[0]+(255,));cache={}
    # The third grid is native map attributes, not a graphical layer.
    for layer in layers[:2]:
        for y in range(side):
            for x in range(side):
                tile=struct.unpack_from('<H',layer,(y*side+x)*2)[0]&0x3fff
                if tile not in cache:
                    metatile=Image.new('RGBA',(16,16));pixels=metatile.load()
                    for corner,entry in enumerate(struct.unpack_from('<4H',rom,tsa+tile*8)):
                        graphic=entry&1023;bank=entry>>12
                        for py in range(8):
                            for px in range(8):
                                sx=7-px if entry&0x400 else px;sy=7-py if entry&0x800 else py
                                value=graphics[graphic*32+sy*4+sx//2];value=(value>>(4*(sx&1)))&15
                                if value:pixels[(corner&1)*8+px,(corner>>1)*8+py]=colors[bank*16+value]+(255,)
                    cache[tile]=metatile
                image.alpha_composite(cache[tile],(x*16,y*16))
    bounds=ImageChops.difference(image.convert('RGB'),Image.new('RGB',image.size,colors[0])).getbbox()
    return image,{'contentBounds':list(bounds) if bounds else None,'mapId':map_id,'width':side*16,'height':side*16,'recordOffset':record,'layoutOffset':record,'layerIds':list(ids[33:36]),'tsaOffset':tsa,
                  'layerOffsets':[resource_pointer(rom,table,ids[index]&0x7fff) for table,index in [(0x2499f4,33),(0x249e4c,34),(0x249540,35)]]},layers,bytes(graphics),bytes(palette)


def main():
    parser=argparse.ArgumentParser();parser.add_argument('rom',type=Path);parser.add_argument('output',type=Path)
    parser.add_argument('--core',type=Path,default=Path(__file__).resolve().parents[3] / 'Tools/mgba/mgba_libretro.dll')
    parser.add_argument('--auto-unblock',action='store_true')
    parser.add_argument('--render-map',type=int);parser.add_argument('--render-all',action='store_true');parser.add_argument('--render-world',action='store_true')
    parser.add_argument('--state',type=Path);parser.add_argument('--scan-only',action='store_true')
    parser.add_argument('--steps',default='none:380,start:6,none:264,right:6,a:6,none:300,start:6,none:300')
    args=parser.parse_args();rom=args.rom.read_bytes();rom_hash=hashlib.sha256(rom).hexdigest();args.output.mkdir(parents=True,exist_ok=True)
    if args.render_world:
        codec=NativeCodec(rom);variants={};metadata=None
        for variant in range(8):
            image,metadata,*_=world_terrain(rom,codec,variant);name=f'ff2_000-v{variant}.png';image.save(args.output/name);variants[str(variant)]=name;print('Rendered FF2 world profile',variant,flush=True)
        metadata['worldVariant']=0;metadata['variantFiles']=variants;metadata['file']=variants['0']
        (args.output/'catalog.json').write_text(json.dumps({'romSha256':rom_hash,'maps':{'0':metadata}},indent=2)+'\n');return
    if args.render_map is not None or args.render_all:
        codec=NativeCodec(rom);catalog={}
        for map_id in (range(1,393) if args.render_all else [args.render_map]):
            image,metadata,layers,graphics,palette=map_terrain(rom,codec,map_id)
            image.save(args.output/f'ff2_{map_id:03d}.png');catalog[str(map_id)]=metadata
            for index,layer in enumerate(layers):(args.output/f'ff2_{map_id:03d}-layer{index}.bin').write_bytes(layer)
            if not args.render_all:
                (args.output/f'ff2_{map_id:03d}-graphics.bin').write_bytes(graphics)
                (args.output/f'ff2_{map_id:03d}-palette.bin').write_bytes(palette)
            print('Rendered FF2 map',map_id,flush=True)
        (args.output/'catalog.json').write_text(json.dumps({'romSha256':rom_hash,'unrenderedMapIds':[0] if args.render_all else [],'maps':catalog},indent=2)+'\n')
        return
    if args.scan_only:
        runs=scan(rom);(args.output/'map-table-candidates.json').write_text(json.dumps(runs,indent=2)+'\n');print([(r['table'],r['count']) for r in runs]);return
    core=BootCore(args.rom,args.core,args.output,args.state)
    try:
        for index,step in enumerate(args.steps.split(',')):
            button,frames=step.split(':');core.run(button,int(frames));core.capture(f'{index:02d}-{button}')
        if args.auto_unblock:
            for index in range(60):
                before=core.sample();core.run('a',1);core.run('none',180);core.run('down',16);core.run('none',16)
                after=core.sample();core.capture(f'unblock-{index:02d}')
                if before.get('mapId')==after.get('mapId') and (before.get('x'),before.get('y'))!=(after.get('x'),after.get('y')):break
            core.run('right',32);core.run('none',16);core.run('down',320);core.run('none',120);core.capture('walk-out')
        (args.output/'samples.json').write_text(json.dumps(core.samples,indent=2)+'\n')
    finally:core.close()
    assert hashlib.sha256(args.rom.read_bytes()).hexdigest()==rom_hash
    print('ROM unchanged',rom_hash)

if __name__=='__main__':main()
