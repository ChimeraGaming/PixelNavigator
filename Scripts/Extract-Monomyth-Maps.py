"""Extract the supplied Monomyth 1.0 cartridge's native maps and map events."""

import argparse
import hashlib
import importlib.util
import io
import json
import struct
from collections import Counter
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / 'build/monomyth-053/rom/monomyth_v1_0.gba'
STAGE = ROOT / 'build/monomyth-053/atlas/stage/games/pokemon_monomyth'
SHA256 = '9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db'
GROUP_TABLE = 0x86EED8
GROUP_COUNTS = (92,13,6,24,15,24,24,14,7,4,25,9,9,13,3,56,6,42,14,7,14,29,0,0,0,36,54,6,50,14,6,46,46,12)
DIRECTIONS = {1:'south',2:'north',3:'west',4:'east',5:'dive',6:'emerge'}
spec = importlib.util.spec_from_file_location('waterblue', ROOT / 'Scripts/Extract-WaterBlue-Maps.py')
helpers = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helpers)


class Extractor:
    def __init__(self, data, out):
        self.b = data
        self.out = out
        self.cache = {}
        self.aliases = {}
        self.layouts = {}
        self.resources = {}
        self.warnings = []
        self.out.mkdir(parents=True, exist_ok=True)

    def u16(self, at):
        return struct.unpack_from('<H', self.b, at)[0]

    def u32(self, at):
        return struct.unpack_from('<I', self.b, at)[0]

    def ptr(self, at):
        value = self.u32(at)-0x08000000
        if not 0 <= value < len(self.b):
            raise ValueError(f'Invalid pointer at {at:X}')
        return value

    def write(self, path, data):
        destination = self.out / path
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(data)
        return path

    def json(self, path, data):
        return self.write(path, json.dumps(data, ensure_ascii=False, separators=(',',':')).encode('utf8'))

    def content(self, folder, extension, data):
        digest = hashlib.sha256(data).hexdigest()
        path = f'{folder}/content_{digest}.{extension}'
        if not (self.out / path).exists():
            self.write(path, data)
        return path

    def png(self, image, folder='maps'):
        result = io.BytesIO()
        Image.fromarray(image).save(result, format='PNG', optimize=True)
        return self.content(folder, 'png', result.getvalue())

    def rows(self):
        result=[]
        for group,count in enumerate(GROUP_COUNTS):
            start=self.ptr(GROUP_TABLE+group*4)
            for number in range(count):
                header=self.ptr(start+number*4)
                layout=self.ptr(header)
                width,height=self.u32(layout),self.u32(layout+4)
                if not 1<=width<=512 or not 1<=height<=512 or width*height>40000:
                    raise ValueError(f'Invalid map dimensions {group}:{number}')
                result.append((group,number,header,layout,width,height))
        assert len(result)==720
        return result

    def graphics(self, tileset):
        at=self.ptr(tileset+4)
        if self.b[tileset]:
            # This original test map deliberately references a zero-length stream.
            size=int.from_bytes(self.b[at+1:at+4],'little')
            if not size:
                self.warnings.append({'tileset':hex(tileset),'reason':'native zero-length graphics stream'})
                return b''
            result=helpers.decompress(self.b,at)
            if len(result)>16384:
                raise ValueError(f'Oversize native tileset {tileset:X}')
            return result
        return self.b[at:at+16384]

    def sheet(self, primary, secondary):
        key=(primary,secondary)
        if key in self.cache:
            return self.cache[key]
        gfx=bytearray(32768)
        for tileset,offset in [(primary,0),(secondary,16384)]:
            data=self.graphics(tileset)
            gfx[offset:offset+len(data)]=data
        pal=bytearray(512)
        pa,pb=self.ptr(primary+8),self.ptr(secondary+8)
        pal[:192]=self.b[pa:pa+192]
        pal[192:416]=self.b[pb+192:pb+416]
        pal[:2]=b'\0\0'
        words=np.frombuffer(pal,dtype='<u2')
        colors=np.stack([(words&31)*255//31,((words>>5)&31)*510//63,((words>>10)&31)*255//31,np.full(256,255)],axis=-1).astype(np.uint8)
        nib=np.frombuffer(gfx,dtype=np.uint8).reshape(1024,8,4)
        tiles=np.stack([nib&15,nib>>4],axis=-1).reshape(1024,8,8)
        composite=np.empty((1024,16,16,4),dtype=np.uint8)
        composite[:]=colors[0]
        layers=[]
        metadata=bytearray(1024*24)
        attributes=bytearray(1024*2)
        for base,count,tileset in [(0,512,primary),(512,512,secondary)]:
            at=self.ptr(tileset+12)
            ap=self.ptr(tileset+16)
            # Match the native getter's full 10-bit range. Development layouts
            # can deliberately address beyond a nominal secondary definition;
            # those reads still use original adjacent cartridge data.
            metadata[base*24:(base+count)*24]=self.b[at:at+count*24]
            attributes[base*2:(base+count)*2]=self.b[ap:ap+count*2]
        meta=np.frombuffer(metadata,dtype='<u2').reshape(1024,3,4)
        for index in range(3):
            layer=np.zeros((1024,16,16,4),dtype=np.uint8)
            for part in range(4):
                entries=meta[:,index,part]
                pixels=tiles[entries&1023].copy()
                fy=(entries&2048)!=0
                fx=(entries&1024)!=0
                pixels[fy]=pixels[fy,::-1]
                pixels[fx]=pixels[fx,:,::-1]
                rgba=colors[(entries>>12)[:,None,None]*16+pixels].copy()
                rgba[:,:, :,3]=np.where(pixels==0,0,255)
                layer[:,(part//2)*8:(part//2)*8+8,(part%2)*8:(part%2)*8+8]=rgba
            visible=layer[:,:,:,3]>0
            composite[visible]=layer[visible]
            layers.append(layer)
        source=bytes(gfx)+bytes(pal)+bytes(metadata)+bytes(attributes)
        source_path=self.content('native/tilesets','bin',source)
        self.resources[f'{primary:x}:{secondary:x}']={'file':source_path,'primary':primary+0x8000000,'secondary':secondary+0x8000000,'graphicsBytes':32768,'paletteBytes':512,'metatileBytes':24576,'attributeBytes':2048}
        self.cache[key]=(composite,layers,source_path)
        return self.cache[key]

    def render(self, layout, width, height):
        if layout in self.layouts:
            return self.layouts[layout]
        primary,secondary=self.ptr(layout+16),self.ptr(layout+20)
        sheet,layers,resource=self.sheet(primary,secondary)
        at=self.ptr(layout+12)
        expected=width*height*2
        if self.b[at]==0x10 and int.from_bytes(self.b[at+1:at+4],'little')==expected:
            raw=helpers.decompress(self.b,at)[:expected]
        else:
            raw=self.b[at:at+expected]
        cells=np.frombuffer(raw,dtype='<u2').copy().reshape(height,width)
        ids=cells&1023
        sentinel=cells==1023
        if np.any(sentinel):
            border=np.frombuffer(self.b,dtype='<u2',count=4,offset=self.ptr(layout+8)).reshape(2,2)&1023
            ys,xs=np.indices((height,width))
            ids[sentinel]=border[ys%2,xs%2][sentinel]
        def picture(table):
            return table[ids].reshape(height,width,16,16,4).transpose(0,2,1,3,4).reshape(height*16,width*16,4)
        image=self.png(picture(sheet))
        # Native upper layers retained separately for later exact elevation-aware
        # composition. Ordinary map preview already contains all three layers.
        layer_paths=[self.png(picture(layer),'native/layers')for layer in layers]
        raw_path=self.content('native/cells','bin',raw)
        record={'file':image,'width':width,'height':height,'layout':layout+0x8000000,'tileset':resource,'cells':raw_path,'layers':layer_paths,'border':list(struct.unpack_from('<4H',self.b,self.ptr(layout+8)))}
        self.layouts[layout]=record
        return record

    def events(self, row, available):
        group,number,header,layout,width,height=row
        if not self.u32(header+4):
            return [],[],[],[]
        events=self.ptr(header+4)
        objects,warps,links,hidden=[],[],[],[]
        for i in range(self.b[events]):
            at=self.ptr(events+4)+i*24
            x,y=struct.unpack_from('<hh',self.b,at+4)
            objects.append({'localId':self.b[at],'graphicsId':self.u16(at+2),'movementType':self.b[at+9],'x':x,'y':y,'flag':self.u16(at+20),'script':self.u32(at+16)})
        for i in range(self.b[events+1]):
            at=self.ptr(events+8)+i*8
            x,y=struct.unpack_from('<hh',self.b,at)
            warp,dest_map,dest_group=self.b[at+5:at+8]
            record={'x':x,'y':y,'elevation':self.b[at+4]}
            if (dest_group,dest_map)in available:
                record.update({'group':dest_group,'map':dest_map,'warp':warp})
            else:
                record.update({'dynamic':True,'nativeGroup':dest_group,'nativeMap':dest_map,'nativeWarp':warp})
            warps.append(record)
        for i in range(self.b[events+3]):
            at=self.ptr(events+16)+i*12
            if self.b[at+5]==7:
                x,y=struct.unpack_from('<HH',self.b,at)
                value=self.u32(at+8)
                hidden.append({'kind':'hidden','x':x,'y':y,'itemId':value&65535,'hiddenId':(value>>16)&255})
        if self.u32(header+12):
            base=self.ptr(header+12)
            count=self.u32(base)
            if count>16:raise ValueError(f'Invalid connections {group}:{number}')
            if count:
                for i in range(count):
                    at=self.ptr(base+4)+i*12
                    direction=self.u32(at)
                    dest_group,dest_map=self.b[at+8:at+10]
                    if direction not in DIRECTIONS or (dest_group,dest_map)not in available:
                        raise ValueError(f'Invalid connection target {group}:{number}')
                    links.append({'direction':DIRECTIONS[direction],'offset':struct.unpack_from('<i',self.b,at+4)[0],'group':dest_group,'map':dest_map})
        return objects,warps,links,hidden

    def run(self):
        rows=self.rows()
        available={r[:2]for r in rows}
        objects,warps,links,items,dimensions,catalog={},{},{},{},{},{}
        for index,row in enumerate(rows,1):
            group,number,header,layout,width,height=row
            key=f'{group}:{number}'
            rendered=self.render(layout,width,height)
            self.aliases[f'maps/map_{group}_{number}.png']=rendered['file']
            catalog[key]={**rendered,'header':header+0x8000000,'regionSection':self.b[header+20]}
            obj,warp,connection,hidden=self.events(row,available)
            if obj:objects[key]=obj
            if warp:warps[key]=warp
            if connection:links[key]=connection
            if hidden:items[key]=hidden
            dimensions[key]=[width,height]
            if index%60==0:print(f'Rendered {index}/720 native maps',flush=True)
        self.json('map_aliases.json',{'schema':1,'algorithm':'SHA-256','aliases':self.aliases})
        self.json('battle_dex/map_objects.json',objects)
        self.json('battle_dex/map_warps.json',warps)
        self.json('battle_dex/map_connections.json',links)
        self.json('battle_dex/map_dimensions.json',dimensions)
        self.json('battle_dex/map_items.json',items)
        self.json('native/catalog.json',{'schema':1,'romSha256':SHA256,'mapGroups':GROUP_TABLE+0x8000000,'groupCounts':GROUP_COUNTS,'metatileSize':24,'primaryMetatiles':512,'primaryPalettes':6,'maps':catalog,'tilesets':self.resources})
        report={'mapCount':len(rows),'layoutCount':len(self.layouts),'tilesetPairs':len(self.cache),'objects':sum(map(len,objects.values())),'warps':sum(map(len,warps.values())),'connections':sum(map(len,links.values())),'hiddenItems':sum(map(len,items.values())),'warnings':self.warnings}
        self.json('native/extraction.json',report)
        print(json.dumps(report),flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rom',type=Path,default=ROM)
    parser.add_argument('--stage',type=Path,default=STAGE)
    args=parser.parse_args()
    data=args.rom.read_bytes()
    if hashlib.sha256(data).hexdigest()!=SHA256:
        raise ValueError('Monomyth ROM does not match the supplied v1.0 release')
    Extractor(data,args.stage).run()


if __name__=='__main__':main()
