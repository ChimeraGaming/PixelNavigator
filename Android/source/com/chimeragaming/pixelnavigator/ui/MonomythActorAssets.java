package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/** Original Monomyth frames decoded with the cartridge's indexed actor routine. */
public final class MonomythActorAssets {
    private static final String ROOT="games/pokemon_monomyth/";
    private static JSONObject graphics;
    private static final WeakHashMap<Object,Integer> PRIORITIES=new WeakHashMap<>();
    private static final LinkedHashMap<String,byte[]> FILES=new LinkedHashMap<String,byte[]>(32,.75f,true) {
        protected boolean removeEldestEntry(Map.Entry<String,byte[]> entry) {return size()>48;}
    };
    private MonomythActorAssets() {}

    private static byte[] read(Context context,String path,int limit)throws Exception {
        byte[] previous=FILES.get(path);
        if(previous!=null)return previous;
        if(path.startsWith("/")||path.contains(".."))throw new IOException("Invalid native actor asset path");
        try(InputStream in=GameAssetOpener.open(context.getAssets(),ROOT+path);ByteArrayOutputStream output=new ByteArrayOutputStream()) {
            byte[] buffer=new byte[8192];int count;
            while((count=in.read(buffer))!=-1) {
                if(output.size()+count>limit)throw new IOException("Native actor asset exceeds its bound");
                output.write(buffer,0,count);
            }
            byte[] result=output.toByteArray();
            if(!path.endsWith(".json"))FILES.put(path,result);
            return result;
        }
    }
    private static JSONObject actor(Context context,int graphicsId)throws Exception {
        if(context==null||graphicsId<0||graphicsId>=592)return null;
        if(graphics==null) {
            JSONObject catalog=new JSONObject(new String(read(context,"native/actors.json",2097152),StandardCharsets.UTF_8));
            if(catalog.optInt("schema")!=1||catalog.optInt("count")!=592)return null;
            graphics=catalog.getJSONObject("graphics");
        }
        return graphics.optJSONObject(Integer.toString(graphicsId));
    }
    public static void priority(Object sprite,int nativePriority) {
        if(sprite==null||nativePriority<0||nativePriority>3)return;
        synchronized(PRIORITIES){PRIORITIES.put(sprite,nativePriority);}
    }
    public static int priority(Object sprite) {
        synchronized(PRIORITIES){Integer value=PRIORITIES.get(sprite);return value==null?-1:value;}
    }
    public static synchronized int[] dimensions(Context context,int graphicsId) {
        try {JSONObject row=actor(context,graphicsId);return row==null?null:new int[]{row.getInt("width"),row.getInt("height")};}
        catch(Exception unavailable){return null;}
    }
    public static synchronized byte[] frame(Context context,int graphicsId,int spriteFrameIndex) {
        try {
            JSONObject row=actor(context,graphicsId);
            if(row==null||spriteFrameIndex<0)return null;
            JSONArray frames=row.optJSONArray("frames");
            if(frames==null||spriteFrameIndex>=frames.length())return null;
            String path=frames.getJSONObject(spriteFrameIndex).getString("file");
            if(!path.startsWith("native/actor_frames/"))return null;
            byte[] data=read(context,path,8192);
            int expected=row.getInt("width")*row.getInt("height")/2;
            return data.length==expected?data:null;
        }catch(Exception unavailable) {return null;}
    }
    public static synchronized byte[] palette(Context context,int graphicsId) {
        try {
            JSONObject row=actor(context,graphicsId);
            if(row==null||row.isNull("palette"))return null;
            String path=row.optString("palette","");
            if(!path.startsWith("native/actor_palettes/"))return null;
            byte[] data=read(context,path,32);
            return data.length==32?data:null;
        }catch(Exception unavailable) {return null;}
    }
}
