package com.chimeragaming.pixelnavigator.games.breathoffiregba;

/** Draw arena tiles using the running game's tile selection and animation. */
public final class Bof1GbaBattle {
    private Bof1GbaBattle(){}
    public static Bof1GbaMap.Raster arena(Bof1GbaState.Snapshot state){
        int control=Bof1GbaState.half(state.io,12),wide=(control&16384)!=0?512:256,high=(control&32768)!=0?512:256;
        int scrollX=Bof1GbaState.half(state.io,24),scrollY=Bof1GbaState.half(state.io,26);
        int[] colors=Bof1GbaMap.colors(state.palette),pixels=new int[240*160];
        for(int y=0;y<160;y++)for(int x=0;x<240;x++){
            int px=(x+scrollX)%wide,py=(y+scrollY)%high;
            int block=px/256+(py/256)*(wide/256);
            int word=Bof1GbaState.half(state.vram,((control>>8)&31)*2048+block*2048+((py/8%32)*32+px/8%32)*2);
            int tx=px&7,ty=py&7;if((word&1024)!=0)tx=7-tx;if((word&2048)!=0)ty=7-ty;
            int tile=word&1023,base=((control>>2)&3)*16384,value;
            if((control&128)!=0)value=state.vram[(base+tile*64+ty*8+tx)&65535]&255;
            else value=((state.vram[(base+tile*32+ty*4+tx/2)&65535]&255)>>((tx&1)*4))&15;
            pixels[y*240+x]=colors[value==0?0:(control&128)!=0?value:((word>>12)&15)*16+value];
        }
        return new Bof1GbaMap.Raster(new Bof1GbaMap.Bounds(state.cameraX,state.cameraY,240,160),240,160,pixels,new int[pixels.length]);
    }
}
