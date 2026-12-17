package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/** Draws the full cartridge-derived terrain in native world coordinates. */
final class Bof2GbaStaticAtlas {
    private static final String BASE="games/breath_of_fire_ii_gba/";
    private static final int CACHE_LIMIT=128;
    private static final int TINT_CACHE_LIMIT=64;
    // Each entry is the room's displacement in one shared map plane. The
    // three carnival tent rooms use independent native coordinates, so their
    // authored maps overlap until these doorway offsets are applied.
    private static final LinkedArea[] CARNIVAL_TENT={
            new LinkedArea(270,16,192),new LinkedArea(299,0,0),
            new LinkedArea(269,-16,-240)};

    private final Context context;
    private final View owner;
    private final ExecutorService loader=Executors.newSingleThreadExecutor();
    private final Map<String,Bitmap> cache=new LinkedHashMap<String,Bitmap>(40,0.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){
            return size()>CACHE_LIMIT;
        }
    };
    private final Set<String> loading=new HashSet<>();
    private final Map<String,Bitmap> tintedCache=new LinkedHashMap<String,Bitmap>(40,0.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){
            return size()>TINT_CACHE_LIMIT;
        }
    };
    private final Map<String,Bitmap> previousTintCache=new LinkedHashMap<String,Bitmap>(40,0.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){
            return size()>TINT_CACHE_LIMIT;
        }
    };
    private final Set<String> tintLoading=new HashSet<>();
    private int tintPaletteHash=Integer.MIN_VALUE;
    private final Paint colorPaint=new Paint(),grayPaint=new Paint();
    private volatile Map<Integer,List<Tile>> areas=Collections.emptyMap();
    private volatile Map<Integer,Tile> overviews=Collections.emptyMap();
    private volatile Map<Integer,Bounds> bounds=Collections.emptyMap();
    private volatile boolean catalogReady,catalogLoading,closed;
    private volatile long catalogRetryAt;

    Bof2GbaStaticAtlas(Context context,View owner){
        this.context=context.getApplicationContext()==null?context:context.getApplicationContext();
        this.owner=owner;
        colorPaint.setFilterBitmap(false);
        grayPaint.setFilterBitmap(false);
        ColorMatrix desaturate=new ColorMatrix();
        desaturate.setSaturation(0);
        grayPaint.setColorFilter(new ColorMatrixColorFilter(desaturate));
        requestCatalog();
    }

    private void requestCatalog(){
        if(closed||catalogReady||catalogLoading||System.currentTimeMillis()<catalogRetryAt)return;
        catalogLoading=true;
        loader.execute(()->{
            try(InputStream stream=GameAssetOpener.open(context.getAssets(),BASE+"maps/catalog.json")){
                byte[] source=readAll(stream);
                JSONObject json=new JSONObject(new String(source,java.nio.charset.StandardCharsets.UTF_8));
                JSONArray entries=json.getJSONArray("areas");
                Map<Integer,List<Tile>> parsed=new HashMap<>();
                Map<Integer,Tile> parsedOverviews=new HashMap<>();
                Map<Integer,Bounds> parsedBounds=new HashMap<>();
                for(int i=0;i<entries.length();i++){
                    JSONObject area=entries.getJSONObject(i);
                    JSONArray images=area.optJSONArray("mapTiles");
                    if(images==null||images.length()==0)continue;
                    List<Tile> tiles=new ArrayList<>();
                    for(int j=0;j<images.length();j++)
                        tiles.add(parseTile(images.getJSONObject(j)));
                    int id=area.getInt("id");
                    parsed.put(id,Collections.unmodifiableList(tiles));
                    JSONObject overview=area.optJSONObject("overview");
                    if(overview!=null)parsedOverviews.put(id,parseTile(overview));
                    int minX=Integer.MAX_VALUE,minY=Integer.MAX_VALUE;
                    int maxX=Integer.MIN_VALUE,maxY=Integer.MIN_VALUE;
                    for(Tile tile:tiles){
                        minX=Math.min(minX,tile.x);minY=Math.min(minY,tile.y);
                        maxX=Math.max(maxX,tile.x+tile.width);
                        maxY=Math.max(maxY,tile.y+tile.height);
                    }
                    JSONObject content=area.optJSONObject("contentBounds");
                    if(content!=null){
                        int left=content.optInt("worldX",minX);
                        int top=content.optInt("worldY",minY);
                        int right=left+content.optInt("widthPx",maxX-minX);
                        int bottom=top+content.optInt("heightPx",maxY-minY);
                        if(left>=minX&&top>=minY&&right<=maxX&&bottom<=maxY
                                &&right>left&&bottom>top){
                            parsedBounds.put(id,new Bounds(left,top,right,bottom,true));
                            continue;
                        }
                    }
                    parsedBounds.put(id,new Bounds(minX,minY,maxX,maxY,false));
                }
                areas=Collections.unmodifiableMap(parsed);
                overviews=Collections.unmodifiableMap(parsedOverviews);
                bounds=Collections.unmodifiableMap(parsedBounds);
                catalogReady=true;
            }catch(Exception error){
                catalogRetryAt=System.currentTimeMillis()+3000;
            }finally{
                catalogLoading=false;
                owner.postInvalidateOnAnimation();
            }
        });
    }

    private static byte[] readAll(InputStream stream)throws java.io.IOException{
        java.io.ByteArrayOutputStream out=new java.io.ByteArrayOutputStream();
        byte[] chunk=new byte[8192];int size;
        while((size=stream.read(chunk))!=-1)out.write(chunk,0,size);
        return out.toByteArray();
    }

    private static Tile parseTile(JSONObject image)throws org.json.JSONException{
        String path=image.getString("path");
        if(!path.startsWith("games/"))path=BASE+path;
        String indexPath=image.optString("paletteIndexPath","");
        if(!indexPath.isEmpty()&&!indexPath.startsWith("games/"))indexPath=BASE+indexPath;
        return new Tile(path,image.getInt("worldX"),image.getInt("worldY"),
                image.getInt("widthPx"),image.getInt("heightPx"),indexPath);
    }

    boolean draw(Canvas canvas,int areaId,float focusX,float focusY,float scale,
                 float centerX,float centerY,boolean monochrome,byte[] livePalette){
        LinkedArea[] connected=linkedAreas(areaId);
        if(connected!=null){
            LinkedArea current=linkedArea(connected,areaId);
            boolean drew=false;
            for(LinkedArea room:connected){
                Bounds roomBox=bounds.get(room.id);
                if(roomBox==null)continue;
                float roomFocusX=focusX+current.dx-room.dx;
                float roomFocusY=focusY+current.dy-room.dy;
                int save=canvas.save();
                canvas.clipRect(centerX+(roomBox.left-roomFocusX)*scale,
                        centerY+(roomBox.top-roomFocusY)*scale,
                        centerX+(roomBox.right-roomFocusX)*scale,
                        centerY+(roomBox.bottom-roomFocusY)*scale);
                drew=drawArea(canvas,room.id,roomFocusX,roomFocusY,scale,
                        centerX,centerY,monochrome,livePalette)||drew;
                canvas.restoreToCount(save);
            }
            return drew;
        }
        return drawArea(canvas,areaId,focusX,focusY,scale,
                centerX,centerY,monochrome,livePalette);
    }

    private boolean drawArea(Canvas canvas,int areaId,float focusX,float focusY,float scale,
                 float centerX,float centerY,boolean monochrome,byte[] livePalette){
        if(!catalogReady){requestCatalog();return false;}
        List<Tile> tiles=areas.get(areaId);
        if(tiles==null||tiles.isEmpty())return false;
        float viewLeft=focusX-centerX/scale;
        float viewTop=focusY-centerY/scale;
        float viewRight=viewLeft+owner.getWidth()/scale;
        float viewBottom=viewTop+owner.getHeight()/scale;
        Paint selected=monochrome?grayPaint:colorPaint;
        int paletteHash=paletteHash(livePalette);
        if(paletteHash!=Integer.MIN_VALUE){
            synchronized(cache){
                if(tintPaletteHash!=paletteHash){
                    tintPaletteHash=paletteHash;
                    previousTintCache.putAll(tintedCache);
                    tintedCache.clear();
                    tintLoading.clear();
                }
            }
        }
        Tile overview=overviews.get(areaId);
        if(overview!=null){
            int visibleTiles=0;
            for(Tile tile:tiles){
                if(tile.x<viewRight&&tile.y<viewBottom
                        &&tile.x+tile.width>viewLeft&&tile.y+tile.height>viewTop
                        &&++visibleTiles>24)break;
            }
            if(scale<0.35f||visibleTiles>24){
                Bitmap image=tileImage(overview,true,livePalette,paletteHash);
                if(image==null)return false;
                float left=centerX+(overview.x-focusX)*scale;
                float top=centerY+(overview.y-focusY)*scale;
                canvas.drawBitmap(image,null,new RectF(left,top,
                        left+overview.width*scale,top+overview.height*scale),selected);
                return true;
            }
        }
        boolean drewTile=false;
        for(Tile tile:tiles){
            boolean visible=tile.x<viewRight&&tile.y<viewBottom
                    &&tile.x+tile.width>viewLeft&&tile.y+tile.height>viewTop;
            // Load the next row of tiles before it reaches the viewport.
            if(tile.x>=viewRight+256||tile.y>=viewBottom+256
                    ||tile.x+tile.width<=viewLeft-256||tile.y+tile.height<=viewTop-256)continue;
            Bitmap image=tileImage(tile,visible,livePalette,paletteHash);
            if(image==null)continue;
            if(!visible)continue;
            drewTile=true;
            float left=centerX+(tile.x-focusX)*scale;
            float top=centerY+(tile.y-focusY)*scale;
            canvas.drawBitmap(image,null,new RectF(left,top,
                    left+tile.width*scale,top+tile.height*scale),selected);
        }
        return drewTile;
    }

    private Bitmap tileImage(Tile tile,boolean visible,byte[] livePalette,int paletteHash){
        Bitmap image;
        synchronized(cache){image=cache.get(tile.path);}
        if(image==null){request(tile);return null;}
        if(!tile.indexPath.isEmpty()&&paletteHash!=Integer.MIN_VALUE){
            Bitmap index;
            synchronized(cache){index=cache.get(tile.indexPath);}
            if(index==null)requestPath(tile.indexPath);
            else if(visible){
                Bitmap tinted;
                boolean currentTint;
                synchronized(cache){
                    tinted=tintedCache.get(tile.path);
                    currentTint=tinted!=null;
                    if(tinted==null)tinted=previousTintCache.get(tile.path);
                }
                if(!currentTint)requestTint(tile,image,index,livePalette,paletteHash);
                if(tinted!=null)image=tinted;
            }
        }
        return image;
    }

    private void request(Tile tile){
        requestPath(tile.path);
    }

    private void requestPath(String path){
        synchronized(cache){if(loading.contains(path)||cache.containsKey(path)||closed)return;
            loading.add(path);}
        loader.execute(()->{
            Bitmap image=null;
            try(InputStream input=GameAssetOpener.open(context.getAssets(),path)){
                BitmapFactory.Options options=new BitmapFactory.Options();
                options.inScaled=false;
                options.inPreferredConfig=Bitmap.Config.ARGB_8888;
                image=BitmapFactory.decodeStream(input,null,options);
            }catch(Exception ignored){}
            synchronized(cache){
                loading.remove(path);
                if(image!=null&&!closed)cache.put(path,image);
            }
            if(!closed)owner.postInvalidateOnAnimation();
        });
    }

    /** Recolors authored index tiles off the UI thread as the game changes daylight. */
    private void requestTint(Tile tile,Bitmap original,Bitmap indices,byte[] palette,int paletteHash){
        synchronized(cache){
            if(closed||tintPaletteHash!=paletteHash||tintLoading.contains(tile.path)
                    ||tintedCache.containsKey(tile.path))return;
            tintLoading.add(tile.path);
        }
        byte[] colors=Arrays.copyOf(palette,256);
        loader.execute(()->{
            Bitmap recolored=null;
            try{
                int width=original.getWidth(),height=original.getHeight();
                if(indices.getWidth()==width&&indices.getHeight()==height){
                    int[] base=new int[width*height],raw=new int[width*height];
                    original.getPixels(base,0,width,0,0,width,height);
                    indices.getPixels(raw,0,width,0,0,width,height);
                    int[] argb=new int[128];
                    for(int i=0;i<argb.length;i++){
                        int at=i*2,c=(colors[at]&255)|((colors[at+1]&255)<<8);
                        argb[i]=0xff000000|((c&31)*255/31<<16)
                                |(((c>>5)&31)*255/31<<8)|((c>>10&31)*255/31);
                    }
                    for(int i=0;i<raw.length;i++){
                        int index=raw[i]&255;
                        if(index>0&&index<argb.length)base[i]=argb[index];
                    }
                    recolored=Bitmap.createBitmap(base,width,height,Bitmap.Config.ARGB_8888);
                }
            }catch(Exception ignored){}
            synchronized(cache){
                if(tintPaletteHash==paletteHash){
                    tintLoading.remove(tile.path);
                    if(recolored!=null&&!closed){
                        tintedCache.put(tile.path,recolored);
                        previousTintCache.remove(tile.path);
                    }
                }
            }
            if(!closed)owner.postInvalidateOnAnimation();
        });
    }

    private static int paletteHash(byte[] palette){
        if(palette==null||palette.length<256)return Integer.MIN_VALUE;
        int result=1;
        for(int i=0;i<256;i++)result=31*result+(palette[i]&255);
        return result;
    }

    boolean hasArea(int areaId){return catalogReady&&areas.containsKey(areaId);}
    private static LinkedArea[] linkedAreas(int areaId){
        for(LinkedArea room:CARNIVAL_TENT)if(room.id==areaId)return CARNIVAL_TENT;
        return null;
    }
    private static LinkedArea linkedArea(LinkedArea[] rooms,int areaId){
        for(LinkedArea room:rooms)if(room.id==areaId)return room;
        throw new IllegalArgumentException("Room absent from linked group");
    }
    private Bounds effectiveBounds(int areaId){
        LinkedArea[] connected=linkedAreas(areaId);
        if(connected==null)return bounds.get(areaId);
        LinkedArea current=linkedArea(connected,areaId);
        int left=Integer.MAX_VALUE,top=Integer.MAX_VALUE;
        int right=Integer.MIN_VALUE,bottom=Integer.MIN_VALUE;
        for(LinkedArea room:connected){
            Bounds box=bounds.get(room.id);
            if(box==null)continue;
            int dx=room.dx-current.dx,dy=room.dy-current.dy;
            left=Math.min(left,box.left+dx);top=Math.min(top,box.top+dy);
            right=Math.max(right,box.right+dx);bottom=Math.max(bottom,box.bottom+dy);
        }
        return left==Integer.MAX_VALUE?bounds.get(areaId):new Bounds(left,top,right,bottom,true);
    }
    boolean isCompactArea(int areaId){
        Bounds box=effectiveBounds(areaId);
        return box!=null&&Math.max(box.right-box.left,box.bottom-box.top)<=768;
    }
    boolean contains(int areaId,float x,float y,float margin){
        Bounds box=effectiveBounds(areaId);
        return box!=null&&x>=box.left-margin&&x<=box.right+margin
                &&y>=box.top-margin&&y<=box.bottom+margin;
    }
    /** Crop exported whole-tile black margins around a compact authored room. */
    void clipCompactArea(Canvas canvas,int areaId,float focusX,float focusY,
                         float scale,float centerX,float centerY){
        if(linkedAreas(areaId)!=null)return;
        Bounds box=bounds.get(areaId);
        if(box==null||!box.precise||!isCompactArea(areaId))return;
        canvas.clipRect(centerX+(box.left-focusX)*scale,
                centerY+(box.top-focusY)*scale,
                centerX+(box.right-focusX)*scale,
                centerY+(box.bottom-focusY)*scale);
    }
    float minimumZoom(int areaId,int viewWidth,int viewHeight,float baseScale){
        return Math.min(1f,fitZoom(areaId,viewWidth,viewHeight,baseScale));
    }
    float fitZoom(int areaId,int viewWidth,int viewHeight,float baseScale){
        Bounds box=effectiveBounds(areaId);
        if(box==null||baseScale<=0)return 0.02f;
        float fit=0.95f*Math.min((float)viewWidth/Math.max(1,box.right-box.left),
                (float)viewHeight/Math.max(1,box.bottom-box.top));
        return Math.max(0.02f,Math.min(12f,fit/baseScale));
    }
    float areaCenterX(int areaId){
        Bounds box=effectiveBounds(areaId);
        return box==null?Float.NaN:(box.left+box.right)*0.5f;
    }
    float areaCenterY(int areaId){
        Bounds box=effectiveBounds(areaId);
        return box==null?Float.NaN:(box.top+box.bottom)*0.5f;
    }
    boolean areaFits(int areaId,float scale,int viewWidth,int viewHeight){
        Bounds box=effectiveBounds(areaId);
        return box!=null&&(box.right-box.left)*scale<=viewWidth*0.98f
                &&(box.bottom-box.top)*scale<=viewHeight*0.98f;
    }
    void close(){closed=true;loader.shutdownNow();synchronized(cache){
        cache.clear();loading.clear();tintedCache.clear();previousTintCache.clear();
        tintLoading.clear();}}

    private static final class LinkedArea{
        final int id,dx,dy;
        LinkedArea(int id,int dx,int dy){this.id=id;this.dx=dx;this.dy=dy;}
    }
    private static final class Tile{
        final String path,indexPath;
        final int x,y,width,height;
        Tile(String path,int x,int y,int width,int height,String indexPath){
            this.path=path;this.x=x;this.y=y;this.width=width;this.height=height;
            this.indexPath=indexPath;
        }
    }
    private static final class Bounds{
        final int left,top,right,bottom;
        final boolean precise;
        Bounds(int left,int top,int right,int bottom,boolean precise){
            this.left=left;this.top=top;this.right=right;this.bottom=bottom;
            this.precise=precise;
        }
    }
}
