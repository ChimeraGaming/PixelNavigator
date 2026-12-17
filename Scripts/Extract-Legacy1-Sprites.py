"""Extract native ALGE animation banks; the original ROM stays in private build storage."""
import argparse, bisect, hashlib, json, struct, zipfile
from pathlib import Path
from PIL import Image

def extract(rom_path, package, output):
    rom = Path(rom_path).read_bytes()
    assert len(rom) == 8388608 and rom[0xac:0xb0] == b'ALGE' and rom[0xbc] == 0
    assert hashlib.sha256(rom).hexdigest() == '3ba9919e26704b0f5fdc2bfabc7f7a0404c71413761d38abcd94224c3bd4b1b9'
    output = Path(output); (output/'sprites').mkdir(parents=True, exist_ok=True)
    u32 = lambda a: struct.unpack_from('<I', rom, a-0x08000000)[0]
    with zipfile.ZipFile(package) as z:
        source=json.loads(z.read('objects/catalog.json'))
        (output/'maps').mkdir(exist_ok=True)
        (output/'maps/catalog.json').write_bytes(z.read('maps/catalog.json'))
        for n in z.namelist():
            if n.startswith('objects/') and (n.endswith('.json') or n.endswith('.png')):
                target=output/n;target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(z.read(n))
    resources=source['actorGraphics']; starts=sorted(set(int(g['animationTableAddress'],16) for g in resources.values()))
    tables={}; descriptors={}; boundaries=set()
    for g in resources.values():
        start=int(g['animationTableAddress'],16); at=bisect.bisect_right(starts,start)
        end=starts[at] if at<len(starts) else start+0x120
        for quad in range(start,min(end,start+0x120),16):
            frames=[]
            for direction in range(4):
                ptr=u32(quad+direction*4)
                if not 0x08000000<=ptr<0x087ffff0:break
                raw=rom[ptr-0x08000000:ptr-0x08000000+16]
                x,y,w,h=struct.unpack_from('<hhhh',raw);tiles,flips,size,shape=raw[8:12];gfx=u32(ptr+12)
                if not (w>0 and h>0 and w<=64 and h<=64 and tiles==w*h//64 and tiles>0 and 0x08000000<=gfx<0x08800000 and flips&~24==0 and size<4 and shape<3):break
                descriptors[ptr]=(x,y,w,h,tiles,flips,gfx);boundaries.update([ptr,gfx]);frames.append(ptr)
            if len(frames)==4:tables[f'{quad:08x}']=frames
    boundaries=sorted(boundaries);frames={};images={}
    for g in resources.values():
        resource=int(g['resourceAddress'],16); palette=int(g['paletteAddress'],16)-0x08000000
        colors=[]
        for k in range(16):
            c=struct.unpack_from('<H',rom,palette+k*2)[0]
            colors.append(((c&31)*255//31,((c>>5)&31)*255//31,((c>>10)&31)*255//31,0 if k==0 else 255))
        start=int(g['animationTableAddress'],16);at=bisect.bisect_right(starts,start);end=starts[at] if at<len(starts) else start+0x120
        for quad in range(start,min(end,start+0x120),16):
            for ptr in tables.get(f'{quad:08x}',[]):
                x,y,w,h,tiles,flips,gfx=descriptors[ptr];after=bisect.bisect_right(boundaries,gfx)
                limit=boundaries[after] if after<len(boundaries) else 0x08800000
                count=min(32,(limit-gfx)//(tiles*32))
                for index in range(count):
                    data=rom[gfx-0x08000000+index*tiles*32:gfx-0x08000000+(index+1)*tiles*32]
                    pixels=[]
                    for py in range(h):
                        for px in range(w):
                            offset=((py//8)*(w//8)+px//8)*32+(py%8)*4+(px%8)//2
                            color=(data[offset]>>(4*(px&1)))&15;pixels.append(colors[color])
                    image=Image.new('RGBA',(w,h));image.putdata(pixels)
                    if flips&8:image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
                    if flips&16:image=image.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
                    digest=hashlib.sha256(image.tobytes()).hexdigest()[:24]
                    file=images.get(digest)
                    if file is None:
                        file=f'sprites/frame_{digest}.png';image.save(output/file);images[digest]=file
                    frames[f'{resource:08x}:{ptr:08x}:{index}']={'file':file,'x':x,'y':y,'width':w,'height':h}
    flight_labels={'31':'Green flight charge (+5)','32':'Yellow flight charge (+10)','33':'Red flight charge (+20)'}
    for key,label in flight_labels.items():source['propGraphics'][key]['label']=label
    (output/'objects/catalog.json').write_text(json.dumps(source,separators=(',',':')),encoding='utf-8')
    props={}
    for key,g in source['propGraphics'].items():
        props[key]={'file':g['sprite'],'x':-g['anchorX'],'y':-g['anchorY'],'width':g['width'],'height':g['height'],'kind':'item','label':g['label']}
    effects={key:{'file':g['sprite'],'x':-g['anchorX'],'y':-g['anchorY'],'width':g['width'],'height':g['height'],'graphics':f"{int(g['graphicsAddress'],16):08x}"} for key,g in source['effectGraphics'].items()}
    catalog={'schema':1,'romSha256':hashlib.sha256(rom).hexdigest(),'tables':tables,'frames':frames,'props':props,'effects':effects}
    (output/'sprites/catalog.json').write_text(json.dumps(catalog,separators=(',',':')),encoding='utf-8')
    print(f'{len(resources)} characters, {len(tables)} animation tables, {len(frames)} native poses, {len(images)} unique PNGs, {len(props)} pickup types')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--rom',required=True);parser.add_argument('--package',required=True);parser.add_argument('--output',required=True)
    args=parser.parse_args();extract(args.rom,args.package,args.output)
