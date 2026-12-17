package com.chimeragaming.pixelnavigator.games.finalfantasyiv;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.HashSet;
import java.util.Set;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Native cartridge terrain and live object graphics. Called on the reader thread. */
final class FinalFantasyIVAtlas {
    private static final String BASE="games/final_fantasy_iv_advance/";
    private static final int TILE=16,SHEET_SIZE=256,MAX_ACTOR_SIDE=512;
    private static final long FRAME_BYTES=8L*1024*1024;
    private final Context context;
    private final JSONObject[] maps=new JSONObject[499],tilesets=new JSONObject[34];
    private final JSONArray items;
    // Retain one area, so changing worlds never accumulates 64 MB world bitmaps.
    private BaseMap base;
    private MapImage retained;
    private String retainedFlags;
    private final LinkedHashMap<Integer,Sheets> sheets=new LinkedHashMap<Integer,Sheets>(4,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<Integer,Sheets> entry){return size()>4;}
    };
    private final LinkedHashMap<FrameKey,Frame> frames=new LinkedHashMap<>(96,.75f,true);
    private long frameBytes;

    FinalFantasyIVAtlas(Context context)throws Exception{
        Context application=context.getApplicationContext();this.context=application==null?context:application;
        JSONObject catalog=new JSONObject(new String(bytes("maps/catalog.json"),StandardCharsets.UTF_8));
        if(catalog.getInt("schema")!=1||!"final_fantasy_iv_advance".equals(catalog.getString("game")))throw new IOException("Unsupported Final Fantasy IV atlas");
        JSONArray entries=catalog.getJSONArray("maps");
        for(int i=0;i<entries.length();i++){
            JSONObject entry=entries.getJSONObject(i);int id=entry.getInt("id");
            if(id<0||id>=maps.length||maps[id]!=null)throw new IOException("Invalid native map ID");
            maps[id]=entry;
        }
        entries=catalog.getJSONArray("tilesets");
        for(int i=0;i<entries.length();i++){
            JSONObject entry=entries.getJSONObject(i);int id=entry.getInt("id");
            if(id<0||id>=tilesets.length||tilesets[id]!=null)throw new IOException("Invalid native tileset ID");
            tilesets[id]=entry;
        }
        items=catalog.getJSONArray("items");
    }

    private byte[] bytes(String path)throws IOException{
        if(path.isEmpty()||path.startsWith("/")||path.contains(".."))throw new IOException("Invalid atlas path");
        try(InputStream input=GameAssetOpener.open(context.getAssets(),BASE+path);ByteArrayOutputStream output=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];int count;
            while((count=input.read(buffer))!=-1)output.write(buffer,0,count);
            return output.toByteArray();
        }
    }
    private Bitmap bitmap(String path)throws IOException{
        if(path.isEmpty()||path.startsWith("/")||path.contains(".."))throw new IOException("Invalid atlas image path");
        try(InputStream input=GameAssetOpener.open(context.getAssets(),BASE+path)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPreferredConfig=Bitmap.Config.ARGB_8888;
            Bitmap image=BitmapFactory.decodeStream(input,null,options);
            if(image==null)throw new IOException("Missing Final Fantasy IV atlas image");
            return image;
        }
    }

    synchronized MapImage map(FinalFantasyIVState.Snapshot state)throws Exception{
        if(state==null||state.transitioning||(!state.field&&!state.menu))return null;
        if(state.world&&(state.player==null||state.player.hidden))return null;
        if(state.mapId<0||state.mapId>=maps.length||maps[state.mapId]==null)return null;
        JSONObject metadata=maps[state.mapId];boolean local="local".equals(metadata.getString("kind"));
        int gridWidth=metadata.getInt("gridWidth"),gridHeight=metadata.getInt("gridHeight");
        int width=metadata.getInt("width"),height=metadata.getInt("height");
        if(gridWidth<=0||gridHeight<=0||width!=gridWidth*TILE||height!=gridHeight*TILE||width<=0||height<=0||width>4096||height>4096)throw new IOException("Invalid atlas map dimensions");
        if(local&&(state.width!=gridWidth||state.height!=gridHeight))throw new IOException("Atlas dimensions differ from native map");
        if(base==null||base.id!=state.mapId){
            BaseMap loaded=load(metadata,local,gridWidth,gridHeight,width,height);
            base=loaded;retained=null;retainedFlags=null;
        }
        StringBuilder signature=new StringBuilder(base.chests.length());
        for(int i=0;i<base.chests.length();i++)signature.append(state.eventSwitch(base.chests.getJSONObject(i).getInt("switch"))?'1':'0');
        String flags=signature.toString();
        if(retained!=null&&flags.equals(retainedFlags))return retained;
        List<Chest> chests=new ArrayList<>();Set<String> visibleChests=new HashSet<>();boolean replace=false;
        for(int i=0;i<base.chests.length();i++){
            JSONObject entry=base.chests.getJSONObject(i);boolean collected=flags.charAt(i)=='1';
            int x=entry.getInt("tileX"),y=entry.getInt("tileY"),id=entry.getInt("switch");
            if(x<0||y<0||x>=gridWidth||y>=gridHeight)throw new IOException("Invalid native chest position");
            if(visibleChests.add(id+":"+x+":"+y))chests.add(new Chest(id,x*TILE+TILE/2,y*TILE+TILE/2,chestLabel(entry),collected));
            if(collected&&(entry.getInt("openTileWord")&255)!=0)replace=true;
        }
        Bitmap terrain=base.terrain,foreground=base.foreground;
        if(replace){
            if(!local||base.layout==null)throw new IOException("Missing native chest layout");
            Sheets tiles=sheet(base.metadata.getInt("tileset"));
            // Previously returned map images remain untouched while a new state is prepared.
            terrain=base.terrain.copy(Bitmap.Config.ARGB_8888,true);
            foreground=base.foreground==null?Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888):base.foreground.copy(Bitmap.Config.ARGB_8888,true);
            if(terrain==null||foreground==null)throw new IOException("Cannot prepare native chest terrain");
            for(int i=0;i<base.chests.length();i++){
                if(flags.charAt(i)!='1')continue;
                JSONObject entry=base.chests.getJSONObject(i);int word=entry.getInt("openTileWord"),replacement=word&255;
                if(replacement==0)continue;
                int x=entry.getInt("tileX"),y=entry.getInt("tileY"),at=y*gridWidth+x,cells=gridWidth*gridHeight;
                int first=base.layout[4+at]&255,second=base.layerCount==2?base.layout[4+cells+at]&255:0;
                if((word>>>8)==1)first=replacement;else second=replacement;
                int[] low=new int[TILE*TILE],high=new int[TILE*TILE];Arrays.fill(low,0xff000000);
                compose(low,tiles.low,first);compose(low,tiles.low,second);
                compose(high,tiles.high,first);compose(high,tiles.high,second);
                // Replacing all pixels also removes the previous closed chest and its foreground.
                terrain.setPixels(low,0,TILE,x*TILE,y*TILE,TILE,TILE);
                foreground.setPixels(high,0,TILE,x*TILE,y*TILE,TILE,TILE);
            }
        }
        retained=new MapImage(base.id,width,height,base.metadata.getString("name"),terrain,foreground,Collections.unmodifiableList(chests));
        retainedFlags=flags;return retained;
    }

    private BaseMap load(JSONObject metadata,boolean local,int gridWidth,int gridHeight,int width,int height)throws Exception{
        Bitmap terrain=bitmap(local?metadata.getString("terrain"):metadata.getString("image"));
        String foregroundPath=metadata.optString("foreground","");Bitmap foreground=foregroundPath.isEmpty()?null:bitmap(foregroundPath);
        if(terrain.getWidth()!=width||terrain.getHeight()!=height||(foreground!=null&&(foreground.getWidth()!=width||foreground.getHeight()!=height)))throw new IOException("Atlas image dimensions differ from catalog");
        byte[] layout=null;int count=0;
        if(local){
            layout=bytes(metadata.getString("layoutData"));count=metadata.getInt("layerCount");
            int expected=4+gridWidth*gridHeight*count;
            if((count!=1&&count!=2)||layout.length<expected||layout.length>expected+1||FinalFantasyIVState.half(layout,0)!=gridWidth||FinalFantasyIVState.half(layout,2)!=gridHeight)throw new IOException("Invalid native map layout");
        }
        JSONArray chests=metadata.optJSONArray("chests");
        return new BaseMap(metadata.getInt("id"),metadata,terrain,foreground,layout,count,chests==null?new JSONArray():chests);
    }
    private String chestLabel(JSONObject entry)throws Exception{
        int item=entry.getInt("item");
        if(item==0xffff)return Long.toString(entry.getLong("gil"))+" Gil";
        String name=entry.optString("itemName","");
        if(name.isEmpty()&&item>=0&&item<items.length())name=items.getJSONObject(item).getString("name");
        if(name.isEmpty())throw new IOException("Missing native item name");
        return name;
    }
    private Sheets sheet(int id)throws Exception{
        Sheets found=sheets.get(id);if(found!=null)return found;
        if(id<0||id>=tilesets.length||tilesets[id]==null)throw new IOException("Unknown native tileset");
        JSONObject paths=tilesets[id].getJSONObject("sheets");
        int[][] pixels=new int[2][];String[] names={"low","high"};
        for(int i=0;i<2;i++){
            Bitmap image=bitmap(paths.getString(names[i]));
            if(image.getWidth()!=SHEET_SIZE||image.getHeight()!=SHEET_SIZE)throw new IOException("Invalid native metatile sheet");
            pixels[i]=new int[SHEET_SIZE*SHEET_SIZE];image.getPixels(pixels[i],0,SHEET_SIZE,0,0,SHEET_SIZE,SHEET_SIZE);
            for(int color:pixels[i])if((color>>>24)!=0&&(color>>>24)!=255)throw new IOException("Invalid native tile transparency");
        }
        found=new Sheets(pixels[0],pixels[1]);sheets.put(id,found);return found;
    }
    private static void compose(int[] cell,int[] sheet,int id){
        int left=(id&15)*TILE,top=(id>>>4)*TILE;
        for(int y=0;y<TILE;y++)for(int x=0;x<TILE;x++){
            int color=sheet[(top+y)*SHEET_SIZE+left+x];if((color>>>24)!=0)cell[y*TILE+x]=color;
        }
    }

    synchronized Frame actor(FinalFantasyIVState.Snapshot state,FinalFantasyIVState.Actor actor)throws Exception{
        if(state==null||state.transitioning||(!state.field&&!state.menu)||actor==null||actor.hidden||(actor.flags&1)==0||actor.tiles==null||actor.tiles.length==0||(actor.tiles.length&31)!=0||actor.chunks==null||actor.chunks.isEmpty())return null;
        int chunkCount=Math.min(actor.chunks.size(),Math.max(0,actor.chunkLimit));if(chunkCount==0)return null;
        int paletteAt=512+actor.paletteBank*32;
        if(actor.paletteBank<0||actor.paletteBank>15||state.palette==null||paletteAt+32>state.palette.length)return null;
        int minX=Integer.MAX_VALUE,minY=Integer.MAX_VALUE,maxX=Integer.MIN_VALUE,maxY=Integer.MIN_VALUE;
        int[] geometry=new int[chunkCount*4];int next=0;
        for(int i=0;i<chunkCount;i++){
            FinalFantasyIVState.Chunk chunk=actor.chunks.get(i);
            if(chunk.tile<0||(long)(chunk.tile+1)*32>actor.tiles.length)return null;
            int x=actor.horizontalFlip?-(chunk.x+8):chunk.x;
            minX=Math.min(minX,x);minY=Math.min(minY,chunk.y);maxX=Math.max(maxX,x+8);maxY=Math.max(maxY,chunk.y+8);
            int nativeWord=(actor.packedAttributes+(chunk.flags&0xffff))&0xffff;
            int priority=(nativeWord&0x2000)!=0?2:3;
            if(state.world)priority--;
            int drawFlags=chunk.tile|(nativeWord&0xc000);if(actor.horizontalFlip)drawFlags^=0x4000;
            geometry[next++]=x;geometry[next++]=chunk.y;geometry[next++]=drawFlags;geometry[next++]=priority;
        }
        int width=maxX-minX,height=maxY-minY;
        if(width<=0||height<=0||width>MAX_ACTOR_SIDE||height>MAX_ACTOR_SIDE)return null;
        byte[] palette=Arrays.copyOfRange(state.palette,paletteAt,paletteAt+32);
        int settings=(actor.horizontalFlip?1:0)|(state.world?2:0);
        FrameKey key=new FrameKey(actor.tiles,geometry,palette,settings);Frame cached=frames.get(key);if(cached!=null)return cached;
        int[] colors=new int[16],pixels=new int[width*height],priorities=new int[width*height];
        for(int i=1;i<colors.length;i++){
            int color=FinalFantasyIVState.half(palette,i*2),red=color&31,green=(color>>>5)&31,blue=(color>>>10)&31;
            colors[i]=0xff000000|(((red<<3)|(red>>>2))<<16)|(((green<<3)|(green>>>2))<<8)|((blue<<3)|(blue>>>2));
        }
        // Earlier native OAM chunks win when opaque pixels overlap, including across priorities.
        for(int i=chunkCount-1;i>=0;i--){
            FinalFantasyIVState.Chunk chunk=actor.chunks.get(i);int start=chunk.tile*32,at=i*4,flags=geometry[at+2];
            for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                int sourceX=(flags&0x4000)!=0?7-x:x,sourceY=(flags&0x8000)!=0?7-y:y;
                int value=actor.tiles[start+sourceY*4+(sourceX>>>1)]&255,index=(value>>>((sourceX&1)*4))&15;
                if(index!=0){int dest=(geometry[at+1]-minY+y)*width+geometry[at]-minX+x;pixels[dest]=colors[index];priorities[dest]=geometry[at+3];}
            }
        }
        Bitmap combined=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);
        boolean[] used=new boolean[4];int count=0;
        for(int priority:priorities)if(priority>0&&!used[priority]){used[priority]=true;count++;}
        List<Part> parts=new ArrayList<>(count);
        for(int priority=3;priority>=1;priority--){
            if(!used[priority])continue;
            Bitmap image=combined;
            if(count>1){
                int[] selected=new int[pixels.length];
                for(int i=0;i<selected.length;i++)if(priorities[i]==priority)selected[i]=pixels[i];
                image=Bitmap.createBitmap(selected,width,height,Bitmap.Config.ARGB_8888);
            }
            parts.add(new Part(image,minX,minY,priority));
        }
        Frame frame=new Frame(combined,minX,minY,Collections.unmodifiableList(parts));frames.put(key,frame);frameBytes+=frame.bytes;
        Iterator<Map.Entry<FrameKey,Frame>> entries=frames.entrySet().iterator();
        while((frames.size()>96||frameBytes>FRAME_BYTES)&&entries.hasNext()){
            Map.Entry<FrameKey,Frame> oldest=entries.next();frameBytes-=oldest.getValue().bytes;entries.remove();
        }
        return frame;
    }

    private static final class BaseMap{
        final int id,layerCount;final JSONObject metadata;final Bitmap terrain,foreground;final byte[] layout;final JSONArray chests;
        BaseMap(int id,JSONObject metadata,Bitmap terrain,Bitmap foreground,byte[] layout,int layers,JSONArray chests){this.id=id;this.metadata=metadata;this.terrain=terrain;this.foreground=foreground;this.layout=layout;layerCount=layers;this.chests=chests;}
    }
    private static final class Sheets{
        final int[] low,high;Sheets(int[] low,int[] high){this.low=low;this.high=high;}
    }
    private static final class FrameKey{
        final byte[] tiles,palette;final int[] geometry;final int hash,settings;
        FrameKey(byte[] tiles,int[] geometry,byte[] palette,int settings){this.tiles=tiles.clone();this.geometry=geometry;this.palette=palette;this.settings=settings;hash=((Arrays.hashCode(tiles)*31+Arrays.hashCode(geometry))*31+Arrays.hashCode(palette))*31+settings;}
        @Override public int hashCode(){return hash;}
        @Override public boolean equals(Object value){if(this==value)return true;if(!(value instanceof FrameKey))return false;FrameKey key=(FrameKey)value;return settings==key.settings&&Arrays.equals(tiles,key.tiles)&&Arrays.equals(geometry,key.geometry)&&Arrays.equals(palette,key.palette);}
    }
    static final class MapImage{
        final int id,width,height;final String name;final Bitmap terrain,foreground;final List<Chest> chests;
        MapImage(int id,int width,int height,String name,Bitmap terrain,Bitmap foreground,List<Chest> chests){this.id=id;this.width=width;this.height=height;this.name=name;this.terrain=terrain;this.foreground=foreground;this.chests=chests;}
    }
    static final class Chest{
        final int id,x,y;final String label;final boolean collected;
        Chest(int id,int x,int y,String label,boolean collected){this.id=id;this.x=x;this.y=y;this.label=label;this.collected=collected;}
    }
    static final class Part{
        final Bitmap image;final int x,y,priority;
        Part(Bitmap image,int x,int y,int priority){this.image=image;this.x=x;this.y=y;this.priority=priority;}
    }
    static final class Frame{
        final Bitmap image;final int x,y;final List<Part> parts;final long bytes;
        Frame(Bitmap image,int x,int y,List<Part> parts){
            this.image=image;this.x=x;this.y=y;this.parts=parts;long count=image.getAllocationByteCount();
            for(Part part:parts)if(part.image!=image)count+=part.image.getAllocationByteCount();bytes=count;
        }
    }
}
