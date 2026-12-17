"""Extract named idle poses from original game sprite sheets without repainting pixels."""
import json, re
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageOps

root=Path('build/issues/bof3/research/sheets')
assets=Path('Assets/app-assets/games/breath_of_fire_iii/battle_dex')
catalog=json.loads((assets/'enemies.json').read_text())
sources={r['name']:r for r in json.loads((root/'catalog.json').read_text())}
names={'Amalgam':'Amalgam','Ammonite':'Ammonite','Arwan':'Arwan','Balio':'Balio','D>Lord':'Dragon Lord',
       'Elder':'Elder','Gaist':'Gaist','Golem':'Golem','Kassen':'Kassen McNeil','Manmo':'Manmo','Mikba':'Mikba',
       'Nue':'Nue','Stallion':'Stallion','Sunder':'Sunder','Beyd':'Beyd','Emitai':'Emitai & Family',
       'Bully3':'Thugs','Dodai1':'Dodo','Dodai2':'Dodo','Gisshan':'Gisshan, Scylla & Charyb'}
normalize=lambda s:re.sub('[^a-z0-9]','',s.lower())
sheet=Image.new('RGBA',(1000,800),(2,7,17,255));draw=ImageDraw.Draw(sheet);audit=[]
for i,(name,source_name) in enumerate(names.items()):
    source=sources[source_name];image=Image.open(source['file']).convert('RGB');pixels=np.asarray(image)
    border=np.all(pixels==[255,0,255],axis=2)
    rows,cols=np.nonzero(border)
    y=int(rows[0]);x=int(cols[0])
    if name=='Kassen':
        # The first two rows are projectile effects; the first complete ghost is below them.
        y=89;x=7
        while not border[y,x]:y+=1
    if name=='Mikba':y=499;x=7
    right=x+1
    while right<image.width and not border[y+1,right]:right+=1
    bottom=y+2
    # A cyan anchor pixel interrupts the vertical frame border. Use its bottom edge.
    while bottom<image.height and border[bottom,x+1:right].mean()<.95:bottom+=1
    assert right<image.width and bottom-y>12,(name,x,y,right,bottom)
    crop=np.asarray(image.crop((x+1,y+1,right,bottom))).copy()
    background=pixels[0,0]
    alpha=np.where(np.any(crop!=background,axis=2),255,0).astype('uint8')
    result=Image.fromarray(np.dstack((crop,alpha)),'RGBA')
    box=result.getbbox();assert box is not None
    result=result.crop(box)
    # The original sheets include several camera directions. Preserve the first complete idle pose.
    target=normalize(name)+'.png';result.save(assets/'enemies'/target)
    entry=next(e for e in catalog['enemies'] if normalize(e['key'])==normalize(name))
    entry.update(sprite=target,spriteVerified=True,spriteSource=source['page'])
    audit.append(dict(name=name,source=source['page'],frame=[x+1,y+1,right,bottom],width=result.width,height=result.height))
    preview=ImageOps.contain(result,(180,150));sheet.alpha_composite(preview,(i%5*200+(200-preview.width)//2,i//5*200+32))
    draw.text((i%5*200+10,i//5*200+8),name,fill='white')
(assets/'enemies.json').write_text(json.dumps(catalog,indent=2)+'\n')
sheet.save('build/issues/bof3/boss-review.png')
Path('build/issues/bof3/boss-sprite-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print('Original boss poses imported:',len(audit))
