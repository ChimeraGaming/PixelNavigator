package com.chimeragaming.pixelnavigator.games.goldensun;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.HudTelemetry;
import com.chimeragaming.pixelnavigator.ui.HudTelemetrySource;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import org.json.JSONArray;
import org.json.JSONObject;

/** Full native field maps with live story edits and original sprite frames. */
public final class GoldenSunTrackingView extends View implements HudTelemetrySource {
    private static final int WORLD_CROP_X=1904;
    private final Paint paint=new Paint();
    private final ScaleGestureDetector pinch;
    private final GestureDetector gestures;
    private volatile Session active;
    private Update shown;
    private GoldenSunBattleState.Snapshot shownBattle;
    private Bitmap shownWorld;
    private float worldX,worldY;
    private boolean embedded,detected,following=true;
    private float zoom=1,worldZoom=1,panX,panY;
    private String message="Waiting for gameplay";
    private String itemLabel="";
    private long itemLabelUntil;
    public GoldenSunTrackingView(Context context) {
        super(context);setBackgroundColor(Color.rgb(2,7,17));
        pinch=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override public boolean onScale(ScaleGestureDetector d) {
                float old=scale();
                if(shownWorld!=null)worldZoom=Math.max(1,Math.min(256,worldZoom*d.getScaleFactor()));
                else zoom=Math.max(1,Math.min(256,zoom*d.getScaleFactor()));
                following=false;float ratio=scale()/old;
                panX=d.getFocusX()-(d.getFocusX()-panX)*ratio;panY=d.getFocusY()-(d.getFocusY()-panY)*ratio;following=false;invalidate();return true;
            }
        });
        gestures=new GestureDetector(context,new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) {return true;}
            @Override public boolean onScroll(MotionEvent first,MotionEvent last,float x,float y) {if(!pinch.isInProgress()){panX-=x;panY-=y;following=false;invalidate();}return true;}
            @Override public boolean onDoubleTap(MotionEvent event) {if(shownWorld!=null)worldZoom=1;else zoom=1;following=true;center();invalidate();return true;}
            @Override public boolean onSingleTapUp(MotionEvent event) {return tapItem(event);}
            @Override public void onLongPress(MotionEvent event) {tapItem(event);}
        });
    }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();Session session=new Session();active=session;
        session.worker.execute(()->{
            try {
                try {
                    Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry");
                    session.pack=registry.getMethod("find",Context.class,String.class).invoke(registry.getField("INSTANCE").get(null),getContext(),"golden_sun");
                    Class<?> store=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore");session.store=store.getField("INSTANCE").get(null);
                    session.open=store.getMethod("open",Context.class,Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack"),String.class,String.class);
                    session.catalog=new JSONObject(new String(resource(session,"catalog.json"),"UTF-8"));session.swaps=resource(session,"sprite-colorswaps.bin");session.installed=true;
                } catch(Exception absent) {session.installed=false;}
                if(!session.installed)try(ZipInputStream zip=new ZipInputStream(getContext().getAssets().open("games/golden_sun/resources.zip"))) {
                    for(ZipEntry entry;(entry=zip.getNextEntry())!=null;) {
                        String name=entry.getName();
                        if(!name.startsWith("sprites/") && !name.equals("sprite-colorswaps.bin") && !name.equals("catalog.json")) continue;
                        ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[8192];for(int n;(n=zip.read(buffer))!=-1;)output.write(buffer,0,n);
                        byte[] data=output.toByteArray();
                        if(name.startsWith("sprites/")) session.frames.put(Long.parseLong(name.substring(8,name.length()-4),16),data);
                        else if(name.equals("sprite-colorswaps.bin")) session.swaps=data;
                        else session.catalog=new JSONObject(new String(data,"UTF-8"));
                    }
                }
                JSONArray maps=session.catalog.getJSONArray("maps");
                for(int i=0;i<maps.length();i++){JSONObject map=maps.getJSONObject(i);session.area.put(map.getInt("id"),map.getInt("area"));}
                loadWorldAssets(session);
                Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();session.client=client;
                if(active!=session){session.close();return;}
                session.reader=new GoldenSunState(client);session.worldReader=new GoldenSunWorldState(client);session.battleReader=new GoldenSunBattleState(client);session.battlePanel=new GoldenSunBattlePanel(getContext());session.worker.scheduleWithFixedDelay(()->poll(session),0,8,TimeUnit.MILLISECONDS);
            } catch(Exception failure) {waiting(session,"Map resources unavailable");}
        });
    }
    private byte[] resource(Session session,String name) throws Exception {
        try(InputStream input=(InputStream)session.open.invoke(session.store,getContext(),session.pack,name,"games/golden_sun/"+name);ByteArrayOutputStream output=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)output.write(buffer,0,n);return output.toByteArray();
        }
    }
    private void loadWorldAssets(Session session) {
        Map<String,byte[]> files=new HashMap<>();
        try(ZipInputStream zip=new ZipInputStream(getContext().getAssets().open("games/golden_sun/resources.zip"))) {
            for(ZipEntry entry;(entry=zip.getNextEntry())!=null;) {
                if(!entry.getName().startsWith("world/"))continue;
                ByteArrayOutputStream output=new ByteArrayOutputStream();byte[] buffer=new byte[8192];
                for(int n;(n=zip.read(buffer))!=-1;)output.write(buffer,0,n);
                files.put(entry.getName(),output.toByteArray());
            }
            byte[] terrain=files.get("world/terrain.png"),markers=files.get("world/landmarks.json");
            if(terrain==null || markers==null)return;
            BitmapFactory.Options options=new BitmapFactory.Options();options.inPreferredConfig=Bitmap.Config.RGB_565;options.inScaled=false;
            session.worldMap=BitmapFactory.decodeByteArray(terrain,0,terrain.length,options);
            byte[] player=files.get("world/icons/player.png");
            if(player!=null)session.worldPlayer=BitmapFactory.decodeByteArray(player,0,player.length);
            JSONArray list=new JSONArray(new String(markers,"UTF-8"));
            for(int i=0;i<list.length();i++) {
                JSONObject point=list.getJSONObject(i);int slot=point.getInt("slot");
                byte[] icon=files.get("world/icons/"+slot+".png");
                if(icon==null)continue;
                Bitmap picture=BitmapFactory.decodeByteArray(icon,0,icon.length);
                if(picture!=null)session.worldMarkers.add(new WorldMarker((float)point.getDouble("x"),(float)point.getDouble("y"),picture));
            }
        } catch(Exception unavailable) {session.worldMap=null;session.worldMarkers.clear();}
    }
    private void waiting(Session session,String reason) {
        if(session.lastValid!=0 && android.os.SystemClock.uptimeMillis()-session.lastValid<500) return;
        if(session.waiting) return;session.waiting=true;
        post(()->{if(active==session){detected=false;message=reason;invalidate();}});
    }
    private void poll(Session session) {
        if(active!=session)return;
        GoldenSunBattleState.Snapshot battle=session.battleReader.read();
        if(battle!=null){session.lastValid=android.os.SystemClock.uptimeMillis();session.waiting=false;session.pending=new Update(battle);queue(session);return;}
        GoldenSunWorldState.Snapshot world=session.worldReader.read();
        if(world!=null) {
            if(session.worldMap==null){waiting(session,"World map resources unavailable");return;}
            session.lastValid=android.os.SystemClock.uptimeMillis();session.waiting=false;
            session.pending=new Update(session.worldMap,world.x,world.y);queue(session);return;
        }
        GoldenSunState.Snapshot snapshot=session.reader.read();
        if(snapshot==null){waiting(session,"Waiting for gameplay");return;}
        try {
            if(session.terrain!=snapshot.terrain) {
                session.planes=terrainPlanes(snapshot.terrain);session.terrain=snapshot.terrain;
            }
            int[] palette=palette(snapshot.palette,256);boolean changed=!Arrays.equals(palette,session.palette);
            if(changed){session.cache.clear();session.palette=palette;}
            List<DrawActor> actors=new ArrayList<>();
            for(GoldenSunState.Actor actor:snapshot.actors) {
                Bitmap image=sprite(session,actor,snapshot.objVram);
                if(image!=null)actors.add(new DrawActor(actor,image));
            }
            actors.addAll(pickupSprites(session,snapshot));
            boolean hero=false;for(DrawActor actor:actors) if(actor.actor.player)hero=true;
            if(!hero){waiting(session,"Sprite resources unavailable");return;}
            Collections.sort(actors,Comparator.comparingDouble(a->a.actor.y));
            session.lastValid=android.os.SystemClock.uptimeMillis();session.waiting=false;
            Bitmap shadow=null;
            if(snapshot.shadow!=null) {int[] pixels=new int[128];for(int y=0;y<8;y++)for(int x=0;x<16;x++){int index=snapshot.shadow[(x/8)*64+y*8+x%8]&255;pixels[y*16+x]=index==0?0:palette[index];}shadow=Bitmap.createBitmap(pixels,16,8,Bitmap.Config.ARGB_8888);}
            int signature=Arrays.hashCode(snapshot.palette)*31+GoldenSunState.half(snapshot.io,0x50)*17+GoldenSunState.half(snapshot.io,0x52)*7+GoldenSunState.half(snapshot.io,0x54);
            signature=signature*31+System.identityHashCode(snapshot.terrain);
            signature=signature*31+Arrays.hashCode(snapshot.shadow);
            for(DrawActor draw:actors){GoldenSunState.Actor a=draw.actor;signature=signature*31+Float.floatToIntBits(a.x);signature=signature*31+Float.floatToIntBits(a.y);signature=signature*31+Float.floatToIntBits(a.scaleX);signature=signature*31+Float.floatToIntBits(a.scaleY);signature=signature*31+Float.floatToIntBits(a.shadowY);signature=signature*31+a.rotation;signature=signature*31+a.priority;signature=signature*31+a.offsetX;signature=signature*31+a.offsetY;signature=signature*31+(a.flip?1:0)+(a.shadow?2:0)+(a.semi?4:0);signature=signature*31+System.identityHashCode(draw.image);}
            if(session.scene==null || signature!=session.signature){session.scene=compose(snapshot,session.planes,actors,shadow);session.signature=signature;}
            session.pending=new Update(snapshot,session.scene,location(session,snapshot.map));
            queue(session);
        } catch(Exception failed) {waiting(session,"Waiting for field map");}
    }
    private void queue(Session session) {
        if(session.queued.compareAndSet(false,true))postOnAnimation(()->{
            Update update=session.pending;session.queued.set(false);
            if(active!=session || update==null)return;
            if(update.battle!=null){if(shownBattle==null)session.battlePanel.enter();shownBattle=update.battle;detected=true;message="Battle";invalidate();return;}
            if(update.world!=null) {
                if(shownWorld==null){worldZoom=1;following=true;}
                boolean moved=worldX!=update.worldX || worldY!=update.worldY;
                shownWorld=update.world;worldX=update.worldX;worldY=update.worldY;shown=null;shownBattle=null;detected=true;message="Live";
                if(moved)following=true;
                if(following)center();invalidate();return;
            }
            GoldenSunState.Terrain old=shown==null?null:shown.state.terrain,next=update.state.terrain;
            boolean changedMap=old==null || shown.state.map!=update.state.map || old.x!=next.x || old.y!=next.y || old.width!=next.width || old.height!=next.height;
            boolean moved=changedMap || shown.state.player.x!=update.state.player.x || shown.state.player.y!=update.state.player.y;
            if(changedMap){following=true;itemLabel="";zoom=1;}
            shown=update;shownWorld=null;shownBattle=null;detected=true;message="Live";
            if(moved)following=true;if(following)center();invalidate();
        });
    }
    private static int[] palette(byte[] data,int offset) {
        int[] result=new int[256];for(int i=0;i<256;i++){int c=GoldenSunState.half(data,(offset+i)*2);int r=c&31,g=(c>>5)&31,b=(c>>10)&31;result[i]=0xff000000|((r<<3|r>>2)<<16)|((g<<3|g>>2)<<8)|(b<<3|b>>2);}return result;
    }
    public static Bitmap[] renderTerrain(GoldenSunState.Terrain terrain) {
        return renderTerrain(terrain,terrain.palette);
    }
    private static Bitmap[] renderTerrain(GoldenSunState.Terrain terrain,byte[] livePalette) {
        int[] colors=palette(livePalette,0);Bitmap[] maps=new Bitmap[3];byte[][] planes=terrainPlanes(terrain);
        for(int layer=0;layer<3;layer++) {
            int[] pixels=new int[terrain.width*terrain.height];byte[] indices=planes[layer];
            for(int i=0;i<pixels.length;i++){int index=indices[i]&255;pixels[i]=index==0?0:colors[index];}
            maps[layer]=Bitmap.createBitmap(pixels,terrain.width,terrain.height,Bitmap.Config.ARGB_8888);
        }
        return maps;
    }
    private static byte[][] terrainPlanes(GoldenSunState.Terrain terrain) {
        byte[][] result=new byte[3][terrain.width*terrain.height];
        for(int layer=0;layer<3;layer++) {
            Map<Integer,byte[]> cache=new HashMap<>();
            for(int y=0;y<terrain.height;y++)for(int x=0;x<terrain.width;x++) {
                int tx=x+terrain.x+terrain.startX[layer],ty=y+terrain.y+terrain.startY[layer];
                int meta=GoldenSunState.half(terrain.grid,((((ty>>4)&127)*128+((tx>>4)&127))*4))&4095;
                int desc=GoldenSunState.half(terrain.meta,meta*8+((ty>>3)&1)*4+((tx>>3)&1)*2);
                byte[] tile=cache.get(desc);
                if(tile==null){tile=new byte[64];int base=terrain.charBase[layer]+(desc&1023)*32,bank=(desc>>12)*16;
                    for(int py=0;py<8;py++)for(int px=0;px<8;px++) {int sx=(desc&1024)==0?px:7-px,sy=(desc&2048)==0?py:7-py;int index=((terrain.tiles[base+sy*4+sx/2]&255)>>((sx&1)*4))&15;tile[py*8+px]=(byte)(index==0?0:bank+index);}
                    cache.put(desc,tile);
                }
                result[layer][y*terrain.width+x]=tile[((ty&7)<<3)+(tx&7)];
            }
        }
        return result;
    }
    private static Bitmap compose(GoldenSunState.Snapshot snapshot,byte[][] planes,List<DrawActor> actors,Bitmap shadow) {
        GoldenSunState.Terrain terrain=snapshot.terrain;int size=terrain.width*terrain.height;
        int[] pixels=new int[size];byte[] owners=new byte[size];Arrays.fill(owners,(byte)5);
        int[] colors=new int[256];for(int i=0;i<256;i++)colors[i]=GoldenSunState.half(snapshot.palette,i*2)&0x7fff;
        int control=GoldenSunState.half(snapshot.io,0x50),alpha=GoldenSunState.half(snapshot.io,0x52),brightness=GoldenSunState.half(snapshot.io,0x54);
        Arrays.fill(pixels,GoldenSunBlend.color(colors[0],0,5,5,false,control,alpha,brightness));
        for(int priority=3;priority>=0;priority--) {
            for(int layer=0;layer<3;layer++)if(terrain.priority[layer]==priority) {
                byte[] indices=planes[layer];int kind=3-layer;
                for(int p=0;p<size;p++){int index=indices[p]&255;if(index==0)continue;pixels[p]=GoldenSunBlend.color(colors[index],pixels[p],kind,owners[p],false,control,alpha,brightness);owners[p]=(byte)kind;}
            }
            if(priority==2 && shadow!=null)for(DrawActor draw:actors)if(draw.actor.shadow) {
                int[] data=new int[128];shadow.getPixels(data,0,16,0,0,16,8);
                blit(pixels,owners,terrain.width,terrain.height,data,16,8,(int)(draw.actor.x-terrain.x)-8,(int)(draw.actor.shadowY-terrain.y)-8,false,control,alpha,brightness);
            }
            for(DrawActor draw:actors) {
                GoldenSunState.Actor a=draw.actor;if(a.priority!=priority)continue;
                float sx=Math.max(.0625f,Math.min(8,a.scaleX)),sy=Math.max(.0625f,Math.min(8,a.scaleY));
                Bitmap art=draw.image;int left,top;
                if(sx==1 && sy==1 && a.rotation==0 && !a.flip) {left=(int)(a.x-terrain.x)-a.width/2+a.offsetX;top=(int)(a.y-terrain.y)-a.height+a.offsetY;}
                else {
                    int side=(int)Math.ceil(Math.hypot(a.width*sx,a.height*sy))*2+8;
                    Bitmap transformed=Bitmap.createBitmap(side,side,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(transformed);Paint p=new Paint();p.setFilterBitmap(false);
                    canvas.translate(side/2f,side/2f);canvas.rotate(a.rotation*360f/65536f);canvas.scale(a.flip?-sx:sx,sy);canvas.drawBitmap(art,-a.width/2f+a.offsetX,-a.height+a.offsetY,p);
                    art=transformed;left=(int)(a.x-terrain.x)-side/2;top=(int)(a.y-terrain.y)-side/2;
                }
                int[] data=new int[art.getWidth()*art.getHeight()];art.getPixels(data,0,art.getWidth(),0,0,art.getWidth(),art.getHeight());
                blit(pixels,owners,terrain.width,terrain.height,data,art.getWidth(),art.getHeight(),left,top,a.semi,control,alpha,brightness);
            }
        }
        for(int i=0;i<size;i++)pixels[i]=GoldenSunBlend.argb(pixels[i]);
        return Bitmap.createBitmap(pixels,terrain.width,terrain.height,Bitmap.Config.ARGB_8888);
    }
    private static void blit(int[] destination,byte[] owners,int width,int height,int[] source,int sw,int sh,int left,int top,boolean semi,int control,int alpha,int brightness) {
        for(int y=Math.max(0,-top);y<sh && top+y<height;y++)for(int x=Math.max(0,-left);x<sw && left+x<width;x++) {
            int pixel=source[y*sw+x];if((pixel>>>24)==0)continue;int p=(top+y)*width+left+x;
            destination[p]=GoldenSunBlend.color(GoldenSunBlend.nativeColor(pixel),destination[p],4,owners[p],semi,control,alpha,brightness);owners[p]=4;
        }
    }
    private Bitmap sprite(Session session,GoldenSunState.Actor actor,byte[] objVram) {
        int width=actor.width,height=actor.height,base=actor.objTile*32;
        if(objVram!=null && actor.nativeFrame && actor.obj8bpp && width>0 && height>0 && width%8==0 && height%8==0
                && base>=0 && base+(width*height)<=objVram.length) {
            byte[] indices=new byte[width*height];
            for(int y=0;y<height;y++)for(int x=0;x<width;x++)
                indices[y*width+x]=objVram[base+((y/8)*(width/8)+x/8)*64+(y%8)*8+x%8];
            String key="v:"+width+':'+height+':'+Arrays.hashCode(indices);
            Bitmap cached=session.cache.get(key);if(cached!=null)return cached;
            int[] pixels=new int[indices.length];
            for(int p=0;p<indices.length;p++){int index=indices[p]&255;pixels[p]=index==0?0:session.palette[index];}
            Bitmap image=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);session.cache.put(key,image);return image;
        }
        StringBuilder key=new StringBuilder().append(actor.width).append(':').append(actor.height);
        List<GoldenSunState.Layer> layers=new ArrayList<>(actor.layers);Collections.sort(layers,(a,b)->Integer.compare(b.priority,a.priority));
        for(GoldenSunState.Layer layer:layers)key.append(':').append(layer.frame).append(':').append(layer.swap);
        Bitmap cached=session.cache.get(key.toString());if(cached!=null)return cached;
        int[] pixels=new int[actor.width*actor.height];boolean found=false;
        for(GoldenSunState.Layer layer:layers) {
            byte[] frame=session.frames.get(layer.frame);
            if(frame==null && session.installed)try {frame=resource(session,"sprites/"+String.format(java.util.Locale.ROOT,"%08x",layer.frame)+".bin");session.frames.put(layer.frame,frame);}catch(Exception unavailable){}
            if(frame==null || frame.length!=pixels.length)continue;found=true;
            for(int p=0;p<frame.length;p++) {
                int index=frame[p]&255;if(index==0)continue;
                int swap=layer.swap;
                if(swap==7 || swap==8)index=15;
                else if(swap==14)index=1;
                else if(swap==15)index=0;
                else if(swap>0) {int table=(swap>=9 && swap<=12?swap-2:swap)*256;if(table+index<session.swaps.length)index=session.swaps[table+index]&255;}
                pixels[p]=index==0?0:session.palette[index];
            }
        }
        if(!found)return null;
        if(actor.width==32 && actor.height==32 && layers.size()==1 && layers.get(0).frame==0x082c50ccL) {
            int[] aligned=new int[pixels.length];
            for(int y=0;y<32;y++)for(int x=0;x<32;x++)aligned[y*32+(x<16?Math.min(31,x+1):Math.max(0,x-1))]=pixels[y*32+x];
            pixels=aligned;
        }
        Bitmap image=Bitmap.createBitmap(pixels,actor.width,actor.height,Bitmap.Config.ARGB_8888);session.cache.put(key.toString(),image);return image;
    }
    private List<DrawActor> pickupSprites(Session session,GoldenSunState.Snapshot snapshot) {
        List<DrawActor> result=new ArrayList<>();byte[] oam=snapshot.oam;
        if(session.pickupTerrain!=snapshot.terrain){session.pickupCache.clear();session.pickupTerrain=snapshot.terrain;}
        if(snapshot.items.isEmpty())return result;
        if(oam==null || snapshot.objVram==null){for(GoldenSunItems.Marker marker:snapshot.items){DrawActor chest=chestSprite(session,marker);if(chest!=null)result.add(chest);}return result;}
        int player=-1;
        for(int slot=0;slot<128;slot++) {
            int at=slot*8,a=GoldenSunState.half(oam,at),tile=GoldenSunState.half(oam,at+4)&1023;
            if(((a>>8)&3)!=2 && tile==snapshot.player.objTile){player=slot;break;}
        }
        if(player<0){for(GoldenSunItems.Marker marker:snapshot.items){DrawActor chest=chestSprite(session,marker);if(chest!=null)result.add(chest);}return result;}
        int playerAt=player*8,playerX=GoldenSunState.half(oam,playerAt+2)&511,playerY=GoldenSunState.half(oam,playerAt)&255;
        if(playerX>=256)playerX-=512;if(playerY>=160)playerY-=256;
        for(GoldenSunItems.Marker marker:snapshot.items) {
            if(marker.chest){DrawActor chest=chestSprite(session,marker);if(chest!=null)result.add(chest);continue;}
            String key=marker.flag+":"+marker.x+":"+marker.y;DrawActor found=null;
            for(int slot=0;slot<128;slot++) {
            if(slot==player)continue;int at=slot*8,a=GoldenSunState.half(oam,at),b=GoldenSunState.half(oam,at+2),c=GoldenSunState.half(oam,at+4);
            if(((a>>8)&3)==2 || (a&0x2000)==0 || (a&0xc000)!=0 || (b&0xc000)!=0x8000)continue;
            int x=b&511,y=a&255;if(x>=256)x-=512;if(y>=160)y-=256;
            float left=snapshot.player.x-snapshot.player.width/2f+snapshot.player.offsetX+x-playerX;
            float top=snapshot.player.y-snapshot.player.height+snapshot.player.offsetY+y-playerY;
            if(Math.abs(left+16-marker.x)>12 || Math.abs(top+32-marker.y)>16)continue;
            int tile=c&1023;
            GoldenSunState.Actor object=new GoldenSunState.Actor(left+16,top+32,32,32,0,0,1,1,0,false,(c>>10)&3,false,Collections.emptyList(),false,0,false,tile,true,true);
            Bitmap image=sprite(session,object,snapshot.objVram);
            if(image!=null)found=new DrawActor(object,image);
            break;
            }
            if(found!=null){session.pickupCache.put(key,found);result.add(found);}
            else {
                DrawActor remembered=marker.claimed?null:session.pickupCache.get(key);
                DrawActor chest=chestSprite(session,marker);
                if(remembered!=null)result.add(remembered);else if(chest!=null)result.add(chest);
            }
        }
        return result;
    }
    private DrawActor chestSprite(Session session,GoldenSunItems.Marker marker) {
        if(!marker.chest)return null;
        Bitmap picture=marker.claimed?session.chestOpen:session.chestClosed;
        if(picture==null)try(InputStream input=getContext().getAssets().open("games/golden_sun/chest_"+(marker.claimed?"open":"closed")+".png")){
            picture=BitmapFactory.decodeStream(input);
            if(marker.claimed)session.chestOpen=picture;else session.chestClosed=picture;
        }catch(Exception missing){return null;}
        if(picture==null)return null;
        GoldenSunState.Actor object=new GoldenSunState.Actor(marker.x,marker.y,32,32,0,0,1,1,0,false,1,false,Collections.emptyList(),false,0,false,0,true,true);
        return new DrawActor(object,picture);
    }
    private static String location(Session session,int map) {
        int area=session.area.containsKey(map)?session.area.get(map):-1;
        return (area==3?"Vale":"Map "+map)+" ("+map+")";
    }
    private float fit(){return shownWorld!=null?Math.min(getWidth()/(float)shownWorld.getWidth(),getHeight()/(float)shownWorld.getHeight()):shown==null?1:Math.min(getWidth()/(float)shown.state.terrain.width,getHeight()/(float)shown.state.terrain.height);}
    private float scale(){return fit()*(shownWorld!=null?worldZoom:zoom);}
    private void center() {
        if(shownWorld!=null){float s=scale();panX=shownWorld.getWidth()*s<=getWidth()?(getWidth()-shownWorld.getWidth()*s)/2:getWidth()/2f-(worldX-WORLD_CROP_X)*s;panY=shownWorld.getHeight()*s<=getHeight()?(getHeight()-shownWorld.getHeight()*s)/2:getHeight()/2f-worldY*s;return;}
        if(shown==null)return;GoldenSunState.Terrain terrain=shown.state.terrain;float s=scale();
        panX=terrain.width*s<=getWidth()?(getWidth()-terrain.width*s)/2:getWidth()/2f-(shown.state.player.x-terrain.x)*s;
        panY=terrain.height*s<=getHeight()?(getHeight()-terrain.height*s)/2:getHeight()/2f-(shown.state.player.y-terrain.y)*s;
    }
    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH){
        if(shownWorld!=null){super.onSizeChanged(w,h,oldW,oldH);if(following)center();return;}
        float oldScale=oldW<=0 || oldH<=0?0:shownWorld!=null?Math.min(oldW/(float)shownWorld.getWidth(),oldH/(float)shownWorld.getHeight())*zoom:shown==null?0:Math.min(oldW/(float)shown.state.terrain.width,oldH/(float)shown.state.terrain.height)*zoom;
        super.onSizeChanged(w,h,oldW,oldH);
        if(oldScale>0)zoom=Math.max(1,Math.min(256,oldScale/fit()));
        if(following)center();
    }
    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);if(!detected || (shown==null && shownBattle==null && shownWorld==null)) {
            if(!embedded){paint.setColor(Color.LTGRAY);paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(18*getResources().getDisplayMetrics().density);canvas.drawText(message,getWidth()/2f,getHeight()/2f,paint);}return;
        }
        Session session=active;if(shownBattle!=null && session!=null && session.battlePanel!=null){session.battlePanel.draw(canvas,getWidth(),getHeight(),shownBattle);return;}
        if(shownWorld!=null){
            float s=scale();paint.setColor(Color.WHITE);paint.setAlpha(255);paint.setFilterBitmap(s<1);
            canvas.save();canvas.translate(panX,panY);canvas.scale(s,s);canvas.drawBitmap(shownWorld,0,0,paint);
            if(session!=null) {
                paint.setFilterBitmap(false);
                for(WorldMarker marker:session.worldMarkers)drawWorldIcon(canvas,marker.image,marker.x-WORLD_CROP_X,marker.y,18/s);
                float playerX=worldX-WORLD_CROP_X;
                paint.setStyle(Paint.Style.STROKE);paint.setColor(Color.BLACK);paint.setStrokeWidth(4/s);canvas.drawCircle(playerX,worldY,16/s,paint);
                paint.setColor(Color.rgb(109,223,255));paint.setStrokeWidth(2/s);canvas.drawCircle(playerX,worldY,16/s,paint);
                paint.setStyle(Paint.Style.FILL);paint.setColor(Color.WHITE);
                drawWorldIcon(canvas,session.worldPlayer,playerX,worldY,28/s);
            }
            canvas.restore();return;
        }
        GoldenSunState.Terrain terrain=shown.state.terrain;float s=scale();paint.setFilterBitmap(false);paint.setAlpha(255);
        canvas.save();canvas.translate(panX,panY);canvas.scale(s,s);canvas.clipRect(0,0,terrain.width,terrain.height);
        canvas.drawBitmap(shown.scene,0,0,paint);
        paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(Math.max(1,3/s));paint.setColor(Color.rgb(255,207,65));
        float pulse=(float)(.5+.5*Math.sin(android.os.SystemClock.uptimeMillis()*Math.PI/450));
        float radius=Math.max(7,13/s)+(5*pulse)/s;
        for(GoldenSunItems.Marker item:shown.state.items) {
            if(item.claimed)continue;
            float x=item.x-terrain.x,y=item.y-terrain.y;
            paint.setColor(Color.BLACK);paint.setAlpha(215);paint.setStrokeWidth(Math.max(3,6/s));canvas.drawCircle(x,y,radius,paint);
            paint.setColor(Color.rgb(255,207,65));paint.setAlpha((int)(190+65*pulse));paint.setStrokeWidth(Math.max(2,3/s));canvas.drawCircle(x,y,radius,paint);
        }
        paint.setAlpha(255);paint.setStyle(Paint.Style.FILL);
        canvas.restore();
        if(unclaimed(shown.state.items)>0)postInvalidateDelayed(50);
        if(!itemLabel.isEmpty() && android.os.SystemClock.uptimeMillis()<itemLabelUntil) {
            paint.setColor(Color.WHITE);paint.setTypeface(android.graphics.Typeface.MONOSPACE);paint.setTextAlign(Paint.Align.CENTER);paint.setTextSize(24*getResources().getDisplayMetrics().density);
            float measured=paint.measureText(itemLabel);if(measured>getWidth()*.85f)paint.setTextSize(paint.getTextSize()*getWidth()*.85f/measured);
            paint.setShadowLayer(3,1,2,Color.BLACK);canvas.drawText(itemLabel,getWidth()/2f,getHeight()/2f,paint);paint.clearShadowLayer();
        }
    }
    private void drawWorldIcon(Canvas canvas,Bitmap icon,float x,float y,float minimum) {
        if(icon==null)return;
        float width=Math.max(icon.getWidth(),minimum),height=width*icon.getHeight()/icon.getWidth();
        paint.setColor(Color.WHITE);paint.setAlpha(255);
        canvas.drawBitmap(icon,null,new RectF(x-width/2,y-height/2,x+width/2,y+height/2),paint);
    }
    private boolean tapItem(MotionEvent event) {
        Session session=active;if(shown==null || shownBattle!=null || shownWorld!=null || session==null)return false;
        float s=scale(),radius=22*getResources().getDisplayMetrics().density;GoldenSunItems.Marker closest=null;double distance=radius;
        for(GoldenSunItems.Marker item:shown.state.items){if(item.claimed)continue;double d=Math.hypot(panX+(item.x-shown.state.terrain.x)*s-event.getX(),panY+(item.y-shown.state.terrain.y)*s-event.getY());if(d<distance){distance=d;closest=item;}}
        if(closest==null)return false;itemLabel=session.battlePanel.itemName(closest);itemLabelUntil=android.os.SystemClock.uptimeMillis()+2000;invalidate();postDelayed(()->invalidate(),2000);return true;
    }
    @Override public boolean onTouchEvent(MotionEvent event){Session session=active;if(shownBattle!=null && session!=null && session.battlePanel!=null){session.battlePanel.touch(event);invalidate();if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}pinch.onTouchEvent(event);gestures.onTouchEvent(event);if(event.getActionMasked()==MotionEvent.ACTION_UP)performClick();return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    @Override protected void onDetachedFromWindow(){Session session=active;active=null;if(session!=null)session.close();super.onDetachedFromWindow();}
    public boolean hasDetectedGame(){return detected;}
    @Override public void setHudEmbedded(boolean enabled){embedded=enabled;}
    @Override public void onCompanionSettingsChanged(){invalidate();}
    private static int unclaimed(List<GoldenSunItems.Marker> items){int count=0;for(GoldenSunItems.Marker item:items)if(!item.claimed)count++;return count;}
    @Override public HudTelemetry hudTelemetry(){int count=shown==null?0:unclaimed(shown.state.items);return new HudTelemetry(message,shownBattle!=null?"BattleDex":shownWorld!=null?"World Map":shown==null?"":shown.location,shownBattle!=null?shownBattle.enemies.size()+(shownBattle.enemies.size()==1?" enemy":" enemies"):shownWorld!=null?"X "+(int)(worldX*2)+"  Y "+(int)(worldY*2):shown==null?"":count==0?"X "+(int)shown.state.player.x+"  Y "+(int)shown.state.player.y:count+(count==1?" Item Unclaimed":" Items Unclaimed"),new boolean[0],Collections.emptyList());}
    private static final class DrawActor {final GoldenSunState.Actor actor;final Bitmap image;DrawActor(GoldenSunState.Actor actor,Bitmap image){this.actor=actor;this.image=image;}}
    private static final class Update {final GoldenSunState.Snapshot state;final Bitmap scene,world;final float worldX,worldY;final String location;final GoldenSunBattleState.Snapshot battle;Update(GoldenSunState.Snapshot state,Bitmap scene,String location){this.state=state;this.scene=scene;this.location=location;battle=null;world=null;worldX=worldY=0;}Update(GoldenSunBattleState.Snapshot battle){this.battle=battle;state=null;scene=null;world=null;worldX=worldY=0;location="BattleDex";}Update(Bitmap world,float x,float y){this.world=world;worldX=x;worldY=y;state=null;scene=null;battle=null;location="World Map";}}
    private static final class WorldMarker {final float x,y;final Bitmap image;WorldMarker(float x,float y,Bitmap image){this.x=x;this.y=y;this.image=image;}}
    private static final class Session {
        final ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();final AtomicBoolean queued=new AtomicBoolean();
        final Map<Long,byte[]> frames=new HashMap<>();final Map<Integer,Integer> area=new HashMap<>();
        final Map<String,Bitmap> cache=new LinkedHashMap<String,Bitmap>(256,.75f,true){@Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> eldest){return size()>256;}};
        final Map<String,DrawActor> pickupCache=new HashMap<>();GoldenSunState.Terrain pickupTerrain;Bitmap chestClosed,chestOpen;
        final List<WorldMarker> worldMarkers=new ArrayList<>();Bitmap worldMap,worldPlayer;
        byte[] swaps;byte[][] planes;int[] palette;JSONObject catalog;Object client,pack,store;Method open;boolean installed;GoldenSunState reader;GoldenSunWorldState worldReader;GoldenSunBattleState battleReader;GoldenSunBattlePanel battlePanel;GoldenSunState.Terrain terrain;Bitmap scene;int signature;volatile Update pending;long lastValid;boolean waiting;
        void close(){worker.shutdownNow();if(client!=null)try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
    }
}
