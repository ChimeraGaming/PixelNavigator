package com.chimeragaming.pixelnavigator.games.breathoffireiigba;

/** Decodes tiled backgrounds and objects from one GBA memory capture. */
public final class Bof2GbaNativeFrame {
    public static final int WIDTH=240,HEIGHT=160;
    private static final int PIXELS=WIDTH*HEIGHT;
    private static final int[][] SIZES={
            {8,8,16,16,32,32,64,64},
            {16,8,32,8,32,16,64,32},
            {8,16,8,32,16,32,32,64}
    };
    private static final int[] DIALOGUE_X={16,80,144,208,8,72,136,200};
    private static final int[] DIALOGUE_TILE={528,536,784,792,16,17,17,22};
    private static final int[] PORTRAIT_X={218,210,218,210,210,210,218,226};
    private static final int[] PORTRAIT_Y={64,72,72,80,88,104,120,120};
    private static final int[] PORTRAIT_SHAPE={0,0,0,0,1,1,0,0};
    private static final int[] PORTRAIT_SIZE={0,0,1,0,2,2,0,0};

    public final int[] background=new int[PIXELS];
    public final int[] objects=new int[PIXELS];
    public final int[] foreground=new int[PIXELS];
    public final int[] composite=new int[PIXELS];
    public final int[] objSlots=new int[PIXELS];
    public final int[] bgLayers=new int[PIXELS];
    private final int[] objPriorities=new int[PIXELS];

    private Bof2GbaNativeFrame() {}

    /** Returns null during dark transitions with too few lit background pixels. */
    public Boolean monochrome(){
        int seen=0,colored=0;
        for(int i=0;i<background.length;i+=4){
            int value=background[i],r=value>>16&255,g=value>>8&255,b=value&255;
            if(r+g+b<24)continue;
            seen++;
            if(Math.abs(r-g)+Math.abs(g-b)>18)colored++;
        }
        return seen<256?null:colored*50<seen;
    }

    public static Bof2GbaNativeFrame decode(byte[] io,byte[] palette,byte[] vram,byte[] oam) {
        return decode(io,palette,vram,oam,true);
    }

    /** Atlas path: retain terrain occlusion for actors, but omit weather/background overlays. */
    public static Bof2GbaNativeFrame decodeActors(byte[] io,byte[] palette,byte[] vram,byte[] oam) {
        return decode(io,palette,vram,oam,false);
    }

    /** Fishing uses a fixed full-screen scene; BG2/BG3 contain its menu. */
    public static Bof2GbaNativeFrame decodeFishingScene(byte[] io,byte[] palette,
                                                        byte[] vram,byte[] oam) {
        if(io==null||io.length<2)return null;
        byte[] sceneIo=io.clone();
        sceneIo[1]=(byte)(sceneIo[1]&~0x0c);
        return decode(sceneIo,palette,vram,oam,true);
    }

    /** Draw the game's active BG2 battle arena without its command windows or sprites. */
    public static int[] decodeBattleArena(byte[] io,byte[] palette,byte[] vram,byte[] oam){
        if(io==null||io.length<0x60)return null;
        byte[] arenaIo=io.clone();
        int display=half(arenaIo,0);
        display=(display&~0x1f00)|0x0400;
        arenaIo[0]=(byte)display;arenaIo[1]=(byte)(display>>8);
        Bof2GbaNativeFrame frame=decode(arenaIo,palette,vram,oam,true);
        return frame==null?null:frame.background;
    }

    /** Live battle actors; the upper OBJ palettes belong to command windows. */
    public static int[] decodeBattleActors(byte[] io,byte[] palette,byte[] vram,byte[] oam){
        if(io==null||io.length<0x60||oam==null||oam.length<0x400)return null;
        byte[] actorIo=io.clone(),actorOam=oam.clone();
        int display=half(actorIo,0);
        display=(display&~0x0b00)|0x1400;
        actorIo[0]=(byte)display;actorIo[1]=(byte)(display>>8);
        for(int slot=0;slot<128;slot++){
            int at=slot*8,paletteBank=(half(actorOam,at+4)>>12)&15;
            if(paletteBank>=8)actorOam[at+1]|=2;
        }
        Bof2GbaNativeFrame frame=decodeActors(actorIo,palette,vram,actorOam);
        return frame==null?null:frame.objects;
    }

    private static Bof2GbaNativeFrame decode(byte[] io,byte[] palette,byte[] vram,byte[] oam,
                                             boolean includeEffects) {
        if(io==null||io.length<0x60||palette==null||palette.length<0x400
                ||vram==null||vram.length<0x18000||oam==null||oam.length<0x400)return null;
        int display=half(io,0);
        if((display&7)!=0||(display&0x80)!=0)return null;
        Bof2GbaNativeFrame result=new Bof2GbaNativeFrame();
        int[] colors=new int[512];
        for(int i=0;i<colors.length;i++){
            int c=half(palette,i*2);
            colors[i]=0xff000000|((c&31)*255/31<<16)|(((c>>5)&31)*255/31<<8)|((c>>10&31)*255/31);
        }
        int[] priorities=new int[PIXELS];
        for(int i=0;i<PIXELS;i++){
            result.background[i]=colors[0];result.bgLayers[i]=-1;priorities[i]=4;result.objSlots[i]=-1;
        }
        for(int layer=3;layer>=2;layer--)if((display&(0x100<<layer))!=0)
            drawBackground(result,priorities,colors,io,vram,layer);
        int[] terrainPriorities=priorities;
        System.arraycopy(result.background,0,result.composite,0,PIXELS);
        if(!includeEffects){
            if((display&0x1000)!=0)drawObjects(result,terrainPriorities,colors,display,vram,oam,
                    dialogueStart(oam));
            for(int i=0;i<PIXELS;i++)if(result.objects[i]!=0)
                result.composite[i]=result.objects[i];
            return result;
        }
        terrainPriorities=priorities.clone();
        int[] terrainLayers=result.bgLayers.clone();
        for(int layer=1;layer>=0;layer--)if((display&(0x100<<layer))!=0)
            drawBackground(result,priorities,colors,io,vram,layer);
        if((display&0x1000)!=0)drawObjects(result,terrainPriorities,colors,display,vram,oam,-2);
        int blendControl=half(io,0x50),alpha=half(io,0x52);
        int effect=(blendControl>>6)&3,eva=Math.min(16,alpha&31);
        for(int i=0;i<PIXELS;i++){
            int layer=result.bgLayers[i];
            boolean foregroundAboveObject=layer>=0&&layer<=1
                    &&result.objPriorities[i]>priorities[i];
            if(foregroundAboveObject){
                int color=result.background[i];
                if(effect==1&&(blendControl&(1<<layer))!=0){
                    boolean objBelow=result.objects[i]!=0;
                    int belowLayer=terrainLayers[i];
                    boolean secondTarget=objBelow?(blendControl&0x1000)!=0
                            :belowLayer>=0&&(blendControl&(1<<(8+belowLayer)))!=0;
                    if(secondTarget)color=(color&0x00ffffff)|(((eva*255+8)/16)<<24);
                }
                result.foreground[i]=color;
            }
            int underneath=result.objects[i]!=0?result.objects[i]:result.composite[i];
            result.composite[i]=result.foreground[i]!=0
                    ?over(result.foreground[i],underneath):underneath;
        }
        return result;
    }

    private static int over(int foreground,int background){
        int a=foreground>>>24;
        if(a==255)return foreground;
        int b=255-a;
        int r=(((foreground>>16&255)*a+(background>>16&255)*b+127)/255);
        int g=(((foreground>>8&255)*a+(background>>8&255)*b+127)/255);
        int blue=((foreground&255)*a+(background&255)*b+127)/255;
        return 0xff000000|(r<<16)|(g<<8)|blue;
    }

    private static void drawBackground(Bof2GbaNativeFrame frame,int[] priority,int[] colors,byte[] io,byte[] vram,int layer){
        int control=half(io,8+layer*2),rank=control&3;
        int charBase=((control>>2)&3)*0x4000,screenBase=((control>>8)&31)*0x800;
        boolean color256=(control&0x80)!=0;
        int size=(control>>14)&3,width=(size&1)!=0?512:256,height=(size&2)!=0?512:256;
        int scrollX=half(io,0x10+layer*4)&511,scrollY=half(io,0x12+layer*4)&511;
        for(int y=0;y<HEIGHT;y++){
            int my=(y+scrollY)&(height-1),blockY=my>>8,tileY=(my>>3)&31,py=my&7;
            for(int x=0;x<WIDTH;x++){
                int mx=(x+scrollX)&(width-1),blockX=mx>>8,tileX=(mx>>3)&31;
                int block=(blockY*(width>>8)+blockX)*0x800;
                int at=screenBase+block+(tileY*32+tileX)*2;
                if(at+1>=0x10000)continue;
                int entry=half(vram,at),sx=(entry&0x400)!=0?7-(mx&7):mx&7;
                int sy=(entry&0x800)!=0?7-py:py;
                int tile=entry&1023,number;
                if(color256){int pixelAt=charBase+tile*64+sy*8+sx;number=pixelAt<0x10000?vram[pixelAt]&255:0;}
                else{int pixelAt=charBase+tile*32+sy*4+(sx>>1);number=pixelAt<0x10000?(vram[pixelAt]>>((sx&1)*4))&15:0;}
                if(number==0)continue;
                int pos=y*WIDTH+x;
                if(rank>priority[pos])continue;
                frame.background[pos]=colors[color256?number:((entry>>12)&15)*16+number];
                frame.bgLayers[pos]=layer;priority[pos]=rank;
            }
        }
    }

    /** The game moves the eight message-panel sprites after active actors. */
    private static int dialogueStart(byte[] oam){
        for(int first=0;first<=120;first++){
            boolean matches=true;
            for(int slot=0;slot<8;slot++){
                int at=(first+slot)*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4);
                if((a0&0x100)!=0||(a0&0x200)!=0
                        ||((a0>>14)&3)!=(slot==3||slot==7?2:0)
                        ||((a1>>14)&3)!=3||(a1&511)!=DIALOGUE_X[slot]
                        ||(a0&255)!=(slot<4?104:96)||(a2&1023)!=DIALOGUE_TILE[slot]
                        ||((a2>>10)&3)!=0||((a2>>12)&15)!=8){
                    matches=false;break;
                }
            }
            if(matches)return first;
        }
        return -1;
    }

    /** The panel slides in a piece at a time, so its Y position is not fixed yet. */
    private static boolean dialoguePanelPiece(int a0,int a1,int a2){
        if((a0&0x300)!=0||((a1>>14)&3)!=3
                ||((a2>>10)&3)!=0||((a2>>12)&15)!=8)return false;
        for(int index=0;index<8;index++)
            if(((a0>>14)&3)==(index==3||index==7?2:0)
                    &&(a1&511)==DIALOGUE_X[index]
                    &&(a2&1023)==DIALOGUE_TILE[index])return true;
        return false;
    }

    /** Some messages place an eight-piece portrait immediately before the panel. */
    private static int portraitStart(byte[] oam,int panelFirst){
        if(panelFirst<8)return -1;
        int first=panelFirst-8,bank=-1;
        for(int slot=0;slot<8;slot++){
            int at=(first+slot)*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4);
            int currentBank=(a2>>12)&15;
            if((a0&0x300)!=0||((a0>>14)&3)!=PORTRAIT_SHAPE[slot]
                    ||(a0&255)!=PORTRAIT_Y[slot]
                    ||((a1>>14)&3)!=PORTRAIT_SIZE[slot]
                    ||(a1&511)!=PORTRAIT_X[slot]
                    ||(a2>>10&3)!=0||bank>=0&&bank!=currentBank)return -1;
            bank=currentBank;
        }
        return first;
    }

    private static void drawObjects(Bof2GbaNativeFrame frame,int[] bgPriority,int[] colors,
                                    int display,byte[] vram,byte[] oam,int dialogueFirst){
        int[] objPriority=frame.objPriorities;
        for(int i=0;i<PIXELS;i++)objPriority[i]=4;
        boolean mapping1d=(display&0x40)!=0;
        int portraitFirst=dialogueFirst<0?-1:portraitStart(oam,dialogueFirst);
        for(int slot=127;slot>=0;slot--){
            if(dialogueFirst>=0&&slot>=dialogueFirst&&slot<dialogueFirst+8)continue;
            if(portraitFirst>=0&&slot>=portraitFirst&&slot<portraitFirst+8)continue;
            int offset=slot*8,a0=half(oam,offset),a1=half(oam,offset+2),a2=half(oam,offset+4);
            // Palette 8 is reserved for the message window. Its pieces can use
            // different tiles and positions on the first animation frame.
            if(dialogueFirst!=-2&&((a2>>12)&15)==8)continue;
            if(dialogueFirst!=-2&&dialoguePanelPiece(a0,a1,a2))continue;
            boolean affine=(a0&0x100)!=0;
            if(!affine&&(a0&0x200)!=0)continue;
            int mode=(a0>>10)&3;
            if(mode==2||mode==3)continue;
            int shape=(a0>>14)&3,size=(a1>>14)&3;
            if(shape>=SIZES.length)continue;
            int width=SIZES[shape][size*2],height=SIZES[shape][size*2+1];
            int destWidth=affine&&(a0&0x200)!=0?width*2:width;
            int destHeight=affine&&(a0&0x200)!=0?height*2:height;
            int left=a1&511,top=a0&255;
            if(left>=256)left-=512;if(top>=160)top-=256;
            int rank=(a2>>10)&3,paletteBank=(a2>>12)&15;
            boolean color256=(a0&0x2000)!=0;
            int tile=(a2&1023)&(color256?~1:-1);
            int pa=256,pb=0,pc=0,pd=256;
            if(affine){int matrix=((a1>>9)&31)*32;
                pa=signedHalf(oam,matrix+6);pb=signedHalf(oam,matrix+14);
                pc=signedHalf(oam,matrix+22);pd=signedHalf(oam,matrix+30);
            }
            for(int dy=0;dy<destHeight;dy++){
                int screenY=top+dy;if(screenY<0||screenY>=HEIGHT)continue;
                for(int dx=0;dx<destWidth;dx++){
                    int screenX=left+dx;if(screenX<0||screenX>=WIDTH)continue;
                    int sx,sy;
                    if(affine){
                        int centeredX=dx-destWidth/2,centeredY=dy-destHeight/2;
                        sx=(pa*centeredX+pb*centeredY)/256+width/2;
                        sy=(pc*centeredX+pd*centeredY)/256+height/2;
                    }else{
                        sx=(a1&0x1000)!=0?width-1-dx:dx;
                        sy=(a1&0x2000)!=0?height-1-dy:dy;
                    }
                    if(sx<0||sx>=width||sy<0||sy>=height)continue;
                    int tileOffset=mapping1d?(sy>>3)*(width>>3)*(color256?64:32)+(sx>>3)*(color256?64:32)
                            :(sy>>3)*0x400+(sx>>3)*(color256?64:32);
                    int pixelAt=0x10000+tile*32+tileOffset+(sy&7)*(color256?8:4)+(color256?(sx&7):((sx&7)>>1));
                    if(pixelAt>=vram.length)continue;
                    int number=color256?vram[pixelAt]&255:(vram[pixelAt]>>((sx&1)*4))&15;
                    if(number==0)continue;
                    int pos=screenY*WIDTH+screenX;
                    if(rank>bgPriority[pos]||rank>objPriority[pos])continue;
                    frame.objects[pos]=colors[256+(color256?number:paletteBank*16+number)];
                    frame.objSlots[pos]=slot;objPriority[pos]=rank;
                }
            }
        }
    }

    private static int half(byte[] bytes,int at){return(bytes[at]&255)|((bytes[at+1]&255)<<8);}
    private static int signedHalf(byte[] bytes,int at){return(short)half(bytes,at);}
}
