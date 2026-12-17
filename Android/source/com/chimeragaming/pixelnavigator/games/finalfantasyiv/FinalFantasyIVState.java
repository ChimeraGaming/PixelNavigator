package com.chimeragaming.pixelnavigator.games.finalfantasyiv;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Read-only native FFIV Advance USA state. Addresses are shared by Bit Improvement 1.0a. */
public final class FinalFantasyIVState {
    public static final long GAME_POINTER=0x02000400L;
    public static final int ACTOR_SIZE=0x64,ACTOR_COUNT=32;
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private final Map<Long,byte[]> romCache=new HashMap<>();
    private long cachedGame,cachedScene,cachedManager,cachedVramStart,cachedVramEnd;
    private int cachedMap=-1,cachedTarget=-1,cachedWorld=-1;
    private boolean verified;
    private long verifiedAt;
    public volatile String status="Waiting for Final Fantasy IV";

    public FinalFantasyIVState(Object client)throws Exception{
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> ranges,long address,int size)throws Exception{
        for(int at=0;at<size;at+=1024)ranges.add(pair.newInstance(address+at,Math.min(1024,size-at)));
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> ranges)throws Exception{
        return (Map<Long,byte[]>)read.invoke(client,ranges,250L);
    }
    private static byte[] get(Map<Long,byte[]> data,long address,int size){
        byte[] result=new byte[size];
        for(int at=0;at<size;){
            long current=address+at;byte[] found=null;int source=0;
            for(Map.Entry<Long,byte[]> entry:data.entrySet()){
                long offset=current-entry.getKey();byte[] value=entry.getValue();
                if(value!=null&&offset>=0&&offset<value.length){found=value;source=(int)offset;break;}
            }
            if(found==null)return null;
            int count=Math.min(size-at,found.length-source);System.arraycopy(found,source,result,at,count);at+=count;
        }
        return result;
    }
    private static boolean header(byte[] bytes){
        return bytes!=null&&bytes.length>=30&&"FF4ADVANCE".equals(new String(bytes,0,10,StandardCharsets.US_ASCII))
                &&"BZ4E".equals(new String(bytes,12,4,StandardCharsets.US_ASCII))&&(bytes[28]&255)==0;
    }
    private static boolean ram(long pointer,int size){return (pointer&3)==0&&pointer>=0x02000000L&&pointer+size<=0x02040000L;}
    private static boolean rom(long pointer,int size){return (pointer&1)==0&&pointer>=0x08000000L&&pointer+size<=0x08800000L;}
    public static int half(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    public static int signedHalf(byte[] data,int at){return (short)half(data,at);}
    public static long word(byte[] data,int at){return (data[at]&255L)|((data[at+1]&255L)<<8)|((data[at+2]&255L)<<16)|((data[at+3]&255L)<<24);}
    private static float coordinate(byte[] bytes,int at){return signedHalf(bytes,at)+half(bytes,at+2)/65536f;}

    public Snapshot readNative(){
        try{
            long now=System.nanoTime();boolean verify=!verified||now-verifiedAt>1_000_000_000L;
            if(cachedGame!=0)return readWarm(now,verify);
            List<Object> ranges=new ArrayList<>();request(ranges,GAME_POINTER,4);
            if(verify){request(ranges,0x080000a0L,30);request(ranges,0x08068fe8L,8);}
            if(!romCache.containsKey(0x080f2560L))request(ranges,0x080f2560L,420);
            Map<Long,byte[]> values=batch(ranges);byte[] worldRecords=get(values,0x080f2560L,420);if(worldRecords!=null)romCache.put(0x080f2560L,worldRecords);byte[] pointer=get(values,GAME_POINTER,4);
            if(pointer==null){status="Connection interrupted";return null;}
            if(verify){
                byte[] gameHeader=get(values,0x080000a0L,30),getter=get(values,0x08068fe8L,8);
                if(!header(gameHeader)||getter==null||!Arrays.equals(getter,new byte[]{1,0x48,0,0x68,0x70,0x47,0,0})){
                    verified=false;romCache.clear();status="Different game";return null;
                }
                verified=true;verifiedAt=now;
            }
            long game=word(pointer,0);if(!ram(game,0x7918)){status="Waiting for gameplay";return null;}
            ranges=new ArrayList<>();request(ranges,game,0x44c);request(ranges,game+0x8dc,0x12c);
            request(ranges,game+0xe08,0xd4);request(ranges,game+0x7614,0xc0);
            Map<Long,byte[]> state=batch(ranges);values.putAll(state);
            byte[] mode=get(values,game+0x7614,0xc0);if(mode==null){status="Connection interrupted";return null;}
            long scene=word(mode,0x14),manager=word(mode,0x18);int currentMode=half(mode,8);
            if(currentMode==6||currentMode==10){
                ranges=new ArrayList<>();
                if(ram(scene,0x8124)){request(ranges,scene+0x6674,0x40);request(ranges,scene+0x8120,4);}
                if(ram(manager,0xa8+ACTOR_SIZE*ACTOR_COUNT))request(ranges,manager+0xa8,ACTOR_SIZE*ACTOR_COUNT);
                request(ranges,0x05000000L,1024);request(ranges,0x07000000L,1024);request(ranges,0x04000000L,0x60);
                request(ranges,game+0x7614,0xc0);request(ranges,GAME_POINTER,4);
                Map<Long,byte[]> actors=batch(ranges);
                if(!stable(values,actors,game)){status="Entering area";return null;}
                values.putAll(actors);
                byte[] pool=get(values,manager+0xa8,ACTOR_SIZE*ACTOR_COUNT);
                if(pool!=null){
                    long first=0x06018000L,last=0x06010000L;ranges=new ArrayList<>();
                    for(int i=0;i<ACTOR_COUNT;i++){
                        int at=i*ACTOR_SIZE;long vram=word(pool,at+0x24),layout=word(pool,at+0x30);int count=half(pool,at+0x28);
                        if(vram>=0x06010000L&&vram+count<=0x06018000L&&count>0){first=Math.min(first,vram);last=Math.max(last,vram+count);}
                        if(rom(layout,1024)&&!romCache.containsKey(layout)){request(ranges,layout,1024);romCache.put(layout,null);}
                    }
                    if(last>first)request(ranges,first,(int)(last-first));
                    if(ram(scene,0x8124))request(ranges,scene+0x8120,4);
                    request(ranges,game+0x7614,0xc0);request(ranges,GAME_POINTER,4);
                    Map<Long,byte[]> render=batch(ranges);
                    if(!stable(values,render,game)){status="Entering area";return null;}
                    for(Long address:new ArrayList<>(romCache.keySet()))if(romCache.get(address)==null){byte[] layout=get(render,address,1024);if(layout!=null)romCache.put(address,layout);else romCache.remove(address);}
                    values.putAll(render);
                }
            }
            return finish(values,game,now);
        }catch(Exception error){cachedGame=0;status="Connection interrupted";return null;}
    }
    private Snapshot readWarm(long now,boolean verify)throws Exception{
        long game=cachedGame,scene=cachedScene,manager=cachedManager;
        List<Object> ranges=new ArrayList<>();
        request(ranges,game,0x44c);request(ranges,game+0x8dc,0x12c);request(ranges,game+0xe08,0xd4);
        request(ranges,game+0x7614,0xc0);request(ranges,scene+0x6674,0x40);request(ranges,scene+0x8120,4);
        request(ranges,manager+0xa8,ACTOR_SIZE*ACTOR_COUNT);
        request(ranges,0x05000000L,1024);request(ranges,0x07000000L,1024);request(ranges,0x04000000L,0x60);
        if(cachedVramEnd>cachedVramStart)request(ranges,cachedVramStart,(int)(cachedVramEnd-cachedVramStart));
        if(verify){request(ranges,0x080000a0L,30);request(ranges,0x08068fe8L,8);}
        request(ranges,GAME_POINTER,4);request(ranges,game+0x7668,4);request(ranges,game+0x761c,4);
        Map<Long,byte[]> values=batch(ranges);byte[] pointer=get(values,GAME_POINTER,4),state=get(values,game+0x7614,0xc0),world=get(values,scene+0x8120,4);
        if(pointer==null||state==null||world==null){cachedGame=0;status="Connection interrupted";return null;}
        byte[] lastMap=get(values,game+0x7668,4),lastMode=get(values,game+0x761c,4);
        if(lastMap==null||lastMode==null||half(lastMap,0)!=half(state,0x54)||half(lastMap,2)!=half(state,0x56)||half(lastMode,0)!=half(state,8)
                ||word(pointer,0)!=game||word(state,0x14)!=scene||word(state,0x18)!=manager
                ||half(state,0x54)!=cachedMap||half(state,0x56)!=cachedTarget||(int)word(world,0)!=cachedWorld){
            cachedGame=0;status="Entering area";return null;
        }
        if(verify){
            byte[] gameHeader=get(values,0x080000a0L,30),getter=get(values,0x08068fe8L,8);
            if(!header(gameHeader)||getter==null||!Arrays.equals(getter,new byte[]{1,0x48,0,0x68,0x70,0x47,0,0})){
                cachedGame=0;verified=false;romCache.clear();status="Different game";return null;
            }
            verified=true;verifiedAt=now;
        }
        byte[] pool=get(values,manager+0xa8,ACTOR_SIZE*ACTOR_COUNT);
        if(pool==null){cachedGame=0;status="Connection interrupted";return null;}
        long first=0x06018000L,last=0x06010000L;ranges=new ArrayList<>();
        for(int i=0;i<ACTOR_COUNT;i++){
            int at=i*ACTOR_SIZE;long graphics=word(pool,at+0x24),layout=word(pool,at+0x30);int size=half(pool,at+0x28);
            if(graphics>=0x06010000L&&graphics+size<=0x06018000L&&size>0){first=Math.min(first,graphics);last=Math.max(last,graphics+size);}
            if(rom(layout,1024)&&!romCache.containsKey(layout)){request(ranges,layout,1024);romCache.put(layout,null);}
        }
        if(last>first&&(first<cachedVramStart||last>cachedVramEnd))request(ranges,first,(int)(last-first));
        if(!ranges.isEmpty()){
            request(ranges,game+0x7614,0xc0);request(ranges,scene+0x8120,4);request(ranges,GAME_POINTER,4);
            Map<Long,byte[]> extra=batch(ranges);byte[] selected=get(extra,scene+0x8120,4);
            if(!stable(values,extra,game)||selected==null||word(selected,0)!=word(world,0)){cachedGame=0;status="Entering area";return null;}
            for(Long address:new ArrayList<>(romCache.keySet()))if(romCache.get(address)==null){byte[] layout=get(extra,address,1024);if(layout!=null)romCache.put(address,layout);else romCache.remove(address);}
            values.putAll(extra);
        }
        return finish(values,game,now);
    }
    private Snapshot finish(Map<Long,byte[]> values,long game,long now){
        values.putAll(romCache);Snapshot result=decode(values,game,now);
        if(result==null){cachedGame=0;status="Entering area";return null;}
        for(Actor actor:result.actors)if(!actor.hidden&&(actor.tiles==null||actor.chunks.isEmpty())){cachedGame=0;status="Connection interrupted";return null;}
        cachedGame=0;
        byte[] state=get(values,game+0x7614,0xc0);
        long scene=word(state,0x14),manager=word(state,0x18);byte[] world=get(values,scene+0x8120,4);
        if((result.field||result.menu)&&!result.transitioning&&ram(scene,0x8124)&&ram(manager,0xa8+ACTOR_SIZE*ACTOR_COUNT)&&world!=null){
            cachedGame=game;cachedScene=scene;cachedManager=manager;cachedMap=result.mapId;cachedTarget=result.targetMapId;cachedWorld=(int)word(world,0);
            cachedVramStart=0x06018000L;cachedVramEnd=0x06010000L;
            for(Actor actor:result.actors){cachedVramStart=Math.min(cachedVramStart,actor.graphicsAddress);if(actor.tiles!=null)cachedVramEnd=Math.max(cachedVramEnd,actor.graphicsAddress+actor.tiles.length);}
        }
        status=result.statusString;return result;
    }
    private static boolean stable(Map<Long,byte[]> before,Map<Long,byte[]> after,long game){
        byte[] pointer=get(after,GAME_POINTER,4),a=get(before,game+0x7614,0xc0),b=get(after,game+0x7614,0xc0);
        return pointer!=null&&word(pointer,0)==game&&a!=null&&b!=null&&half(a,8)==half(b,8)
                &&half(a,0x54)==half(b,0x54)&&half(a,0x56)==half(b,0x56)&&word(a,0x18)==word(b,0x18);
    }
    private static Snapshot decode(Map<Long,byte[]> memory,long game,long now){
        byte[] state=get(memory,game+0x7614,0xc0),party=get(memory,game,0x44c);
        if(state==null||party==null)return null;
        int mode=half(state,8),previousMode=half(state,10),map=half(state,0x54),target=half(state,0x56);
        if(map>=499||target>=499)return null;
        long scene=word(state,0x14),manager=word(state,0x18),player=word(state,0x1c);
        byte[] sceneData=get(memory,scene+0x6674,0x40),pool=get(memory,manager+0xa8,ACTOR_SIZE*ACTOR_COUNT);
        int width=0,height=0,cameraX=0,cameraY=0;
        if(sceneData!=null){width=half(sceneData,0);height=half(sceneData,2);cameraX=signedHalf(sceneData,8);cameraY=signedHalf(sceneData,10);}
        int worldRecord=-1;
        if(map==0||map==1||map==2||map==350){
            byte[] selected=get(memory,scene+0x8120,4);worldRecord=selected==null?-1:(int)word(selected,0);
            byte[] dimensions=worldRecord>=0&&worldRecord<5?get(memory,0x080f2560L+worldRecord*84+52,4):null;
            width=dimensions==null?0:half(dimensions,0)/16;height=dimensions==null?0:half(dimensions,2)/16;
        }
        List<Actor> actors=new ArrayList<>();boolean field=(mode==6||(mode==10&&previousMode==6))&&map==target;
        if(field&&pool!=null){
            for(int index=0;index<ACTOR_COUNT;index++){
                int at=index*ACTOR_SIZE,flags=half(pool,at+0x20),size=half(pool,at+0x28),packed=half(pool,at+0x34);
                long graphics=word(pool,at+0x24),layout=word(pool,at+0x30);boolean isPlayer=manager+0xa8+at==player;
                if(graphics<0x06010000L||graphics+size>0x06018000L||size==0||!rom(layout,8))continue;
                byte[] tiles=get(memory,graphics,size),geometry=get(memory,layout,1024);List<Chunk> chunks=new ArrayList<>();
                if(geometry!=null)for(int p=0;p+8<=geometry.length;p+=8){if(half(geometry,p)==0x8000)break;chunks.add(new Chunk(signedHalf(geometry,p),signedHalf(geometry,p+2),(int)word(geometry,p+4)));}
                boolean hidden=(flags&1)==0||((flags&8)!=0&&(half(state,6)&8)!=0);
                int direction=pool[at+0x58]&255,offsetY=0;
                if(isPlayer||(half(state,0)&0x800)==0)offsetY=-2;
                if(direction!=0&&direction!=4&&direction!=0x80&&direction!=0x84)offsetY-=pool[at+0x4c]&255;
                int bucket=isPlayer?4:(half(state,0)&0x800)!=0?((pool[at+0x4e]&255)==0x6b||(pool[at+0x4e]&255)==0x6c?9:3)
                        :(flags&0x400)!=0?pool[at+0x4d]&255:((signedHalf(pool,at+0x14)-(cameraY&255))&255)>>>4;
                bucket=Math.min(bucket&255,9);
                actors.add(new Actor(index,pool[at+0x4e]&255,pool[at+0x4b]&255,direction,flags,coordinate(pool,at+0x10),coordinate(pool,at+0x14),
                        isPlayer,hidden,offsetY,(packed>>>9)&7,packed,pool[at+0x36]&255,bucket,((pool[at+0x36]&0x10)!=0||((pool[at+0x36]&8)!=0&&(half(state,0)&8)==0&&(half(state,6)&1)!=0))?2:255,graphics,layout,tiles,Collections.unmodifiableList(chunks)));
            }
        }
        byte[] displayedOam=get(memory,0x07000000L,1024);
        if(displayedOam!=null)for(int i=0;i<actors.size();i++){
            Actor actor=actors.get(i);int sameGraphics=0;for(Actor other:actors)if(other.graphicsAddress==actor.graphicsAddress)sameGraphics++;
            if(sameGraphics==1)actors.set(i,displayed(actor,displayedOam,cameraX,cameraY));
        }
        List<PartyMember> members=new ArrayList<>();int[] slots=new int[5];
        for(int i=0;i<5;i++){
            int id=party[2+i]&255;slots[i]=id;if(id>=15)continue;int at=id*0x48;
            members.add(new PartyMember(i,id,party[at+0x1e]&255,party[at+0x1f]&255,half(party,at+0x14),half(party,at+0x16),half(party,at+0x18),half(party,at+0x1a),half(party,at+0x1c)));
        }
        return new Snapshot(game,mode,previousMode,map,target,half(state,0x58),worldRecord,width,height,cameraX,cameraY,Collections.unmodifiableList(actors),
                Collections.unmodifiableList(members),slots,get(memory,game+0x8dc,0x12c),get(memory,game+0xe08,0xd4),
                get(memory,0x05000000L,1024),get(memory,0x07000000L,1024),get(memory,0x04000000L,0x60),now);
    }
    private static int wrappedDifference(int value,int expected,int modulus){
        int difference=(value-expected)&(modulus-1);return difference>=modulus/2?difference-modulus:difference;
    }
    private static Actor displayed(Actor actor,byte[] oam,int cameraX,int cameraY){
        if(actor.hidden||actor.chunks.isEmpty())return actor;
        Integer offsetX=null,offsetY=null;int matched=0,count=Math.min(actor.chunkLimit,actor.chunks.size());
        for(int c=0;c<count;c++){
            Chunk chunk=actor.chunks.get(c);int packed=actor.packedAttributes+chunk.flags;
            int tile=packed&511,bank=(packed>>>9)&7,found=-1,hits=0;
            boolean flipX=chunk.flipX^actor.horizontalFlip;
            for(int slot=0;slot<128;slot++){
                int at=slot*8,a0=half(oam,at),a1=half(oam,at+2),a2=half(oam,at+4);
                if((a0&0x300)!=0||(a2&1023)!=tile||(a2>>>12)!=bank
                        ||((a1&0x1000)!=0)!=flipX||((a1&0x2000)!=0)!=chunk.flipY)continue;
                found=at;hits++;
            }
            if(hits!=1)continue;
            int x=actor.horizontalFlip?-(chunk.x+8):chunk.x;
            int dx=wrappedDifference(half(oam,found+2)&511,(int)actor.worldX-cameraX+x,512);
            int dy=wrappedDifference(half(oam,found)&255,(int)actor.worldY-cameraY+chunk.y,256);
            if(offsetX!=null&&(offsetX!=dx||offsetY!=dy))return actor;
            offsetX=dx;offsetY=dy;matched++;
        }
        return matched>=2?new Actor(actor,offsetX,offsetY):actor;
    }
    public static Snapshot decodeCaptured(byte[] cartridge,byte[] ewram,byte[] vram,byte[] palette,byte[] oam,byte[] io){
        if(cartridge==null||cartridge.length!=0x800000||ewram==null||ewram.length!=0x40000||!header(Arrays.copyOfRange(cartridge,0xa0,0xbe)))return null;
        Map<Long,byte[]> memory=new HashMap<>();memory.put(0x08000000L,cartridge);memory.put(0x02000000L,ewram);
        if(vram!=null)memory.put(0x06000000L,vram);if(palette!=null)memory.put(0x05000000L,palette);
        if(oam!=null)memory.put(0x07000000L,oam);if(io!=null)memory.put(0x04000000L,io);
        long game=word(ewram,0x400);return ram(game,0x7918)?decode(memory,game,0):null;
    }
    public static final class Chunk{
        public final int x,y,flags,tile;public final boolean flipX,flipY;
        Chunk(int x,int y,int flags){this.x=x;this.y=y;this.flags=flags;tile=flags&0x3ff;flipX=(flags&0x4000)!=0;flipY=(flags&0x8000)!=0;}
    }
    public static final class Actor{
        public final int index,spriteId,animationSelector,frame=-1,direction,flags,drawOffsetX,drawOffsetY,paletteBank,packedAttributes,renderFlags,drawBucket,chunkLimit;
        public final float worldX,worldY,x,y;public final boolean player,hidden,horizontalFlip,hardwarePosition;
        public final long graphicsAddress,layoutAddress;public final byte[] tiles;public final List<Chunk> chunks;
        Actor(int index,int sprite,int selector,int direction,int flags,float x,float y,boolean player,boolean hidden,int offsetY,int bank,int packed,int renderFlags,int bucket,int chunkLimit,long graphics,long layout,byte[] tiles,List<Chunk> chunks){
            this.index=index;spriteId=sprite;animationSelector=selector;this.direction=direction;this.flags=flags;worldX=x;worldY=y;this.x=x;this.y=y;
            this.player=player;this.hidden=hidden;drawOffsetX=0;drawOffsetY=offsetY;hardwarePosition=false;paletteBank=bank;packedAttributes=packed;this.renderFlags=renderFlags;drawBucket=bucket;this.chunkLimit=chunkLimit;horizontalFlip=(renderFlags&1)!=0;graphicsAddress=graphics;layoutAddress=layout;this.tiles=tiles;this.chunks=chunks;
        }
        private Actor(Actor actor,int offsetX,int offsetY){
            index=actor.index;spriteId=actor.spriteId;animationSelector=actor.animationSelector;direction=actor.direction;flags=actor.flags;
            worldX=actor.worldX;worldY=actor.worldY;x=actor.x;y=actor.y;player=actor.player;hidden=actor.hidden;
            drawOffsetX=offsetX;drawOffsetY=offsetY;hardwarePosition=true;paletteBank=actor.paletteBank;packedAttributes=actor.packedAttributes;
            renderFlags=actor.renderFlags;drawBucket=actor.drawBucket;chunkLimit=actor.chunkLimit;horizontalFlip=actor.horizontalFlip;
            graphicsAddress=actor.graphicsAddress;layoutAddress=actor.layoutAddress;tiles=actor.tiles;chunks=actor.chunks;
        }
    }
    public static final class PartyMember{
        public final int slot,index,characterId,level,hp,maxHp,mp,maxMp,status;
        PartyMember(int slot,int index,int id,int level,int hp,int maxHp,int mp,int maxMp,int status){this.slot=slot;this.index=index;characterId=id;this.level=level;this.hp=hp;this.maxHp=maxHp;this.mp=mp;this.maxMp=maxMp;this.status=status;}
    }
    public static final class Snapshot{
        public final long gameAddress,capturedAt;public final int mode,previousMode,mapId,targetMapId,mapType,worldRecord,width,height,cameraX,cameraY;
        public final boolean field,battle,menu,title,world,transitioning;public final String statusString;
        public final List<Actor> actors;public final Actor player;public final List<PartyMember> party;public final int[] partySlots;
        public final byte[] eventFlags,extendedEventFlags,palette,oam,io;
        Snapshot(long game,int mode,int previous,int map,int target,int type,int worldRecord,int width,int height,int cameraX,int cameraY,List<Actor> actors,List<PartyMember> party,int[] slots,byte[] flags,byte[] extended,byte[] palette,byte[] oam,byte[] io,long now){
            gameAddress=game;capturedAt=now;this.mode=mode;previousMode=previous;mapId=map;targetMapId=target;mapType=type;this.worldRecord=worldRecord;this.width=width;this.height=height;this.cameraX=cameraX;this.cameraY=cameraY;
            field=mode==6;menu=mode==10;battle=mode==7||mode==8;title=mode==0||mode==1;world=map==0||map==1||map==2||map==350;
            transitioning=map!=target;statusString=transitioning&&field?"Entering area":battle?"Battle":menu?"Menu":title?"Title":field?"Live":"Waiting for gameplay";
            this.actors=actors;Actor found=null;for(Actor actor:actors)if(actor.player)found=actor;player=found;this.party=party;partySlots=slots;
            eventFlags=flags;extendedEventFlags=extended;this.palette=palette;this.oam=oam;this.io=io;
        }
        public boolean eventSwitch(int id){
            if(id<0)return false;byte[] flags=eventFlags;if(id>=0x960){id-=0x960;flags=extendedEventFlags;}
            return flags!=null&&(id>>>3)<flags.length&&(flags[id>>>3]&(1<<(id&7)))!=0;
        }
    }
}
