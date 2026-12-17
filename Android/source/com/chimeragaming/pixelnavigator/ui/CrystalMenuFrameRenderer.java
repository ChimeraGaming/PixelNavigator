package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.Color;
import java.util.Map;

/** Decodes the game's two-bit menu tiles and sprite attributes. */
public final class CrystalMenuFrameRenderer {
    private CrystalMenuFrameRenderer(){}
    public static int color(int word,Map<Integer,Integer> measured){
        word&=32767;Integer exact=measured.get(word);if(exact!=null)return exact;
        double r=Math.pow((word&31)/31.0,1.7),g=Math.pow(((word>>5)&31)/31.0,1.7),b=Math.pow(((word>>10)&31)/31.0,1.7);
        return Color.rgb(channel(.94*(.82*r+.24*g-.06*b)),channel(.94*(.125*r+.665*g+.21*b)),channel(.94*(.195*r+.075*g+.73*b)));
    }
    private static int channel(double linear){return Math.max(0,Math.min(255,(int)Math.round(255*Math.pow(Math.max(0,linear),1/2.2))));}
    private static int shade(byte[] bank,int at,int x,int y){return ((bank[at+y*2]>>(7-x))&1)|(((bank[at+y*2+1]>>(7-x))&1)<<1);}
    public static Bitmap render(CrystalNativeInput.Frame frame,Map<Integer,Integer> measured){
        int[] colors=new int[64];for(int i=0;i<64;i++)colors[i]=color((frame.palettes[i*2]&255)|((frame.palettes[i*2+1]&255)<<8),measured);
        int[] pixels=new int[160*144],shades=new int[pixels.length];boolean[] priority=new boolean[pixels.length];
        for(int cell=0;cell<360;cell++){
            int code=frame.tiles[cell]&255,attr=frame.attributes[cell]&255;
            int at=(frame.lcdc&16)!=0?code*16:4096+(byte)code*16;byte[] bank=(attr&8)!=0?frame.vram1:frame.vram;
            for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                int index=(cell/20*8+y)*160+cell%20*8+x,value=shade(bank,at,(attr&32)!=0?7-x:x,(attr&64)!=0?7-y:y);
                pixels[index]=colors[(attr&7)*4+value];shades[index]=value;priority[index]=(attr&128)!=0;
            }
        }
        if((frame.lcdc&2)!=0){
            int height=(frame.lcdc&4)!=0?16:8;boolean[] occupied=new boolean[pixels.length];int[] rowCount=new int[144];
            for(int sprite=0;sprite<40;sprite++){
                int y=(frame.objects[sprite*4]&255)-16,x=(frame.objects[sprite*4+1]&255)-8,code=frame.objects[sprite*4+2]&255,attr=frame.objects[sprite*4+3]&255;
                if(height==16)code&=254;
                byte[] bank=(attr&8)!=0?frame.vram1:frame.vram;
                for(int py=0;py<height;py++){
                    int sy=y+py;if(sy<0||sy>=144||x<=-8||x>=160||rowCount[sy]++>=10)continue;
                    int yy=(attr&64)!=0?height-1-py:py,at=(code+yy/8)*16;
                    for(int px=0;px<8;px++){
                        int sx=x+px;if(sx<0||sx>=160)continue;int value=shade(bank,at,(attr&32)!=0?7-px:px,yy%8),index=sy*160+sx;
                        if(value==0||occupied[index])continue;occupied[index]=true;
                        if((frame.lcdc&1)!=0&&shades[index]!=0&&(priority[index]||(attr&128)!=0))continue;
                        pixels[index]=colors[32+(attr&7)*4+value];
                    }
                }
            }
        }
        return Bitmap.createBitmap(pixels,160,144,Bitmap.Config.ARGB_8888);
    }
}
