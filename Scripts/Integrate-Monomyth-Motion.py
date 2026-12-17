"""Use Monomyth's batched native camera/sprite sample on the existing location worker."""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
FILE=ROOT/'Android/smali_classes14/com/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView.smali'

def method(text,name):
 start=text.index('.method private final '+name);end=text.index('.end method',start)+len('.end method')
 return start,end,text[start:end]

def main():
 text=FILE.read_text(encoding='utf8')
 start,end,body=method(text,'pollLocation(')
 if 'MonomythNativeMotion;->readLocation'not in body:
  needle='    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;\n\n    move-result-object v0'
  assert body.count(needle)==1
  replacement='''    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :monomyth_legacy_location
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->readLocation(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    goto :monomyth_location_ready
    :monomyth_legacy_location
'''+needle+'\n    :monomyth_location_ready'
  body=body.replace(needle,replacement)
  final='''    :eclat_location_redraw
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->postInvalidate()V'''
  assert body.count(final)==1
  body=body.replace(final,'''    :eclat_location_redraw
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->redraw(Ljava/lang/Object;)V''')
  text=text[:start]+body+text[end:]
 for axis in ('X','Y'):
  start,end,body=method(text,'eclatDisplay'+axis+'(')
  if 'MonomythNativeMotion;->position'not in body:
   needle='    .locals 2'
   hook='''
    const/4 v0, 0x0
    invoke-static {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->position(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/graphics/PointF;
    move-result-object v0
    if-eqz v0, :monomyth_legacy_display
    iget v0, v0, Landroid/graphics/PointF;->'''+axis.lower()+''':F
    return v0
    :monomyth_legacy_display
'''
   body=body.replace(needle,needle+'\n'+hook,1);text=text[:start]+body+text[end:]
 start,end,body=method(text,'drawSprites(')
 if 'MonomythNativeMotion;->position'not in body:
  needle='''    int-to-float v3, v14
    const/4 v12, 0x0
    move-object/from16 v22, v12'''
  hook='''    int-to-float v3, v14
    move-object/from16 v12, p2
    invoke-static {v0, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->position(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/graphics/PointF;
    move-result-object v22
    move-object/from16 v12, v22
    if-eqz v12, :monomyth_legacy_sprite_x
    iget v3, v12, Landroid/graphics/PointF;->x:F
    goto :eclat_npc_x_ready
    :monomyth_legacy_sprite_x'''
  assert body.count(needle)==1;body=body.replace(needle,hook)
  needle='''    :dreamstone_live_player_done

    .line 1223'''
  hook='''    :dreamstone_live_player_done
    move-object/from16 v12, p2
    invoke-static {v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->frame(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v13

    .line 1223'''
  assert body.count(needle)==1;body=body.replace(needle,hook)
  needle='''    :dreamstone_fallback_player_done

    .line 1194'''
  hook='''    :dreamstone_fallback_player_done
    move-object/from16 v12, p2
    const/4 v13, 0x0
    invoke-static {v0, v13, v12, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->frame(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v7

    .line 1194'''
  assert body.count(needle)==1;body=body.replace(needle,hook)
  text=text[:start]+body+text[end:]
 # Preserve the serialized worker, with no unnecessary wait after a native frame batch.
 needle='''    :tre_location_interval_ready

    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;'''
 if ':monomyth_location_interval_ready'not in text:
  assert text.count(needle)==1
  text=text.replace(needle,'''    :tre_location_interval_ready
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :monomyth_location_interval_ready
    const-wide/16 v8, 0x1
    :monomyth_location_interval_ready

    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;''')
 FILE.write_text(text,encoding='utf8');print('Monomyth continuous native motion hooks ready')

if __name__=='__main__':main()
