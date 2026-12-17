package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.Color;

/** Preserve enclosed white details when clearing a portrait backdrop. */
public final class SpriteBackground {
    public static Bitmap clear(Bitmap source){
        if(source==null)return null;
        int width=source.getWidth(),height=source.getHeight();
        int[] pixels=new int[width*height];source.getPixels(pixels,0,width,0,0,width,height);
        int[] queue=new int[pixels.length];boolean[] visited=new boolean[pixels.length];int count=0;
        for(int y=0;y<height;y++)for(int x=0;x<width;x++)if(x==0||y==0||x==width-1||y==height-1){int at=y*width+x;if(background(pixels[at])){visited[at]=true;queue[count++]=at;}}
        boolean changed=false;
        for(int head=0;head<count;head++){
            int at=queue[head];if(pixels[at]!=0){pixels[at]=0;changed=true;}
            int x=at%width,y=at/width;
            for(int direction=0;direction<4;direction++){
                int next=direction==0?at-1:direction==1?at+1:direction==2?at-width:at+width;
                if(direction==0&&x==0||direction==1&&x==width-1||direction==2&&y==0||direction==3&&y==height-1)continue;
                if(!visited[next]&&background(pixels[next])){visited[next]=true;queue[count++]=next;}
            }
        }
        return changed?Bitmap.createBitmap(pixels,width,height,Bitmap.Config.ARGB_8888):source;
    }
    private static boolean background(int color){return Color.alpha(color)==0||(color&0xffffff)==0xffffff;}
}
