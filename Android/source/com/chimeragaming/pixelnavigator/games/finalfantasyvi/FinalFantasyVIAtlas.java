package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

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
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Original FFVI Advance metatiles, current background graphics and native OBJ pixels. */
final class FinalFantasyVIAtlas {
    private static final String BASE="games/final_fantasy_vi_advance/";
    private static final long FRAME_LIMIT=8L*1024*1024;
    private final Context context;
    private String gameCode;
    private final JSONObject[] maps=new JSONObject[432];
    private final LinkedHashMap<FrameKey,Frame> frames=new LinkedHashMap<>(96,.75f,true);
    private long frameBytes;
    private MapImage retained;
    private String retainedFlags;
    private byte[] retainedKey;
    private Source retainedSource;
    private FinalFantasyVIActorGraphics actorGraphics;

    FinalFantasyVIAtlas(Context context)throws Exception{
        Context application=context.getApplicationContext();this.context=application==null?context:application;
        JSONObject catalog=new JSONObject(new String(bytes("maps/catalog.json"),StandardCharsets.UTF_8));
        if(catalog.getInt("schema")!=1||!"final_fantasy_vi_advance".equals(catalog.getString("game")))throw new IOException("Unsupported Final Fantasy VI atlas");
        catalog(catalog);
        actorGraphics=new FinalFantasyVIActorGraphics(bytes(catalog.getJSONObject("actorTables").getString("fieldTables")));
        if(!actorGraphics.isSupported())throw new IOException("Unsupported native actor tables");
    }
    private FinalFantasyVIAtlas(JSONObject catalog)throws Exception{context=null;catalog(catalog);}
    private void catalog(JSONObject catalog)throws Exception{
        gameCode=catalog.getJSONObject("sourceRom").getString("gameCode");
        JSONArray values=catalog.getJSONArray("maps");
        for(int n=0;n<values.length();n++){
            JSONObject map=values.getJSONObject(n);int id=map.getInt("id");
            if(id<0||id>=maps.length||maps[id]!=null)throw new IOException("Invalid native map ID");maps[id]=map;
        }
    }
    List<FinalFantasyVIState.Actor> actors(FinalFantasyVIState.Snapshot state){
        return actorGraphics==null?state.fieldActors:actorGraphics.actors(state);
    }
    private byte[] bytes(String path)throws IOException{
        if(path.isEmpty()||path.startsWith("/")||path.contains(".."))throw new IOException("Invalid atlas path");
        try(InputStream input=GameAssetOpener.open(context.getAssets(),BASE+path);ByteArrayOutputStream output=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];for(int count;(count=input.read(buffer))!=-1;)output.write(buffer,0,count);return output.toByteArray();
        }
    }
    private Bitmap image(String path,Map<String,Bitmap> prepared)throws IOException{
        Bitmap cached=prepared.get(path);if(cached!=null)return cached;
        if(path.isEmpty()||path.startsWith("/")||path.contains(".."))throw new IOException("Invalid atlas image path");
        try(InputStream input=GameAssetOpener.open(context.getAssets(),BASE+path)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPreferredConfig=Bitmap.Config.ARGB_8888;
            Bitmap bitmap=BitmapFactory.decodeStream(input,null,options);if(bitmap==null)throw new IOException("Missing native map image");prepared.put(path,bitmap);return bitmap;
        }
    }
    synchronized MapImage map(FinalFantasyVIState.Snapshot state)throws Exception{
        if(state==null||(!state.field&&!state.world)||state.transitioning||state.mapId<0||state.mapId>=maps.length)return null;
        if(!gameCode.equals(state.romCode))throw new IOException("Map data is for a different ROM region");
        JSONObject metadata=maps[state.mapId];if(metadata==null)return null;
        int width=state.widthTiles*16,height=state.heightTiles*16;
        if(width<=0||height<=0||width>4096||height>4096)throw new IOException("Invalid native map dimensions");
        JSONArray entries=metadata.getJSONArray("chests");StringBuilder signature=new StringBuilder(entries.length());
        for(int n=0;n<entries.length();n++)signature.append(state.chestOpened(entries.getJSONObject(n).getInt("id"))?'1':'0');
        String flags=signature.toString();
        if(state.world&&retained!=null&&retained.id==state.mapId&&flags.equals(retainedFlags))return retained;
        Bitmap bitmap;List<Layer> layers;byte[] key=null;int backdrop=rgb(FinalFantasyVIState.half(state.palette,0));
        if(!state.world){
            if(state.layouts==null||state.layouts.length!=3||state.vramBg.length!=0x8000)throw new IOException("Native background data unavailable");
            if(retainedSource==null||retained==null||retained.id!=state.mapId)retainedSource=new Source(bytes(metadata.getString("source")));
            int[] phases=phases(state);key=key(state,phases);
            if(retained!=null&&retained.id==state.mapId&&Arrays.equals(key,retainedKey)){
                bitmap=retained.image;layers=retained.layers;if(flags.equals(retainedFlags))return retained;
            }else{
                Rendered rendered=render(retainedSource,state.layouts,state.layerWidths,state.layerHeights,width,height,phases,state.palette,state.io,state.vramBg);
                bitmap=rendered.image;layers=rendered.layers;
            }
        }else if(retained!=null&&retained.id==state.mapId){bitmap=retained.image;layers=retained.layers;backdrop=retained.backdropColor;}
        else{
            retainedSource=null;Map<String,Bitmap> prepared=new HashMap<>();bitmap=image(metadata.getString("image"),prepared);
            if(bitmap.getWidth()!=width||bitmap.getHeight()!=height)throw new IOException("Native image dimensions differ");
            JSONArray descriptors=metadata.getJSONArray("layers");List<Layer> values=new ArrayList<>();
            for(int n=0;n<descriptors.length();n++){
                JSONObject layer=descriptors.getJSONObject(n);Bitmap pixels=image(layer.getString("image"),prepared);int index=layer.getInt("index"),priority=layer.getInt("priority");
                if(index<0||index>3||priority<0||priority>3||pixels.getWidth()!=width||pixels.getHeight()!=height)throw new IOException("Invalid native background plane");
                values.add(new Layer(pixels,index,priority,0,0));
            }
            layers=Collections.unmodifiableList(values);backdrop=metadata.optInt("backdropColor",0xff000000);
        }
        List<Chest> chests=new ArrayList<>();
        for(int n=0;n<entries.length();n++){
            JSONObject chest=entries.getJSONObject(n);int id=chest.getInt("id"),x=chest.getInt("tileX"),y=chest.getInt("tileY");
            if(id<0||id>=512||x<0||y<0||x>=state.widthTiles||y>=state.heightTiles)continue;
            chests.add(new Chest(id,x*16+8,y*16+8,chest.getString("label"),flags.charAt(n)=='1'));
        }
        retained=new MapImage(state.mapId,width,height,metadata.getString("name"),bitmap,layers,Collections.unmodifiableList(chests),backdrop);retainedFlags=flags;retainedKey=key;return retained;
    }
    private static int[] phases(FinalFantasyVIState.Snapshot state){
        int[] phases=new int[8];for(int bg=0;bg<4;bg++){phases[bg*2]=state.backgroundCameras[bg*2]-state.cameraX;phases[bg*2+1]=state.backgroundCameras[bg*2+1]-state.cameraY;}return phases;
    }
    private static byte[] key(FinalFantasyVIState.Snapshot state,int[] phases){
        int length=state.vramBg.length+512+16+16+12;for(byte[] layout:state.layouts)length+=layout.length;
        byte[] key=new byte[length];int at=0;
        for(int n=0;n<3;n++){key[at++]=(byte)state.layerWidths[n];key[at++]=(byte)(state.layerWidths[n]>>>8);key[at++]=(byte)state.layerHeights[n];key[at++]=(byte)(state.layerHeights[n]>>>8);System.arraycopy(state.layouts[n],0,key,at,state.layouts[n].length);at+=state.layouts[n].length;}
        System.arraycopy(state.palette,0,key,at,512);at+=512;
        for(int phase:phases){key[at++]=(byte)phase;key[at++]=(byte)(phase>>>8);}
        for(int offset:new int[]{0,8,10,12,14,0x50,0x52,0x54}){int value=FinalFantasyVIState.half(state.io,offset);if(offset==0)value&=0xf00;key[at++]=(byte)value;key[at++]=(byte)(value>>>8);}
        System.arraycopy(state.vramBg,0,key,at,state.vramBg.length);return key;
    }
    private static Rendered render(Source source,byte[][] layouts,int[] widths,int[] heights,int width,int height,int[] phases,byte[] palette,byte[] io,byte[] graphics)throws IOException{
        if(layouts.length!=3||widths.length!=3||heights.length!=3)throw new IOException("Invalid native layout count");
        for(int n=0;n<3;n++)if(widths[n]<=0||heights[n]<=0||layouts[n].length!=widths[n]*heights[n])throw new IOException("Invalid native layout size");
        int[] colors=new int[256];for(int n=0;n<256;n++)colors[n]=rgb(FinalFantasyVIState.half(palette,n*2));
        byte[] geometry=geometry(layouts,widths,heights,width,height,phases,io);
        if(!Arrays.equals(source.geometry,geometry)){source.geometry=geometry;Arrays.fill(source.planes,null);source.previous=null;}
        int[][] decoded=new int[65536][];int[][] pixels=new int[4][];List<Layer> layers=new ArrayList<>();int enabled=(FinalFantasyVIState.half(io,0)>>>8)&15;
        for(int bg=0;bg<4;bg++){
            if((enabled&(1<<bg))==0)continue;
            Plane cached=source.planes[bg];
            if(cached!=null&&cached.matches(graphics,palette)){
                pixels[bg]=cached.pixels;layers.add(new Layer(cached.image,bg,FinalFantasyVIState.half(io,8+bg*2)&3,0,0));continue;
            }
            boolean[] usedGlyphs=new boolean[1024];int usedPalettes=0;
            int[] plane=new int[width*height];pixels[bg]=plane;int phaseX=phases[bg*2],phaseY=phases[bg*2+1],charbase=((FinalFantasyVIState.half(io,8+bg*2)>>>2)&3)*0x4000;
            // Each native text BG has its own scrolling phase. Keep original tile boundaries.
            int startX=Math.floorMod(phaseX,8),startY=Math.floorMod(phaseY,8);
            for(int y=-startY;y<height;y+=8)for(int x=-startX;x<width;x+=8){
                int sx=x+phaseX,sy=y+phaseY,word;
                if(bg==0){
                    int first=source.word(0,layouts,widths,heights,sx,sy);
                    int second=source.word(1,layouts,widths,heights,sx+phases[4]-phaseX,sy+phases[5]-phaseY);
                    word=(first&0x8000)!=0&&(first&1023)!=0?first:(second&0x8000)!=0&&(second&1023)!=0?second:0;
                }else if(bg<3)word=(source.word(bg-1,layouts,widths,heights,sx,sy)&0x7fff)|0x8000;
                else word=((source.word(2,layouts,widths,heights,sx,sy)&0x7fff)+0x8100)&65535;
                if(bg==0&&word==0)continue;
                int glyph=charbase/32+(word&1023),tileKey=glyph|(word&0xfc00);usedGlyphs[glyph]=true;usedPalettes|=1<<(word>>>12);int[] tile=decoded[tileKey];
                if(tile==null){
                    int pal=(word>>>12)*16,base=glyph*32;if(base<0||base+32>graphics.length)throw new IOException("Native background tile outside graphics");tile=new int[64];
                    for(int py=0;py<8;py++)for(int px=0;px<8;px++){
                        int tx=(word&0x400)!=0?7-px:px,ty=(word&0x800)!=0?7-py:py,value=((graphics[base+ty*4+tx/2]&255)>>>((tx&1)*4))&15;
                        if(value!=0)tile[py*8+px]=colors[pal+value];
                    }
                    decoded[tileKey]=tile;
                }
                int left=Math.max(0,-x),count=Math.min(8,width-x)-left;
                for(int py=Math.max(0,-y);py<8&&y+py<height;py++)System.arraycopy(tile,py*8+left,plane,(y+py)*width+x+left,count);
            }
            cached=new Plane(plane,Bitmap.createBitmap(plane,width,height,Bitmap.Config.ARGB_8888),usedGlyphs,usedPalettes,graphics,palette);source.planes[bg]=cached;
            layers.add(new Layer(cached.image,bg,FinalFantasyVIState.half(io,8+bg*2)&3,0,0));
        }
        int[] order={0,1,2,3};for(int n=1;n<4;n++){int value=order[n],j=n;while(j>0&&((FinalFantasyVIState.half(io,8+order[j-1]*2)&3)>(FinalFantasyVIState.half(io,8+value*2)&3))){order[j]=order[j-1];j--;}order[j]=value;}
        int[] effects=new int[8];effects[0]=enabled;for(int bg=0;bg<4;bg++)effects[bg+1]=FinalFantasyVIState.half(io,8+bg*2)&3;
        effects[5]=FinalFantasyVIState.half(io,0x50);effects[6]=FinalFantasyVIState.half(io,0x52);effects[7]=FinalFantasyVIState.half(io,0x54);
        boolean same=source.previous!=null&&Arrays.equals(effects,source.effects)&&source.backdrop==colors[0];
        if(same)for(int bg=0;bg<4;bg++)same&=source.previousPixels[bg]==pixels[bg];
        if(same)return source.previous;
        int[] full=new int[width*height];int control=FinalFantasyVIState.half(io,0x50),alpha=FinalFantasyVIState.half(io,0x52),brightness=FinalFantasyVIState.half(io,0x54),backdrop=colors[0];
        for(int at=0;at<full.length;at++){
            int first=backdrop,second=backdrop,firstIndex=5,secondIndex=5;
            for(int bg:order){if(pixels[bg]==null)continue;int color=pixels[bg][at];if((color>>>24)==0)continue;if(firstIndex==5){first=color;firstIndex=bg;}else{second=color;secondIndex=bg;break;}}
            full[at]=FinalFantasyVICompositor.effect(first,second,firstIndex,secondIndex,control,alpha,brightness,false);
        }
        source.effects=effects;source.backdrop=colors[0];source.previousPixels=pixels;
        source.previous=new Rendered(Bitmap.createBitmap(full,width,height,Bitmap.Config.ARGB_8888),Collections.unmodifiableList(layers));return source.previous;
    }
    private static byte[] geometry(byte[][] layouts,int[] widths,int[] heights,int width,int height,int[] phases,byte[] io){
        int length=36;for(byte[] layout:layouts)length+=layout.length;byte[] result=new byte[length];int at=0;
        for(int n=0;n<3;n++){result[at++]=(byte)widths[n];result[at++]=(byte)(widths[n]>>>8);result[at++]=(byte)heights[n];result[at++]=(byte)(heights[n]>>>8);System.arraycopy(layouts[n],0,result,at,layouts[n].length);at+=layouts[n].length;}
        for(int phase:phases){result[at++]=(byte)phase;result[at++]=(byte)(phase>>>8);}
        for(int bg=0;bg<4;bg++){int control=FinalFantasyVIState.half(io,8+bg*2)&12;result[at++]=(byte)control;}
        result[at++]=(byte)width;result[at++]=(byte)(width>>>8);result[at++]=(byte)height;result[at]=(byte)(height>>>8);return result;
    }
    private static final class Plane{
        final int[] pixels;final Bitmap image;final boolean[] glyphs;final int palettes;final byte[] graphics,palette;
        Plane(int[] pixels,Bitmap image,boolean[] glyphs,int palettes,byte[] graphics,byte[] palette){this.pixels=pixels;this.image=image;this.glyphs=glyphs;this.palettes=palettes;this.graphics=graphics.clone();this.palette=Arrays.copyOf(palette,512);}
        boolean matches(byte[] current,byte[] colors){
            for(int glyph=0;glyph<glyphs.length;glyph++)if(glyphs[glyph])for(int at=glyph*32;at<glyph*32+32;at++)if(graphics[at]!=current[at])return false;
            for(int bank=0;bank<16;bank++)if((palettes&(1<<bank))!=0)for(int at=bank*32;at<bank*32+32;at++)if(palette[at]!=colors[at])return false;return true;
        }
    }
    private static int rgb(int c){int r=c&31,g=(c>>>5)&31,b=(c>>>10)&31;return 0xff000000|(((r<<3)|(r>>>2))<<16)|(((g<<3)|(g>>>2))<<8)|(b<<3)|(b>>>2);}
    private static final class Source{
        final int[][] tiles=new int[2][1024];final byte[] layer3=new byte[64];
        final Plane[] planes=new Plane[4];byte[] geometry;Rendered previous;int[] effects;int[][] previousPixels;int backdrop;
        Source(byte[] bytes)throws IOException{
            if(bytes.length!=4168||bytes[0]!='F'||bytes[1]!='6'||bytes[2]!='B'||bytes[3]!='G'||FinalFantasyVIState.word(bytes,4)!=1)throw new IOException("Invalid native background source");
            int at=8;for(int n=0;n<2;n++)for(int q=0;q<1024;q++){tiles[n][q]=FinalFantasyVIState.half(bytes,at);at+=2;}System.arraycopy(bytes,at,layer3,0,64);
        }
        int word(int layer,byte[][] layouts,int[] widths,int[] heights,int x,int y){
            x=Math.floorMod(x,widths[layer]*16);y=Math.floorMod(y,heights[layer]*16);int meta=layouts[layer][(x>>>4)+(y>>>4)*widths[layer]]&255,qx=(x>>>3)&1,qy=(y>>>3)&1;
            if(layer<2)return tiles[layer][((meta&240)<<2)|((meta&15)<<1)|qx|(qy<<5)];
            int base=((meta&63)<<2)|((((meta&192)>>>4)|(layer3[meta&63]&112))<<8),flip=((base&0x400)!=0?1:0)|((base&0x800)!=0?2:0);
            return base+((qx+qy*2)^flip);
        }
    }
    private static final class Rendered{
        final Bitmap image;final List<Layer> layers;
        Rendered(Bitmap image,List<Layer> layers){this.image=image;this.layers=layers;}
    }
    synchronized Frame actor(FinalFantasyVIState.Snapshot state,FinalFantasyVIState.Actor actor){
        if(state==null||actor==null||actor.player||actor.hidden||actor.objectWindow||actor.width<=0||actor.height<=0||state.vramObj.length!=0x8000||state.palette.length!=1024)return null;
        int width=actor.screenWidth,height=actor.screenHeight;if(width<=0||height<=0||width>128||height>128)return null;
        boolean linear=(FinalFantasyVIState.half(state.io,0)&0x40)!=0;int unit=actor.bpp8?2:1,stride=linear?actor.width/8*unit:32;
        int[] pixels=new int[width*height];int pa=256,pb=0,pc=0,pd=256;
        if(actor.affine){int matrix=((actor.attr1>>>9)&31)*32;pa=(short)FinalFantasyVIState.half(state.oam,matrix+6);pb=(short)FinalFantasyVIState.half(state.oam,matrix+14);pc=(short)FinalFantasyVIState.half(state.oam,matrix+22);pd=(short)FinalFantasyVIState.half(state.oam,matrix+30);}
        int mosaic=FinalFantasyVIState.half(state.io,0x4c),mx=actor.mosaic?((mosaic>>>8)&15)+1:1,my=actor.mosaic?((mosaic>>>12)&15)+1:1;
        for(int y=0;y<height;y++)for(int x=0;x<width;x++){
            int sx=x-x%mx,sy=y-y%my;
            if(actor.affine){int dx=sx-width/2,dy=sy-height/2;sx=((pa*dx+pb*dy)>>8)+actor.width/2;sy=((pc*dx+pd*dy)>>8)+actor.height/2;}
            else{if(actor.flipX)sx=actor.width-1-sx;if(actor.flipY)sy=actor.height-1-sy;}
            if(sx<0||sy<0||sx>=actor.width||sy>=actor.height)continue;
            int tile=actor.tile+(sy/8)*stride+(sx/8)*unit,at=tile*32+(sy&7)*(actor.bpp8?8:4)+(sx&7)/(actor.bpp8?1:2);if(at<0||at>=state.vramObj.length)continue;
            int value=state.vramObj[at]&255;if(!actor.bpp8)value=(value>>>((sx&1)*4))&15;if(value==0)continue;
            int palette=512+(actor.bpp8?value:actor.paletteBank*16+value)*2,c=FinalFantasyVIState.half(state.palette,palette),r=c&31,g=(c>>>5)&31,b=(c>>>10)&31;
            pixels[y*width+x]=0xff000000|(((r<<3)|(r>>>2))<<16)|(((g<<3)|(g>>>2))<<8)|(b<<3)|(b>>>2);
        }
        FrameKey key=new FrameKey(width,height,actor.priority,actor.semiTransparent,pixels);Frame cached=frames.get(key);if(cached!=null)return cached;
        Bitmap bitmap=Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888);Part part=new Part(bitmap,0,0,actor.priority,actor.semiTransparent);
        Frame frame=new Frame(bitmap,0,0,Collections.singletonList(part));frames.put(key,frame);frameBytes+=(long)pixels.length*8;
        Iterator<Map.Entry<FrameKey,Frame>> old=frames.entrySet().iterator();
        while((frames.size()>96||frameBytes>FRAME_LIMIT)&&old.hasNext()){Map.Entry<FrameKey,Frame> entry=old.next();frameBytes-=(long)entry.getKey().pixels.length*8;old.remove();}
        return frame;
    }
    private static final class FrameKey{
        final int width,height,priority,hash;final boolean semi;final int[] pixels;
        FrameKey(int width,int height,int priority,boolean semi,int[] pixels){this.width=width;this.height=height;this.priority=priority;this.semi=semi;this.pixels=pixels;hash=31*(31*(31*width+height)+priority)+(semi?1:0)+Arrays.hashCode(pixels);}
        @Override public int hashCode(){return hash;}
        @Override public boolean equals(Object value){if(!(value instanceof FrameKey))return false;FrameKey other=(FrameKey)value;return width==other.width&&height==other.height&&priority==other.priority&&semi==other.semi&&Arrays.equals(pixels,other.pixels);}
    }
    static final class Layer{
        final Bitmap image;final int index,priority,parallaxX,parallaxY;
        Layer(Bitmap image,int index,int priority,int parallaxX,int parallaxY){this.image=image;this.index=index;this.priority=priority;this.parallaxX=parallaxX;this.parallaxY=parallaxY;}
    }
    static final class MapImage{
        final int id,width,height,backdropColor;final String name;final Bitmap image;final List<Layer> layers;final List<Chest> chests;
        MapImage(int id,int width,int height,String name,Bitmap image,List<Layer> layers,List<Chest> chests,int backdropColor){this.id=id;this.width=width;this.height=height;this.name=name;this.image=image;this.layers=layers;this.chests=chests;this.backdropColor=backdropColor;}
    }
    static final class Chest{
        final int id,x,y;final String label;final boolean collected;
        Chest(int id,int x,int y,String label,boolean collected){this.id=id;this.x=x;this.y=y;this.label=label;this.collected=collected;}
    }
    static final class Part{
        final Bitmap image;final int x,y,priority;final boolean semiTransparent;
        Part(Bitmap image,int x,int y,int priority,boolean semiTransparent){this.image=image;this.x=x;this.y=y;this.priority=priority;this.semiTransparent=semiTransparent;}
    }
    static final class Frame{
        final Bitmap image;final int x,y;final List<Part> parts;
        Frame(Bitmap image,int x,int y,List<Part> parts){this.image=image;this.x=x;this.y=y;this.parts=parts;}
    }
}
