package com.chimeragaming.pixelnavigator.games.zeldaalttp;

import java.util.*;

/** Decode the game's native GBA background tiles without HUD or object sprites. */
public final class AlttpBackground {
    private static int word(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    private static int[] colors(byte[] palette){
        int[] colors=new int[256];
        for(int i=0;i<256;i++){int v=word(palette,i*2);colors[i]=0xff000000|
            (((v&31)*255/31)<<16)|((((v>>5)&31)*255/31)<<8)|(((v>>10)&31)*255/31);}
        return colors;
    }
    private static void tile(int[] pixels,int width,int x,int y,int entry,byte[] vram,int chars,int[] colors){
        int tile=chars+(entry&1023)*32;
        if(tile+32>vram.length)return;
        for(int yy=0;yy<8;yy++)for(int xx=0;xx<8;xx++){
            int sx=(entry&1024)!=0?7-xx:xx,sy=(entry&2048)!=0?7-yy:yy;
            int index=(vram[tile+sy*4+sx/2]>>(4*(sx&1)))&15;
            if(index!=0 && x+xx<width && y+yy<pixels.length/width)
                pixels[(y+yy)*width+x+xx]=colors[((entry>>12)&15)*16+index];
        }
    }
    public static int[] dungeon(byte[] vram,byte[] palette,byte[] io){
        int[] colors=colors(palette),pixels=new int[512*512];Arrays.fill(pixels,colors[0]);
        Integer[] order={2,3};
        Arrays.sort(order,(a,b)->{int pa=word(io,8+a*2)&3,pb=word(io,8+b*2)&3;return pa==pb?b-a:pb-pa;});
        for(int bg:order){
            if((word(io,0)&(1<<(8+bg)))==0)continue;
            int control=word(io,8+bg*2),base=((control>>8)&31)*2048,chars=((control>>2)&3)*16384;
            int width=(control&0x4000)!=0?512:256,height=(control&0x8000)!=0?512:256;
            for(int y=0;y<height/8;y++)for(int x=0;x<width/8;x++){
                int block=y/32*(width/256)+x/32;
                int at=(base+block*2048+((y%32)*32+x%32)*2)&65535;
                tile(pixels,512,x*8,y*8,word(vram,at),vram,chars,colors);
            }
        }return pixels;
    }
    public static int[] world(byte[] vram,byte[] palette,byte[] io,byte[] maps,int size){
        int[] colors=colors(palette),pixels=new int[size*size];Arrays.fill(pixels,colors[0]);
        int chars=((word(io,10)>>2)&3)*16384;
        for(int q=0;q<(size==512?1:4);q++)for(int y=0;y<64;y++)for(int x=0;x<64;x++){
            int block=y/32*2+x/32;
            int at=q*8192+block*2048+((y%32)*32+x%32)*2;
            tile(pixels,size,(q&1)*512+x*8,(q>>1)*512+y*8,word(maps,at),vram,chars,colors);
        }return pixels;
    }
}
