package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;

import android.content.Context;
import android.graphics.*;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import org.json.*;
import java.io.*;
import java.util.*;

/** Original BD3E field dictionaries; all moving geometry comes from the native WRAM tables. */
public final class DragonWarriorIIIAtlas {
    public static final String ROOT="games/dragon_warrior_iii/";
    interface AssetSource {byte[] read(String path)throws IOException;}
    final AssetSource assets;
    public final byte[] header;
    final Map<String,JSONObject> maps=new HashMap<>();
    final DragonWarriorIIIActorGraphics actorGraphics;
    final DragonWarriorIIIBackgroundGraphics backgroundGraphics;
    final SceneData waterfall;
    MapImage currentScene;byte[] lastSceneKey;
    final byte[] town,volcano,bridge;
    final LinkedHashMap<String,Bitmap> glyphs=new LinkedHashMap<String,Bitmap>(128,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Bitmap> entry){return size()>192;}
    };
    Source source;String sourcePath;
    MapImage current;
    byte[] lastPalette,lastGraphics0,lastGraphics1,lastLayout0,lastLayout1,lastRoom;
    int lastWorldState=Integer.MIN_VALUE;

    public DragonWarriorIIIAtlas(Context context)throws Exception{this(path->asset(context,path));}
    DragonWarriorIIIAtlas(AssetSource assets)throws Exception{
        this.assets=assets;
        JSONObject data=new JSONObject(new String(bytes("maps/catalog.json"),"UTF-8"));
        JSONArray raw=data.getJSONObject("sourceRom").getJSONArray("cartridgeHeader");
        header=new byte[raw.length()];for(int i=0;i<header.length;i++)header[i]=(byte)raw.getInt(i);
        if(header.length!=80)throw new IOException("Invalid native cartridge identity");
        JSONArray list=data.getJSONArray("maps");for(int i=0;i<list.length();i++){JSONObject map=list.getJSONObject(i);maps.put(map.getString("key"),map);}
        JSONObject sceneRows=data.optJSONObject("nativeScenes");JSONObject sceneRow=sceneRows==null?null:sceneRows.optJSONObject("waterfall");
        waterfall=sceneRow==null?null:new SceneData(bytes(sceneRow.getString("tilemap")),bytes(sceneRow.getString("attributes")),bytes(sceneRow.getString("objects")),sceneRow.getInt("backgroundX"));
        JSONObject tables=data.getJSONObject("actorTables");
        actorGraphics=new DragonWarriorIIIActorGraphics(bytes(tables.getString("graphics")),bytes(tables.getString("attributes")),waterfall==null?null:waterfall.objects);
        JSONObject programs=data.getJSONObject("nativeWorldPrograms");town=bytes(programs.getString("town"));volcano=bytes(programs.getString("volcano"));bridge=bytes(programs.getString("bridge"));
        JSONObject animationData=data.getJSONObject("backgroundAnimations"),animationPrograms=animationData.getJSONObject("programs");
        Map<Integer,byte[][]> animationFrames=new HashMap<>();
        for(Iterator<String> keys=animationPrograms.keys();keys.hasNext();){String key=keys.next();JSONArray paths=animationPrograms.getJSONObject(key).getJSONArray("frames");byte[][] frames=new byte[paths.length()][];for(int n=0;n<frames.length;n++)frames[n]=bytes(paths.getString(n));animationFrames.put(Integer.parseInt(key),frames);}
        backgroundGraphics=new DragonWarriorIIIBackgroundGraphics(animationData,animationFrames);
    }
    byte[] bytes(String name)throws IOException{
        if(name.startsWith("/")||name.contains(".."))throw new IOException("Invalid native asset path");
        return assets.read(name);
    }
    static byte[] asset(Context context,String name)throws IOException{
        try(InputStream input=GameAssetOpener.open(context.getAssets(),ROOT+name);ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[16384];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    static int u(byte[] data,int at){return data[at]&255;}
    static int word(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    static int integer(byte[] data,int at){return word(data,at)|(word(data,at+2)<<16);}
    static boolean same(byte[] left,byte[] right){return Arrays.equals(left,right);}
    public synchronized List<DragonWarriorIIIState.Actor> actors(DragonWarriorIIIState.Snapshot state){return actorGraphics.actors(state);}

    public synchronized void observe(DragonWarriorIIIState.Snapshot state){backgroundGraphics.frame(state);}
    public synchronized void resetTracking(){backgroundGraphics.reset();}
    public synchronized MapImage map(DragonWarriorIIIState.Snapshot state)throws Exception{
        DragonWarriorIIIBackgroundGraphics.Frame animation=backgroundGraphics.frame(state);
        if(state!=null&&state.scene)return sceneMap(state);
        if(state==null||!state.field)return null;
        JSONObject data=maps.get(state.mapKey());if(data==null)return null;
        if(data.getInt("widthTiles")!=state.widthTiles||data.getInt("heightTiles")!=state.heightTiles)return null;
        JSONArray raw=data.getJSONArray("header");
        // The native loader changes byte 27 during field scripts. Resource identities are immutable.
        for(int i=0;i<23;i++)if(u(state.header,i)!=raw.getInt(i))return null;
        boolean fresh=current==null||!current.key.equals(state.mapKey());
        String path=data.getString("source");
        if(source==null||!path.equals(sourcePath)){source=new Source(bytes(path));sourcePath=path;}
        byte[] palette=Arrays.copyOf(state.palette,64);
        byte[] graphics0=Arrays.copyOfRange(state.vram0,0x800,0x1800);
        byte[] graphics1=state.vram1.length==8192?Arrays.copyOfRange(state.vram1,0x800,0x1800):Arrays.copyOf(source.graphics1,4096);
        if(state.vram1.length!=8192)for(DragonWarriorIIIBackgroundGraphics.Overlay overlay:animation.overlays)if(overlay.bank==1&&overlay.known)System.arraycopy(overlay.data,0,graphics1,overlay.destination-0x8800,overlay.length);
        byte[] lo=state.world?null:state.wramBanks[2],hi=state.world?null:state.wramBanks[1];
        byte[] room=new byte[]{state.ram[0xc88],state.ram[0xc89],state.ram[0xcb1],state.ram[0xcea],state.ram[0xceb],state.ram[0xcec],state.ram[0xced],state.ram[0xcee]};
        int worldState=worldState(state);int[] sceneBounds=sceneBounds(state,state.widthTiles*16,state.heightTiles*16);
        if(!fresh){
            boolean metadataChanged=!current.boundsMatch(sceneBounds);for(Chest chest:current.chests)if(chest.collected!=chest.opened(state)){metadataChanged=true;break;}
            if(metadataChanged){List<Chest> refreshed=new ArrayList<>();for(Chest chest:current.chests)refreshed.add(new Chest(chest,chest.opened(state)));current=new MapImage(current.key,current.name,current.width,current.height,current.image,current.mask,current.world,refreshed,current.cells,current.tiles,current.tilePixels,current.tileMasks,sceneBounds);}
        }
        if(!fresh&&same(palette,lastPalette)&&same(graphics0,lastGraphics0)&&same(graphics1,lastGraphics1)&&same(lo,lastLayout0)&&same(hi,lastLayout1)&&same(room,lastRoom)&&worldState==lastWorldState&&(animation.known||knownForIds(animation,source,current.cells)))return current;
        int width=data.getInt("width"),height=data.getInt("height"),cells=state.widthTiles*state.heightTiles;
        int[] ids=!fresh&&state.world&&worldState==lastWorldState?current.cells:new int[cells];
        if(ids!=currentCells())Arrays.fill(ids,-1);
        if(state.world&&ids!=currentCells()){
            byte[] cellsRaw=bytes(data.getString("cells"));JSONArray region=data.getJSONArray("knownRegion");
            int y0=region.getInt(1),rows=region.getInt(3);
            for(int y=y0;y<y0+rows;y++)for(int x=0;x<256;x++){
                int at=((y-y0)*256+x)*2;
                int nativeWord=x==0?0x1400:worldWord(state,x,y,word(cellsRaw,at));
                ids[y*256+x]=nativeWord&1023;
            }
        }else if(!state.world){
            for(int at=0;at<cells;at++)ids[at]=localMetatile(state,u(lo,at),u(hi,at));
        }
        int[][] tilePixels=new int[source.count][];byte[][] tileMasks=new byte[source.count][];
        for(int id:ids){
            if(id<0)continue;
            if(id>=source.count)return null; // A coherent load must never select a foreign dictionary.
            if(tilePixels[id]!=null)continue;
            int[] pixels=new int[256];byte[] masks=new byte[256];
            for(int q=0;q<4;q++){
                int tile=u(source.metatiles,id*8+q),attr=u(source.metatiles,id*8+q+4);
                byte[] graphics=(attr&8)==0?graphics0:graphics1;int offset=(tile^128)*16;
                if((attr&8)!=0&&!animation.knownAt(1,0x8800+offset))return null;
                if(offset+16>graphics.length)return null;
                for(int y=0;y<8;y++){
                    int sy=(attr&64)!=0?7-y:y,low=u(graphics,offset+sy*2),high=u(graphics,offset+sy*2+1);
                    for(int x=0;x<8;x++){
                        int shift=(attr&32)!=0?x:7-x,color=((low>>shift)&1)|(((high>>shift)&1)<<1);
                        int dest=((q>>1)*8+y)*16+(q&1)*8+x;
                        pixels[dest]=color(palette,((attr&7)*4+color)*2);
                        masks[dest]=(byte)(color==0?0:(attr&128)!=0?3:1);
                    }
                }
            }
            tilePixels[id]=pixels;tileMasks[id]=masks;
        }
        Bitmap image;byte[] mask;
        Bitmap[] worldTiles=null;
        if(state.world){
            image=!fresh?current.image:Bitmap.createBitmap(1,1,Bitmap.Config.ARGB_8888);mask=new byte[0];worldTiles=new Bitmap[source.count];
            for(int id=0;id<source.count;id++)if(tilePixels[id]!=null){
                if(!fresh&&current.tilePixels!=null&&id<current.tilePixels.length&&Arrays.equals(tilePixels[id],current.tilePixels[id]))worldTiles[id]=current.tiles[id];
                else worldTiles[id]=Bitmap.createBitmap(tilePixels[id],16,16,Bitmap.Config.ARGB_8888);
            }
        }else{
            int[] output=new int[width*height];mask=new byte[(output.length+3)/4];
            for(int at=0;at<cells;at++){
                int id=ids[at];if(id<0)continue;int x=(at%state.widthTiles)*16,y=(at/state.widthTiles)*16;
                for(int yy=0;yy<16;yy++){
                    int dest=(y+yy)*width+x;System.arraycopy(tilePixels[id],yy*16,output,dest,16);
                    for(int xx=0;xx<16;xx++){int point=dest+xx;mask[point>>2]|=(tileMasks[id][yy*16+xx]&3)<<((point&3)*2);}
                }
            }
            image=Bitmap.createBitmap(output,width,height,Bitmap.Config.ARGB_8888);
        }
        List<Chest> chests=new ArrayList<>();JSONArray pickups=data.optJSONArray("pickups");
        if(pickups!=null)for(int i=0;i<pickups.length();i++){JSONObject rawPickup=pickups.getJSONObject(i);if(state.treasureStatus(rawPickup.getInt("type"),rawPickup.getInt("id"))>=0)chests.add(new Chest(rawPickup,state));}
        current=new MapImage(state.mapKey(),data.getString("name"),width,height,image,mask,state.world,chests,ids,worldTiles,tilePixels,tileMasks,sceneBounds);
        lastPalette=palette;lastGraphics0=graphics0;lastGraphics1=graphics1;lastRoom=room;lastWorldState=worldState;
        lastLayout0=lo==null?null:lo.clone();lastLayout1=hi==null?null:hi.clone();
        return current;
    }
    /** The personality scene has its own native raster and retains an unrelated field header. */
    MapImage sceneMap(DragonWarriorIIIState.Snapshot state)throws Exception{
        if(waterfall==null)return null;
        for(int n=0;n<1024;n++)if(state.vram0[0x1800+n]!=waterfall.tilemap[n])return null;
        // 0D:4631/4FF7 initialize the waterfall at X48. The text page changes
        // FF96 to96; it is an interface page, not another map camera.
        int cameraX=waterfall.backgroundX,cameraY=(u(state.high,0x40)&8)!=0?u(state.high,0x9a):u(state.high,0x42);
        byte[] key=new byte[4096+64+1];System.arraycopy(state.vram0,0x800,key,0,4096);System.arraycopy(state.palette,0,key,4096,64);key[key.length-1]=(byte)cameraY;
        if(currentScene!=null&&Arrays.equals(lastSceneKey,key))return currentScene;
        int[] pixels=new int[160*144];byte[] mask=new byte[(pixels.length+3)/4];
        for(int y=0;y<144;y++)for(int x=0;x<160;x++){
            int bx=(x+cameraX)&255,by=(y+cameraY)&255,at=(by>>3)*32+(bx>>3);
            int tile=u(waterfall.tilemap,at),attr=u(waterfall.attributes,at);
            int ty=(attr&64)!=0?7-(by&7):by&7,shift=(attr&32)!=0?bx&7:7-(bx&7);
            int glyph=0x800+(tile^128)*16+ty*2,low=u(state.vram0,glyph),high=u(state.vram0,glyph+1);
            int value=((low>>shift)&1)|(((high>>shift)&1)<<1),point=y*160+x;
            pixels[point]=color(state.palette,((attr&7)*4+value)*2);
            int priority=value==0?0:(attr&128)!=0?3:1;mask[point>>2]|=priority<<((point&3)*2);
        }
        currentScene=new MapImage("scene-waterfall","Waterfall",160,144,Bitmap.createBitmap(pixels,160,144,Bitmap.Config.ARGB_8888),mask,false,Collections.<Chest>emptyList(),new int[0],null,null,null,new int[]{0,0,160,144});lastSceneKey=key;return currentScene;
    }
    static final class SceneData{
        final byte[] tilemap,attributes,objects;final int backgroundX;
        SceneData(byte[] tilemap,byte[] attributes,byte[] objects,int backgroundX)throws IOException{
            if(tilemap.length!=1024||attributes.length!=1024||objects.length!=1216||backgroundX!=48)throw new IOException("Invalid original waterfall scene data");
            for(byte attr:attributes)if((attr&8)!=0)throw new IOException("Unresolved waterfall background bank");
            this.tilemap=tilemap;this.attributes=attributes;this.objects=objects;this.backgroundX=backgroundX;
        }
    }
    /** Camera limits are native cell origins, not physical layout storage dimensions.
     * 29:7526 copies min X/Y and inclusive max X/Y minus the 10 by 9 cell viewport.
     * Keep any actually displayed scripted viewport, then intersect the proven storage.
     */
    static int[] sceneBounds(DragonWarriorIIIState.Snapshot state,int width,int height){
        if(state.world)return new int[]{0,0,width,height};
        int left=u(state.ram,0xc8a)*16,top=u(state.ram,0xc8b)*16;
        int right=(u(state.ram,0xc8c)+10)*16,bottom=(u(state.ram,0xc8d)+9)*16;
        if(right<=left||bottom<=top)return new int[]{0,0,width,height};
        left=Math.max(0,Math.min(left,state.cameraX));top=Math.max(0,Math.min(top,state.cameraY));
        right=Math.min(width,Math.max(right,state.cameraX+160));bottom=Math.min(height,Math.max(bottom,state.cameraY+144));
        if(right<=left||bottom<=top)return new int[]{0,0,width,height};
        return new int[]{left,top,right,bottom};
    }
    static boolean knownForIds(DragonWarriorIIIBackgroundGraphics.Frame animation,Source source,int[] ids){
        boolean[] visited=new boolean[source.count];
        for(int id:ids){if(id<0)continue;if(id>=source.count)return false;if(visited[id])continue;visited[id]=true;
            for(int q=0;q<4;q++)if((source.metatiles[id*8+q+4]&8)!=0&&!animation.knownAt(1,0x8800+(u(source.metatiles,id*8+q)^128)*16))return false;
        }
        return true;
    }
    int[] currentCells(){return current==null?null:current.cells;}
    /** Native ROM0:1B7B room selection, including the loader's current replacement words. */
    static int localMetatile(DragonWarriorIIIState.Snapshot state,int low,int high){
        byte[] ram=state.ram;
        if(u(ram,0xcb1)!=0)return low+((high&3)<<8);
        int region=(high&30)>>1,original=region,flags=u(ram,0xcee);
        if(region!=15){
            if((flags&1)!=0&&region!=0)region=1;
            if(region!=u(ram,0xc88)&&region!=u(ram,0xc89)){
                if(u(ram,0xc88)!=0){low=u(ram,0xcea);high=u(ram,0xceb);}
                else if(original!=0){int replacement=word(ram,0xcec);if((flags&1)!=0)replacement+=original-1;low=replacement&255;high=replacement>>8;}
            }
        }
        return low+((high&1)<<8);
    }
    int worldState(DragonWarriorIIIState.Snapshot state){return state.world?u(state.ram,0xc0c)|(u(state.ram,0xc0d)<<8)|(u(state.ram,0x2dd)<<16)|(u(state.ram,0x2de)<<24):0;}
    /** Native world property transforms, ROM0:1A9F and bank 3:745A..7517. */
    int worldWord(DragonWarriorIIIState.Snapshot state,int x,int y,int value){
        if(x==0)return 0x1400;
        if(state.mapVariant==0){
            int property=(value>>10)&15;
            if(property==12){
                if((u(state.ram,0xc0c)&3)==0)return value;
                if((u(state.ram,0xc0c)&3)==1)return 0;
                int at=(((y&15)-7)*5+(x&15))*2;
                if(at>=0&&at+1<town.length)return word(town,at);
            }else if(property==13){
                int stage=u(state.ram,0xc0d),at=stage*32+((y&15)*4+(x&15)-5)*2;
                if(stage<7&&at>=stage*32&&at+1<(stage+1)*32){int changed=word(volcano,at);if((changed&0xff00)!=0xff00)return changed;}
            }
        }else{
            if((u(state.ram,0x2dd)&16)==0&&y==117&&(x==132||x==133))return x==132?0x8017:0x80db;
            if((value&256)==0&&(u(state.ram,0x2de)&16)!=0&&x>=114&&x<=118&&y>=115&&y<=118){
                int at=(y-115)*5+x-114;return u(bridge,at);
            }
        }
        return value;
    }
    static int color(byte[] palette,int at){int word=word(palette,at);return 0xff000000|((word&31)<<19)|(((word>>5)&31)<<11)|(((word>>10)&31)<<3);}
    public synchronized Frame actor(DragonWarriorIIIState.Snapshot state,DragonWarriorIIIState.Actor actor){
        byte[] original=actorGraphics.actorTiles(state,actor);
        byte[] graphics=actor.bank==0?state.vram0:actorGraphics.bank1Tiles(state);
        int tile=actor.height==16?actor.tile&254:actor.tile,offset=tile*16;
        if(original==null&&(offset<0||offset+actor.height*2>graphics.length))return null;
        byte[] raw=original!=null?original:Arrays.copyOfRange(graphics,offset,offset+actor.height*2),palette=Arrays.copyOfRange(state.palette,64+actor.palette*8,72+actor.palette*8);
        String key=actor.height+":"+actor.flags+":"+Arrays.toString(raw)+Arrays.toString(palette);
        Bitmap bitmap=glyphs.get(key);
        if(bitmap==null){
            int[] output=new int[8*actor.height];
            for(int y=0;y<actor.height;y++){
                int sy=actor.flipY?actor.height-1-y:y,at=(sy/8)*16+(sy&7)*2,low=u(raw,at),high=u(raw,at+1);
                for(int x=0;x<8;x++){int shift=actor.flipX?x:7-x,c=((low>>shift)&1)|(((high>>shift)&1)<<1);output[y*8+x]=c==0?0:color(palette,c*2);}
            }
            bitmap=Bitmap.createBitmap(output,8,actor.height,Bitmap.Config.ARGB_8888);glyphs.put(key,bitmap);
        }
        return new Frame(bitmap,state.scene?actor.screenX:actor.worldX,state.scene?actor.screenY:actor.worldY,Collections.singletonList(new Part(bitmap,0,0,actor.behindBG)));
    }
    static final class Source{
        final int count;final byte[] metatiles,graphics0,graphics1,palette;
        Source(byte[] raw)throws IOException{
            if(raw.length<24||raw[0]!='D'||raw[1]!='3'||raw[2]!='B'||raw[3]!='G'||integer(raw,4)!=1)throw new IOException("Invalid native map dictionary");
            count=integer(raw,8);int size0=integer(raw,12),size1=integer(raw,16),colors=integer(raw,20),at=24;
            if(count<1||count>1024||size0!=4096||size1<1||size1>4113||colors!=128||raw.length!=24+count*8+size0+size1+colors)throw new IOException("Incomplete native map dictionary");
            metatiles=Arrays.copyOfRange(raw,at,at+=count*8);graphics0=Arrays.copyOfRange(raw,at,at+=size0);graphics1=Arrays.copyOfRange(raw,at,at+=size1);palette=Arrays.copyOfRange(raw,at,at+colors);
        }
    }
    public static final class MapImage{
        public final String key,name;public final int width,height;public final Bitmap image;public final boolean world;
        public final List<Chest> chests;final int viewLeft,viewTop,viewRight,viewBottom;final byte[] mask;final int[] cells;final Bitmap[] tiles;final int[][] tilePixels;final byte[][] tileMasks;
        MapImage(String key,String name,int width,int height,Bitmap image,byte[] mask,boolean world,List<Chest> chests,int[] cells,Bitmap[] tiles,int[][] tilePixels,byte[][] tileMasks,int[] sceneBounds){
            this.key=key;this.name=name;this.width=width;this.height=height;this.image=image;this.mask=mask;this.world=world;this.chests=Collections.unmodifiableList(chests);
            this.cells=cells;this.tiles=tiles;this.tilePixels=tilePixels;this.tileMasks=tileMasks;viewLeft=sceneBounds[0];viewTop=sceneBounds[1];viewRight=sceneBounds[2];viewBottom=sceneBounds[3];
        }
        public int maskAt(int x,int y){
            if(world){x=Math.floorMod(x,width);y=Math.floorMod(y,height);int id=cells[(y/16)*(width/16)+x/16];return id<0?0:tileMasks[id][(y&15)*16+(x&15)];}
            if(x<0||y<0||x>=width||y>=height)return 0;int at=y*width+x;return (mask[at>>2]>>((at&3)*2))&3;
        }
        /** Draw only the visible native cells; snapshots and shared glyph bitmaps are immutable. */
        public void drawWorld(Canvas canvas,float panX,float panY,float scale,int viewportWidth,int viewportHeight){
            if(!world||scale<=0||viewportWidth<=0||viewportHeight<=0)return;
            int left=(int)Math.floor(-panX/(16*scale)),top=(int)Math.floor(-panY/(16*scale));
            int right=(int)Math.ceil((viewportWidth-panX)/(16*scale)),bottom=(int)Math.ceil((viewportHeight-panY)/(16*scale));
            Paint paint=new Paint();paint.setFilterBitmap(false);RectF dest=new RectF();int cols=width/16,rows=height/16;
            for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){
                int id=cells[Math.floorMod(y,rows)*cols+Math.floorMod(x,cols)];if(id<0)continue;
                dest.set(panX+x*16*scale,panY+y*16*scale,panX+(x+1)*16*scale,panY+(y+1)*16*scale);
                canvas.drawBitmap(tiles[id],null,dest,paint);
            }
        }
        /** Explicit diagnostic export; normal world tracking never allocates a full-world bitmap. */
        public Bitmap previewImage(){
            if(!world)return image;
            int[] output=new int[width*height];int cols=width/16;
            for(int at=0;at<cells.length;at++){int id=cells[at];if(id<0)continue;int x=at%cols*16,y=at/cols*16;for(int row=0;row<16;row++)System.arraycopy(tilePixels[id],row*16,output,(y+row)*width+x,16);}
            return Bitmap.createBitmap(output,width,height,Bitmap.Config.ARGB_8888);
        }
        boolean boundsMatch(int[] bounds){return viewLeft==bounds[0]&&viewTop==bounds[1]&&viewRight==bounds[2]&&viewBottom==bounds[3];}
        public RectF bounds(int x,int y){return new RectF(viewLeft,viewTop,viewRight,viewBottom);}
    }
    public static final class Chest{
        public final int type,id,tileX,tileY,x,y;public final String label;public final boolean collected;
        Chest(JSONObject raw,DragonWarriorIIIState.Snapshot state)throws JSONException{type=raw.getInt("type");id=raw.getInt("id");tileX=raw.getInt("tileX");tileY=raw.getInt("tileY");x=tileX*16+8;y=tileY*16+8;label=raw.optString("label",type==0x0c?"Treasure chest":type==0x21?"Treasure":type==0x22?"Pot":type==0x23||type==0x24?"Dresser":"Hidden treasure");collected=opened(state);}
        Chest(Chest old,boolean collected){type=old.type;id=old.id;tileX=old.tileX;tileY=old.tileY;x=old.x;y=old.y;label=old.label;this.collected=collected;}
        public boolean pulse(){return type==0x0c;}
        public boolean opened(DragonWarriorIIIState.Snapshot state){return state.treasureCollected(type,id);}
    }
    public static final class Frame{
        public final Bitmap image;public final int x,y;public final List<Part> parts;
        Frame(Bitmap image,int x,int y,List<Part> parts){this.image=image;this.x=x;this.y=y;this.parts=parts;}
    }
    public static final class Part{
        public final Bitmap image;public final int x,y;public final boolean behindBG;
        Part(Bitmap image,int x,int y,boolean behindBG){this.image=image;this.x=x;this.y=y;this.behindBG=behindBG;}
    }
}
