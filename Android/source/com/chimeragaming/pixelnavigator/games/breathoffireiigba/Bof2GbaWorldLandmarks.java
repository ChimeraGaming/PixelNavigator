package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Region;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashMap;
import java.util.Map;

/** ROM-native map props in the ten fixed 0x03005070 actor slots. */
final class Bof2GbaWorldLandmarks {
    private static final String ASSET="games/breath_of_fire_ii_gba/actors/world_icons.4bpp";
    private static final int RECORD_BYTES=0x7c, RECORDS=10, TILE_FIRST=832, TILE_COUNT=16;
    private static final int WORLD_POSE_BANK=0x10000;
    private final byte[] icons,poses;
    private final Paint paint=new Paint();
    private final LinkedHashMap<Key,Sprite> cache=new LinkedHashMap<Key,Sprite>(32,0.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<Key,Sprite> eldest){
            if(size()<=32)return false;
            eldest.getValue().image.recycle();
            return true;
        }
    };

    Bof2GbaWorldLandmarks(Context context,byte[] poseTable){
        byte[] loaded=null;
        try(InputStream in=GameAssetOpener.open(context.getAssets(),ASSET);
            ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[2048];int n;
            while((n=in.read(buffer))!=-1)out.write(buffer,0,n);
            loaded=out.toByteArray();
            if(loaded.length!=TILE_COUNT*32)loaded=null;
        }catch(IOException ignored){loaded=null;}
        icons=loaded;
        poses=poseTable!=null&&poseTable.length>=0x20000?poseTable:null;
        paint.setFilterBitmap(false);
        paint.setAntiAlias(false);
    }

    boolean available(){return icons!=null&&poses!=null;}
    private static int u16(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
    private static long u32(byte[] b,int at){return(b[at]&255L)|((b[at+1]&255L)<<8)|((b[at+2]&255L)<<16)|((b[at+3]&255L)<<24);}
    private static int nativeTile(int word){
        int value=(word+0x1a0)&65535;
        return(value&15)|((value&0x1f0)<<1);
    }
    private static int color(byte[] palette,int bank,int index){
        int c=u16(palette,0x200+(bank*16+index)*2);
        return 0xff000000|((c&31)*255/31<<16)|(((c>>5)&31)*255/31<<8)|((c>>10&31)*255/31);
    }
    private static int paletteHash(byte[] palette,int bank){
        int hash=0x811c9dc5;
        for(int at=0x200+bank*32;at<0x220+bank*32;at++)hash=(hash^(palette[at]&255))*0x01000193;
        return hash;
    }
    private boolean bankMatchesVram(byte[] vram){
        int offset=0x10000+TILE_FIRST*32;
        if(vram==null||vram.length<offset+icons.length)return false;
        for(int i=0;i<icons.length;i++)if(vram[offset+i]!=icons[i])return false;
        return true;
    }

    /** Draw only outside the live 240x160 viewport so OAM never duplicates. */
    @SuppressWarnings("deprecation")
    void draw(Canvas canvas,byte[] records,int globalPaletteByte,byte[] palette,byte[] vram,
              float nativeWorldLeft,float nativeWorldTop,float focusWorldX,float focusWorldY,
              float scale,float centerX,float centerY){
        if(!available()||records==null||records.length<RECORD_BYTES*RECORDS
                ||palette==null||palette.length<0x400||scale<=0||!bankMatchesVram(vram))return;
        float left=centerX+(nativeWorldLeft-focusWorldX)*scale;
        float top=centerY+(nativeWorldTop-focusWorldY)*scale;
        RectF nativeScreen=new RectF(left,top,left+240*scale,top+160*scale);
        int save=canvas.save();
        canvas.clipRect(nativeScreen,Region.Op.DIFFERENCE);
        for(int i=RECORDS-1;i>=0;i--){
            int at=i*RECORD_BYTES,flags=records[at]&255;
            if((flags&1)==0||u16(records,at+0x1e)!=0x1a0)continue;
            if((u16(records,at+0x30)&0x2300)!=0)continue; // Unverified affine/8bpp.
            int resource=records[at+2]&255,poseOffset=u16(records,at+0x28);
            // Verified world house, animated icon, and entrance marker classes.
            if(resource==0){if(poseOffset!=0x2980&&poseOffset!=0x2a00)continue;}
            else if(resource==6){if(poseOffset<0x299c||poseOffset>=0x2a00)continue;}
            else continue;
            int count=records[at+0x2e]&0x3f;
            int pose=WORLD_POSE_BANK+poseOffset;
            if(count<1||count>16||pose+count*4>poses.length)continue;
            float worldX=(u32(records,at+4)&0xffffffL)/256f;
            float worldY=(u32(records,at+8)&0xffffffL)/256f;
            if(worldX<0||worldY<0||worldX>4096||worldY>4096)continue;
            int bank=(((records[at+0x37]&0x0e)+(globalPaletteByte&255))&15)>>1;
            Key key=new Key(pose,count,bank,paletteHash(palette,bank));
            Sprite sprite=cache.get(key);
            if(sprite==null){
                sprite=makeSprite(key,palette);
                if(sprite==null)continue;
                cache.put(key,sprite);
            }
            float x=centerX+(worldX+sprite.minX-focusWorldX)*scale;
            float y=centerY+(worldY+sprite.minY-focusWorldY)*scale;
            canvas.drawBitmap(sprite.image,null,new RectF(x,y,
                    x+sprite.image.getWidth()*scale,y+sprite.image.getHeight()*scale),paint);
        }
        canvas.restoreToCount(save);
    }

    private Sprite makeSprite(Key key,byte[] palette){
        int minX=Integer.MAX_VALUE,minY=Integer.MAX_VALUE,maxX=Integer.MIN_VALUE,maxY=Integer.MIN_VALUE;
        Piece[] pieces=new Piece[key.count];
        for(int i=0;i<key.count;i++){
            int at=key.pose+i*4;
            int x=poses[at+1],y=poses[at],word=u16(poses,at+2);
            int value=(word+0x1a0)&65535,tile=nativeTile(word);
            if((value&0x200)!=0||tile<TILE_FIRST||tile>=TILE_FIRST+TILE_COUNT)return null;
            pieces[i]=new Piece(x,y,tile-TILE_FIRST,(value&0x4000)!=0,(value&0x8000)!=0);
            minX=Math.min(minX,x);minY=Math.min(minY,y);
            maxX=Math.max(maxX,x+8);maxY=Math.max(maxY,y+8);
        }
        int width=maxX-minX,height=maxY-minY;
        if(width<1||height<1||width>128||height>128)return null;
        int[] pixels=new int[width*height];boolean filled=false;
        for(int i=pieces.length-1;i>=0;i--){
            Piece piece=pieces[i];
            for(int dy=0;dy<8;dy++)for(int dx=0;dx<8;dx++){
                int sx=piece.flipX?7-dx:dx,sy=piece.flipY?7-dy:dy;
                int at=piece.tile*32+sy*4+(sx>>1);
                int colorIndex=(icons[at]>>((sx&1)*4))&15;
                if(colorIndex==0)continue;
                pixels[(piece.y-minY+dy)*width+piece.x-minX+dx]=
                        color(palette,key.bank,colorIndex);
                filled=true;
            }
        }
        if(!filled)return null;
        return new Sprite(Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888),minX,minY);
    }

    void close(){for(Sprite sprite:cache.values())sprite.image.recycle();cache.clear();}
    private static final class Piece{
        final int x,y,tile;final boolean flipX,flipY;
        Piece(int x,int y,int tile,boolean flipX,boolean flipY){
            this.x=x;this.y=y;this.tile=tile;this.flipX=flipX;this.flipY=flipY;
        }
    }
    private static final class Sprite{
        final Bitmap image;final int minX,minY;
        Sprite(Bitmap image,int minX,int minY){this.image=image;this.minX=minX;this.minY=minY;}
    }
    private static final class Key{
        final int pose,count,bank,hash;
        Key(int pose,int count,int bank,int hash){
            this.pose=pose;this.count=count;this.bank=bank;this.hash=hash;
        }
        @Override public int hashCode(){
            int h=pose;h=31*h+count;h=31*h+bank;return 31*h+hash;
        }
        @Override public boolean equals(Object other){
            if(!(other instanceof Key))return false;
            Key k=(Key)other;
            return pose==k.pose&&count==k.count&&bank==k.bank&&hash==k.hash;
        }
    }
}