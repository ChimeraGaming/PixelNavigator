package com.chimeragaming.pixelnavigator.games.breathoffireiv;

import android.content.Context;
import android.graphics.*;
import java.io.*;
import java.lang.reflect.*;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;

/** Original field, travel and battlefield assets from the installed USA pack. */
public final class Bof4MapAssets {
    private static final Map<String,Bitmap> images=new LinkedHashMap<String,Bitmap>(4,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,Bitmap> e){return size()>4;}
    };
    private static JSONObject arenaCatalog;
    private static volatile String arenaSignature;
    private static final Map<String,Rect> arenaCrops=new HashMap<>();
    private static final String ASSETS="com.chimeragaming.pixelnavigator.assets.";
    public static InputStream open(Context context,String path)throws Exception {
        Class<?> registry=Class.forName(ASSETS+"GameAssetPackRegistry"),store=Class.forName(ASSETS+"GameAssetPackStore"),packClass=Class.forName(ASSETS+"GameAssetPack");
        Object pack=registry.getMethod("find",Context.class,String.class).invoke(registry.getField("INSTANCE").get(null),context,"breath_of_fire_iv");
        return (InputStream)store.getMethod("open",Context.class,packClass,String.class,String.class).invoke(store.getField("INSTANCE").get(null),context,pack,"maps/"+path,"games/breath_of_fire_iv/maps/"+path);
    }
    public static JSONObject json(Context context,String path)throws Exception {
        try(InputStream in=open(context,path)) {
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] block=new byte[8192];int n;
            while((n=in.read(block))>0)bytes.write(block,0,n);
            return new JSONObject(bytes.toString("UTF-8"));
        }
    }
    public static synchronized Bitmap image(Context context,String path) {
        Bitmap bitmap=images.get(path);if(bitmap!=null)return bitmap;
        try(InputStream in=open(context,path)){bitmap=BitmapFactory.decodeStream(in);if(bitmap!=null)images.put(path,bitmap);}catch(Exception ignored){}
        return bitmap;
    }
    public static void updateArena(byte[] geometry,byte[] palette) {
        if(geometry==null||geometry.length!=4096||palette==null||palette.length!=1024){arenaSignature=null;return;}
        try {
            byte[] normalized=geometry.clone();for(int at:new int[]{0x101,0x102,0x103,0x121,0x122,0x123})normalized[at]=0;
            MessageDigest digest=MessageDigest.getInstance("SHA-256");digest.update(normalized);digest.update(palette);
            StringBuilder s=new StringBuilder();for(byte b:digest.digest())s.append(String.format(Locale.US,"%02x",b&255));arenaSignature=s.toString();
        }catch(Exception ignored){arenaSignature=null;}
    }
    public static synchronized Bitmap arena(Context context) {
        if(arenaSignature==null)return null;
        try {
            if(arenaCatalog==null)arenaCatalog=json(context,"battle/catalog.json");
            JSONArray all=arenaCatalog.getJSONArray("arenas");
            for(int i=0;i<all.length();i++){JSONObject entry=all.getJSONObject(i);if(arenaSignature.equals(entry.getString("signature")))return image(context,entry.getString("file"));}
        }catch(Exception ignored){}
        return null;
    }
    public static void clearArena(){arenaSignature=null;}
    public static synchronized Rect arenaCrop(Bitmap bitmap,float aspect) {
        String key=bitmap.getGenerationId()+":"+Math.round(aspect*1000);
        Rect cached=arenaCrops.get(key);if(cached!=null)return cached;
        int grid=128;int[][] sums=new int[grid+1][grid+1];
        for(int y=0;y<grid;y++)for(int x=0;x<grid;x++){
            int pixel=bitmap.getPixel(Math.min(bitmap.getWidth()-1,(int)((x+.5f)*bitmap.getWidth()/grid)),Math.min(bitmap.getHeight()-1,(int)((y+.5f)*bitmap.getHeight()/grid)));
            // Fully black masking polygons are opaque, but contain no scenery.
            sums[y+1][x+1]=sums[y][x+1]+sums[y+1][x]-sums[y][x]+(Color.alpha(pixel)>=240&&(pixel&0xffffff)!=0?1:0);
        }
        Rect best=null;double distance=Double.MAX_VALUE;
        for(int height=grid;height>=4&&best==null;height--){
            int width=Math.round(height*aspect*bitmap.getHeight()/bitmap.getWidth());if(width<4||width>grid)continue;
            for(int y=0;y+height<=grid;y++)for(int x=0;x+width<=grid;x++){
                int count=sums[y+height][x+width]-sums[y][x+width]-sums[y+height][x]+sums[y][x];
                if(count!=width*height)continue;
                double d=Math.pow(x+width/2.0-grid/2.0,2)+Math.pow(y+height/2.0-grid/2.0,2);
                if(d<distance){distance=d;best=new Rect(Math.round((x+1)*bitmap.getWidth()/(float)grid),Math.round((y+1)*bitmap.getHeight()/(float)grid),Math.round((x+width-1)*bitmap.getWidth()/(float)grid),Math.round((y+height-1)*bitmap.getHeight()/(float)grid));}
            }
        }
        if(best==null)best=new Rect(0,0,bitmap.getWidth(),bitmap.getHeight());
        if(arenaCrops.size()>8)arenaCrops.clear();arenaCrops.put(key,best);return best;
    }
}
