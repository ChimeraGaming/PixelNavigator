package com.chimeragaming.pixelnavigator.games.goldensun;

/** Native GBA 5-bit blend arithmetic, including independent alpha weights. */
public final class GoldenSunBlend {
    private GoldenSunBlend() {}
    public static int color(int source,int destination,int sourceLayer,int destinationLayer,boolean semi,int control,int alpha,int brightness) {
        int mode=(control>>6)&3;
        boolean first=(control&(1<<sourceLayer))!=0;
        boolean second=(control&(1<<(destinationLayer+8)))!=0;
        if(second && (semi || (mode==1 && first))) {
            int a=Math.min(16,alpha&31),b=Math.min(16,(alpha>>8)&31);
            int r=Math.min(31,((source&31)*a+(destination&31)*b)>>4);
            int g=Math.min(31,(((source>>5)&31)*a+((destination>>5)&31)*b)>>4);
            int blue=Math.min(31,(((source>>10)&31)*a+((destination>>10)&31)*b)>>4);
            return r|(g<<5)|(blue<<10);
        }
        if(first && (mode==2 || mode==3)) {
            int factor=Math.min(16,brightness&31),r=source&31,g=(source>>5)&31,b=(source>>10)&31;
            if(mode==2){r+=((31-r)*factor)>>4;g+=((31-g)*factor)>>4;b+=((31-b)*factor)>>4;}
            else{r-=(r*factor)>>4;g-=(g*factor)>>4;b-=(b*factor)>>4;}
            return r|(g<<5)|(b<<10);
        }
        return source;
    }
    public static int argb(int color) {
        int r=color&31,g=(color>>5)&31,b=(color>>10)&31;
        return 0xff000000|((r<<3|r>>2)<<16)|((g<<3|g>>2)<<8)|(b<<3|b>>2);
    }
    public static int nativeColor(int argb){return ((argb>>19)&31)|(((argb>>11)&31)<<5)|(((argb>>3)&31)<<10);}
}
