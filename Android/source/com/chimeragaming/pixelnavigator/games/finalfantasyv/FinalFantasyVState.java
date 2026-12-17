package com.chimeragaming.pixelnavigator.games.finalfantasyv;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Read-only state for FFV Advance USA with Ian's Balance 1.21 and the treasure table repair. */
public final class FinalFantasyVState {
    public static final long ROOT_POINTER=0x02000fd4L;
    public static final int ROOT_SIZE=0x43cc,SAVE_SIZE=0x1e0c,NPC_OFFSET=0x1368,NPC_SIZE=0x14,NPC_COUNT=28;
    private static final byte[] ENGINE={(byte)0xf0,(byte)0xb5,0x47,0x46,(byte)0x80,(byte)0xb4,0x15,0x4f,0x3e,0x68,0,0x2e,0x21,(byte)0xd1,0x14,0x48};
    private static final byte[] IAN={0x1d,(byte)0xf0,0x19,(byte)0xfe,2,0x1c,6,0x2a,1,(byte)0xd0};
    private static final byte[] TREASURES={0x64,0,0x66,0};
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private long cachedRoot,cachedSave,cachedRenderer,cachedScene,verifiedAt;
    private int cachedVramSize;
    private boolean verified,cachedLocal;
    public volatile String status="Waiting for Final Fantasy V";

    public FinalFantasyVState(Object client)throws Exception{
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> ranges,long address,int size)throws Exception{
        for(int offset=0;offset<size;offset+=1024)ranges.add(pair.newInstance(address+offset,Math.min(1024,size-offset)));
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> ranges)throws Exception{
        return (Map<Long,byte[]>)read.invoke(client,ranges,250L);
    }
    private static byte[] exact(Map<Long,byte[]> data,long address,int size){
        byte[] result=new byte[size];
        for(int offset=0;offset<size;offset+=1024){
            int length=Math.min(1024,size-offset);byte[] part=data.get(address+offset);
            if(part==null||part.length<length)return null;
            System.arraycopy(part,0,result,offset,length);
        }
        return result;
    }
    public static int half(byte[] data,int offset){return (data[offset]&255)|((data[offset+1]&255)<<8);}
    public static int signedHalf(byte[] data,int offset){return (short)half(data,offset);}
    public static long word(byte[] data,int offset){return (data[offset]&255L)|((data[offset+1]&255L)<<8)|((data[offset+2]&255L)<<16)|((data[offset+3]&255L)<<24);}
    private static boolean ram(long pointer,int size){return (pointer&3)==0&&pointer>=0x02000000L&&pointer+size<=0x02040000L;}
    private static boolean header(byte[] data){
        return data!=null&&data.length>=30&&"FF5ADVANCE".equals(new String(data,0,10,StandardCharsets.US_ASCII))
                &&"BZ5E".equals(new String(data,12,4,StandardCharsets.US_ASCII))&&(data[28]&255)==0;
    }
    private void signatures(List<Object> ranges)throws Exception{
        request(ranges,0x080000a0L,30);request(ranges,0x080908c8L,ENGINE.length);
        request(ranges,0x08037b3aL,IAN.length);request(ranges,0x08141d6cL,TREASURES.length);
    }
    private boolean verify(Map<Long,byte[]> values,long now){
        if(exact(values,0x080000a0L,30)==null||exact(values,0x080908c8L,ENGINE.length)==null||exact(values,0x08037b3aL,IAN.length)==null||exact(values,0x08141d6cL,TREASURES.length)==null){cachedRoot=0;status="Connection interrupted";return false;}
        if(!header(exact(values,0x080000a0L,30))||!Arrays.equals(ENGINE,exact(values,0x080908c8L,ENGINE.length))){
            verified=false;cachedRoot=0;status="Different game";return false;
        }
        if(!Arrays.equals(IAN,exact(values,0x08037b3aL,IAN.length))||!Arrays.equals(TREASURES,exact(values,0x08141d6cL,TREASURES.length))){
            verified=false;cachedRoot=0;status="Different ROM version";return false;
        }
        verified=true;verifiedAt=now;return true;
    }
    public Snapshot readNative(){
        try{
            long now=System.nanoTime();boolean check=!verified||now-verifiedAt>=1_000_000_000L;
            if(cachedRoot==0){
                List<Object> ranges=new ArrayList<>();request(ranges,ROOT_POINTER,4);request(ranges,0x02000030L,4);if(check)signatures(ranges);
                Map<Long,byte[]> initial=batch(ranges);
                if(check&&!verify(initial,now))return null;
                byte[] pointer=exact(initial,ROOT_POINTER,4),scenePointer=exact(initial,0x02000030L,4);
                if(pointer==null||scenePointer==null){status="Connection interrupted";return null;}
                long root=word(pointer,0);
                if(!ram(root,ROOT_SIZE)){status="Waiting for gameplay";return null;}
                ranges=new ArrayList<>();request(ranges,root+0x4360,4);
                byte[] save=exact(batch(ranges),root+0x4360,4);
                if(save==null){status="Connection interrupted";return null;}
                long saveBase=word(save,0);
                if(!ram(saveBase,SAVE_SIZE)){status="Waiting for gameplay";return null;}
                cachedRoot=root;cachedSave=saveBase;cachedScene=word(scenePointer,0);cachedVramSize=0;cachedLocal=false;cachedRenderer=0;check=false;
            }
            long root=cachedRoot,save=cachedSave,scene=cachedScene;List<Object> ranges=new ArrayList<>();
            request(ranges,0x0200002cL,8);
            request(ranges,root-4,0x48);request(ranges,root+0x4360,4);
            if(cachedRenderer!=0){request(ranges,cachedRenderer+0x9c18,2);request(ranges,cachedRenderer+0x9e2c,16);request(ranges,cachedRenderer+0xa084,4);}
            request(ranges,save,SAVE_SIZE);request(ranges,0x020009b4L,1);
            if(cachedLocal&&ram(scene,0xc10)){request(ranges,scene+4,4);request(ranges,scene+0x5c8,0x408);request(ranges,scene+0xc0c,1);}
            if(cachedLocal){request(ranges,root+0x44,0x3002);request(ranges,0x02000970L,12);request(ranges,0x06000000L,0x8000);}
            request(ranges,0x05000000L,1024);request(ranges,0x07000000L,1024);request(ranges,0x04000000L,0x60);
            if(cachedVramSize>0)request(ranges,0x06010000L,cachedVramSize);
            if(check)signatures(ranges);
            request(ranges,0x02000990L,4);request(ranges,0x02000030L,4);request(ranges,ROOT_POINTER-4,8);request(ranges,root,0x18);request(ranges,root+0x435c,8);request(ranges,save+0x7f2,8);
            Map<Long,byte[]> values=batch(ranges);
            if(check&&!verify(values,now))return null;
            byte[] early=exact(values,root-4,0x48),late=exact(values,root,0x18),savePointer=exact(values,root+0x4360,4),lateSavePointer=exact(values,root+0x435c,8);
            byte[] earlyScene=exact(values,0x0200002cL,8),lateScene=exact(values,0x02000030L,4);
            byte[] global=exact(values,ROOT_POINTER-4,8),saved=exact(values,save,SAVE_SIZE),lastMap=exact(values,save+0x7f2,8);
            if(early==null||late==null||savePointer==null||lateSavePointer==null||global==null||saved==null||lastMap==null||earlyScene==null||lateScene==null){cachedRoot=0;status="Connection interrupted";return null;}
            if(word(earlyScene,4)!=scene||word(lateScene,0)!=scene||word(global,4)!=root||word(savePointer,0)!=save||word(lateSavePointer,4)!=save||early[4]!=late[0]||early[5]!=late[1]
                    ||half(saved,0x7f2)!=half(lastMap,0)||half(saved,0x7f4)!=half(lastMap,2)){
                cachedRoot=0;status="Entering area";return null;
            }
            byte[] palette=exact(values,0x05000000L,1024),oam=exact(values,0x07000000L,1024),io=exact(values,0x04000000L,0x60),pool=Arrays.copyOfRange(saved,0x135c,0x15ac),renderData=Arrays.copyOfRange(saved,0xf80,0x1050),globalStyle=exact(values,0x020009b4L,1);
            if(palette==null||oam==null||io==null||globalStyle==null){cachedRoot=0;status="Connection interrupted";return null;}
            byte[] renderPointer=exact(values,0x02000990L,4);
            if(renderPointer==null){cachedRoot=0;status="Connection interrupted";return null;}
            long renderer=word(renderPointer,0)-0x480;
            int mapId=half(saved,0x7f2);boolean local=(late[0]&255)==5&&mapId>=5&&mapId<547&&mapId==half(saved,0x7f4);
            if(local&&!ram(renderer,0xa088)){cachedRoot=0;status="Entering area";return null;}
            byte[] sceneData=local&&cachedLocal&&ram(scene,0xc10)?exact(values,scene+0x5c8,0x408):null,sceneClass=local&&cachedLocal&&ram(scene,0xc10)?exact(values,scene+4,4):null,scenePrefix=local&&cachedLocal&&ram(scene,0xc10)?exact(values,scene+0xc0c,1):null;
            byte[] sourceData=local&&cachedRenderer==renderer?exact(values,renderer+0xa084,4):null;
            byte[] profileData=local&&cachedRenderer==renderer?exact(values,renderer+0x9c18,2):null,rendererTail=local&&cachedRenderer==renderer?exact(values,renderer+0x9e2c,16):null;
            byte[] bgGraphics=local&&cachedLocal?exact(values,0x06000000L,0x8000):null;
            byte[] layoutData=local&&cachedLocal?exact(values,root+0x44,0x3002):null,layoutPointers=local&&cachedLocal?exact(values,0x02000970L,12):null;
            int needed=local?0x8000:requiredVram(oam,io),available=cachedVramSize;
            byte[] graphics=available==0?new byte[0]:exact(values,0x06010000L,available);
            if(graphics==null){cachedRoot=0;status="Connection interrupted";return null;}
            if(needed>available||(local&&(!cachedLocal||cachedRenderer!=renderer))){
                ranges=new ArrayList<>();if(needed>available)request(ranges,0x06010000L,needed);
                if(local&&!cachedLocal){request(ranges,root+0x44,0x3002);request(ranges,0x02000970L,12);request(ranges,0x06000000L,0x8000);if(ram(scene,0xc10)){request(ranges,scene+4,4);request(ranges,scene+0x5c8,0x408);request(ranges,scene+0xc0c,1);}}
                if(local&&cachedRenderer!=renderer){request(ranges,renderer+0x9c18,2);request(ranges,renderer+0x9e2c,16);request(ranges,renderer+0xa084,4);}
                request(ranges,root,2);request(ranges,save+0x7f2,4);request(ranges,ROOT_POINTER,4);request(ranges,0x02000030L,4);
                Map<Long,byte[]> more=batch(ranges);if(needed>available)graphics=exact(more,0x06010000L,needed);
                if(local&&!cachedLocal){layoutData=exact(more,root+0x44,0x3002);layoutPointers=exact(more,0x02000970L,12);bgGraphics=exact(more,0x06000000L,0x8000);if(ram(scene,0xc10)){sceneData=exact(more,scene+0x5c8,0x408);sceneClass=exact(more,scene+4,4);scenePrefix=exact(more,scene+0xc0c,1);}}
                if(local&&cachedRenderer!=renderer){profileData=exact(more,renderer+0x9c18,2);rendererTail=exact(more,renderer+0x9e2c,16);sourceData=exact(more,renderer+0xa084,4);}
                byte[] mode=exact(more,root,2),map=exact(more,save+0x7f2,4),pointer=exact(more,ROOT_POINTER,4),latestScene=exact(more,0x02000030L,4);
                if(graphics==null||mode==null||map==null||pointer==null||latestScene==null){cachedRoot=0;status="Connection interrupted";return null;}
                if(mode[0]!=late[0]||mode[1]!=late[1]||half(map,0)!=half(saved,0x7f2)||half(map,2)!=half(saved,0x7f4)||word(pointer,0)!=root||word(latestScene,0)!=scene){cachedRoot=0;status="Entering area";return null;}
            }
            if(local&&(layoutData==null||layoutPointers==null||profileData==null||rendererTail==null||bgGraphics==null||sourceData==null)){cachedRoot=0;status="Connection interrupted";return null;}
            if(local&&(word(layoutPointers,0)!=root+0x46||word(layoutPointers,4)!=root+0x1046||word(layoutPointers,8)!=root+0x2046||word(rendererTail,12)!=save)){cachedRoot=0;status="Entering area";return null;}
            cachedVramSize=needed;cachedLocal=local;if(local)cachedRenderer=renderer;
            byte[] rootData=Arrays.copyOfRange(early,4,early.length);Snapshot result=decode(root,save,rootData,saved,pool,renderData,graphics,palette,oam,io,layoutData,local?renderer:0,profileData,rendererTail,sourceData,bgGraphics,globalStyle[0]&255,scene,sceneClass,sceneData,scenePrefix,now);
            if(result==null){cachedRoot=0;status="Entering area";return null;}
            status=result.statusString;return result;
        }catch(Exception failure){cachedRoot=0;status="Connection interrupted";return null;}
    }
    private static final int[][][] SHAPES={{{8,8},{16,16},{32,32},{64,64}},{{16,8},{32,8},{32,16},{64,32}},{{8,16},{8,32},{16,32},{32,64}}};
    private static int requiredVram(byte[] oam,byte[] io){
        int last=0;boolean linear=(half(io,0)&0x40)!=0;
        for(int index=0;index<128;index++){
            int at=index*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4),shape=a0>>>14,size=a1>>>14;
            if(shape==3||((a0&0x100)==0&&(a0&0x200)!=0)||((a0>>>10)&3)==2)continue;
            int width=SHAPES[shape][size][0],height=SHAPES[shape][size][1],x=a1&511,y=a0&255;
            if(x>=256)x-=512;if(y>=160)y-=256;
            int screenWidth=(a0&0x300)==0x300?width*2:width,screenHeight=(a0&0x300)==0x300?height*2:height;
            if(x>=240||y>=160||x+screenWidth<=0||y+screenHeight<=0)continue;
            int unit=(a0&0x2000)!=0?2:1,tile=(a2&1023)&~(unit-1),row=linear?width/8*unit:32;
            last=Math.max(last,Math.min(0x8000,(tile+(height/8-1)*row+width/8*unit)*32));
        }
        return last;
    }
    private static Snapshot decode(long root,long save,byte[] rootData,byte[] saved,byte[] pool,byte[] renderData,byte[] graphics,byte[] palette,byte[] oam,byte[] io,byte[] layoutData,long renderer,byte[] profileData,byte[] rendererTail,byte[] sourceData,byte[] bgGraphics,int globalStyle,long scene,byte[] sceneClass,byte[] sceneData,byte[] scenePrefix,long now){
        int mode=rootData[0]&255,previousMode=rootData[1]&255,map=half(saved,0x7f2),target=half(saved,0x7f4);
        boolean world=map<=4,field=mode==5&&map==target&&map<547;
        if(mode==5&&(map>=547||target>=547))return null;
        int cameraX=half(rootData,0x14),cameraY=half(rootData,0x16);
        int direction=saved[0x7f9]&255;float playerX,playerY;
        if(world){
            int rawX=half(saved,0x884),rawY=half(saved,0x886);
            playerX=(saved[0x7f6]&255)*16+8+fraction(rawX,direction==3);playerY=(saved[0x7f7]&255)*16+8+fraction(rawY,direction==0);
            playerX+=wrappedDifference(reference(io,0x28)>>>8,rawX/2+cameraX,512);
            playerY+=wrappedDifference(reference(io,0x2c)>>>8,rawY/2+cameraY,512);
            cameraX=(int)Math.floor(playerX)-112;cameraY=(int)Math.floor(playerY)-80;
        }else{
            cameraX=half(saved,0x884)/2+24+signedHalf(renderData,0x22);cameraY=half(saved,0x886)/2+8+signedHalf(renderData,0x24);
            if(sourceData!=null)for(int bg=0;bg<4;bg++)if((sourceData[bg]&255)==0&&(half(io,0)&(0x100<<bg))!=0){cameraX=half(rootData,0x14+bg*4);cameraY=half(rootData,0x16+bg*4);break;}
            playerX=cameraX+(saved[0x8db]&255)-signedHalf(renderData,0x22);
            playerY=cameraY+(saved[0x8dc]&255)-signedHalf(renderData,0x24)-32;
        }
        boolean primaryVisible=(saved[0x8d3]&255)!=0&&(saved[0x8e2]&255)==0;
        Actor player=field&&primaryVisible?new Actor(playerX,playerY,direction):null;List<Actor> actors=new ArrayList<>();
        if(field)for(int index=0;index<128;index++){
            int at=index*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4),shape=a0>>>14,size=a1>>>14;
            if(shape==3||((a0&0x100)==0&&(a0&0x200)!=0)||((a0>>>10)&3)==2)continue;
            int width=SHAPES[shape][size][0],height=SHAPES[shape][size][1],x=a1&511,y=a0&255;
            if(x>=256)x-=512;if(y>=160)y-=256;
            int screenWidth=(a0&0x300)==0x300?width*2:width,screenHeight=(a0&0x300)==0x300?height*2:height;
            if(x>=240||y>=160||x+screenWidth<=0||y+screenHeight<=0)continue;
            actors.add(new Actor(index,a0,a1,a2,x,y,width,height,cameraX,cameraY));
        }
        List<LogicalActor> logical=new ArrayList<>();int count=Math.min(saved[0x8f1]&255,NPC_COUNT);
        if(field&&!world)for(int index=0;index<count;index++)logical.add(new LogicalActor(index,Arrays.copyOfRange(pool,0xc+index*NPC_SIZE,0xc+(index+1)*NPC_SIZE)));
        byte[] vram=new byte[0x8000];System.arraycopy(graphics,0,vram,0,Math.min(graphics.length,vram.length));
        return new Snapshot(root,save,mode,previousMode,map,target,cameraX,cameraY,player,actors,logical,saved,pool,renderData,palette,oam,io,vram,layoutData,renderer,profileData,rendererTail,sourceData,rootData,bgGraphics,globalStyle,scene,sceneClass,sceneData,scenePrefix,now);
    }
    private static int reference(byte[] io,int at){int value=(int)word(io,at)&0x0fffffff;return (value&0x08000000)!=0?value|0xf0000000:value;}
    private static float fraction(int raw,boolean negative){int part=raw&31;return part/2f-(negative&&part!=0?16:0);}
    private static int wrappedDifference(int value,int expected,int modulus){int result=(value-expected)&(modulus-1);return result>=modulus/2?result-modulus:result;}

    public static Snapshot decodeCaptured(byte[] cartridge,byte[] ewram,byte[] vram,byte[] palette,byte[] oam,byte[] io){
        if(cartridge==null||cartridge.length!=0x800000||ewram==null||ewram.length!=0x40000||!header(Arrays.copyOfRange(cartridge,0xa0,0xbe))
                ||!Arrays.equals(ENGINE,Arrays.copyOfRange(cartridge,0x908c8,0x908c8+ENGINE.length))
                ||!Arrays.equals(IAN,Arrays.copyOfRange(cartridge,0x37b3a,0x37b3a+IAN.length))||!Arrays.equals(TREASURES,Arrays.copyOfRange(cartridge,0x141d6c,0x141d70)))return null;
        long root=word(ewram,0xfd4);if(!ram(root,ROOT_SIZE))return null;int r=(int)(root-0x02000000L);
        long save=word(ewram,r+0x4360);if(!ram(save,SAVE_SIZE))return null;int s=(int)(save-0x02000000L);
        if(vram==null||vram.length!=0x18000||palette==null||palette.length!=1024||oam==null||oam.length!=1024||io==null||io.length<0x60)return null;
        long scene=word(ewram,0x30);boolean sceneValid=ram(scene,0xc10);int sceneOffset=sceneValid?(int)(scene-0x02000000L):0;
        long renderer=word(ewram,0x990)-0x480;boolean rendererValid=ram(renderer,0xa088);int context=rendererValid?(int)(renderer-0x02000000L):0;
        return decode(root,save,Arrays.copyOfRange(ewram,r,r+0x44),Arrays.copyOfRange(ewram,s,s+SAVE_SIZE),Arrays.copyOfRange(ewram,s+0x135c,s+0x15ac),Arrays.copyOfRange(ewram,s+0xf80,s+0x1050),Arrays.copyOfRange(vram,0x10000,0x18000),palette,oam,Arrays.copyOf(io,0x60),Arrays.copyOfRange(ewram,r+0x44,r+0x3046),rendererValid?renderer:0,rendererValid?Arrays.copyOfRange(ewram,context+0x9c18,context+0x9c1a):null,rendererValid?Arrays.copyOfRange(ewram,context+0x9e2c,context+0x9e3c):null,rendererValid?Arrays.copyOfRange(ewram,context+0xa084,context+0xa088):null,Arrays.copyOfRange(vram,0,0x8000),ewram[0x9b4]&255,scene,sceneValid?Arrays.copyOfRange(ewram,sceneOffset+4,sceneOffset+8):null,sceneValid?Arrays.copyOfRange(ewram,sceneOffset+0x5c8,sceneOffset+0x9d0):null,sceneValid?new byte[]{ewram[sceneOffset+0xc0c]}:null,0);
    }
    public static final class LogicalActor {
        public final int index,eventId,graphicsWord,cachedGraphicsWord,pose,tick,movement,definitionOffset,direction,flags,visibility,authoredFlags;
        public final float worldX,worldY;public final byte[] raw;
        LogicalActor(int index,byte[] raw){
            this.index=index;this.raw=raw;worldX=half(raw,0)/16f;worldY=half(raw,2)/16f;direction=raw[4]&255;
            pose=raw[5]&255;flags=raw[6]&255;authoredFlags=raw[7]&255;eventId=half(raw,8);graphicsWord=half(raw,0xa);cachedGraphicsWord=half(raw,0xc);
            visibility=raw[0xe]&255;tick=raw[0xf]&255;movement=half(raw,0x10);definitionOffset=half(raw,0x12);
        }
    }

    public static final class Actor {
        public final int index,attr0,attr1,attr2,screenX,screenY,width,height,screenWidth,screenHeight,tile,paletteBank,priority,direction;
        public final int drawOffsetX=0,drawOffsetY=0,drawBucket=0;
        public final boolean hidden=false,player,affine,doubleSize,bpp8,flipX,flipY,semiTransparent,mosaic,objectWindow;
        public final float worldX,worldY;
        private Actor(float x,float y,int direction){
            index=-1;attr0=attr1=attr2=screenX=screenY=width=height=screenWidth=screenHeight=tile=paletteBank=priority=0;
            worldX=x;worldY=y;this.direction=direction;player=true;affine=doubleSize=bpp8=flipX=flipY=semiTransparent=mosaic=objectWindow=false;
        }
        Actor(int index,int a0,int a1,int a2,int x,int y,int width,int height,int cameraX,int cameraY){
            this.index=index;attr0=a0;attr1=a1;attr2=a2;screenX=x;screenY=y;this.width=width;this.height=height;
            affine=(a0&0x100)!=0;doubleSize=affine&&(a0&0x200)!=0;bpp8=(a0&0x2000)!=0;flipX=!affine&&(a1&0x1000)!=0;flipY=!affine&&(a1&0x2000)!=0;
            semiTransparent=((a0>>>10)&3)==1;objectWindow=((a0>>>10)&3)==2;mosaic=(a0&0x1000)!=0;tile=(a2&1023)&(bpp8?1022:1023);paletteBank=(a2>>>12)&15;priority=(a2>>>10)&3;
            screenWidth=doubleSize?width*2:width;screenHeight=doubleSize?height*2:height;worldX=cameraX+x;worldY=cameraY+y;direction=0;player=false;
        }
    }
    public static final class Snapshot {
        public final long rootBase,saveBase,rendererBase,sceneBase,nanos;
        public final int mode,previousMode,mapId,targetMapId,cameraX,cameraY,widthTiles,heightTiles,backgroundProfile,backgroundStyle,priorityStyle,selectedActor,uiSpriteCount;
        public final boolean field,world,title,transitioning,partyVisible,battle,uiPrefixVerified,menu=false;
        public final String statusString;
        public final Actor player;public final List<Actor> actors,fieldActors;public final List<LogicalActor> logicalActors;
        public final byte[] saveData,actorData,renderData,palette,oam,io,vramObj,vramBg;public final byte[][] layouts;public final int[] backgroundSources,backgroundCameras;
        Snapshot(long root,long save,int mode,int previousMode,int map,int target,int cameraX,int cameraY,Actor player,List<Actor> actors,List<LogicalActor> logical,byte[] saved,byte[] actorData,byte[] renderData,byte[] palette,byte[] oam,byte[] io,byte[] vram,byte[] layoutData,long renderer,byte[] profileData,byte[] rendererTail,byte[] sourceData,byte[] rootData,byte[] bgGraphics,int globalStyle,long scene,byte[] sceneClass,byte[] sceneData,byte[] scenePrefix,long now){
            rootBase=root;saveBase=save;backgroundSources=new int[4];backgroundCameras=new int[8];for(int bg=0;bg<4;bg++){backgroundSources[bg]=sourceData==null?-1:sourceData[bg]&255;backgroundCameras[bg*2]=half(rootData,0x14+bg*4);backgroundCameras[bg*2+1]=half(rootData,0x16+bg*4);}rendererBase=renderer;priorityStyle=globalStyle;vramBg=bgGraphics==null?new byte[0]:bgGraphics;backgroundProfile=profileData==null?-1:profileData[0]&255;backgroundStyle=profileData==null?-1:profileData[1]&255;selectedActor=rendererTail==null?-1:rendererTail[0]&255;this.mode=mode;this.previousMode=previousMode;mapId=map;targetMapId=target;this.cameraX=cameraX;this.cameraY=cameraY;this.player=player;
            battle=mode==10;world=map<=4;field=mode==5&&map==target&&map<547;title=mode==1||mode==2;transitioning=mode==16||(mode==5&&map!=target);
            partyVisible=(saved[0x8d3]&255)!=0&&(saved[0x8e2]&255)==0;widthTiles=heightTiles=world?256:64;statusString=field?"Live":battle?"Battle":title?"Title screen":transitioning?"Entering area":"Waiting for a walkable area";
            this.actors=Collections.unmodifiableList(actors);sceneBase=scene;
            // Native field publication appends at OAM+Scene.C0C after the Scene.5CC UI buffer.
            // Do not discard OAM objects based on an unverified prefix or palette.
            int prefix=field&&!world?verifiedUiPrefix(scene,sceneClass,sceneData,scenePrefix,oam):-1;
            uiPrefixVerified=prefix>=0;uiSpriteCount=prefix;
            if(prefix>0){List<Actor> filtered=new ArrayList<>();for(Actor actor:actors)if(actor.index>=prefix)filtered.add(actor);fieldActors=Collections.unmodifiableList(filtered);}else fieldActors=this.actors;
            logicalActors=Collections.unmodifiableList(logical);saveData=saved;this.actorData=actorData;this.renderData=renderData;this.palette=palette;this.oam=oam;this.io=io;vramObj=vram;nanos=now;
            layouts=!world&&field&&layoutData!=null?new byte[][]{Arrays.copyOfRange(layoutData,2,0x1002),Arrays.copyOfRange(layoutData,0x1002,0x2002),Arrays.copyOfRange(layoutData,0x2002,0x3002)}:null;
        }
        private static int verifiedUiPrefix(long scene,byte[] sceneClass,byte[] sceneData,byte[] scenePrefix,byte[] oam){
            if(!ram(scene,0xc10)||sceneClass==null||sceneData==null||scenePrefix==null||sceneClass.length!=4||sceneData.length!=0x408||scenePrefix.length!=1||word(sceneClass,0)!=0x08707e74L||word(sceneData,0x404)!=scene+0x5cc)return -1;
            int count=sceneData[1]&255,bytes=scenePrefix[0]&255;
            if(count*8!=bytes)return -1;
            for(int at=0;at<bytes;at++)if(sceneData[4+at]!=oam[at])return -1;
            return count;
        }
        public boolean chestOpened(int id){return id>=0&&id<337&&(saveData[0x6ac+(id>>>3)]&(1<<(id&7)))!=0;}
        public boolean eventSwitch(int id){return chestOpened(id);}
    }
}