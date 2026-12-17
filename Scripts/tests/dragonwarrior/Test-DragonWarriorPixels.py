"""Compare original terrain and engine-positioned actors with actual cartridge frames."""
from pathlib import Path
import json
from PIL import Image
import numpy as np
ROOT=Path(__file__).resolve().parents[3]
DATA=ROOT/"build/dragon-warrior-i-ii"
ATLAS=DATA/"atlas"
catalog=json.loads((ATLAS/"maps/catalog.json").read_bytes())
raw=(ATLAS/"sprites/characters.2bpp").read_bytes()
sprites={(s["character"],s["direction"]):s for s in catalog["sprites"]}
def word(b,a):return int.from_bytes(b[a:a+2],"little")
def sprite(source,palette,frame):
    image=Image.new("RGBA",(16,16))
    for q in range(4):
        at=(frame*4+q)*16
        for y in range(8):
            lo,hi=source[at+y*2:at+y*2+2]
            for x in range(8):
                color=(lo>>(7-x)&1)|(hi>>(7-x)&1)<<1
                value=word(palette,color*2)
                if color:image.putpixel(((q&1)*8+x,(q>>1)*8+y),tuple(((value>>shift)&31)*8 for shift in (0,5,10))+(255,))
    return image
results=[]
for stem in ("dw1-walk-07-none","dw1-chest-03-none","dw2-ready-01-none","dw1-door-05-none","dw1-around-07-none","dw1-downstairs-01-none","dw2-chest-open"):
    r=(DATA/(stem+"-wram.bin")).read_bytes();h=(DATA/(stem+"-high.bin")).read_bytes();v=(DATA/(stem+"-vram.bin")).read_bytes()
    key=f"local-{r[0x923]:02x}-{r[0x924]:02x}" if r[0x923] else ("world-1-1" if r[0x1276] else "world-1")
    row=next(m for m in catalog["maps"] if m["key"]==key)
    image=Image.open(ATLAS/row["image"]).convert("RGBA");sheet=Image.open(ATLAS/row["tileSheet"])
    actors=[]
    for i in range(32):
        b=r[0xc77+i*32:0xc97+i*32]
        if b[0]==255:break
        if b[0]&32:
            if not b[0]&17:
                tile=b[1];image.paste(sheet.crop(((tile&15)*16,(tile>>4)*16,(tile&15)*16+16,(tile>>4)*16+16)),(b[2]*16,b[3]*16))
            continue
        if b[0]&0x80:continue
        actors.append((b[1],b[6]&3,word(b,24),word(b,26),b[22],b[23]))
    o=(DATA/(stem+"-oam.bin")).read_bytes()
    for i in range(min(3,r[0xaf7])):
        char,direction,slot=r[0xafb+i*3:0xafe+i*3];tile=slot*8;palette=0
        if i==0:x,y=word(h,0x92),word(h,0x95)
        else:
            candidates=[o[z:z+4] for z in range(0,160,4) if o[z] and o[z+1] and o[z+2]&0xfb==tile]
            if not candidates:continue
            anchor=candidates[0];x=word(h,0xb3)+anchor[1];y=word(h,0xb7)+anchor[0]-8;palette=anchor[3]&7
        actors.append((char,direction,x,y,tile,palette))
    for char,direction,x,y,tile,palette in sorted(actors,key=lambda a:a[3]):
        source=sprites.get((char,direction))
        if not source or not source["normal"]:continue
        data=raw[source["offset"]:source["offset"]+128];pal=bytes(source["palette"][:8])
        live=v[tile*16:tile*16+128]
        if palette<8 and any(sprites.get((char,d)) and sprites[char,d]["normal"] and raw[sprites[char,d]["offset"]:sprites[char,d]["offset"]+128]==live for d in range(4)):
            data=live;pal=r[0x7b8+palette*8:0x7c0+palette*8]
        frame=r[0x891]>>4&1
        for index in range(0,160,4):
            if o[index] and o[index+1] and o[index+2]&0xfb==tile:
                frame=o[index+2]>>2&1;break
        glyph=sprite(data,pal,frame);image.alpha_composite(glyph,(x-8,y-8))
    camera_x,camera_y=word(h,0xb3),word(h,0xb7)
    view=image.crop((camera_x,camera_y,camera_x+160,camera_y+144)).convert("RGB")
    shift=min(31,r[0x83a])*8*(-1 if r[0x835]&128 else 1)
    if shift:view=view.point(lambda value:max(0,min(248,value+shift)))
    view.save(DATA/(stem+"-tracker.png"))
    actual=Image.open(DATA/(stem+".png")).convert("RGB")
    # The game's dialogue window is intentionally absent from the map companion.
    height=104 if "chest" in stem else 144
    equal=np.all(np.array(view)[:height]==np.array(actual)[:height],axis=2)
    # Native blanking hides the adjacent room with tile 0x1a. The atlas reveals it.
    # Compare the unobscured native field; independently verify every decoded glyph.
    mask=np.ones(equal.shape,dtype=bool)
    ids=bytes() if row["group"]==0 else (ROOT/"build/dragon-warrior-i-ii/Dragon Warrior I & II (USA) (SGB Enhanced).gbc").read_bytes()
    if ids:
        layout=(ATLAS/row["layout"]).read_bytes();table=row["bank"]*0x4000+row["metatiles"]-0x4000
        for yy in range(height):
            for xx in range(160):
                wx,wy=camera_x+xx,camera_y+yy;meta=layout[(wy//16)*row["width"]+wx//16];q=((wy//8)&1)*2+((wx//8)&1)
                expected=ids[table+meta*4+q]^128;live=v[0x1800+(wy//8%32)*32+wx//8%32]
                if live==154 and live!=expected:mask[yy,xx]=False
    compared=equal[mask]

    result={"fixture":stem,"matchingPixels":int(compared.sum()),"pixels":compared.size,"nativeBlankedPixels":int((~mask).sum()),"match":float(compared.mean())}
    results.append(result);print(result)
    diff=np.where(equal[:,:,None],np.array(actual)[:height]//3,[255,0,255]).astype("uint8")
    Image.fromarray(diff).save(DATA/(stem+"-difference.png"))
    assert compared.all(),"Native map/player/NPC frame differs"
(DATA/"pixel-validation.json").write_text(json.dumps(results,indent=2)+"\n")
print("PASS original terrain, live chest graphics, native player and NPC pixels in both games")
