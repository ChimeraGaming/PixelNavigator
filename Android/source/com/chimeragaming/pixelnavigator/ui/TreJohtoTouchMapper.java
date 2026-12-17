package com.chimeragaming.pixelnavigator.ui;

/** Maps taps on the cartridge's 240 by 160 menu frame to GBA button presses. */
public final class TreJohtoTouchMapper {
    public static final int A=1,B=2,RIGHT=16,LEFT=32,UP=64,DOWN=128;
    private static final int WIDTH=240,HEIGHT=160;
    private static final int[] NONE=new int[0];

    private TreJohtoTouchMapper() {}

    public static int[] buttons(TreJohtoNativeMenuDetector.Kind kind,int[] pixels,
                                float x,float y,int partyCount) {
        if(kind==null||pixels==null||pixels.length<WIDTH*HEIGHT||!validPoint(x,y))
            return NONE;
        switch(kind) {
            case BAG:return bag(pixels,x,y);
            case PARTY:return party(pixels,x,y,partyCount);
            case SUMMARY:return summary(pixels,x,y);
            default:return NONE;
        }
    }

    /** Index explicitly tapped in a plain Bag or Party frame, or -1. */
    public static int targetIndex(TreJohtoNativeMenuDetector.Kind kind,int[] pixels,
                                  float x,float y,int partyCount) {
        if(kind==null||pixels==null||pixels.length<WIDTH*HEIGHT
                ||!validPoint(x,y))return -1;
        if(kind==TreJohtoNativeMenuDetector.Kind.BAG) {
            if(!plainBag(pixels)||x<110||x>=238||y<16||y>=128)return -1;
            int row=((int)y-16)/16;
            return row>=0&&row<7&&hasBagText(pixels,row)&&bagCursor(pixels)>=0?row:-1;
        }
        if(kind==TreJohtoNativeMenuDetector.Kind.PARTY) {
            if(partyCount<1||partyCount>6||partyPopup(pixels))return -1;
            int slot=partySlot(x,y);
            return slot>=0&&slot<partyCount&&partyCursor(pixels,partyCount)>=0?slot:-1;
        }
        return -1;
    }

    /** Current native cursor after a fresh frame capture, or -1 if uncertain. */
    public static int currentIndex(TreJohtoNativeMenuDetector.Kind kind,int[] pixels,
                                   int partyCount) {
        if(kind==null||pixels==null||pixels.length<WIDTH*HEIGHT)return -1;
        if(kind==TreJohtoNativeMenuDetector.Kind.BAG)
            return plainBag(pixels)?bagCursor(pixels):-1;
        if(kind==TreJohtoNativeMenuDetector.Kind.PARTY)
            return partyCount>=1&&partyCount<=6&&!partyPopup(pixels)
                    ?partyCursor(pixels,partyCount):-1;
        return -1;
    }

    /** Summary tab explicitly tapped, from zero to three, or -1. */
    public static int pageTargetIndex(int[] pixels,float x,float y) {
        if(pixels==null||pixels.length<WIDTH*HEIGHT||!validPoint(x,y)
                ||pageCurrentIndex(pixels)<0
                ||x<88||x>=152||y<0||y>=16)return -1;
        return ((int)x-88)/16;
    }

    /** White tab dot in the game Summary header, or -1 if uncertain. */
    public static int pageCurrentIndex(int[] pixels) {
        if(pixels==null||pixels.length<WIDTH*HEIGHT)return -1;
        int found=-1;
        for(int page=0;page<4;page++) {
            int center=94+page*16,color=pixel(pixels,center,7);
            boolean white=(color>>16&255)>=235&&(color>>8&255)>=235
                    &&(color&255)>=235;
            if(white) {
                if(found!=-1)return -1;
                found=page;
            }
        }
        return found;
    }

    /** Explicit native popup choice, or -1 if the layout or tap is uncertain. */
    public static int popupTargetIndex(TreJohtoNativeMenuDetector.Kind kind,int[] pixels,
                                       float x,float y,int partyCount) {
        if(!validPoint(x,y)||popupCurrentIndex(kind,pixels,partyCount)<0)return -1;
        if(kind==TreJohtoNativeMenuDetector.Kind.BAG) {
            int column=x>=126&&x<176?0:x>=181&&x<237?1:-1;
            int row=y>=118&&y<136?0:y>=137&&y<153?1:-1;
            return column<0||row<0?-1:row*2+column;
        }
        if(kind==TreJohtoNativeMenuDetector.Kind.PARTY) {
            if(x<158||x>=238)return -1;
            return y>=102&&y<119?0:y>=120&&y<136?1:
                    y>=136&&y<154?2:-1;
        }
        return -1;
    }

    /** Native popup cursor from a fresh frame, or -1. */
    public static int popupCurrentIndex(TreJohtoNativeMenuDetector.Kind kind,int[] pixels,
                                        int partyCount) {
        if(kind==null||pixels==null||pixels.length<WIDTH*HEIGHT)return -1;
        if(kind==TreJohtoNativeMenuDetector.Kind.BAG&&fourChoiceBagPopup(pixels)) {
            int[] xs={121,177,121,177},ys={123,123,139,139};
            return uniqueTriangle(pixels,xs,ys);
        }
        if(kind==TreJohtoNativeMenuDetector.Kind.PARTY&&partyCount==1
                &&threeChoicePartyPopup(pixels))
            return uniqueTriangle(pixels,new int[]{153,153,153},
                    new int[]{107,123,139});
        return -1;
    }

    /** One native input toward an explicitly tapped popup choice. */
    public static int popupButtonToward(TreJohtoNativeMenuDetector.Kind kind,
                                        int current,int target) {
        if(kind==TreJohtoNativeMenuDetector.Kind.BAG) {
            if(current<0||current>3||target<0||target>3)return 0;
            if(target==3)return B;
            if(current==target)return A;
            if((current&1)!=(target&1))return (target&1)==1?RIGHT:LEFT;
            return target>current?DOWN:UP;
        }
        if(kind==TreJohtoNativeMenuDetector.Kind.PARTY) {
            if(current<0||current>2||target<0||target>2)return 0;
            if(target==2)return B;
            return current==target?A:target>current?DOWN:UP;
        }
        return 0;
    }

    private static int uniqueTriangle(int[] pixels,int[] xs,int[] ys) {
        int found=-1;
        for(int index=0;index<xs.length;index++)if(grayTriangle(pixels,xs[index],ys[index])) {
            if(found!=-1)return -1;
            found=index;
        }
        return found;
    }

    private static boolean grayTriangle(int[] pixels,int startX,int startY) {
        int errors=0;
        for(int dy=0;dy<9;dy++) {
            int width=5-Math.abs(4-dy);
            for(int dx=0;dx<5;dx++)
                if(grayInk(pixel(pixels,startX+dx,startY+dy))!=(dx<width))errors++;
        }
        return errors<=2;
    }

    private static int[] bag(int[] pixels,float x,float y) {
        boolean plain=plainBag(pixels);
        if(x>=4&&x<36&&y>=70&&y<98&&backArrow(pixels))return new int[]{B};
        if(fourChoiceBagPopup(pixels)) {
            int target=popupTargetIndex(TreJohtoNativeMenuDetector.Kind.BAG,
                    pixels,x,y,0);
            int current=popupCurrentIndex(TreJohtoNativeMenuDetector.Kind.BAG,pixels,0);
            int button=popupButtonToward(TreJohtoNativeMenuDetector.Kind.BAG,current,target);
            return button==A||button==B?new int[]{button}:NONE;
        }
        // Other context overlays can reinterpret every direction and A.
        if(!plain)return NONE;
        if(y<29&&x>=8&&x<32)return new int[]{LEFT};
        if(y<29&&x>=92&&x<108)return new int[]{RIGHT};
        int target=targetIndex(TreJohtoNativeMenuDetector.Kind.BAG,pixels,x,y,0);
        int current=currentIndex(TreJohtoNativeMenuDetector.Kind.BAG,pixels,0);
        if(target<0||current<0)return NONE;
        return current==target?new int[]{A}:NONE;
    }

    private static boolean fourChoiceBagPopup(int[] pixels) {
        return pixel(pixels,115,115)==0xff736a83
                &&pixel(pixels,155,120)==0xffffffff
                &&pixel(pixels,220,135)==0xffffffff
                &&darkText(pixels,181,123,220,132)>20
                &&darkText(pixels,181,139,225,148)>20;
    }

    private static int darkText(int[] pixels,int x1,int y1,int x2,int y2) {
        int count=0;
        for(int y=y1;y<y2;y++)for(int x=x1;x<x2;x++)
            if(grayInk(pixel(pixels,x,y)))count++;
        return count;
    }

    private static boolean plainBag(int[] pixels) {
        return pixel(pixels,112,116)==0xffffffcd
                &&pixel(pixels,200,132)==0xffffffcd
                &&pixel(pixels,200,145)==0xffffe68b;
    }

    private static boolean backArrow(int[] pixels) {
        return pixel(pixels,18,80)==0xffcdcdde&&pixel(pixels,28,88)==0xff83839c;
    }

    /** The native black cursor occupies x113-117 and rows y20-28 plus 16 per entry. */
    static int bagCursor(int[] pixels) {
        if(pixels==null||pixels.length<WIDTH*HEIGHT)return -1;
        int found=-1;
        for(int row=0;row<7;row++) {
            int errors=0,start=20+row*16;
            for(int dy=0;dy<9;dy++) {
                int width=5-Math.abs(4-dy);
                for(int dx=0;dx<5;dx++)
                    if(dark(pixel(pixels,113+dx,start+dy))!=(dx<width))errors++;
            }
            if(errors<=2) {
                if(found!=-1)return -1;
                found=row;
            }
        }
        return found;
    }

    private static boolean hasBagText(int[] pixels,int row) {
        int dark=0,start=20+row*16;
        for(int y=start;y<start+9;y++)for(int x=120;x<195;x++)
            if(dark(pixel(pixels,x,y)))dark++;
        return dark>=5;
    }

    private static int[] party(int[] pixels,float x,float y,int partyCount) {
        if(partyCount<1||partyCount>6)return NONE;
        if(partyPopup(pixels)) {
            if(partyCount==1&&threeChoicePartyPopup(pixels)) {
                int target=popupTargetIndex(TreJohtoNativeMenuDetector.Kind.PARTY,
                        pixels,x,y,partyCount);
                int current=popupCurrentIndex(TreJohtoNativeMenuDetector.Kind.PARTY,
                        pixels,partyCount);
                int button=popupButtonToward(TreJohtoNativeMenuDetector.Kind.PARTY,
                        current,target);
                return button==A||button==B?new int[]{button}:NONE;
            }
            return NONE;
        }
        if(x>=183&&y>=135)return new int[]{B};
        int target=targetIndex(TreJohtoNativeMenuDetector.Kind.PARTY,
                pixels,x,y,partyCount);
        int current=currentIndex(TreJohtoNativeMenuDetector.Kind.PARTY,pixels,partyCount);
        if(target<0||current<0)return NONE;
        return current==target?new int[]{A}:NONE;
    }

    private static boolean threeChoicePartyPopup(int[] pixels) {
        return pixel(pixels,147,99)==0xff736a83
                &&pixel(pixels,200,120)==0xffffffff
                &&darkText(pixels,161,107,209,116)>20
                &&darkText(pixels,161,123,209,132)>20
                &&darkText(pixels,161,139,209,148)>20;
    }

    private static boolean partyPopup(int[] pixels) {
        int light=0,total=0;
        for(int y=104;y<130;y++)for(int x=152;x<233;x++) {
            int color=pixel(pixels,x,y);
            if((color>>16&255)>=235&&(color>>8&255)>=235&&(color&255)>=235)light++;
            total++;
        }
        return light*5>total*3;
    }

    private static int partySlot(float x,float y) {
        if(x>=8&&x<86&&y>=25&&y<76)return 0;
        if(x<97||x>=238||y<9)return -1;
        int slot=1+((int)y-9)/25;
        if(slot>5||y>=9+(slot-1)*25+23)return -1;
        return slot;
    }

    /** A selected party card has an orange perimeter; empty cards are teal. */
    static int partyCursor(int[] pixels,int partyCount) {
        if(pixels==null||pixels.length<WIDTH*HEIGHT||partyCount<1||partyCount>6)return -1;
        int found=-1,best=30;
        for(int slot=0;slot<partyCount;slot++) {
            int x1=slot==0?8:97,y1=slot==0?26:9+(slot-1)*25;
            int x2=slot==0?86:238,y2=slot==0?75:y1+23;
            int score=0;
            for(int y=y1;y<y2;y++)for(int x=x1;x<x2;x++) {
                if(x>=x1+2&&x<x2-2&&y>=y1+2&&y<y2-2)continue;
                if(orange(pixel(pixels,x,y)))score++;
            }
            if(score>best){best=score;found=slot;}
        }
        return found;
    }

    private static int[] summary(int[] pixels,float x,float y) {
        if(x>=202&&y<16)return new int[]{B};
        int target=pageTargetIndex(pixels,x,y),current=pageCurrentIndex(pixels);
        if(target<0||current<0)return NONE;
        if(target==current+1)return new int[]{RIGHT};
        if(target==current-1)return new int[]{LEFT};
        return NONE;
    }

    private static int pixel(int[] pixels,int x,int y){return pixels[y*WIDTH+x];}
    private static boolean validPoint(float x,float y) {
        return !Float.isNaN(x)&&!Float.isNaN(y)&&x>=0&&x<WIDTH&&y>=0&&y<HEIGHT;
    }
    private static boolean dark(int color){return ((color>>16)&255)<80&&((color>>8)&255)<80&&(color&255)<80;}
    private static boolean grayInk(int color){return ((color>>16)&255)<150&&((color>>8)&255)<150&&(color&255)<150;}
    private static boolean orange(int color){
        int red=color>>16&255,green=color>>8&255,blue=color&255;
        return red>170&&green>50&&green<190&&blue<140&&red>green+35;
    }
}
