"""Replay copied Dawn of Souls saves locally without writing to ROM, save, or device."""
import argparse
import ctypes as c
import hashlib
import json
import struct
import zlib
from pathlib import Path
import numpy as np
from PIL import Image

class GameInfo(c.Structure):
    _fields_=[('path',c.c_char_p),('data',c.c_void_p),('size',c.c_size_t),('meta',c.c_char_p)]
class MemoryDescriptor(c.Structure):
    _fields_=[('flags',c.c_uint64),('ptr',c.c_void_p),('offset',c.c_size_t),('start',c.c_size_t),('select',c.c_size_t),('disconnect',c.c_size_t),('length',c.c_size_t),('addrspace',c.c_char_p)]
class MemoryMap(c.Structure):
    _fields_=[('descriptors',c.POINTER(MemoryDescriptor)),('count',c.c_uint)]
Environment=c.CFUNCTYPE(c.c_bool,c.c_uint,c.c_void_p)
Video=c.CFUNCTYPE(None,c.c_void_p,c.c_uint,c.c_uint,c.c_size_t)
Audio=c.CFUNCTYPE(None,c.c_int16,c.c_int16)
AudioBatch=c.CFUNCTYPE(c.c_size_t,c.c_void_p,c.c_size_t)
InputPoll=c.CFUNCTYPE(None)
InputState=c.CFUNCTYPE(c.c_int16,c.c_uint,c.c_uint,c.c_uint,c.c_uint)
BUTTONS={'none':-1,'a':8,'b':0,'up':4,'down':5,'left':6,'right':7,'start':3}

def state_payload(data):
    if data.startswith(b'#RZIPv\x01#'):
        expected=struct.unpack_from('<Q',data,12)[0]
        output=bytearray();offset=20
        while offset<len(data):
            size=struct.unpack_from('<I',data,offset)[0];offset+=4
            output.extend(zlib.decompress(data[offset:offset+size]));offset+=size
        if len(output)!=expected:raise ValueError('RZIP length mismatch')
        data=bytes(output)
    if data.startswith(b'RASTATE\x01'):
        offset=8
        while offset+8<=len(data):
            kind=data[offset:offset+4];size=struct.unpack_from('<I',data,offset+4)[0];offset+=8
            if kind==b'MEM ':return data[offset:offset+size]
            offset+=(size+7)&~7
        raise ValueError('RetroArch state has no MEM block')
    return data

class Replay:
    def __init__(self,rom,save,core_path,output):
        self.output=output;output.mkdir(parents=True,exist_ok=True)
        self.frame=0;self.button=-1;self.format=0;self.last_rgb=None;self.memory=[]
        self.core=c.CDLL(str(core_path));core=self.core
        self.rom=rom.read_bytes();self.rom_buffer=c.create_string_buffer(self.rom)
        self.directory=c.create_string_buffer(str(output.resolve()).encode())
        @Environment
        def environment(command,data):
            command&=0xffff
            if command in (9,31):c.cast(data,c.POINTER(c.c_char_p))[0]=c.cast(self.directory,c.c_char_p);return True
            if command==36:
                mapping=c.cast(data,c.POINTER(MemoryMap)).contents
                self.memory=[(int(mapping.descriptors[i].start),int(mapping.descriptors[i].ptr or 0)+int(mapping.descriptors[i].offset),int(mapping.descriptors[i].length)) for i in range(mapping.count)]
                return True
            if command==10:self.format=c.cast(data,c.POINTER(c.c_int))[0];return self.format in (0,1,2)
            return False
        @Video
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
        @Audio
        def audio(left,right):pass
        @AudioBatch
        def audio_batch(samples,count):return count
        @InputPoll
        def poll():pass
        @InputState
        def input_state(port,device,index,control):return int(device==1 and control==self.button)
        self.callbacks=(environment,video,audio,audio_batch,poll,input_state)
        for name,callback,kind in [('environment',environment,Environment),('video_refresh',video,Video),('audio_sample',audio,Audio),('audio_sample_batch',audio_batch,AudioBatch),('input_poll',poll,InputPoll),('input_state',input_state,InputState)]:
            fn=getattr(core,'retro_set_'+name);fn.argtypes=[kind];fn(callback)
        core.retro_init()
        core.retro_load_game.argtypes=[c.POINTER(GameInfo)];core.retro_load_game.restype=c.c_bool
        core.retro_get_memory_data.argtypes=[c.c_uint];core.retro_get_memory_data.restype=c.c_void_p
        core.retro_get_memory_size.argtypes=[c.c_uint];core.retro_get_memory_size.restype=c.c_size_t
        core.retro_serialize_size.restype=c.c_size_t
        core.retro_unserialize.argtypes=[c.c_void_p,c.c_size_t];core.retro_unserialize.restype=c.c_bool
        core.retro_serialize.argtypes=[c.c_void_p,c.c_size_t];core.retro_serialize.restype=c.c_bool
        info=GameInfo(str(rom).encode(),c.cast(self.rom_buffer,c.c_void_p),len(self.rom),None)
        if not core.retro_load_game(c.byref(info)):raise ValueError('Core rejected ROM')
        payload=state_payload(save.read_bytes());self.payload=c.create_string_buffer(payload)
        print('Core serialize size',core.retro_serialize_size(),'preserved payload',len(payload),flush=True)
        if not core.retro_unserialize(self.payload,len(payload)):raise ValueError('Core rejected preserved state')
        print('Memory maps',[(hex(a),n) for a,p,n in self.memory],flush=True)
        matches=[(p,n) for a,p,n in self.memory if a==0x02000000 and p and n>=0x40000]
        self.ram_pointer,self.ram_size=matches[0] if matches else (None,0)
        if not self.ram_pointer or self.ram_size<0x40000:raise ValueError('Core did not expose GBA EWRAM')
        self.events=[]
    def ram(self):return c.string_at(self.ram_pointer,self.ram_size)
    def sample(self):
        ram=self.ram();map_id=struct.unpack_from('<I',ram,0x1f20)[0];x,y=struct.unpack_from('<hh',ram,0x1f28)
        root=struct.unpack_from('<I',ram,0x1f1c)[0]+16-0x02000000
        result={'frame':self.frame,'mapId':map_id,'x':x,'y':y}
        if 0<=root<len(ram)-0xaa74:
            scene=root+0xbe0
            result.update(sceneMap=struct.unpack_from('<I',ram,scene+12)[0],layoutPointer=hex(struct.unpack_from('<I',ram,scene+20)[0]),playerSprite=ram[root+0x9050],playerFrame=hex(struct.unpack_from('<I',ram,root+0x906c)[0]))
        return result
    def run(self,button,frames):
        self.button=BUTTONS[button]
        previous=self.sample()
        for _ in range(frames):
            self.core.retro_run();self.frame+=1
            sample=self.sample()
            if sample['mapId']!=previous['mapId']:
                self.events.append(sample);self.capture(f'transition-{self.frame}');print('Transition',sample,flush=True)
            previous=sample
        self.button=-1
        result=self.sample();print(button,frames,result,flush=True);return result
    def capture(self,name):
        if self.last_rgb is not None:Image.fromarray(self.last_rgb).save(self.output/(name+'.png'))
        (self.output/(name+'-ewram.bin')).write_bytes(self.ram())
        labels={0x04000000:'io',0x05000000:'palette',0x06000000:'vram',0x07000000:'oam'}
        for address,pointer,length in self.memory:
            if address in labels:(self.output/(name+'-'+labels[address]+'.bin')).write_bytes(c.string_at(pointer,length))
        size=self.core.retro_serialize_size();snapshot=c.create_string_buffer(size)
        if self.core.retro_serialize(snapshot,size):(self.output/(name+'-native.state')).write_bytes(snapshot.raw)
        return self.sample()
    def close(self):self.core.retro_unload_game();self.core.retro_deinit()

def main():
    parser=argparse.ArgumentParser();parser.add_argument('rom',type=Path);parser.add_argument('save',type=Path);parser.add_argument('output',type=Path)
    parser.add_argument('--core',type=Path,default=Path(__file__).resolve().parents[3] / 'Tools/mgba/mgba_libretro.dll')
    parser.add_argument('--auto-story-exit',action='store_true')
    parser.add_argument('--steps',default='none:1')
    args=parser.parse_args();rom_hash=hashlib.sha256(args.rom.read_bytes()).hexdigest();save_hash=hashlib.sha256(args.save.read_bytes()).hexdigest()
    replay=Replay(args.rom,args.save,args.core,args.output);samples=[]
    try:
        for index,step in enumerate(args.steps.split(',')):
            button,frames=step.split(':');replay.run(button,int(frames));samples.append(replay.capture(f'{index:02d}-{button}'))
        if args.auto_story_exit:
            for index in range(60):
                replay.run('a',1);replay.run('none',120)
                sample=replay.capture(f'dialogue-{index:02d}')
                rgb=replay.last_rgb[:50].astype(np.int16)
                blue=int(((rgb[:,:,2]>rgb[:,:,0]*1.4)&(rgb[:,:,2]>rgb[:,:,1]*1.4)&(rgb[:,:,2]>60)).sum())
                print('Dialogue bluepixels',blue,flush=True)
                if sample['mapId']==57 and blue<2000:break
            samples.append(replay.capture('king-finished'))
            replay.run('down',600);replay.run('none',120);samples.append(replay.capture('castle-exit'))
        report={'romSha256':rom_hash,'preservedSaveSha256':save_hash,'events':replay.events,'samples':samples}
        (args.output/'replay.json').write_text(json.dumps(report,indent=2)+'\n')
    finally:replay.close()
    assert hashlib.sha256(args.rom.read_bytes()).hexdigest()==rom_hash
    assert hashlib.sha256(args.save.read_bytes()).hexdigest()==save_hash
    print('Preserved ROM and savestate hashes unchanged',flush=True)

if __name__=='__main__':main()
