package com.chimeragaming.pixelnavigator.games.kingdomheartscom;

import android.graphics.Bitmap;
import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import java.util.*;
import kotlin.Pair;

/** Original fixed field descriptors and native GBA text-background pages. */
public final class KingdomHeartsComFixedField {
    private static final long[] DESCRIPTORS={0x09856c90L,0x09856d34L,0x09856de4L,0x09856e88L,0x09856f14L,0x09856f64L};
    private KingdomHeartsComFixedField() {}
    private static int half(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8);}
    private static long word(byte[] b,int at){return (half(b,at)&65535L)|((long)half(b,at+2)<<16);}
    private static float fixed(byte[] b,int at){return (int)word(b,at)/256f;}
    public static int select(int room,boolean riku,int floor){
        if(room<252||room>254)return -1;
        if(riku&&room==253)return 2;
        if(riku&&room==254)return floor==0?5:1;
        if(room==253)return floor==12?3:2;
        if(room==254)return floor==0?0:1;
        return 4;
    }
    public static boolean isKey(KingdomHeartsComRoomKey key){
        if(key==null||key.getRoomId()<252||key.getRoomId()>254)return false;
        for(long descriptor:DESCRIPTORS)if(key.getRoomDefinitionAddress()==descriptor)return true;
        return false;
    }
    public static KingdomHeartsComLiveState readState(RetroArchMemoryClient client,byte[] actor,byte[] generated,long flags){
        if(actor==null||actor.length<116||generated==null||generated.length<8||(flags&0x80000000L)==0)return null;
        byte[] story=client.read(0x02039bb0L,16);if(story==null||story.length<16)return null;
        int room=generated[6]&255,world=generated[4]&255,index=select(room,(word(story,8)&8)!=0,story[14]);
        if(index<0||world>=14)return null;
        long descriptor=DESCRIPTORS[index];byte[] data=client.read(descriptor,38);if(data==null||data.length<38)return null;
        int w=data[36]&255,h=data[37]&255;if(w<1||w>4||h<1||h>4)return null;
        float x=fixed(actor,24),y=fixed(actor,28),z=fixed(actor,32),cx=fixed(actor,0),cy=fixed(actor,4);
        if(!Float.isFinite(x)||!Float.isFinite(y)||!Float.isFinite(z)||x-cx< -64||x-cx>304||y+z-cy< -64||y+z-cy>224)return null;
        KingdomHeartsComRoomKey key=new KingdomHeartsComRoomKey(world,generated[5]&255,room,half(generated,2),0,descriptor,w*8,h*8);
        return new KingdomHeartsComLiveState(key,x,y,z,cx,cy,actor[44]&255,((word(actor,112)&0x3000)|(flags&0x2084))!=0);
    }
    private static byte[] read(RetroArchMemoryClient client,long at,int length,Map<Long,byte[]> cache){
        byte[] found=cache.get(at);if(found!=null&&found.length==length)return found;
        if(at<0x08000000L||length<0||at+length>0x0a000000L)return null;
        List<Pair<Long,Integer>> requests=new ArrayList<>();for(int offset=0;offset<length;offset+=1024)requests.add(new Pair<>(at+offset,Math.min(1024,length-offset)));
        Map<Long,byte[]> parts=client.readBatch(requests,500);if(parts==null)return null;byte[] out=new byte[length];
        for(int offset=0;offset<length;offset+=1024){int count=Math.min(1024,length-offset);byte[] part=parts.get(at+offset);if(part==null||part.length<count)return null;System.arraycopy(part,0,out,offset,count);}
        cache.put(at,out);return out;
    }
    public static KingdomHeartsComRenderedRoom render(RetroArchMemoryClient client,KingdomHeartsComRoomKey key){
        if(!isKey(key))return null;Map<Long,byte[]> cache=new HashMap<>();byte[] d=read(client,key.getRoomDefinitionAddress(),38,cache);if(d==null)return null;
        int columns=d[36]&255,rows=d[37]&255;if(columns<1||columns>4||rows<1||rows>4)return null;
        int width=columns*256,height=rows*256,paletteBytes=half(d,4);if(paletteBytes<32||paletteBytes>512||(paletteBytes&1)!=0)return null;
        byte[] p=read(client,word(d,0),paletteBytes,cache);if(p==null)return null;int[] palette=new int[paletteBytes/2];
        for(int i=0;i<palette.length;i++){int color=half(p,i*2);palette[i]=0xff000000|((color&31)<<19)|(((color>>5)&31)<<11)|(((color>>10)&31)<<3);}
        int background=palette[0];int[] pixels=new int[width*height];Arrays.fill(pixels,background);
        for(int layer=0;layer<3;layer++){
            long root=word(d,24+layer*4),graphics=word(d,layer==2?16:8);int size=half(d,layer==2?20:12);if(root==0||graphics==0||size==0)continue;
            if(size>32768)return null;byte[] tiles=read(client,graphics,size,cache),roots=read(client,root,columns*rows*4,cache);if(tiles==null||roots==null)return null;
            for(int py=0;py<rows;py++)for(int px=0;px<columns;px++){
                long page=word(roots,(py*columns+px)*4);if(page==0)continue;byte[] map=read(client,page,2048,cache);if(map==null)return null;
                for(int ty=0;ty<32;ty++)for(int tx=0;tx<32;tx++){
                    int entry=half(map,(ty*32+tx)*2),tile=entry&1023,bank=(entry>>>12)*16;if(tile*32+31>=tiles.length)return null;
                    for(int iy=0;iy<8;iy++)for(int ix=0;ix<8;ix++){
                        int sx=(entry&1024)!=0?7-ix:ix,sy=(entry&2048)!=0?7-iy:iy,index=((tiles[tile*32+sy*4+sx/2]&255)>>>((sx&1)*4))&15;
                        if(index!=0){if(bank+index>=palette.length)return null;pixels[(py*256+ty*8+iy)*width+px*256+tx*8+ix]=palette[bank+index];}
                    }
                }
            }
        }
        int outside=pixels[0];boolean trim=pixels[width-1]==outside&&pixels[(height-1)*width]==outside&&pixels[pixels.length-1]==outside;
        int left=width,top=height,right=-1,bottom=-1;for(int y=0;y<height;y++)for(int x=0;x<width;x++)if(!trim||pixels[y*width+x]!=outside){left=Math.min(left,x);right=Math.max(right,x);top=Math.min(top,y);bottom=Math.max(bottom,y);}
        if(right<left||bottom<top)return null;int w=right-left+1,h=bottom-top+1;Bitmap bitmap=Bitmap.createBitmap(pixels,top*width+left,width,w,h,Bitmap.Config.ARGB_8888);
        return new KingdomHeartsComRenderedRoom(key,bitmap,left,top);
    }
}
