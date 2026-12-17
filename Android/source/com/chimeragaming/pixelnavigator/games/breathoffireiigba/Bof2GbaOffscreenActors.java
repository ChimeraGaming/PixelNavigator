package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

/** ROM-native sprites for culled field actors, outside the live GBA viewport. */
final class Bof2GbaOffscreenActors {
    private static final String BASE="games/breath_of_fire_ii_gba/actors/";
    private static final int POOL_RECORD_BYTES=0x6c,POOL_RECORDS=12,PAGE_BYTES=0x300;
    private static final int SPECIAL_RECORD_BYTES=0x7c,SPECIAL_RECORDS=16,SPECIAL_SLOT=0x1a0;
    private static final int[] SLOTS={0xb0,0xc8,0x140,0x158,0x170,0x188,0x110,0x128,0xe0,0xf8};
    private static final int[][] SIZES={
            {8,8,16,16,32,32,64,64},
            {16,8,32,8,32,16,64,32},
            {8,16,8,32,16,32,32,64}
    };
    private final Paint paint=new Paint();
    private final byte[] pages,poses;
    private final Sprite tentTurtle;
    private final int[][] pageTileIndex=new int[SLOTS.length][1024];
    private final LinkedHashMap<Key,Sprite> cache=new LinkedHashMap<Key,Sprite>(128,0.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<Key,Sprite> eldest){
            if(size()<=128)return false;
            eldest.getValue().image.recycle();return true;
        }
    };

    Bof2GbaOffscreenActors(Context context){
        byte[] loadedPages=null,loadedPoses=null;
        try{
            loadedPages=readAsset(context,BASE+"pages.4bpp");
            loadedPoses=readAsset(context,BASE+"poses.bin");
            if(loadedPages.length!=128*PAGE_BYTES||loadedPoses.length!=0x20000)
                throw new IOException("Unexpected BOF2 actor assets");
        }catch(IOException ignored){loadedPages=null;loadedPoses=null;}
        pages=loadedPages;poses=loadedPoses;
        Sprite turtle=null;
        try(InputStream in=GameAssetOpener.open(context.getAssets(),BASE+"tent_turtle.png")){
            Bitmap image=BitmapFactory.decodeStream(in);
            if(image!=null&&image.getWidth()==25&&image.getHeight()==17)
                // The field record marks the turtle's movement point below
                // its rendered body. Native OAM places the complete body 28
                // pixels above that point in the tent pond capture.
                turtle=new Sprite(image,-5,-28);
            else if(image!=null)image.recycle();
        }catch(IOException ignored){}
        tentTurtle=turtle;
        for(int slot=0;slot<SLOTS.length;slot++){
            Arrays.fill(pageTileIndex[slot],-1);
            int first=SLOTS[slot]*2-((slot&1)!=0?8:0);
            int wrap=(slot&1)!=0?8:16;
            for(int source=0;source<24;source++){
                int tile=first+source+(source>=wrap?16:0);
                if(tile>=0&&tile<1024)pageTileIndex[slot][tile]=source;
            }
        }
        paint.setFilterBitmap(false);
        paint.setAntiAlias(false);
    }

    boolean available(){return pages!=null&&poses!=null;}
    /** Shared ROM pose table for matching live player OAM geometry; callers must not mutate it. */
    byte[] poseTable(){return poses;}

    private static byte[] readAsset(Context context,String path)throws IOException{
        try(InputStream in=GameAssetOpener.open(context.getAssets(),path);
            ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] chunk=new byte[8192];int count;
            while((count=in.read(chunk))!=-1)out.write(chunk,0,count);
            return out.toByteArray();
        }
    }
    private static int u16(byte[] a,int p){return(a[p]&255)|((a[p+1]&255)<<8);}
    private static long u32(byte[] a,int p){return(a[p]&255L)|((a[p+1]&255L)<<8)|((a[p+2]&255L)<<16)|((a[p+3]&255L)<<24);}
    private static int signed(byte value){return value;}
    private static int color(byte[] palette,int paletteBank,int index){
        int c=u16(palette,0x200+(paletteBank*16+index)*2);
        return 0xff000000|((c&31)*255/31<<16)|(((c>>5)&31)*255/31<<8)|((c>>10&31)*255/31);
    }
    private static int paletteHash(byte[] palette,int bank){
        int hash=0x811c9dc5;
        for(int at=0x200+bank*32;at<0x220+bank*32;at++)hash=(hash^(palette[at]&255))*0x01000193;
        return hash;
    }
    private static int slotIndex(int code){
        for(int i=0;i<SLOTS.length;i++)if(SLOTS[i]==code)return i;
        return -1;
    }
    private static int tileIndex(int pieceWord,int slotCode){
        int value=(pieceWord+slotCode)&65535;
        return(value&15)|((value&0x1f0)<<1);
    }
    private static int shape(byte[] pool,int at){return(u16(pool,at+0x30)>>14)&3;}
    private static int adjustedPose(byte[] pool,int at){
        int pose=u16(pool,at+0x28),flags=pool[at+0x2e]&255;
        if((flags&0x80)!=0)pose+=0x10000;
        if((flags&0x40)!=0)pose+=0x8000;
        return pose;
    }
    private int paletteBank(byte[] pool,int at,int globalPaletteByte){
        int halfBank=((pool[at+0x37]&0x0e)+(globalPaletteByte&255))&15;
        return halfBank>>1;
    }

    /** Draw after the static map and before the native on-screen OAM bitmap. */
    void draw(Canvas canvas,byte[] actorPool,byte[] spriteResources,int globalPaletteByte,
              byte[] gbaPalette,byte[] gbaVram,byte[] gbaOam,
              float nativeWorldLeft,float nativeWorldTop,float focusWorldX,float focusWorldY,
              float scale,float centerX,float centerY){
        if(!available()||actorPool==null||actorPool.length<POOL_RECORD_BYTES*POOL_RECORDS
                ||spriteResources==null||spriteResources.length<SLOTS.length
                ||gbaPalette==null||gbaPalette.length<0x400||gbaOam==null||gbaOam.length<0x400
                ||gbaVram==null||gbaVram.length<0x18000
                ||scale<=0)return;
        ArrayList<Placement> placements=new ArrayList<>(POOL_RECORDS);
        for(int actor=0;actor<POOL_RECORDS;actor++){
            int at=actor*POOL_RECORD_BYTES,flags=actorPool[at]&255;
            if((flags&1)==0)continue;
            int resource=actorPool[at+2]&255;
            int slotCode=u16(actorPool,at+0x1e);
            int slot=slotIndex(slotCode);
            if(slot<0)continue;
            // Extended resource pages are decoded by the game into OBJ VRAM.
            // Only use that VRAM while the matching resource occupies this slot.
            if(resource>=128&&(spriteResources[slot]&255)!=resource)continue;
            int count=actorPool[at+0x2e]&0x3f,pose=adjustedPose(actorPool,at);
            if(count<1||count>32||pose<0||pose+count*4>poses.length)continue;
            int attr=u16(actorPool,at+0x30);
            if((attr&0x2300)!=0||shape(actorPool,at)>=SIZES.length)continue; // Affine/8bpp unverified.
            float worldX=(u32(actorPool,at+4)&0xffffffL)/256f;
            float worldY=(u32(actorPool,at+8)&0xffffffL)/256f;
            if(worldX<0||worldY<0||worldX>4096||worldY>4096)continue;
            int bank=paletteBank(actorPool,at,globalPaletteByte);
            // This extended resource changes its tile bank during the pond
            // animation. A non-atomic RAM/VRAM read can otherwise combine
            // several turtle frames into one broken offscreen sprite.
            boolean turtle=resource==249&&slotCode==0x170&&tentTurtle!=null;
            Sprite sprite;
            if(turtle)sprite=tentTurtle;
            else{
                int graphicsHash=resource>=128?graphicsHash(gbaVram,pose,count,
                        slotCode,shape(actorPool,at)):0;
                Key key=new Key(resource,slot,pose,count,shape(actorPool,at),bank,
                        paletteHash(gbaPalette,bank),graphicsHash);
                sprite=cache.get(key);
                if(sprite==null){
                    sprite=makeSprite(key,gbaPalette,gbaVram);
                    if(sprite==null)continue;
                    cache.put(key,sprite);
                }
            }
            boolean nativeVisible=nativeOamContainsActor(gbaOam,
                    worldX-nativeWorldLeft,worldY-nativeWorldTop,
                    slotCode,pose,count,bank);
            boolean crossesViewport=worldX+sprite.minX<nativeWorldLeft
                    ||worldY+sprite.minY<nativeWorldTop
                    ||worldX+sprite.minX+sprite.image.getWidth()>nativeWorldLeft+240
                    ||worldY+sprite.minY+sprite.image.getHeight()>nativeWorldTop+160;
            // The visible flag can outlive the actor's OAM at a viewport edge.
            // Keep fully in-view flagged actors with native rendering only.
            if((flags&0x80)!=0&&!crossesViewport)continue;
            if(nativeVisible&&!crossesViewport)continue;
            placements.add(new Placement(actor,worldX,worldY,sprite,nativeVisible));
        }
        // The engine gives lower-numbered field actors earlier OAM slots; those appear on top.
        RectF nativeRect=new RectF(
                centerX+(nativeWorldLeft-focusWorldX)*scale,
                centerY+(nativeWorldTop-focusWorldY)*scale,
                centerX+(nativeWorldLeft+240-focusWorldX)*scale,
                centerY+(nativeWorldTop+160-focusWorldY)*scale);
        for(int i=placements.size()-1;i>=0;i--){
            Placement placement=placements.get(i),spritePlacement=placement;
            Sprite sprite=spritePlacement.sprite;
            float left=centerX+(spritePlacement.worldX+sprite.minX-focusWorldX)*scale;
            float top=centerY+(spritePlacement.worldY+sprite.minY-focusWorldY)*scale;
            RectF rect=new RectF(left,top,left+sprite.image.getWidth()*scale,
                    top+sprite.image.getHeight()*scale);
            int save=canvas.save();
            // The turtle's native tiles change during its pond animation, so
            // signature matching can miss a partially visible frame. Always
            // leave the viewport portion to native OAM and draw only the
            // offscreen continuation of the captured complete sprite.
            if(placement.nativeVisible||sprite==tentTurtle)canvas.clipOutRect(nativeRect);
            canvas.drawBitmap(sprite.image,null,rect,paint);
            canvas.restoreToCount(save);
        }
    }

    /** The separate special-actor pool holds multi-piece creatures and effects. */
    void drawSpecial(Canvas canvas,byte[] records,int globalPaletteByte,
                     byte[] gbaPalette,byte[] gbaVram,
                     float nativeWorldLeft,float nativeWorldTop,
                     float focusWorldX,float focusWorldY,
                     float scale,float centerX,float centerY){
        drawSpecial(canvas,records,globalPaletteByte,gbaPalette,gbaVram,
                nativeWorldLeft,nativeWorldTop,focusWorldX,focusWorldY,
                scale,centerX,centerY,false);
    }

    /** Doors use the fixed landmark pool but share the special actor tile layout. */
    void drawDoors(Canvas canvas,byte[] records,int globalPaletteByte,
                   byte[] gbaPalette,byte[] gbaVram,
                   float nativeWorldLeft,float nativeWorldTop,
                   float focusWorldX,float focusWorldY,
                   float scale,float centerX,float centerY){
        drawSpecial(canvas,records,globalPaletteByte,gbaPalette,gbaVram,
                nativeWorldLeft,nativeWorldTop,focusWorldX,focusWorldY,
                scale,centerX,centerY,true);
    }

    /** Replace native door OAM with the same world-anchored sprite used offscreen. */
    void suppressNativeDoors(Bof2GbaNativeFrame frame,byte[] records,int globalPaletteByte,
                             byte[] oam,float nativeWorldLeft,float nativeWorldTop){
        if(!available()||frame==null||records==null
                ||records.length<10*SPECIAL_RECORD_BYTES||oam==null||oam.length<0x400)return;
        boolean[] remove=new boolean[128];
        for(int actor=0;actor<10;actor++){
            int at=actor*SPECIAL_RECORD_BYTES;
            if((records[at]&1)==0||(records[at+2]&255)!=2
                    ||u16(records,at+0x1e)!=SPECIAL_SLOT)continue;
            int count=records[at+0x2e]&0x3f,pose=adjustedPose(records,at);
            int actorShape=shape(records,at);
            if(count<1||count>32||pose<0||pose+count*4>poses.length
                    ||actorShape>=SIZES.length)continue;
            float worldX=(u32(records,at+4)&0xffffffL)/256f;
            float worldY=(u32(records,at+8)&0xffffffL)/256f;
            int bank=paletteBank(records,at,globalPaletteByte);
            for(int piece=0;piece<count;piece++){
                int part=pose+piece*4,word=u16(poses,part+2);
                int tile=tileIndex(word,SPECIAL_SLOT);
                int expectedX=Math.round(worldX-nativeWorldLeft+signed(poses[part+1]));
                int expectedY=Math.round(worldY-nativeWorldTop+signed(poses[part]));
                for(int slot=0;slot<128;slot++){
                    int o=slot*8,a0=u16(oam,o),a1=u16(oam,o+2),a2=u16(oam,o+4);
                    if((a0&0x300)!=0||(a2&1023)!=tile||(a2>>12)!=bank
                            ||((a0>>14)&3)!=actorShape)continue;
                    int x=a1&511,y=a0&255;
                    if(x>=256)x-=512;
                    if(y>=160)y-=256;
                    if(Math.abs(x-expectedX)<=8&&Math.abs(y-expectedY)<=8)
                        remove[slot]=true;
                }
            }
        }
        for(int i=0;i<frame.objects.length;i++){
            int slot=frame.objSlots[i];
            if(slot>=0&&remove[slot])frame.objects[i]=0;
        }
    }

    private void drawSpecial(Canvas canvas,byte[] records,int globalPaletteByte,
                             byte[] gbaPalette,byte[] gbaVram,
                             float nativeWorldLeft,float nativeWorldTop,
                             float focusWorldX,float focusWorldY,
                             float scale,float centerX,float centerY,
                             boolean doorsOnly){
        int recordCount=doorsOnly?10:SPECIAL_RECORDS;
        if(!available()||records==null||records.length<recordCount*SPECIAL_RECORD_BYTES
                ||gbaPalette==null||gbaPalette.length<0x400
                ||gbaVram==null||gbaVram.length<0x18000||scale<=0)return;
        RectF nativeRect=new RectF(
                centerX+(nativeWorldLeft-focusWorldX)*scale,
                centerY+(nativeWorldTop-focusWorldY)*scale,
                centerX+(nativeWorldLeft+240-focusWorldX)*scale,
                centerY+(nativeWorldTop+160-focusWorldY)*scale);
        for(int actor=recordCount-1;actor>=0;actor--){
            int at=actor*SPECIAL_RECORD_BYTES,flags=records[at]&255;
            int slotCode=u16(records,at+0x1e);
            if((flags&1)==0||(slotCode!=SPECIAL_SLOT&&slotCode!=0x1c0))continue;
            if(doorsOnly&&(records[at+2]&255)!=2)continue;
            int count=records[at+0x2e]&0x3f,pose=adjustedPose(records,at);
            int actorShape=shape(records,at);
            if(count<1||count>32||pose<0||pose+count*4>poses.length
                    ||(u16(records,at+0x30)&0x2300)!=0||actorShape>=SIZES.length)continue;
            float worldX=(u32(records,at+4)&0xffffffL)/256f;
            float worldY=(u32(records,at+8)&0xffffffL)/256f;
            if(worldX<0||worldY<0||worldX>4096||worldY>4096)continue;
            int bank=paletteBank(records,at,globalPaletteByte);
            int graphicsHash=graphicsHash(gbaVram,pose,count,slotCode,actorShape);
            Key key=new Key(records[at+2]&255,slotCode==SPECIAL_SLOT?-1:-2,
                    pose,count,actorShape,bank,
                    paletteHash(gbaPalette,bank),graphicsHash);
            Sprite sprite=cache.get(key);
            if(sprite==null){
                sprite=makeSprite(key,gbaPalette,gbaVram);
                if(sprite==null)continue;
                cache.put(key,sprite);
            }
            float left=centerX+(worldX+sprite.minX-focusWorldX)*scale;
            float top=centerY+(worldY+sprite.minY-focusWorldY)*scale;
            int save=canvas.save();
            if(!doorsOnly)canvas.clipOutRect(nativeRect);
            canvas.drawBitmap(sprite.image,null,new RectF(left,top,
                    left+sprite.image.getWidth()*scale,
                    top+sprite.image.getHeight()*scale),paint);
            canvas.restoreToCount(save);
        }
    }

    private boolean nativeOamContainsActor(byte[] oam,float screenFootX,float screenFootY,
                                            int slotCode,int pose,int count,int bank){
        // Compare a full tile/palette/position signature before suppressing an offscreen copy.
        for(int p=0;p<count;p++){
            int offset=pose+p*4;
            int y=signed(poses[offset]),x=signed(poses[offset+1]);
            int tile=tileIndex(u16(poses,offset+2),slotCode);
            int expectedX=Math.round(screenFootX+x),expectedY=Math.round(screenFootY+y);
            if(expectedX<-64||expectedX>=240||expectedY<-64||expectedY>=160)continue;
            for(int slot=0;slot<128;slot++){
                int at=slot*8,a0=u16(oam,at),a1=u16(oam,at+2),a2=u16(oam,at+4);
                if((a0&0x300)==0x200||(a0&0x300)==0x300)continue;
                if((a2&1023)!=tile||(a2>>12)!=bank)continue;
                int sx=a1&511,sy=a0&255;
                if(sx>=256)sx-=512;
                if(sy>=160)sy-=256;
                if(Math.abs(sx-expectedX)<=2&&Math.abs(sy-expectedY)<=2)return true;
            }
        }
        return false;
    }

    private int graphicsHash(byte[] vram,int pose,int count,int slotCode,int shape){
        int hash=0x811c9dc5;
        for(int i=0;i<count;i++){
            int at=pose+i*4,word=(u16(poses,at+2)+slotCode)&65535;
            int size=(word&0x200)!=0?1:0;
            int width=SIZES[shape][size*2],height=SIZES[shape][size*2+1];
            int baseTile=tileIndex(u16(poses,at+2),slotCode);
            for(int y=0;y<height;y+=8)for(int x=0;x<width;x+=8){
                int tile=baseTile+(y>>3)*32+(x>>3);
                if(tile<0||tile>=1024)return 0;
                int start=0x10000+tile*32;
                for(int p=start;p<start+32;p++)hash=(hash^(vram[p]&255))*0x01000193;
            }
        }
        return hash;
    }

    private Sprite makeSprite(Key key,byte[] palette,byte[] vram){
        Piece[] pieces=new Piece[key.count];
        int minX=Integer.MAX_VALUE,minY=Integer.MAX_VALUE,maxX=Integer.MIN_VALUE,maxY=Integer.MIN_VALUE;
        int slotCode=key.slot==-2?0x1c0:key.slot<0?SPECIAL_SLOT:SLOTS[key.slot];
        for(int i=0;i<key.count;i++){
            int at=key.pose+i*4;
            int y=signed(poses[at]),x=signed(poses[at+1]);
            int word=(u16(poses,at+2)+slotCode)&65535;
            int size=(word&0x200)!=0?1:0;
            int width=SIZES[key.shape][size*2],height=SIZES[key.shape][size*2+1];
            int baseTile=tileIndex(u16(poses,at+2),slotCode);
            if(width>64||height>64)return null;
            for(int ty=0;ty<height;ty+=8)for(int tx=0;tx<width;tx+=8){
                int tile=baseTile+(ty>>3)*32+(tx>>3);
                if(tile<0||tile>=1024
                        ||key.slot>=0&&key.resource<128&&pageTileIndex[key.slot][tile]<0)return null;
            }
            pieces[i]=new Piece(x,y,width,height,baseTile,(word&0x4000)!=0,(word&0x8000)!=0);
            minX=Math.min(minX,x);minY=Math.min(minY,y);
            maxX=Math.max(maxX,x+width);maxY=Math.max(maxY,y+height);
        }
        int width=maxX-minX,height=maxY-minY;
        if(width<1||height<1||width>128||height>128)return null;
        int[] pixels=new int[width*height];boolean filled=false;
        // Native GBA OAM draws lower slot numbers over higher ones.
        for(int i=pieces.length-1;i>=0;i--){
            Piece piece=pieces[i];
            for(int dy=0;dy<piece.height;dy++)for(int dx=0;dx<piece.width;dx++){
                int sx=piece.flipX?piece.width-1-dx:dx;
                int sy=piece.flipY?piece.height-1-dy:dy;
                int tile=piece.tile+(sy>>3)*32+(sx>>3);
                int at=key.slot<0||key.resource>=128
                        ?0x10000+tile*32+(sy&7)*4+((sx&7)>>1)
                        :key.resource*PAGE_BYTES+pageTileIndex[key.slot][tile]*32
                            +(sy&7)*4+((sx&7)>>1);
                int index=((key.slot<0||key.resource>=128?vram:pages)[at]>>((sx&1)*4))&15;
                if(index==0)continue;
                int outX=piece.x-minX+dx,outY=piece.y-minY+dy;
                pixels[outY*width+outX]=color(palette,key.paletteBank,index);
                filled=true;
            }
        }
        if(!filled)return null;
        return new Sprite(Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888),minX,minY);
    }

    void close(){for(Sprite sprite:cache.values())sprite.image.recycle();cache.clear();
        if(tentTurtle!=null)tentTurtle.image.recycle();}

    private static final class Piece{
        final int x,y,width,height,tile;final boolean flipX,flipY;
        Piece(int x,int y,int width,int height,int tile,boolean flipX,boolean flipY){
            this.x=x;this.y=y;this.width=width;this.height=height;this.tile=tile;
            this.flipX=flipX;this.flipY=flipY;
        }
    }
    private static final class Sprite{
        final Bitmap image;final int minX,minY;
        Sprite(Bitmap image,int minX,int minY){this.image=image;this.minX=minX;this.minY=minY;}
    }
    private static final class Placement{
        final int order;final float worldX,worldY;final Sprite sprite;
        final boolean nativeVisible;
        Placement(int order,float worldX,float worldY,Sprite sprite,boolean nativeVisible){
            this.order=order;this.worldX=worldX;this.worldY=worldY;this.sprite=sprite;
            this.nativeVisible=nativeVisible;
        }
    }
    private static final class Key{
        final int resource,slot,pose,count,shape,paletteBank,paletteHash,graphicsHash;
        Key(int resource,int slot,int pose,int count,int shape,int paletteBank,
            int paletteHash,int graphicsHash){
            this.resource=resource;this.slot=slot;this.pose=pose;this.count=count;
            this.shape=shape;this.paletteBank=paletteBank;
            this.paletteHash=paletteHash;this.graphicsHash=graphicsHash;
        }
        @Override public int hashCode(){
            int hash=resource;
            hash=31*hash+slot;hash=31*hash+pose;hash=31*hash+count;
            hash=31*hash+shape;hash=31*hash+paletteBank;
            hash=31*hash+paletteHash;return 31*hash+graphicsHash;
        }
        @Override public boolean equals(Object other){
            if(!(other instanceof Key))return false;
            Key k=(Key)other;
            return resource==k.resource&&slot==k.slot&&pose==k.pose&&count==k.count
                    &&shape==k.shape&&paletteBank==k.paletteBank
                    &&paletteHash==k.paletteHash&&graphicsHash==k.graphicsHash;
        }
    }
}
