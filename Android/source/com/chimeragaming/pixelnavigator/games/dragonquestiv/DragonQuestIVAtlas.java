package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Original disc field images and native actor frames from the installed map package. */
final class DragonQuestIVAtlas {
    static final String GAME="dragon_quest_iv",BASE="games/"+GAME+"/";
    final Context context;
    final JSONObject fields,terrain,sprites,global,worldScenes;
    final Map<String,Bitmap> bitmaps=new LinkedHashMap<String,Bitmap>(32,.75f,true){
        @Override public Bitmap put(String key,Bitmap image){
            Bitmap previous=super.put(key,image);long bytes=0;for(Bitmap value:values())bytes+=value.getAllocationByteCount();
            Iterator<Map.Entry<String,Bitmap>> oldest=entrySet().iterator();
            while(bytes>80L*1024*1024&&size()>1&&oldest.hasNext()){bytes-=oldest.next().getValue().getAllocationByteCount();oldest.remove();}
            return previous;
        }
    };
    final Map<String,Sprite> resolved=new LinkedHashMap<String,Sprite>(32,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Sprite> entry){return size()>128;}
    };
    MapImage retained;
    DragonQuestIVAtlas(Context context)throws Exception{
        this.context=context;fields=json("maps/catalog.json").getJSONObject("fields");
        JSONObject oldTerrain;try{oldTerrain=json("maps/terrain/catalog.json");}catch(IOException absent){oldTerrain=new JSONObject();}terrain=oldTerrain;JSONObject catalog=json("sprites/catalog.json");
        sprites=catalog.getJSONObject("sprites");global=catalog.getJSONObject("global");
        JSONObject world;try{world=json("maps/world/catalog.json");}catch(IOException absent){world=new JSONObject();}
        merge(fields,world.optJSONObject("fields"));merge(sprites,world.optJSONObject("sprites"));worldScenes=world.optJSONObject("scenes")==null?new JSONObject():world.getJSONObject("scenes");
    }
    static void merge(JSONObject target,JSONObject extra)throws Exception{if(extra!=null){Iterator<String> keys=extra.keys();while(keys.hasNext()){String key=keys.next();if(target.has(key))throw new IOException("Duplicate native atlas key");target.put(key,extra.get(key));}}}
    JSONObject json(String path)throws Exception{
        try(InputStream input=GameAssetOpener.open(context.getAssets(),BASE+path);ByteArrayOutputStream output=new ByteArrayOutputStream()){
            byte[] buffer=new byte[16384];int count;while((count=input.read(buffer))!=-1)output.write(buffer,0,count);
            return new JSONObject(new String(output.toByteArray(),java.nio.charset.StandardCharsets.UTF_8));
        }
    }
    Bitmap bitmap(String path)throws IOException{return bitmap(path,1);}
    Bitmap bitmap(String path,int sample)throws IOException{
        String key=path+"@"+sample;Bitmap image=bitmaps.get(key);if(image!=null)return image;
        try(InputStream input=GameAssetOpener.open(context.getAssets(),BASE+path)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inSampleSize=sample;options.inPreferredConfig=Bitmap.Config.ARGB_8888;
            image=BitmapFactory.decodeStream(input,null,options);if(image==null)throw new IOException("Invalid native image");
            bitmaps.put(key,image);return image;
        }
    }
    MapImage map(DragonQuestIVState.Snapshot state)throws Exception{
        JSONObject field=fields.optJSONObject(state.fieldKey);if(field==null)return null;
        String key=field.getString("geometry");if(retained!=null&&retained.key.equals(key))return retained;
        JSONObject entry=terrain.optJSONObject(key);if(entry==null)return null;
        JSONArray pixels=entry.getJSONArray("pixels"),origin=entry.getJSONArray("origin");
        List<Tile> tiles=new ArrayList<>();JSONArray tiled=entry.optJSONArray("tiles");
        if(tiled!=null){for(int i=0;i<tiled.length();i++){JSONObject tile=tiled.getJSONObject(i);tiles.add(new Tile(tile.getString("file"),tile.getInt("x"),tile.getInt("y"),tile.getInt("width"),tile.getInt("height")));}}
        else tiles.add(new Tile(entry.getString("file"),0,0,pixels.getInt(0),pixels.getInt(1)));
        retained=new MapImage(key,pixels.getInt(0),pixels.getInt(1),(float)origin.getDouble(0),(float)origin.getDouble(1),(float)entry.getDouble("projectionScale"),tiles);
        return retained;
    }
    void prepareViewport(MapImage map,RectF visible,float scale)throws IOException{
        int sample=1;while(sample<64&&sample*2*scale<=1)sample*=2;
        RectF padded=new RectF(visible);padded.inset(-1024,-1024);List<TileDrawing> drawings=new ArrayList<>();
        for(Tile tile:map.tiles){RectF area=new RectF(tile.x,tile.y,tile.x+tile.width,tile.y+tile.height);
            if(!RectF.intersects(padded,area))continue;drawings.add(new TileDrawing(bitmap(tile.file,sample),area));}
        map.visible=drawings;
    }
    Sprite sprite(DragonQuestIVState.Actor actor,String fieldKey)throws Exception{
        if(actor.source==null)return null;
        String identity=fieldKey+":"+actor.graphic+":"+actor.source.paletteSha256+":"+actor.source.frameFingerprintSha256;
        Sprite found=resolved.get(identity);if(found!=null)return found;
        JSONObject field=fields.optJSONObject(fieldKey);JSONArray choices=field==null?null:field.getJSONObject("sprites").optJSONArray(Integer.toString(actor.graphic));
        List<String> keys=new ArrayList<>();if(choices!=null)for(int i=0;i<choices.length();i++)keys.add(choices.getString(i));
        String shared=global.optString(Integer.toString(actor.graphic),"");if(!shared.isEmpty()&&!keys.contains(shared))keys.add(shared);
        for(String key:keys){
            JSONObject entry=sprites.getJSONObject(key);if(!entry.getString("paletteSha256").equals(actor.source.paletteSha256))continue;
            JSONArray layouts=entry.getJSONArray("frameFingerprints");boolean match=false;
            for(int i=0;i<layouts.length();i++)if(layouts.getString(i).equals(actor.source.frameFingerprintSha256)){match=true;break;}
            if(!match)continue;
            Sprite sprite=new Sprite(bitmap(entry.getString("file")),entry.getInt("directions"),entry.getJSONArray("frames"));
            resolved.put(identity,sprite);return sprite;
        }
        return null;
    }
    List<Drawing> drawings(DragonQuestIVState.Snapshot state,MapImage map)throws Exception{
        List<Drawing> result=new ArrayList<>();
        for(DragonQuestIVState.Actor actor:state.actors){
            if(actor.hidden)continue;
            Sprite sprite=sprite(actor,state.fieldKey);if(sprite==null)continue;
            int direction=sprite.directions==1?0:Math.floorMod(-actor.angle+2048/sprite.directions,4096)/(4096/sprite.directions);
            int frame=direction*4+actor.phase;int[] rect=sprite.frames[frame];
            float sx=actor.scaleX/4096f,sy=actor.scaleY/4096f;
            float x=map.x(actor.x+rect[4]*sx),y=map.y(actor.y+rect[5]*sy,actor.z);
            RectF area=new RectF(x,y,x+rect[6]*sx*map.scale,y+rect[7]*sy*.75f*map.scale);
            if(area.right<0||area.left>map.width||area.bottom<0||area.top>map.height)continue;
            result.add(new Drawing(sprite.image,new Rect(rect[0],rect[1],rect[0]+rect[2],rect[1]+rect[3]),area,actor.z+actor.y));
        }
        result.sort((a,b)->Float.compare(b.depth,a.depth));return result;
    }
    static final class Sprite{
        final Bitmap image;final int directions;final int[][] frames;
        Sprite(Bitmap image,int directions,JSONArray records)throws Exception{
            this.image=image;this.directions=directions;frames=new int[records.length()][8];
            for(int i=0;i<frames.length;i++){JSONArray row=records.getJSONArray(i);for(int n=0;n<8;n++)frames[i][n]=row.getInt(n);}
        }
    }
    static final class Tile{final String file;final int x,y,width,height;Tile(String file,int x,int y,int width,int height){this.file=file;this.x=x;this.y=y;this.width=width;this.height=height;}}
    static final class TileDrawing{final Bitmap image;final RectF area;TileDrawing(Bitmap image,RectF area){this.image=image;this.area=area;}}
    static final class MapImage{
        final String key;final int width,height;final float originX,originY,scale;final List<Tile> tiles;
        volatile List<TileDrawing> visible=java.util.Collections.emptyList();
        MapImage(String key,int width,int height,float x,float y,float scale,List<Tile> tiles){this.key=key;this.width=width;this.height=height;originX=x;originY=y;this.scale=scale;this.tiles=tiles;}
        float x(float x){return originX+x*scale;}
        float y(float y,float z){return originY+(-z*.75f+y*.75f)*scale;}
        void draw(Canvas canvas,Paint paint){for(TileDrawing tile:visible)canvas.drawBitmap(tile.image,null,tile.area,paint);}
    }
    static final class Drawing{final Bitmap image;final Rect source;final RectF area;final float depth;Drawing(Bitmap image,Rect source,RectF area,float depth){this.image=image;this.source=source;this.area=area;this.depth=depth;}}
}
