package com.chimeragaming.pixelnavigator.games.goldensun;

/** Native 8-bit battle backdrop stored as 32 tiles per row in GBA VRAM. */
public final class GoldenSunArena {
    public static final int WIDTH=240,HEIGHT=112;
    private GoldenSunArena(){}
    public static int[] pixels(byte[] tiles,byte[] palette) {
        if(tiles==null || tiles.length<0x8000 || palette==null || palette.length<0x200)return null;
        int[] colors=new int[256],pixels=new int[WIDTH*HEIGHT];
        for(int i=0;i<256;i++)colors[i]=GoldenSunBlend.argb(GoldenSunState.half(palette,i*2));
        for(int y=0;y<HEIGHT;y++)for(int x=0;x<WIDTH;x++) {
            int offset=((y>>3)*32+(x>>3))*64+((y&7)<<3)+(x&7);
            pixels[y*WIDTH+x]=colors[tiles[offset]&255];
        }
        return pixels;
    }
}
