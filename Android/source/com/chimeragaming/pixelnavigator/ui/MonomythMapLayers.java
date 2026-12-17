package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/** Native three-layer Monomyth foregrounds, clipped to each actor's pixels. */
public final class MonomythMapLayers {
    private static final String ROOT="games/pokemon_monomyth/";
    private static final WeakHashMap<Object,MapData> MAPS=new WeakHashMap<>();
    private static JSONObject catalog;
    private static final int[] PRIORITY={2,2,2,2,1,2,1,2,1,2,1,2,1,0,0,2};
    private MonomythMapLayers() {}
    private static Object field(Object owner,String name)throws Exception {Field value=owner.getClass().getDeclaredField(name);value.setAccessible(true);return value.get(owner);}
    private static int number(Object owner,String method)throws Exception {return ((Number)owner.getClass().getMethod(method).invoke(owner)).intValue();}
    private static byte[] bytes(Context context,String path,int limit)throws Exception {
        if(path.startsWith("/")||path.contains(".."))throw new IllegalArgumentException("Invalid native map asset path");
        try(InputStream in=GameAssetOpener.open(context.getAssets(),ROOT+path);ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];int count;
            while((count=in.read(buffer))!=-1){if(out.size()+count>limit)throw new IllegalArgumentException("Native map asset exceeds bound");out.write(buffer,0,count);}
            return out.toByteArray();
        }
    }
    /** Called by the existing map-loading worker after the matching PNG is ready. */
    public static void prepare(Object tracker,Object location) {
        if(!(tracker instanceof View)||location==null)return;
        try {
            Object config=field(tracker,"config");
            if(!"pokemon_monomyth".equals(config.getClass().getMethod("getGameId").invoke(config)))return;
            String key=number(location,"getMapGroup")+":"+number(location,"getMapNumber");
            synchronized(MAPS){MapData previous=MAPS.get(tracker);if(previous!=null&&previous.key.equals(key))return;}
            Context context=((View)tracker).getContext();JSONObject metadata;
            synchronized(MonomythMapLayers.class){if(catalog==null)catalog=new JSONObject(new String(bytes(context,"native/catalog.json",2097152),StandardCharsets.UTF_8));metadata=catalog.getJSONObject("maps").getJSONObject(key);}
            int width=metadata.getInt("width"),height=metadata.getInt("height");
            byte[] resource=bytes(context,metadata.getString("tileset"),59904),cells=bytes(context,metadata.getString("cells"),width*height*2);
            if(resource.length!=59904||cells.length!=width*height*2)return;
            int[] border=new int[4];JSONArray values=metadata.getJSONArray("border");for(int i=0;i<4;i++)border[i]=values.getInt(i);
            MapData next=new MapData(key,width,height,resource,cells,border);
            synchronized(MAPS){MAPS.put(tracker,next);}
        }catch(Exception unavailable) {synchronized(MAPS){MAPS.remove(tracker);}}
    }
    public static void occlude(Object tracker,Canvas canvas,Object sprite,Bitmap actor,RectF destination,float mapLeft,float mapTop,float scale) {
        if(canvas==null||actor==null||destination==null||scale<=0)return;
        MapData map;synchronized(MAPS){map=MAPS.get(tracker);}if(map==null)return;
        int saved=-1;
        try {
            Object location=field(tracker,"location");
            if(location==null||!map.key.equals(number(location,"getMapGroup")+":"+number(location,"getMapNumber")))return;
            int priority=MonomythActorAssets.priority(sprite);
            if(priority<0) {
                int x=Math.round(((destination.left+destination.right)*.5f-mapLeft)/scale/16f-.5f);
                int y=Math.round((destination.bottom-mapTop)/scale/16f-1f);
                priority=PRIORITY[(map.cell(x,y)>>>12)&15];
            }
            if(priority<=1)return;
            int x0=Math.max(0,(int)Math.floor((destination.left-mapLeft)/scale/16f));
            int y0=Math.max(0,(int)Math.floor((destination.top-mapTop)/scale/16f));
            int x1=Math.min(map.width-1,(int)Math.floor((destination.right-mapLeft)/scale/16f));
            int y1=Math.min(map.height-1,(int)Math.floor((destination.bottom-mapTop)/scale/16f));
            if(x0>x1||y0>y1)return;
            boolean visible=false;
            for(int y=y0;y<=y1&&!visible;y++)for(int x=x0;x<=x1;x++){int tile=map.cell(x,y)&1023;if(map.hasInk(tile,2)||priority>2&&map.hasInk(tile,1)){visible=true;break;}}
            if(!visible)return;
            saved=canvas.saveLayer(destination,null);canvas.clipRect(destination);
            for(int y=y0;y<=y1;y++)for(int x=x0;x<=x1;x++) {
                int metatile=map.cell(x,y)&1023;
                RectF target=new RectF(mapLeft+x*16*scale,mapTop+y*16*scale,mapLeft+(x+1)*16*scale,mapTop+(y+1)*16*scale);
                if(priority>2)canvas.drawBitmap(map.layer(metatile,1),null,target,map.paint);
                canvas.drawBitmap(map.layer(metatile,2),null,target,map.paint);
            }
            canvas.drawBitmap(actor,null,destination,map.mask);
        }catch(Exception unavailable) {android.util.Log.w("MonomythMap","Native foreground unavailable",unavailable);}
        finally {if(saved>=0)canvas.restoreToCount(saved);}
    }
    private static int word(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    private static final class MapData {
        final String key;final int width,height;final byte[] resource,cells;final int[] border,colors=new int[256];
        final boolean[] ink=new boolean[3072];
        final Paint paint=new Paint(),mask=new Paint();
        final LinkedHashMap<Integer,Bitmap> tiles=new LinkedHashMap<Integer,Bitmap>(96,.75f,true){protected boolean removeEldestEntry(Map.Entry<Integer,Bitmap> value){return size()>96;}};
        MapData(String key,int width,int height,byte[] resource,byte[] cells,int[] border){
            this.key=key;this.width=width;this.height=height;this.resource=resource;this.cells=cells;this.border=border;
            paint.setFilterBitmap(false);mask.setFilterBitmap(false);mask.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
            for(int i=0;i<256;i++){int c=word(resource,32768+i*2);colors[i]=0xff000000|((c&31)*255/31<<16)|(((c>>>5)&31)*510/63<<8)|((c>>>10)&31)*255/31;}
            for(int metatile=0;metatile<1024;metatile++)for(int layer=1;layer<3;layer++){
                int base=33280+metatile*24+layer*8;
                for(int part=0;part<4&&!ink[metatile+layer*1024];part++){
                    int tile=(word(resource,base+part*2)&1023)*32;
                    for(int b=0;b<32;b++)if(resource[tile+b]!=0){ink[metatile+layer*1024]=true;break;}
                }
            }
        }
        boolean hasInk(int metatile,int layer){return ink[metatile+layer*1024];}
        int cell(int x,int y){if(x<0||y<0||x>=width||y>=height)return 0;int c=word(cells,(y*width+x)*2);return c==1023?border[(y&1)*2+(x&1)]:c;}
        Bitmap layer(int metatile,int layer){
            int key=metatile+layer*1024;Bitmap old=tiles.get(key);if(old!=null)return old;
            int[] pixels=new int[256];int base=33280+metatile*24+layer*8;
            for(int part=0;part<4;part++){
                int entry=word(resource,base+part*2),tile=(entry&1023)*32,palette=(entry>>>12)*16;
                for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                    int sx=(entry&1024)==0?x:7-x,sy=(entry&2048)==0?y:7-y;
                    int packed=resource[tile+sy*4+sx/2]&255,color=(packed>>((sx&1)*4))&15;
                    if(color!=0)pixels[((part/2)*8+y)*16+(part%2)*8+x]=colors[palette+color];
                }
            }
            Bitmap result=Bitmap.createBitmap(pixels,16,16,Bitmap.Config.ARGB_8888);result.setDensity(Bitmap.DENSITY_NONE);tiles.put(key,result);return result;
        }
    }
}
