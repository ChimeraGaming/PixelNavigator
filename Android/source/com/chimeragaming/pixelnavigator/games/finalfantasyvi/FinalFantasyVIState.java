package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Read-only native FFVI Advance USA/Europe state. Unsupported renderer/ROM profiles remain inactive. */
public final class FinalFantasyVIState {
    public static final int RAM_SIZE=0x4000,LAYOUT_SIZE=0xc000,ACTOR_BASE=0x867,ACTOR_SIZE=41,ACTOR_COUNT=48,ACTIVE_ACTOR_COUNT=24;
    private static final int[] SIGNATURE_OFFSETS={0x13d5e4,0x13eb1c,0x15b10,0x13a0b0};
    private static final byte[][] SIGNATURES={hex("f0b5f8f72bfb0004000c194943185a7d"),hex("f0b5fcf751ff27480178032001402648"),hex("0023344c2078617809020843f0520004"),hex("f0b557464e464546e0b43b4f381c2c30")};
    private static final int[] EUROPE_SIGNATURE_OFFSETS={0x13f224,0x14075c,0x15b80,0x13ba78};
    private static final byte[][] EUROPE_SIGNATURES={hex("f0b5f8f7edf80004000c194943185a7d"),hex("f0b5fcf7c7fe27480178032001402648"),hex("0023344c2078617809020843f0520004"),hex("f0b557464e464546e0b43b4f381c2c30")};
    private boolean europe;
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private boolean verified;
    private long verifiedAt;
    public volatile String status="Waiting for Final Fantasy VI";

    public FinalFantasyVIState(Object client)throws Exception{
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private static byte[] hex(String text){byte[] result=new byte[text.length()/2];for(int i=0;i<result.length;i++)result[i]=(byte)Integer.parseInt(text.substring(i*2,i*2+2),16);return result;}
    private void request(List<Object> ranges,long address,int size)throws Exception{
        for(int offset=0;offset<size;offset+=1024)ranges.add(pair.newInstance(address+offset,Math.min(1024,size-offset)));
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> ranges)throws Exception{return (Map<Long,byte[]>)read.invoke(client,ranges,250L);}
    private static byte[] exact(Map<Long,byte[]> data,long address,int size){
        byte[] result=new byte[size];for(int offset=0;offset<size;offset+=1024){int count=Math.min(1024,size-offset);byte[] part=data.get(address+offset);if(part==null||part.length<count)return null;System.arraycopy(part,0,result,offset,count);}return result;
    }
    public static int half(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    public static int signedHalf(byte[] data,int at){return (short)half(data,at);}
    public static long word(byte[] data,int at){return (data[at]&255L)|((data[at+1]&255L)<<8)|((data[at+2]&255L)<<16)|((data[at+3]&255L)<<24);}
    private static boolean header(byte[] data){return data!=null&&data.length>=30&&"FF6ADVANCE".equals(new String(data,0,10,StandardCharsets.US_ASCII))&&("BZ6E".equals(new String(data,12,4,StandardCharsets.US_ASCII))||"BZ6P".equals(new String(data,12,4,StandardCharsets.US_ASCII)))&&(data[28]&255)==0;}
    private void signatures(List<Object> ranges)throws Exception{request(ranges,0x080000a0L,30);for(int i=0;i<SIGNATURES.length;i++){request(ranges,0x08000000L+SIGNATURE_OFFSETS[i],SIGNATURES[i].length);request(ranges,0x08000000L+EUROPE_SIGNATURE_OFFSETS[i],EUROPE_SIGNATURES[i].length);}}
    private boolean verify(Map<Long,byte[]> data,long now){
        byte[] h=exact(data,0x080000a0L,30);if(h==null){status="Connection interrupted";return false;}
        if(!header(h)){verified=false;status="Different game";return false;}
        boolean eu=h[15]=='P';int[] offsets=eu?EUROPE_SIGNATURE_OFFSETS:SIGNATURE_OFFSETS;byte[][] expected=eu?EUROPE_SIGNATURES:SIGNATURES;
        for(int i=0;i<expected.length;i++){byte[] code=exact(data,0x08000000L+offsets[i],expected[i].length);if(code==null){status="Connection interrupted";return false;}if(!Arrays.equals(code,expected[i])){verified=false;status="Different ROM version";return false;}}
        europe=eu;verified=true;verifiedAt=now;return true;
    }
    public Snapshot readNative(){
        try{
            long now=System.nanoTime();boolean check=!verified||now-verifiedAt>=1_000_000_000L;
            List<Object> ranges=new ArrayList<>();request(ranges,0x02000000L,RAM_SIZE);request(ranges,0x04000000L,0x60);
            request(ranges,0x05000000L,1024);request(ranges,0x07000000L,1024);request(ranges,0x0200b5d0L,8);
            request(ranges,0x02010000L,LAYOUT_SIZE);request(ranges,0x06000000L,0x8000);request(ranges,0x06010000L,0x8000);
            request(ranges,0x03003070L,0x158);request(ranges,0x030027d0L,0x44);request(ranges,0x03007100L,0x20);if(check)signatures(ranges);
            // Different addresses preserve both early and late samples in the response map.
            request(ranges,0x02000081L,11);request(ranges,0x02001f63L,4);request(ranges,0x02000801L,4);request(ranges,0x04000001L,15);request(ranges,0x030027d3L,0x19);
            Map<Long,byte[]> values=batch(ranges);if(check&&!verify(values,now))return null;
            byte[] ram=exact(values,0x02000000L,RAM_SIZE),io=exact(values,0x04000000L,0x60),lateMap=exact(values,0x02000081L,11),lateSave=exact(values,0x02001f63L,4),lateLeader=exact(values,0x02000801L,4),lateIo=exact(values,0x04000001L,15),lateContext=exact(values,0x030027d3L,0x19);
            byte[] palette=exact(values,0x05000000L,1024),oam=exact(values,0x07000000L,1024),layouts=exact(values,0x02010000L,LAYOUT_SIZE),bg=exact(values,0x06000000L,0x8000),obj=exact(values,0x06010000L,0x8000),renderer=exact(values,0x03003070L,0x158),actorContext=exact(values,0x030027d0L,0x44),spriteContext=exact(values,0x03007100L,0x20),worldActor=exact(values,0x0200b5d0L,8);
            if(ram==null||io==null||lateMap==null||lateSave==null||lateLeader==null||lateIo==null||lateContext==null||palette==null||oam==null||layouts==null||bg==null||obj==null||renderer==null||actorContext==null||spriteContext==null||worldActor==null){status="Connection interrupted";return null;}
            if(!same(ram,0x82,lateMap,1,10)||!same(ram,0x1f64,lateSave,1,2)||!same(ram,0x803,lateLeader,2,2)){
                status="Entering area";return null;
            }
            // DISPCNT high byte and all BG control registers guard native scene swaps.
            if(io[1]!=lateIo[0]||!same(io,8,lateIo,7,8)||actorContext[europe?0x18:4]!=lateContext[europe?0x15:1]){status="Entering area";return null;}
            byte[] vram=new byte[0x18000];System.arraycopy(bg,0,vram,0,bg.length);System.arraycopy(obj,0,vram,0x10000,obj.length);
            byte[] nativeContext=new byte[0x8000];System.arraycopy(renderer,0,nativeContext,0x3070,renderer.length);System.arraycopy(actorContext,0,nativeContext,0x27d0,actorContext.length);System.arraycopy(spriteContext,0,nativeContext,0x7100,spriteContext.length);
            Snapshot result=decode(ram,layouts,vram,palette,oam,io,normalizedContext(nativeContext,europe),worldActor,europe,now);status=result.statusString;return result;
        }catch(Exception failure){status="Connection interrupted";return null;}
    }
    private static boolean same(byte[] a,int aa,byte[] b,int bb,int count){for(int i=0;i<count;i++)if(a[aa+i]!=b[bb+i])return false;return true;}
    private static boolean nativeField(byte[] io){
        if((half(io,0)&0x87)!=0||(half(io,0)&0x0f00)==0)return false;
        // Native field setup uses four fixed text screen blocks; menu/title/battle repurpose them.
        int[] blocks={30,22,24,26},chars={0,0,0,1};
        for(int bg=0;bg<4;bg++){int control=half(io,8+bg*2);if(((control>>>8)&31)!=blocks[bg]||((control>>>2)&3)!=chars[bg]||(control&0x80)!=0)return false;}
        return true;
    }
    private static boolean dimension(int mask,boolean vertical){return mask==15||mask==31||mask==63||(!vertical&&mask==127);}
    private static int phase(int observed,int expected){int difference=(observed-expected)&511;return difference>=256?difference-512:difference;}
    private static int camera(byte[] ram,byte[] io,int global,int bg,boolean vertical){
        int value=signedHalf(ram,global)+(vertical?32:0);int hardware=half(io,0x10+bg*4+(vertical?2:0))&511;
        return value+phase(hardware,value);
    }
    private static Snapshot decode(byte[] ram,byte[] rawLayouts,byte[] vram,byte[] palette,byte[] oam,byte[] io,byte[] nativeContext,byte[] worldActor,boolean europe,long now){
        int map=half(ram,0x1f64)&511,currentMap=half(ram,0x82)&511;
        boolean rendererField=nativeField(io),validDimensions=true;
        for(int layer=0;layer<3;layer++)validDimensions&=dimension(ram[0x86+layer*2]&255,false)&&dimension(ram[0x87+layer*2]&255,true);
        int nativeMode=nativeContext.length>=0x7120?nativeContext[0x27d4]&255:-1;
        boolean local=rendererField&&(nativeMode<0||nativeMode==1)&&(ram[0x4c]&0xf0)!=0&&validDimensions&&map==currentMap&&map>=3&&map<432;
        boolean world=map<3&&(nativeMode==5?map==2:(nativeMode==2||nativeMode==3||nativeMode==4)&&map<2)
                &&nativeContext.length>=0x7120&&(nativeContext[0x7105]&7)==7&&(nativeContext[0x7100]&0x80)==0&&(nativeContext[0x7100]&15)!=0
                &&(half(io,0)&0x80)==0&&(half(io,0)&0x0f00)!=0;
        boolean field=local||world;float worldX=Float.NaN,worldY=Float.NaN;
        if(world){if(nativeMode==2){worldX=half(ram,0xdf)/16f;worldY=half(ram,0xe1)/16f;}else{int mask=map==2?0x7ffff:0xfffff;worldX=((int)word(ram,0x33)&mask)/256f;worldY=((int)word(ram,0x37)&mask)/256f;}}
        int[] cameras=new int[8];for(int bg=0;bg<4;bg++){int source=bg<2?0:bg-1;cameras[bg*2]=camera(ram,io,0x5c+source*8,bg,false);cameras[bg*2+1]=camera(ram,io,0x60+source*8,bg,true);}
        int cx=cameras[2],cy=cameras[3],selected=half(ram,0x803);Actor player=null;
        if(local&&selected<ACTOR_SIZE*ACTOR_COUNT&&selected%ACTOR_SIZE==0){int at=ACTOR_BASE+selected;if((ram[at]&0x80)!=0)player=new Actor(half(ram,at+3)+8+cx-signedHalf(ram,0x5c),half(ram,at+6)+cy-signedHalf(ram,0x60)-32,0);}
        // A Mode7 view has no orthographic hardware camera. Center the overview on the player position read from game memory.
        if(world){cx=(int)Math.floor(worldX)-120;cy=(int)Math.floor(worldY)-80;if(nativeMode==2&&(ram[0xe7]&0x20)==0)player=new Actor(worldX,worldY,0);}
        byte[][] layouts=null;int[] widths=new int[3],heights=new int[3];
        if(local){layouts=new byte[3][];for(int layer=0;layer<3;layer++){int w=(ram[0x86+layer*2]&255)+1,h=(ram[0x87+layer*2]&255)+1;widths[layer]=w;heights[layer]=h;layouts[layer]=new byte[w*h];for(int y=0;y<h;y++)System.arraycopy(rawLayouts,layer*0x4000+y*256,layouts[layer],y*w,w);}}
        List<Actor> actors=new ArrayList<>();if(local)for(int index=0;index<128;index++){
            int at=index*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4),shape=a0>>>14,size=a1>>>14;
            if(shape==3||((a0&0x100)==0&&(a0&0x200)!=0)||((a0>>>10)&3)==2)continue;
            int w=SHAPES[shape][size][0],h=SHAPES[shape][size][1],x=a1&511,y=a0&255;if(x>=256)x-=512;if(y>=160)y-=256;
            int sw=(a0&0x300)==0x300?w*2:w,sh=(a0&0x300)==0x300?h*2:h;if(x>=240||y>=160||x+sw<=0||y+sh<=0)continue;
            actors.add(new Actor(index,a0,a1,a2,x,y,w,h,cx,cy));
        }
        boolean title=(half(io,0)&0x1f07)==0x1100&&half(io,8)==0x008d&&half(io,10)==0x0808&&half(io,12)==0x1f0a;
        boolean menu=nativeMode==10&&!title;
        boolean battle=nativeMode==6||(nativeMode<0&&(half(io,0)&0x1f07)==0x1600&&half(io,8)==0x560c&&half(io,10)==0x5408);
        boolean transitioning=(half(io,0)&0x80)!=0||(rendererField&&!field)||((nativeMode>=2&&nativeMode<=5)&&!world);
        return new Snapshot(ram,layouts,widths,heights,vram,palette,oam,io,nativeContext,worldActor,europe,now,map,currentMap,cx,cy,cameras,selected,nativeMode,worldX,worldY,field,world,title,menu,battle,transitioning,player,actors);
    }
    private static final int[][][] SHAPES={{{8,8},{16,16},{32,32},{64,64}},{{16,8},{32,8},{32,16},{64,32}},{{8,16},{8,32},{16,32},{32,64}}};
    public static Snapshot decodeCaptured(byte[] cartridge,byte[] ewram,byte[] vram,byte[] palette,byte[] oam,byte[] io){return decodeCaptured(cartridge,ewram,null,vram,palette,oam,io);}
    public static Snapshot decodeCaptured(byte[] cartridge,byte[] ewram,byte[] iwram,byte[] vram,byte[] palette,byte[] oam,byte[] io){
        if(cartridge==null||cartridge.length<0xbe||ewram==null||ewram.length!=0x40000||!header(Arrays.copyOfRange(cartridge,0xa0,0xbe)))return null;
        boolean europe=cartridge[0xaf]=='P';if(cartridge.length!=(europe?0x1000000:0x800000))return null;int[] offsets=europe?EUROPE_SIGNATURE_OFFSETS:SIGNATURE_OFFSETS;byte[][] expected=europe?EUROPE_SIGNATURES:SIGNATURES;
        for(int i=0;i<expected.length;i++)if(!Arrays.equals(expected[i],Arrays.copyOfRange(cartridge,offsets[i],offsets[i]+expected[i].length)))return null;
        if(vram==null||vram.length!=0x18000||palette==null||palette.length!=1024||oam==null||oam.length!=1024||io==null||io.length<0x60)return null;
        return decode(Arrays.copyOf(ewram,RAM_SIZE),Arrays.copyOfRange(ewram,0x10000,0x1c000),vram,palette,oam,Arrays.copyOf(io,0x60),normalizedContext(iwram,europe),Arrays.copyOfRange(ewram,0xb5d0,0xb5d8),europe,0);
    }
    private static byte[] normalizedContext(byte[] actual,boolean europe){
        if(actual==null||actual.length!=0x8000)return new byte[0];
        if(!europe)return actual;
        // Paired native instructions prove these Europe C-context moves; original SNES shadow is fixed.
        byte[] context=new byte[0x8000];System.arraycopy(actual,0x27e4,context,0x27d0,0x30);System.arraycopy(actual,0x3090,context,0x3070,0x138);System.arraycopy(actual,0x7100,context,0x7100,0x20);return context;
    }
    public static final class Actor {
        public final int index,attr0,attr1,attr2,screenX,screenY,width,height,screenWidth,screenHeight,tile,paletteBank,priority,direction;
        public final int drawOffsetX=0,drawOffsetY=0,drawBucket=0;
        public final boolean hidden=false,player,affine,doubleSize,bpp8,flipX,flipY,semiTransparent,mosaic,objectWindow;
        public final float worldX,worldY;
        private Actor(float x,float y,int direction){index=-1;attr0=attr1=attr2=screenX=screenY=width=height=screenWidth=screenHeight=tile=paletteBank=priority=0;worldX=x;worldY=y;this.direction=direction;player=true;affine=doubleSize=bpp8=flipX=flipY=semiTransparent=mosaic=objectWindow=false;}
        Actor(int index,int a0,int a1,int a2,int x,int y,int width,int height,int cameraX,int cameraY){
            this.index=index;attr0=a0;attr1=a1;attr2=a2;screenX=x;screenY=y;this.width=width;this.height=height;affine=(a0&0x100)!=0;doubleSize=affine&&(a0&0x200)!=0;bpp8=(a0&0x2000)!=0;flipX=!affine&&(a1&0x1000)!=0;flipY=!affine&&(a1&0x2000)!=0;semiTransparent=((a0>>>10)&3)==1;objectWindow=((a0>>>10)&3)==2;mosaic=(a0&0x1000)!=0;tile=(a2&1023)&(bpp8?1022:1023);paletteBank=(a2>>>12)&15;priority=(a2>>>10)&3;screenWidth=doubleSize?width*2:width;screenHeight=doubleSize?height*2:height;worldX=cameraX+x;worldY=cameraY+y;direction=0;player=false;
        }
    }
    public static final class Snapshot {
        public final long nanos,rootBase=0x02000000L,saveBase=0x02000000L;
        public final int mapId,targetMapId,cameraX,cameraY,widthTiles,heightTiles,selectedActor,uiSpriteCount,nativeMode;
        public final float worldX,worldY;
        public final boolean field,world,title,menu,battle,transitioning,partyVisible,uiPrefixVerified,worldCoordinatesKnown;
        public final String statusString,romCode;
        public final Actor player;public final List<Actor> actors,fieldActors;
        public final byte[] ram,saveData,palette,oam,io,vramObj,vramBg,rendererData,actorData,nativeActorContext,worldActorData;
        public final byte[][] layouts;public final int[] layerWidths,layerHeights,backgroundCameras,backgroundSources={0,0,1,2};
        Snapshot(byte[] ram,byte[][] layouts,int[] widths,int[] heights,byte[] vram,byte[] palette,byte[] oam,byte[] io,byte[] nativeContext,byte[] worldActor,boolean europe,long now,int map,int currentMap,int cx,int cy,int[] cameras,int selected,int nativeMode,float worldX,float worldY,boolean field,boolean world,boolean title,boolean menu,boolean battle,boolean transitioning,Actor player,List<Actor> actors){
            this.nativeMode=nativeMode;this.worldX=worldX;this.worldY=worldY;worldCoordinatesKnown=world;romCode=europe?"BZ6P":"BZ6E";this.ram=ram;worldActorData=worldActor;saveData=ram;actorData=Arrays.copyOfRange(ram,ACTOR_BASE,ACTOR_BASE+ACTOR_SIZE*ACTOR_COUNT);this.layouts=layouts;layerWidths=widths;layerHeights=heights;this.palette=palette;this.oam=oam;this.io=io;nativeActorContext=nativeContext;rendererData=nativeContext.length>=0x31a8?Arrays.copyOfRange(nativeContext,0x3090,0x31a8):new byte[0];vramBg=Arrays.copyOf(vram,0x8000);vramObj=Arrays.copyOfRange(vram,0x10000,0x18000);nanos=now;mapId=map;targetMapId=currentMap;cameraX=cx;cameraY=cy;backgroundCameras=cameras;selectedActor=selected/ACTOR_SIZE;this.field=field;this.world=world;this.title=title;this.menu=menu;this.battle=battle;this.transitioning=transitioning;this.player=player;partyVisible=player!=null;this.actors=Collections.unmodifiableList(actors);int prefix=field&&!world?verifiedUiPrefix(ram,nativeContext,oam):-1;uiSpriteCount=prefix;uiPrefixVerified=prefix>=0;if(prefix>0){List<Actor> filtered=new ArrayList<>();for(Actor actor:actors)if(actor.index>=prefix)filtered.add(actor);fieldActors=Collections.unmodifiableList(filtered);}else fieldActors=this.actors;widthTiles=world?(map==2?128:256):field?widths[0]:0;heightTiles=world?(map==2?128:256):field?heights[0]:0;statusString=field?"Live":battle?"Battle":menu?"Menu":title?"Title screen":transitioning?"Entering area":"Waiting for a walkable area";
        }
        private static boolean triple(byte[] oam,int index,int a0,int a1,int a2){int at=index*8;return half(oam,at)==(a0&65535)&&half(oam,at+2)==a1&&half(oam,at+4)==a2;}
        private static int verifiedUiPrefix(byte[] ram,byte[] context,byte[] oam){
            if(context.length<0x31a8)return -1;
            // 0813CF4C emits these UI records before native priority buckets. Verify every triple.
            int position=context[0x31a0]&255,mode=half(ram,0xd0)==0x08c7?0:ram[0xbc]&255,index=0;
            if(context[0x3128]!=0){int y=position*16+(mode==1?-16:96)+((context[0x3129]>>>3)&3);if(!triple(oam,index++,y,0x40e4,0xe310))return -1;}
            if(context[0x313c]!=0){int y=mode==1?(position>3?16:0):(position>3?96:112);if(!triple(oam,index++,y+6,0x8008,0x9010)||!triple(oam,index++,y+0x8006,0x4028,0x9014)||!triple(oam,index++,y+0x4026,0x400a,0x9090)||!triple(oam,index++,y+26,0x0028,0x9094))return -1;}
            return index;
        }
        /** Native 08015C0E..15C7E indexes the 9-bit treasure ID into EWRAM1E40. */
        public boolean chestOpened(int id){return id>=0&&id<512&&(ram[0x1e40+(id>>>3)]&(1<<(id&7)))!=0;}
        public boolean eventSwitch(int id){return id>=0&&id<768&&(ram[0x1e80+(id>>>3)]&(1<<(id&7)))!=0;}
    }
}
