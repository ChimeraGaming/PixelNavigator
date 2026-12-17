"""Extract USA furniture search rewards and navigation markers from original areas."""
import importlib.util
import json
from pathlib import Path
import struct


def module(name, file):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(file))
    value = importlib.util.module_from_spec(spec); spec.loader.exec_module(value); return value


maps = module('maps', 'Extract-Bof3-Maps.py')
discmod = module('disc', 'Inspect-Bof3-Disc.py')


def main():
    root = Path('build/issues/bof3')
    ram = (root/'hidden-item-ram.bin').read_bytes()
    disc = discmod.Disc(root/'game.bin')
    rows = json.loads((root/'files.json').read_text())
    catalog = {}; markers = {}; anchors = 0
    tables = [(0x1c8964,18),(0x1c90dc,24),(0x1c98a4,22),(0x1c9e7c,20)]
    for row in rows:
        if not Path(row['name']).stem.startswith('AREA'): continue
        area = int(Path(row['name']).stem[4:]); emi = disc.read(row['lba'],row['size'])
        parts = maps.gpu.chunks(emi)
        overlay = next((data for addr,flag,data in parts if addr == 0x801f2c00),None)
        model = next(data for addr,flag,data in parts if addr == 0x80104000)
        cols, height = model[:2]; nav = model[maps.half(model,20)*4:][:cols*height]
        marks = []
        # A run of stair or ladder cells is one feature, rather than one icon per step.
        seen = set()
        for i,code in enumerate(nav):
            if code not in (0x60,0x70) or i in seen: continue
            cells = [i]; seen.add(i); queue = [i]
            while queue:
                j = queue.pop(); y,x = divmod(j,cols)
                for yy,xx in ((y-1,x),(y+1,x),(y,x-1),(y,x+1)):
                    k = yy*cols+xx
                    if 0 <= yy < height and 0 <= xx < cols and k not in seen and nav[k] == code:
                        seen.add(k); cells.append(k); queue.append(k)
            middle = cells[len(cells)//2]; y,x = divmod(middle,cols)
            marks.append(dict(x=x+.5,y=y+.5,kind='stairs' if code == 0x60 else 'ladder'))
        if overlay:
            ptr = struct.unpack_from('<I',ram,0x17f974+area*4)[0]-0x801f2c00
            if not 0 <= ptr <= len(overlay)-52: raise ValueError(f'Area {area}: init directory outside overlay')
            anchor = struct.unpack_from('<I',overlay,ptr+44)[0]-0x801f2c00
            count = struct.unpack_from('<b',overlay,ptr+49)[0]+1
            if anchor < 0: count = 0
            if anchor >= 0 and anchor+count*8 > len(overlay): raise ValueError(f'Area {area}: anchor table outside overlay')
            found = []
            for n in range(count):
                x,y,axis,extent,param = struct.unpack_from('<4BI',overlay,anchor+n*8); anchors += 1
                flag,item,category = param&255,(param>>8)&255,(param>>16)&255
                if category != 255 and param&0x8000: continue
                if category == 255: name = f'{item*40} Zenny'
                elif category < len(tables):
                    base,stride = tables[category]
                    name = ram[base+item*stride:base+item*stride+12].split(b'\0')[0].replace(b'\xff',b' ').replace(b'\x8e',b"'").decode('ascii')
                else: raise ValueError(f'Unknown search reward category {category}')
                found.append(dict(kind='chest',x=x,y=y,name=name,flag=512+flag if flag != 255 else -1,
                                  container='hidden',itemId=item,itemType=category,source='native-object-anchor',
                                  extent=extent,axis='y' if axis&128 else 'x'))
            if found: catalog[f'{area:03}'] = found
            warp = struct.unpack_from('<I',overlay,ptr+32)[0]-0x801f2c00
            count = struct.unpack_from('<b',overlay,ptr+48)[0]+1
            if warp < 0: count = 0
            if not any(code&0xf0 in (0xa0,0xc0) for code in nav): count = 0
            for n in range(count):
                x,y,dest,xfrac,dx,yfrac,dy,axis,extent,direction,_ = struct.unpack_from('<BBH8B',overlay,warp+n*12)
                if dest >= 200 and dest != 65535: raise ValueError(f'Area {area} warp {n}: invalid destination {dest}')
                marks.append(dict(x=x+.5,y=y+.5,kind='entrance',destination=dest,destinationX=dx+xfrac/256,destinationY=dy+yfrac/256))
        markers[str(area)] = marks
    destination = Path('Assets/app-assets/games/breath_of_fire_iii/items')
    (destination/'hidden_items.json').write_text(json.dumps(catalog,indent=2)+'\n')
    (root/'rebuilt/maps/rendering/markers.json').write_text(json.dumps(markers,separators=(',',':'))+'\n')
    report = dict(areas=200,anchors=anchors,searchRewards=sum(map(len,catalog.values())),
                  navigationMarkers=sum(map(len,markers.values())))
    (root/'interaction-audit.json').write_text(json.dumps(report,indent=2)+'\n'); print(report)


if __name__ == '__main__': main()
