"""Add Monomyth-only native foreground composition to the shared map view."""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
FILE=ROOT/'Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView.smali'

def method(text,name):
 start=text.index('.method private final '+name)
 end=text.index('.end method',start)+len('.end method')
 return start,end,text[start:end]

def main():
 text=FILE.read_text(encoding='utf8')
 start,end,body=method(text,'loadMap(')
 if 'MonomythMapLayers;->prepare'not in body:
  needle='    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->loadedMapPath:Ljava/lang/String;'
  assert body.count(needle)==1
  body=body.replace(needle,needle+'\n\n    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->prepare(Ljava/lang/Object;Ljava/lang/Object;)V')
  text=text[:start]+body+text[end:]
 start,end,body=method(text,'drawSprites(')
 if 'MonomythMapLayers;->occlude'not in body:
  assert '    .locals 27'in body
  body=body.replace('    .locals 27','    .locals 35',1)
  draw1='    invoke-virtual {v1, v7, v3, v14, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V'
  draw2='    invoke-virtual {v1, v13, v5, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V'
  def hook(sprite,bitmap,dest):
   return '\n\n'+ '\n'.join(['    move-object/from16 v27, p0','    move-object/from16 v28, p1',('    const/16 v29, 0x0'if sprite is None else f'    move-object/from16 v29, {sprite}'),f'    move-object/from16 v30, {bitmap}',f'    move-object/from16 v31, {dest}','    move/from16 v32, p4','    move/from16 v33, p5','    move/from16 v34, p6','    invoke-static/range {v27 .. v34}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMapLayers;->occlude(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V'])
  assert body.count(draw1)==1 and body.count(draw2)==1
  body=body.replace(draw1,draw1+hook(None,'v7','v14')).replace(draw2,draw2+hook('v11','v13','v4'))
  text=text[:start]+body+text[end:]
 FILE.write_text(text,encoding='utf8')
 print('Monomyth native foreground hooks ready')

if __name__=='__main__':main()
