package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;

/** Original cartridge terrain and native sprite frames. Accessed on the reader thread. */
final class DawnOfSoulsAtlas {
    static final String GAME="final_fantasy_i_ii_dawn_of_souls_mob22";
    private static final String BASE="games/"+GAME+"/";
    final Context context;
    final JSONObject maps,sprites;
    private JSONObject maps2,sprites2;
    private String retainedMapKey,retainedMapFile;
    private MapImage retainedMap;
    final Map<String,Bitmap> terrain=new LinkedHashMap<String,Bitmap>(4,.75f,true){
        @Override public Bitmap put(String key,Bitmap image){
            Bitmap previous=super.put(key,image);long bytes=0;
            for(Bitmap value:values())bytes+=value.getAllocationByteCount();
            java.util.Iterator<Map.Entry<String,Bitmap>> entries=entrySet().iterator();
            while(bytes>80L*1024*1024&&size()>1&&entries.hasNext()){
                Map.Entry<String,Bitmap> oldest=entries.next();bytes-=oldest.getValue().getAllocationByteCount();entries.remove();
            }
            return previous;
        }
    };
    final Map<String,Bitmap> frames=new LinkedHashMap<String,Bitmap>(128,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>256;}
    };
    private final Map<String,Bitmap> indices=new LinkedHashMap<String,Bitmap>(128,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>256;}
    };
    DawnOfSoulsAtlas(Context context)throws Exception{
        this.context=context;
        maps=json("maps/catalog.json").getJSONObject("maps");
        sprites=json("sprites/catalog.json").getJSONObject("sprites");
    }
    JSONObject json(String path)throws Exception{
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+path)){
            ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];int count;
            while((count=stream.read(buffer))!=-1)out.write(buffer,0,count);
            return new JSONObject(new String(out.toByteArray(),java.nio.charset.StandardCharsets.UTF_8));
        }
    }
    Bitmap bitmap(String path,Map<String,Bitmap> cache)throws IOException{
        Bitmap found=cache.get(path);if(found!=null)return found;
        try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+path)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPreferredConfig=Bitmap.Config.ARGB_8888;
            found=BitmapFactory.decodeStream(stream,null,options);
            if(found==null)throw new IOException("Missing atlas image");
            cache.put(path,found);return found;
        }
    }
    MapImage map(DawnOfSoulsState.Snapshot state)throws Exception{
        boolean second=state.gamePart==2;
        if(second&&maps2==null)maps2=json("maps/ff2/catalog.json").getJSONObject("maps");
        JSONObject map=(second?maps2:maps).getJSONObject(Integer.toString(state.mapId));
        String variant=null;
        if(!second&&state.mapId==0){
            JSONObject variants=map.optJSONObject("variantFiles");
            if(variants!=null)variant=variants.getString(state.eventFlag(11)?"canalOpen":state.eventFlag(3)?"bridgeBuilt":"beforeBridge");
        }
        if(second&&state.mapId==0){
            JSONObject variants=map.getJSONObject("variantFiles");
            variant=variants.getString(Integer.toString(state.worldVariant));
        }
        String file=variant!=null?variant:state.alternateTerrain?map.optString("alternateFile",""):map.getString("file");
        if(file.isEmpty())throw new IOException("Missing alternate terrain");
        String foregroundFile=map.optString("foregroundFile","");
        if(!second&&state.mapId==0){
            JSONObject variants=map.optJSONObject("variantForegroundFiles");
            if(variants!=null)foregroundFile=variants.getString(state.eventFlag(11)?"canalOpen":state.eventFlag(3)?"bridgeBuilt":"beforeBridge");
        }else if(!second&&state.alternateTerrain){
            foregroundFile=map.getString("alternateForegroundFile");
        }
        if(!second){
            boolean needed=state.objectPriority>=2;
            for(DawnOfSoulsState.Actor actor:state.actors)if(((actor.flags>>>24)&3)>=2){needed=true;break;}
            if(!needed)foregroundFile="";
        }
        String prefix=second?"maps/ff2/":"maps/",mapFile=prefix+file;
        String key=mapFile+"|"+foregroundFile;
        if(key.equals(retainedMapKey)){
            if(retainedMap.image.getWidth()!=state.width||retainedMap.image.getHeight()!=state.height)throw new IOException("Atlas dimensions differ from native map");
            return retainedMap;
        }
        Bitmap image=mapFile.equals(retainedMapFile)?retainedMap.image:bitmap(mapFile,terrain);
        if(image.getWidth()!=state.width||image.getHeight()!=state.height)throw new IOException("Atlas dimensions differ from native map");
        int left=0,top=0,right=image.getWidth(),bottom=image.getHeight();
        org.json.JSONArray bounds=map.optJSONArray("contentBounds");
        if(bounds!=null&&bounds.length()==4){
            int l=bounds.getInt(0),t=bounds.getInt(1),r=bounds.getInt(2),b=bounds.getInt(3);
            if(l>=0&&t>=0&&r>l&&b>t&&r<=right&&b<=bottom){
                left=Math.max(0,l-16);top=Math.max(0,t-16);right=Math.min(right,r+16);bottom=Math.min(bottom,b+16);
            }
        }
        Bitmap foreground=null;

        if(!foregroundFile.isEmpty()){
            foreground=bitmap((second?"maps/ff2/":"maps/")+foregroundFile,terrain);
            if(foreground.getWidth()!=image.getWidth()||foreground.getHeight()!=image.getHeight())throw new IOException("Foreground dimensions differ from native map");
        }
        retainedMap=new MapImage(image,map.optString("name","Area "+state.mapId),left,top,right-left,bottom-top,foreground);
        retainedMapKey=key;retainedMapFile=mapFile;return retainedMap;
    }
    Frame actor(DawnOfSoulsState.Actor actor)throws Exception{return actor(actor,null);}
    Frame actor(DawnOfSoulsState.Actor actor,DawnOfSoulsState.Snapshot state)throws Exception{
        boolean second=state!=null&&state.gamePart==2;
        if(second&&sprites2==null)sprites2=json("sprites/ff2/catalog.json").getJSONObject("sprites");
        JSONObject sprite=(second?sprites2:sprites).optJSONObject(Integer.toString(actor.spriteId));
        if(sprite==null)return null;
        JSONObject frame=sprite.getJSONObject("frames").optJSONObject(String.format(java.util.Locale.ROOT,"%08x",actor.frameAddress));
        if(frame==null)return null;
        String file=frame.optString("file","");
        JSONObject variants=frame.optJSONObject("variantFiles");
        if(second&&variants!=null)file=variants.getString(Integer.toString(state.worldVariant&3));
        if(file.isEmpty())return null;
        String path=(second?"sprites/ff2/":"sprites/")+file;
        boolean indexed=second&&frame.optBoolean("indexed",false);
        Bitmap image=bitmap(path,indexed?indices:frames);
        if(indexed){
            if(state.objectPalette.length!=512||actor.paletteBank<0||actor.paletteBank>15)return null;
            String key=path+"#"+actor.paletteBank+":"+java.util.Arrays.hashCode(state.objectPalette);
            Bitmap colored=frames.get(key);
            if(colored==null){
                int width=image.getWidth(),height=image.getHeight();int[] pixels=new int[width*height];
                image.getPixels(pixels,0,width,0,0,width,height);
                for(int i=0;i<pixels.length;i++){
                    int index=(pixels[i]>>>16)&255;
                    if((pixels[i]>>>24)==0||(index&15)==0){pixels[i]=0;continue;}
                    int bank=(actor.paletteBank+(index>>>4))&15;
                    int at=bank*32+(index&15)*2;
                    int value=(state.objectPalette[at]&255)|((state.objectPalette[at+1]&255)<<8);
                    int red=value&31,green=(value>>>5)&31,blue=(value>>>10)&31;
                    pixels[i]=0xff000000|(((red<<3)|(red>>>2))<<16)|(((green<<3)|(green>>>2))<<8)|((blue<<3)|(blue>>>2));
                }
                colored=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);frames.put(key,colored);
            }
            image=colored;
        }
        int x=frame.getInt("offsetX"),y=frame.getInt("offsetY");
        int mirror=second?(actor.flags>>>16)&3:0;
        if(mirror!=0){
            String key=path+"#mirror"+mirror+":"+actor.paletteBank+":"+java.util.Arrays.hashCode(state.objectPalette);
            Bitmap flipped=frames.get(key);
            if(flipped==null){
                android.graphics.Matrix transform=new android.graphics.Matrix();
                transform.setScale((mirror&1)!=0?-1:1,(mirror&2)!=0?-1:1);
                flipped=Bitmap.createBitmap(image,0,0,image.getWidth(),image.getHeight(),transform,false);frames.put(key,flipped);
            }
            if((mirror&1)!=0)x=-x-image.getWidth();
            if((mirror&2)!=0)y=-y-image.getHeight();
            image=flipped;
        }
        return new Frame(image,x,y);
    }
    static final class MapImage {
        final Bitmap image,foreground;final String name;final int viewLeft,viewTop,viewWidth,viewHeight;
        MapImage(Bitmap image,String name){this(image,name,0,0,image.getWidth(),image.getHeight(),null);}
        MapImage(Bitmap image,String name,int left,int top,int width,int height){this(image,name,left,top,width,height,null);}
        MapImage(Bitmap image,String name,int left,int top,int width,int height,Bitmap foreground){this.image=image;this.foreground=foreground;this.name=name;viewLeft=left;viewTop=top;viewWidth=width;viewHeight=height;}
    }
    static final class Frame {final Bitmap image;final int x,y;Frame(Bitmap image,int x,int y){this.image=image;this.x=x;this.y=y;}}
}
