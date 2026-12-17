package com.chimeragaming.pixelnavigator.games.finalfantasyv;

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

/** Original FFV Advance backgrounds and the live native OBJ pixel data. */
final class FinalFantasyVAtlas {
    private static final String BASE="games/final_fantasy_v_advance/";
    private static final long FRAME_LIMIT=8L*1024*1024;
    private final Context context;
    private final JSONObject[] maps=new JSONObject[547];
    private final LinkedHashMap<FrameKey,Frame> frames=new LinkedHashMap<>(96,.75f,true);
    private long frameBytes;
    private MapImage retained;
    private String retainedFlags;
    private byte[] retainedKey;
    private Source retainedSource;
    private Program retainedProgram;
    private final Program[] programs=new Program[129];
    private FinalFantasyVActorGraphics actorGraphics;

    FinalFantasyVAtlas(Context context)throws Exception{
        Context application=context.getApplicationContext();this.context=application==null?context:application;
        JSONObject catalog=new JSONObject(new String(bytes("maps/catalog.json"),StandardCharsets.UTF_8));
        if(catalog.getInt("schema")!=1||!"final_fantasy_v_advance".equals(catalog.getString("game")))throw new IOException("Unsupported Final Fantasy V atlas");
        catalog(catalog);
        actorGraphics=new FinalFantasyVActorGraphics(bytes(catalog.getJSONObject("actorTables").getString("fieldTables")));
        if(!actorGraphics.isSupported())throw new IOException("Unsupported native actor tables");
    }
    private FinalFantasyVAtlas(JSONObject catalog)throws Exception{context=null;catalog(catalog);}
    private void catalog(JSONObject catalog)throws Exception{
        JSONArray routing=catalog.getJSONArray("backgroundPrograms");
        for(int n=0;n<routing.length();n++)if(!routing.isNull(n))programs[n]=new Program(routing.getJSONObject(n));
        JSONArray values=catalog.getJSONArray("maps");
        for(int n=0;n<values.length();n++){
            JSONObject map=values.getJSONObject(n);int id=map.getInt("id");
            if(id<0||id>=maps.length||maps[id]!=null)throw new IOException("Invalid native map ID");maps[id]=map;
        }
    }
    List<FinalFantasyVState.Actor> actors(FinalFantasyVState.Snapshot state){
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
    synchronized MapImage map(FinalFantasyVState.Snapshot state)throws Exception{
        if(state==null||!state.field||state.transitioning||state.mapId<0||state.mapId>=maps.length)return null;
        JSONObject metadata=maps[state.mapId];if(metadata==null)return null;
        int width=metadata.getInt("width"),height=metadata.getInt("height");
        if(width!=state.widthTiles*16||height!=state.heightTiles*16||width<=0||height<=0||width>4096||height>4096)throw new IOException("Atlas dimensions differ from native map");
        JSONArray entries=metadata.getJSONArray("chests");StringBuilder signature=new StringBuilder(entries.length());
        for(int n=0;n<entries.length();n++)signature.append(state.chestOpened(entries.getJSONObject(n).getInt("id"))?'1':'0');
        String flags=signature.toString();
        if(state.world&&retained!=null&&retained.id==state.mapId&&flags.equals(retainedFlags))return retained;
        Bitmap bitmap;List<Layer> layers;byte[] key=null;
        if(!state.world){
            if(retainedSource==null||retained==null||retained.id!=state.mapId){retainedSource=new Source(bytes(metadata.getString("source")));retainedProgram=metadata.has("backgroundProgram")?new Program(metadata.getJSONObject("backgroundProgram")):null;}
            int[] phases=phases(state);int profile=state.backgroundProfile>=0?state.backgroundProfile:metadata.getInt("nativeProfile");
            key=key(state,profile,phases);
            if(retained!=null&&retained.id==state.mapId&&Arrays.equals(key,retainedKey)){
                bitmap=retained.image;layers=retained.layers;if(flags.equals(retainedFlags))return retained;
            }else{
                if(profile<0||profile>=programs.length||programs[profile]==null)throw new IOException("Unsupported native background profile");
                byte[][] layouts=state.layouts;
                if(layouts==null){byte[] raw=bytes(metadata.getString("layout"));if(raw.length!=12288)throw new IOException("Invalid native layouts");layouts=new byte[][]{Arrays.copyOfRange(raw,0,4096),Arrays.copyOfRange(raw,4096,8192),Arrays.copyOfRange(raw,8192,12288)};}
                Program selected=retainedProgram!=null&&profile==metadata.getInt("nativeProfile")?retainedProgram:programs[profile];
                Rendered rendered=render(retainedSource,layouts,selected,phases,state.palette,state.io,state.vramBg);
                bitmap=rendered.image;layers=rendered.layers;
            }
        }else if(retained!=null&&retained.id==state.mapId){bitmap=retained.image;layers=retained.layers;}
        else{
            retainedSource=null;Map<String,Bitmap> prepared=new HashMap<>();bitmap=image(metadata.getString("image"),prepared);
            if(bitmap.getWidth()!=width||bitmap.getHeight()!=height)throw new IOException("Native image dimensions differ");
            JSONArray descriptors=metadata.getJSONArray("layers");List<Layer> values=new ArrayList<>();
            for(int n=0;n<descriptors.length();n++){
                JSONObject layer=descriptors.getJSONObject(n);Bitmap pixels=image(layer.getString("image"),prepared);int index=layer.getInt("index"),priority=layer.getInt("priority");
                if(index<0||index>3||priority<0||priority>3||pixels.getWidth()!=width||pixels.getHeight()!=height)throw new IOException("Invalid native background plane");
                values.add(new Layer(pixels,index,priority,0,0));
            }
            layers=Collections.unmodifiableList(values);
        }
        List<Chest> chests=new ArrayList<>();
        for(int n=0;n<entries.length();n++){
            JSONObject chest=entries.getJSONObject(n);int id=chest.getInt("id"),x=chest.getInt("tileX"),y=chest.getInt("tileY");
            if(id<0||id>=337||x<0||y<0||x>=state.widthTiles||y>=state.heightTiles)throw new IOException("Invalid native treasure");
            chests.add(new Chest(id,x*16+8,y*16+8,chest.getString("label"),flags.charAt(n)=='1'));
        }
        retained=new MapImage(state.mapId,width,height,metadata.getString("name"),bitmap,layers,Collections.unmodifiableList(chests),metadata.optInt("backdropColor",0xff000000));retainedFlags=flags;retainedKey=key;return retained;
    }
    private static int[] phases(FinalFantasyVState.Snapshot state){
        int x=FinalFantasyVState.half(state.saveData,0x884)>>>1,y=FinalFantasyVState.half(state.saveData,0x886)>>>1;
        int[] phases=new int[]{0,0,((FinalFantasyVState.half(state.saveData,0x888)>>>1)-x)&1023,((FinalFantasyVState.half(state.saveData,0x88a)>>>1)-y)&1023,((FinalFantasyVState.half(state.saveData,0x88c)>>>1)-x)&1023,((FinalFantasyVState.half(state.saveData,0x88e)>>>1)-y)&1023};
        int enabled=(FinalFantasyVState.half(state.io,0)>>>8)&15;
        if(state.backgroundSources.length==4&&state.backgroundCameras.length==8)for(int source=1;source<3;source++)for(int bg=0;bg<4;bg++)if((enabled&(1<<bg))!=0&&state.backgroundSources[bg]==source){phases[source*2]=(state.backgroundCameras[bg*2]-state.cameraX)&1023;phases[source*2+1]=(state.backgroundCameras[bg*2+1]-state.cameraY)&1023;break;}
        return phases;
    }
    private static byte[] key(FinalFantasyVState.Snapshot state,int profile,int[] phases){
        byte[] key=new byte[12344+512+state.vramBg.length];int at=0;
        if(state.layouts!=null)for(byte[] layout:state.layouts){System.arraycopy(layout,0,key,at,4096);at+=4096;}else at+=12288;
        System.arraycopy(state.palette,0,key,at,512);at+=512;key[at++]=(byte)profile;
        for(int phase:phases){key[at++]=(byte)phase;key[at++]=(byte)(phase>>>8);}
        for(int offset:new int[]{0,8,10,12,14,0x50,0x52,0x54}){int value=FinalFantasyVState.half(state.io,offset);if(offset==0)value&=0xf00;else if(offset<16)value&=3;key[at++]=(byte)value;key[at++]=(byte)(value>>>8);}
        if(state.vramBg.length>0)System.arraycopy(state.vramBg,0,key,at,state.vramBg.length);
        return key;
    }
    private static Rendered render(Source source,byte[][] layouts,Program program,int[] phases,byte[] palette,byte[] io,byte[] liveGraphics)throws IOException{
        if(layouts.length!=3)throw new IOException("Invalid native layout count");for(byte[] layout:layouts)if(layout.length!=4096)throw new IOException("Invalid native layout size");
        byte[] graphics=source.graphics;
        if(liveGraphics.length==32768){graphics=new byte[65536];for(int n=0;n<liveGraphics.length;n++){int value=liveGraphics[n]&255;graphics[n*2]=(byte)(value&15);graphics[n*2+1]=(byte)(value>>>4);}}
        int[] colors=new int[256];for(int n=0;n<256;n++)colors[n]=rgb(FinalFantasyVState.half(palette,n*2));
        int[][] pixels=new int[4][];List<Layer> layers=new ArrayList<>();int enabled=(FinalFantasyVState.half(io,0)>>>8)&15;
        for(int bg=0;bg<4;bg++){
            if((enabled&(1<<bg))==0||(program.mask&(1<<bg))==0)continue;
            int[] plane=new int[1024*1024];pixels[bg]=plane;int phaseX=phases[program.sources[bg]*2],phaseY=phases[program.sources[bg]*2+1];
            int[] inputs=new int[3],out=new int[8];
            for(int y=0;y<128;y++)for(int x=0;x<128;x++){
                for(int n=0;n<3;n++){
                    int sx=(x*8+phases[n*2]-phaseX)&1023,sy=(y*8+phases[n*2+1]-phaseY)&1023;
                    int cell=(sx>>>4)+(sy>>>4)*64,metatile=layouts[n][cell]&255,quadrant=((metatile&240)<<2)|((metatile&15)<<1)|((sx>>>3)&1)|(((sy>>>3)&1)<<5);
                    inputs[n]=source.tiles[n][quadrant]|((source.priority[n][quadrant]&1)<<16)|(metatile<<17);
                }
                Arrays.fill(out,0);program.apply(inputs,out);int word=out[bg]&65535,tile=word&1023;if(tile==0)continue;
                int pal=(word>>>12)*16,base=tile*64;
                for(int py=0;py<8;py++)for(int px=0;px<8;px++){
                    int sx=(word&0x400)!=0?7-px:px,sy=(word&0x800)!=0?7-py:py,value=graphics[base+sy*8+sx]&15;if(value==0)continue;
                    int dx=(x*8+px-phaseX)&1023,dy=(y*8+py-phaseY)&1023;plane[dy*1024+dx]=colors[pal+value];
                }
            }
            layers.add(new Layer(Bitmap.createBitmap(plane,1024,1024,Bitmap.Config.ARGB_8888),bg,FinalFantasyVState.half(io,8+bg*2)&3,0,0));
        }
        int[] order=new int[]{0,1,2,3};for(int n=1;n<4;n++){int value=order[n],j=n;while(j>0&&((FinalFantasyVState.half(io,8+order[j-1]*2)&3)>(FinalFantasyVState.half(io,8+value*2)&3))){order[j]=order[j-1];j--;}order[j]=value;}
        int[] full=new int[1024*1024];int control=FinalFantasyVState.half(io,0x50),alpha=FinalFantasyVState.half(io,0x52),brightness=FinalFantasyVState.half(io,0x54);
        for(int at=0;at<full.length;at++){
            int first=0xff000000,second=0xff000000,firstIndex=5,secondIndex=5;
            for(int bg:order){if(pixels[bg]==null)continue;int color=pixels[bg][at];if((color>>>24)==0)continue;if(firstIndex==5){first=color;firstIndex=bg;}else{second=color;secondIndex=bg;break;}}
            full[at]=FinalFantasyVCompositor.effect(first,second,firstIndex,secondIndex,control,alpha,brightness,false);
        }
        return new Rendered(Bitmap.createBitmap(full,1024,1024,Bitmap.Config.ARGB_8888),Collections.unmodifiableList(layers));
    }
    private static int rgb(int c){int r=c&31,g=(c>>>5)&31,b=(c>>>10)&31;return 0xff000000|(((r<<3)|(r>>>2))<<16)|(((g<<3)|(g>>>2))<<8)|(b<<3)|(b>>>2);}
    private static final class Source{
        final byte[] graphics;final int[][] tiles=new int[3][1024];final byte[][] priority=new byte[3][1024];
        Source(byte[] bytes)throws IOException{
            if(bytes.length!=75268||bytes[0]!='F'||bytes[1]!='V'||bytes[2]!='B'||bytes[3]!='G')throw new IOException("Invalid native background source");
            graphics=Arrays.copyOfRange(bytes,4,65540);int at=65540+512;
            for(int n=0;n<3;n++)for(int q=0;q<1024;q++){tiles[n][q]=FinalFantasyVState.half(bytes,at);at+=2;}
            for(int n=0;n<3;n++){System.arraycopy(bytes,at,priority[n],0,1024);at+=1024;}
        }
    }
    private static final class Program{
        final int mask;final int[] sources;final int[][] operations;
        Program(int mask,int[] sources,int[][] operations){this.mask=mask;this.sources=sources;this.operations=operations;}
        Program(JSONObject value)throws Exception{
            mask=value.getInt("bgMask");JSONArray source=value.getJSONArray("sources");sources=new int[4];for(int n=0;n<4;n++)sources[n]=source.getInt(n);
            JSONArray values=value.getJSONArray("operations");operations=new int[values.length()][];
            for(int n=0;n<operations.length;n++){
                JSONArray op=values.getJSONArray(n);String kind=op.getString(0);
                String[] names={"copy","priority","combine","filter","replace","fillRange","sourceRange","bufferCopy","fill","copyList","replaceList","moveList"};int type=-1;for(int q=0;q<names.length;q++)if(names[q].equals(kind)){type=q;break;}if(type<0)throw new IOException("Invalid native drawing operation");if(type==11)type=10;
                boolean list=op.get(op.length()-1) instanceof JSONArray;JSONArray tail=list?op.getJSONArray(op.length()-1):null;int fixed=list?op.length()-1:op.length();int[] command=new int[fixed+(list?tail.length():0)];command[0]=type;
                for(int q=1;q<fixed;q++)command[q]=op.get(q) instanceof Boolean?(op.getBoolean(q)?1:0):op.getInt(q);
                if(list)for(int q=0;q<tail.length();q++)command[fixed+q]=tail.getInt(q);operations[n]=command;
            }
        }
        void apply(int[] source,int[] dest){
            for(int[] op:operations){
                if(op[0]==0)dest[op[2]]=source[op[1]]&65535;
                else if(op[0]==1){int value=source[op[1]],word=value&65535;if(op[4]!=0){if(((value>>>16)&1)==op[2]&&(word&1023)!=0)dest[op[3]]=word;}else dest[op[3]]=((value>>>16)&1)==op[2]?word:0;}
                else if(op[0]==2){dest[op[5]]=dest[op[6]]=0;for(int n=2;n>=1;n--){int value=source[op[n]],word=value&65535;if((word&1023)!=0)dest[((value>>>16)&1)==op[n+2]?op[5]:op[6]]=word;}}
                else if(op[0]==3){int flags=op[4],value=dest[op[2]]&((flags&3)==2?1023:65535);boolean found=contains(op,5,value);if((flags&4)!=0)found=!found;if(found)dest[op[3]]=dest[op[1]];else if((flags&8)==0)dest[op[3]]=0;}
                else if(op[0]==4){int value=dest[op[1]]&((op[2]&3)==2?1023:65535);for(int n=3;n+1<op.length;n+=2)if(value==op[n]){dest[op[1]]=op[n+1];break;}}
                else if(op[0]==5){int mode=op[5]&3,value=dest[op[1]]&(mode==2?1023:65535);boolean match=mode<2||range(value,op[3],op[4],op[5]);if(match)dest[op[1]]=op[2];}
                else if(op[0]==6){int flags=op[5],mode=flags&3,value=source[op[1]],word=value&65535,test=mode==1?(value>>>17)&255:word&(mode==2?1023:65535);boolean match=mode==0||range(test,op[3],op[4],flags);if(match&&((flags&8)==0||(word&1023)!=0))dest[op[2]]=word;else if((flags&8)==0)dest[op[2]]=0;}
                else if(op[0]==7)dest[op[1]]=dest[op[2]];
                else if(op[0]==8)dest[op[1]]=op[2];
                else{int test=dest[op[0]==9?op[1]:op[2]]&((op[3]&3)==2?1023:65535);if(contains(op,4,test))dest[op[1]]=dest[op[2]];}
            }
        }
        private static boolean contains(int[] values,int from,int value){for(int n=from;n<values.length;n++)if(value==values[n])return true;return false;}
        private static boolean range(int value,int low,int high,int flags){boolean match=value>=low&&value<=high;return (flags&4)!=0?!match:match;}
    }
    private static final class Rendered{
        final Bitmap image;final List<Layer> layers;
        Rendered(Bitmap image,List<Layer> layers){this.image=image;this.layers=layers;}
    }
    synchronized Frame actor(FinalFantasyVState.Snapshot state,FinalFantasyVState.Actor actor){
        if(state==null||actor==null||actor.player||actor.hidden||actor.objectWindow||actor.width<=0||actor.height<=0||state.vramObj.length!=0x8000||state.palette.length!=1024)return null;
        int width=actor.screenWidth,height=actor.screenHeight;if(width<=0||height<=0||width>128||height>128)return null;
        boolean linear=(FinalFantasyVState.half(state.io,0)&0x40)!=0;int unit=actor.bpp8?2:1,stride=linear?actor.width/8*unit:32;
        int[] pixels=new int[width*height];int pa=256,pb=0,pc=0,pd=256;
        if(actor.affine){int matrix=((actor.attr1>>>9)&31)*32;pa=(short)FinalFantasyVState.half(state.oam,matrix+6);pb=(short)FinalFantasyVState.half(state.oam,matrix+14);pc=(short)FinalFantasyVState.half(state.oam,matrix+22);pd=(short)FinalFantasyVState.half(state.oam,matrix+30);}
        int mosaic=FinalFantasyVState.half(state.io,0x4c),mx=actor.mosaic?((mosaic>>>8)&15)+1:1,my=actor.mosaic?((mosaic>>>12)&15)+1:1;
        for(int y=0;y<height;y++)for(int x=0;x<width;x++){
            int sx=x-x%mx,sy=y-y%my;
            if(actor.affine){int dx=sx-width/2,dy=sy-height/2;sx=((pa*dx+pb*dy)>>8)+actor.width/2;sy=((pc*dx+pd*dy)>>8)+actor.height/2;}
            else{if(actor.flipX)sx=actor.width-1-sx;if(actor.flipY)sy=actor.height-1-sy;}
            if(sx<0||sy<0||sx>=actor.width||sy>=actor.height)continue;
            int tile=actor.tile+(sy/8)*stride+(sx/8)*unit,at=tile*32+(sy&7)*(actor.bpp8?8:4)+(sx&7)/(actor.bpp8?1:2);if(at<0||at>=state.vramObj.length)continue;
            int value=state.vramObj[at]&255;if(!actor.bpp8)value=(value>>>((sx&1)*4))&15;if(value==0)continue;
            int palette=512+(actor.bpp8?value:actor.paletteBank*16+value)*2,c=FinalFantasyVState.half(state.palette,palette),r=c&31,g=(c>>>5)&31,b=(c>>>10)&31;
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
