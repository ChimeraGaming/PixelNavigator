"""Decode USA v1.1 terrain texture words and original tiled VRAM uploads."""
import argparse
import importlib.util
import json
import struct
from pathlib import Path
import numpy as np
from PIL import Image

spec = importlib.util.spec_from_file_location('bof4', Path(__file__).with_name('Extract-Bof4-Maps.py'))
gpu = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gpu)


def half(data, at): return struct.unpack_from('<H', data, at)[0]
def word(data, at): return struct.unpack_from('<I', data, at)[0]


def blend(entry):
    # USA 0x80155830 selects semi-transparency from bit 15. The native
    # texture page at 0x80155804 selects its blend mode from bits 12-13.
    return 16 | ((entry >> 12) & 3) << 5 if entry & 0x8000 else 0


def materials(parts):
    vram = np.zeros((512, 1024), dtype=np.uint16)
    for address, flag, data in parts:
        if flag == 3:
            pixels = gpu.untile(data, (address >> 8) & 63)
            x, y = (address >> 24) * 32, ((address >> 16) & 255) * 32
            vram[y:y+pixels.shape[0], x:x+pixels.shape[1]] = pixels
        elif flag == 0 and address in (0x80033e00, 0x80035800):
            rows = np.frombuffer(data, dtype='<u2').reshape(-1, 256)
            y = 483 if address == 0x80033e00 else 496
            vram[y:y+len(rows), :256] = rows
    return vram


def texture(model, vram, entry):
    # USA native decoder 0x80155560: nibble, rectangle, then paired UV corners.
    page, palette = (entry >> 28) & 3, (entry >> 24) & 15
    depth = 4 if entry & 0x80000000 else 8
    if not entry & 0xf00:
        u, v = (entry & 15) * 16, entry & 240
        uv = np.array([[u,v],[u+15,v],[u,v+15],[u+15,v+15]], dtype=float)
    elif entry & 0x800:
        at = half(model, 6 + page * 4) * 4 + (entry & 0x7ff) * 8
        a, b, c, d, e, f, g, h = model[at:at+8]
        uv = np.array([[d,c],[b,a],[h,g],[f,e]], dtype=float)
    else:
        at = half(model, 4 + page * 4) * 4 + (entry & 255) * 4
        height, width, v, u = model[at:at+4]
        uv = np.array([[u,v],[u+width,v],[u,v+height],[u+width,v+height]], dtype=float)
    if entry & 0x40000: uv = uv[[2,0,3,1]]
    if entry & 0x10000: uv = uv[[1,0,3,2]]
    if entry & 0x20000: uv = uv[[2,3,0,1]]
    x, y = 320 + page * 128, 256
    words = vram[y:y+256, x:x+(64 if depth == 4 else 128)]
    shifts = np.arange(4 if depth == 4 else 2) * depth
    texels = ((words[...,None] >> shifts) & ((1 << depth)-1)).reshape(256,256)
    colors = vram[483 + (palette if depth == 8 else 0),
                  (0 if depth == 8 else palette*16):(256 if depth == 8 else palette*16+16)]
    return uv, texels, colors, (entry >> 16) & 0xf8


def polygons(model, vram):
    cols, rows = model[:2]
    count = cols * rows
    indexes = half(model, 2) * 4
    entries = indexes + ((count + 1)//2) * 4
    heights = np.frombuffer(model, dtype=np.int8, count=count*4, offset=48).astype(np.int16).reshape(rows,cols,4)
    result = []
    for row in range(rows):
        for col in range(cols):
            index = half(model, indexes + (row*cols+col)*2)
            if not index: continue
            entry = word(model, entries + index * 4)
            if not entry: continue
            uv, pixels, palette, shade = texture(model, vram, entry)
            xyz = np.array([[col*16,heights[row,col,0]*2,row*16],
                            [(col+1)*16,heights[row,col,1]*2,row*16],
                            [col*16,heights[row,col,2]*2,(row+1)*16],
                            [(col+1)*16,heights[row,col,3]*2,(row+1)*16]],dtype=float)
            result.append((xyz, uv, pixels, palette, shade, row, col, 0x4001, blend(entry), entry))
            following = index + 1
            # Native slot builder 0x801534b4 compares signed heights at the east
            # and south neighbors. Its texture builder consumes south before east.
            for direction, top_ids, bottom in (
                    ('south', [2,3], heights[row+1,col,[0,1]] if row+1<rows else None),
                    ('east', [1,3], heights[row,col+1,[0,2]] if col+1<cols else None)):
                if bottom is None or not np.any(heights[row,col,top_ids] > bottom): continue
                wall_entry = word(model, entries + following * 4)
                following += 1
                if not wall_entry: continue
                wall_uv,wall_pixels,wall_palette,wall_shade = texture(model,vram,wall_entry)
                wall_xyz = xyz[top_ids+top_ids].copy()
                wall_xyz[2:,1] = bottom * 2
                result.append((wall_xyz,wall_uv,wall_pixels,wall_palette,wall_shade,row,col,0x4001,blend(wall_entry),wall_entry))
    return result


def features(model, vram):
    """USA 0x80156000: sized feature groups, with conditional textured quads."""
    start, end = half(model, 36)*4, half(model, 42)*4
    if not start or end <= start: return []
    result = []
    while start + 4 <= end:
        # USA 0x80155cec-0x80155d1c passes byte 1 as X and byte 0 as Y.
        row, col, size, kind = model[start:start+4]
        if not size: break
        finish = start + size*4
        if finish > end: raise ValueError('Feature group exceeds model block')
        at = start + 4
        while at + 4 <= finish:
            condition, words, typ = struct.unpack_from('<HBB', model, at)
            if not words: break
            stop = at + words*4
            if stop > finish: raise ValueError('Feature record exceeds group')
            if typ == 0 and words > 1:
                if (words-1)%5: raise ValueError('Unaligned textured feature')
                for offset in range(at+4,stop,20):
                    xyz = []
                    for vertex in range(4):
                        z,y,x = struct.unpack_from('<hbb',model,offset+vertex*4)
                        # Feature origins are cell centers; terrain starts at
                        # (cell*128 - 0x4040), features at (cell-128)*128.
                        xyz.append((col*16+8+x/4,-z/8,row*16+8+y/4))
                    xyz = np.array(xyz,dtype=float)
                    # Several native reference records are points, not surfaces.
                    if np.linalg.norm(np.cross(xyz[1]-xyz[0],xyz[2]-xyz[0])) < .001: continue
                    entry=word(model,offset+16);uv,pixels,palette,shade = texture(model,vram,entry)
                    result.append((xyz,uv,pixels,palette,shade,min(row,model[1]-1),min(col,model[0]-1),condition,blend(entry),entry))
            elif typ == 0x10 and words > 1:
                # USA 0x80156c18: four vertices, timing bytes, then texture frames.
                offset = at + 4
                while offset < stop:
                    xyz = np.array([(col*16+8+x/4,-z/8,row*16+8+y/4)
                                    for z,y,x in (struct.unpack_from('<hbb',model,offset+i*4) for i in range(4))])
                    span = offset + 16
                    count = model[span+1]
                    frames = span + ((count+5)//4)*4
                    if not count or frames+count*4 > stop: raise ValueError('Invalid animated wall frames')
                    entry=word(model,frames);uv,pixels,palette,shade = texture(model,vram,entry)
                    result.append((xyz,uv,pixels,palette,shade,min(row,model[1]-1),min(col,model[0]-1),condition,blend(entry),entry))
                    offset = frames + count*4
            at = stop
        start = finish
    return result


def decorations(model, vram, exe):
    """USA 0x8015642c draws crossed tree planes from resident tables."""
    def table(address,count,fmt):return struct.unpack_from('<'+str(count)+fmt,exe,address-0x80096000)
    counts=table(0x8017f79c,9,'B');heights=table(0x8017f880,9,'H')
    xs=table(0x8017f7a8,54,'h');ys=table(0x8017f814,54,'h')
    u0=table(0x8017f8bc,9,'B');u1=table(0x8017f8c8,9,'B')
    v0=table(0x8017f894,18,'B');clut=table(0x8017f8d4,9,'B')
    texels=((vram[256:512,704:768,...,None]>>np.arange(4)*4)&15).reshape(256,256)
    grid=np.frombuffer(model,dtype=np.int8,count=model[0]*model[1]*4,offset=48).astype(np.int16).reshape(model[1],model[0],4)
    result=[];start,end=half(model,36)*4,half(model,42)*4
    while start and start<end:
        row,col,size,kind=model[start:start+4]
        if not size:break
        finish=start+size*4;at=start+4
        while at<finish:
            condition,words,typ=struct.unpack_from('<HBB',model,at)
            if not words:break
            if 1<=typ<=9 and typ!=4:
                index=typ-1;cx=max(0,min(model[0]-1,col-1));ry=max(0,min(model[1]-1,row))
                foot=float(grid[ry,cx,0])*2;palette=vram[483,(clut[index]>>4)*16:(clut[index]>>4)*16+16]
                for plane in range(counts[index]):
                    a=index*6+plane*2
                    x0,x1=(col-1)*16+xs[a]/8,(col-1)*16+xs[a+1]/8
                    y0,y1=row*16+ys[a]/8,row*16+ys[a+1]/8
                    xyz=np.array([[x0,foot,y0],[x1,foot,y1],[x0,foot+heights[index]/8,y0],[x1,foot+heights[index]/8,y1]])
                    # Trees are stored sideways: U is height and V is width.
                    uv=np.array([[u1[index],v0[index*2]],[u1[index],v0[index*2+1]],[u0[index],v0[index*2]],[u0[index],v0[index*2+1]]],dtype=float)
                    entry=0xb0000000|((clut[index]>>4)<<24)
                    result.append((xyz,uv,texels,palette,128,ry,cx,0x4001,0,entry))
            elif typ==4 and not (word(model,at)>>28):
                cx=max(0,min(model[0]-1,col));ry=max(0,min(model[1]-1,row))
                foot=float(grid[ry,cx,0])*2
                xyz=np.array([[col*16,foot,(row+1)*16],[(col+1)*16,foot,row*16],
                              [col*16,foot+16,(row+1)*16],[(col+1)*16,foot+16,row*16]])
                uv,pixels,palette,shade=texture(model,vram,0xb1800110)
                result.append((xyz,uv,pixels,palette,shade,ry,cx,0x4001,blend(0xb1800110),0xb1800110))
            elif 0x3f<=typ<=0x46:
                # USA 0x80157ce4: the first four panel types draw one edge;
                # the next four draw both edges. These one-word records are
                # geometry, unlike one-word references in other handlers.
                index=(typ-0x3f)//2
                edges=[index] if index<4 else [(index-4)*2,(index-4)*2+1]
                for edge in edges:
                    if not (0<=col<model[0] and 0<=row<model[1]):continue
                    current=grid[row,col]
                    if edge&1:
                        neighbor=grid[row,col-1] if col else current
                        base=neighbor[[1,3]] if np.any(current[[0,2]]<neighbor[[1,3]]) else current[[0,2]]
                        xyz=np.array([[col*16,base[0]*2+16,row*16],[col*16,base[1]*2+16,(row+1)*16],
                                      [col*16,base[0]*2,row*16],[col*16,base[1]*2,(row+1)*16]],dtype=float)
                    else:
                        neighbor=grid[row-1,col] if row else current
                        base=neighbor[[2,3]] if np.any(current[[0,1]]<neighbor[[2,3]]) else current[[0,1]]
                        xyz=np.array([[col*16,base[0]*2+16,row*16],[(col+1)*16,base[1]*2+16,row*16],
                                      [col*16,base[0]*2,row*16],[(col+1)*16,base[1]*2,row*16]],dtype=float)
                    entry=table(0x8017f8e0+edge*4,1,'I')[0]
                    uv,pixels,palette,shade=texture(model,vram,entry)
                    result.append((xyz,uv,pixels,palette,shade,row,col,0x4001,blend(entry),entry))
            at+=words*4
        start=finish
    return result


def render(polygons, size=1400, bounds=None):
    projected = [project(p[0]) for p in polygons]
    all_points = np.concatenate(projected)
    low, high = (all_points.min(axis=0), all_points.max(axis=0)) if bounds is None else bounds
    scale = min(3, (size-32)/max(high-low))
    width,height = np.ceil((high-low)*scale+32).astype(int)
    canvas = np.zeros((height,width,4),dtype=float)
    order = sorted(range(len(polygons)),key=lambda i:polygons[i][0][:,0].mean()+polygons[i][0][:,2].mean())
    for i in order:
        xyz,uv,pixels,palette,shade = polygons[i][:5]
        xy = (projected[i]-low)*scale+16
        for ids in ([0,1,2],[1,2,3]):
            gpu.triangle(canvas,xy[ids],uv[ids],np.full((3,3),shade),pixels,palette,polygons[i][8] if len(polygons[i])>8 else 0)
    return Image.fromarray(canvas.astype('uint8')), {'minX':float(low[0]),'minY':float(low[1]),'scale':scale,'margin':16}


def project(xyz):
    return np.column_stack((xyz[:,0]-xyz[:,2],(xyz[:,0]+xyz[:,2])*.7-xyz[:,1]))


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--emi',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    parts=gpu.chunks(args.emi.read_bytes())
    model=next(data for address,flag,data in parts if address==0x80104000)
    vram=materials(parts)
    polys=polygons(model,vram)+[p for p in features(model,vram) if p[7]==0x4001]
    image,metadata=render(polys)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    image.save(args.output)
    args.output.with_suffix('.json').write_text(json.dumps(metadata,indent=2)+'\n')
    print(len(polys),'original terrain quads',image.size)


if __name__=='__main__': main()
