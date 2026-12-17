package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Reads the original FF1 field engine without changing game memory. */
public final class DawnOfSoulsState {
    public static final int MAP_COUNT=212;
    private static final long STATE=0x02001f1cL,MAP_TABLE=0x0821f274L;
    private static final int STATE_SIZE=0x198,SCENE_OFFSET=0xbe0;
    private static final int PLAYER_OFFSET=0x9050,ACTOR_OFFSET=0x90ec,ACTOR_SIZE=0xac,ACTOR_COUNT=38;
    private static final int ACTORS_SIZE=ACTOR_OFFSET+ACTOR_SIZE*ACTOR_COUNT-PLAYER_OFFSET;
    private static final String TABLE_SHA256="272135950ad468a1f0b9fcd2eef944bd5fd337e81618b9c8dd8723401f7e7c88";
    private static final byte[] PATCH={(byte)0x6c,(byte)0x82,(byte)0x89,(byte)0x82,(byte)0x8e,(byte)0x82,(byte)0x84,(byte)0x81,
            (byte)0x40,(byte)0x82,(byte)0x61,(byte)0x82,(byte)0x81,(byte)0x82,(byte)0x8c,(byte)0x82};
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private byte[] records;
    private boolean verified;
    private long verifiedAt;
    public volatile String status="Waiting for Final Fantasy I";

    public DawnOfSoulsState(Object client)throws Exception{
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }

    private void request(List<Object> ranges,long address,int size)throws Exception{
        // Keep each UDP response below the native command interface limit.
        for(int offset=0;offset<size;offset+=1024)
            ranges.add(pair.newInstance(address+offset,Math.min(1024,size-offset)));
    }
    private static byte[] bytes(Map<Long,byte[]> values,long address,int size){
        byte[] output=new byte[size];
        for(int offset=0;offset<size;offset+=1024){
            byte[] part=values.get(address+offset);int count=Math.min(1024,size-offset);
            if(part==null||part.length!=count)return null;
            System.arraycopy(part,0,output,offset,count);
        }
        return output;
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> ranges)throws Exception{
        return (Map<Long,byte[]>)read.invoke(client,ranges,250L);
    }
    private static String digest(byte[] value)throws Exception{
        byte[] raw=MessageDigest.getInstance("SHA-256").digest(value);
        StringBuilder text=new StringBuilder();
        for(byte b:raw)text.append(String.format(java.util.Locale.ROOT,"%02x",b&255));
        return text.toString();
    }
    private static boolean header(byte[] value){
        return value!=null&&value.length==30
                &&"FF1&2DAWNOFS".equals(new String(value,0,12,StandardCharsets.US_ASCII))
                &&"BFFE".equals(new String(value,12,4,StandardCharsets.US_ASCII))
                &&value[18]==(byte)0x96&&value[28]==0;
    }

    public Snapshot readNative(){
        try{
            long now=System.nanoTime();
            boolean verify=!verified||now-verifiedAt>=1_000_000_000L;
            List<Object> ranges=new ArrayList<>();
            if(verify){request(ranges,0x080000a0L,30);request(ranges,0x0819a324L,PATCH.length);}
            if(records==null)request(ranges,MAP_TABLE,MAP_COUNT*32);
            request(ranges,STATE,STATE_SIZE);
            Map<Long,byte[]> initial=batch(ranges);
            if(verify){
                byte[] game=bytes(initial,0x080000a0L,30),patch=bytes(initial,0x0819a324L,PATCH.length);
                if(game==null||patch==null){status="Connection interrupted";return null;}
                if(!header(game)){reset();status="Different game";return null;}
                if(!Arrays.equals(patch,PATCH)){reset();status="Different game";return null;}
                verified=true;verifiedAt=now;
            }
            if(records==null){
                byte[] loaded=bytes(initial,MAP_TABLE,MAP_COUNT*32);
                if(loaded==null){status="Connection interrupted";return null;}
                if(!TABLE_SHA256.equals(digest(loaded))){reset();status="Different game";return null;}
                records=loaded;
            }
            byte[] before=bytes(initial,STATE,STATE_SIZE);
            if(before==null){status="Connection interrupted";return null;}
            if(DawnOfSoulsTitleState.shell(before)){status="Title Select";return null;}
            if(before[4]==0&&word(before,8)==0x08edc468L){status="Final Fantasy II";return null;}
            long root=word(before,0)+16;
            int mapId=integer(before,4);
            if(!ewram(root,ACTOR_OFFSET+ACTOR_COUNT*ACTOR_SIZE)||mapId<0||mapId>=MAP_COUNT){
                status="Waiting for Final Fantasy I gameplay";return null;
            }
            ranges=new ArrayList<>();
            request(ranges,root+SCENE_OFFSET,0x40);
            request(ranges,root+PLAYER_OFFSET,ACTORS_SIZE);
            if(mapId>=135){request(ranges,root+0x768,4);request(ranges,0x020024b8L,2);}
            // Recheck identity after dependent reads. A transition never reuses old actors.
            request(ranges,STATE,STATE_SIZE);
            Map<Long,byte[]> latest=batch(ranges);
            byte[] scene=bytes(latest,root+SCENE_OFFSET,0x40);
            byte[] actors=bytes(latest,root+PLAYER_OFFSET,ACTORS_SIZE);
            byte[] after=bytes(latest,STATE,STATE_SIZE);
            if(scene==null||actors==null||after==null){status="Connection interrupted";return null;}
            if(word(before,0)!=word(after,0)||integer(before,4)!=integer(after,4)){
                status="Entering area";return null;
            }
            Soc soc=Soc.NONE;
            if(mapId>=135){
                byte[] pointer=bytes(latest,root+0x768,4),floor=bytes(latest,0x020024b8L,2);
                if(pointer!=null&&floor!=null&&ewram(word(pointer,0),6)){
                    long temporary=word(pointer,0);
                    ranges=new ArrayList<>();request(ranges,temporary,6);
                    request(ranges,root+0x768,4);request(ranges,0x020024b8L,2);request(ranges,STATE,8);
                    Map<Long,byte[]> detail=batch(ranges);
                    byte[] flags=bytes(detail,temporary,6),identity=bytes(detail,STATE,8);
                    byte[] currentPointer=bytes(detail,root+0x768,4),currentFloor=bytes(detail,0x020024b8L,2);
                    if(identity==null||currentPointer==null||currentFloor==null){status="Connection interrupted";return null;}
                    if(word(identity,0)!=word(after,0)||integer(identity,4)!=mapId
                            ||word(currentPointer,0)!=temporary||!Arrays.equals(floor,currentFloor)){
                        status="Entering area";return null;
                    }
                    if(flags!=null)soc=Soc.decode(floor,flags);
                }
            }
            Snapshot value=decode(records,after,scene,actors,root,now,soc);
            status=value==null?"Entering area":"Live";
            return value;
        }catch(Exception error){status="Connection interrupted";return null;}
    }
    private void reset(){verified=false;records=null;verifiedAt=0;}
    private static boolean ewram(long pointer,int size){
        return (pointer&3)==0&&pointer>=0x02000000L&&pointer+size<=0x02040000L;
    }
    private static boolean rom(long pointer){return (pointer&1)==0&&pointer>=0x08000000L&&pointer<0x09000000L;}
    public static int half(byte[] data,int offset){return (data[offset]&255)|((data[offset+1]&255)<<8);}
    public static int signedHalf(byte[] data,int offset){return (short)half(data,offset);}
    public static int integer(byte[] data,int offset){return (int)word(data,offset);}
    public static long word(byte[] data,int offset){return (data[offset]&255L)|((data[offset+1]&255L)<<8)
            |((data[offset+2]&255L)<<16)|((data[offset+3]&255L)<<24);}

    private static final class NativeDraw{
        final Actor actor;final int bucket,key;int call;
        final List<NativeDraw> children=new ArrayList<>();
        NativeDraw(Actor actor,byte[] pool){
            this.actor=actor;int at=actor.player?0:ACTOR_OFFSET-PLAYER_OFFSET+actor.slot*ACTOR_SIZE;
            bucket=integer(pool,at+0x60);key=integer(pool,at+0x44);
        }
    }
    private static boolean enqueue(List<List<NativeDraw>> buckets,NativeDraw value){
        if(value.bucket<0||value.bucket>=4)return false;
        List<NativeDraw> queue=buckets.get(value.bucket);int at=0;
        while(at<queue.size()&&value.key<=queue.get(at).key)at++;
        queue.add(at,value);return true;
    }
    private static void nativeCalls(NativeDraw value,List<NativeDraw> calls){
        value.call=calls.size();calls.add(value);
        for(NativeDraw child:value.children)nativeCalls(child,calls);
    }
    private static int[] drawRanks(byte[] pool,List<Actor> actors,Actor player){
        List<List<NativeDraw>> buckets=new ArrayList<>();for(int i=0;i<4;i++)buckets.add(new ArrayList<>());
        if(player!=null&&!enqueue(buckets,new NativeDraw(player,pool)))return null;
        NativeDraw attachment=null;
        for(Actor actor:actors){
            NativeDraw value=new NativeDraw(actor,pool);
            if((actor.flags&0x8000)!=0){
                if(attachment==null){attachment=value;if(!enqueue(buckets,value))return null;}
                else attachment.children.add(value);
            }else if(!enqueue(buckets,value))return null;
        }
        List<NativeDraw> calls=new ArrayList<>();
        for(List<NativeDraw> bucket:buckets)for(NativeDraw value:bucket)nativeCalls(value,calls);
        calls.sort((a,b)->{
            int priority=Integer.compare((b.actor.flags>>>24)&3,(a.actor.flags>>>24)&3);
            return priority!=0?priority:Integer.compare(b.call,a.call);
        });
        int[] ranks=new int[ACTOR_COUNT+1];Arrays.fill(ranks,Integer.MIN_VALUE);
        for(int i=0;i<calls.size();i++)ranks[calls.get(i).actor.slot+1]=i;
        return ranks;
    }
    private static Actor ordered(Actor actor,int rank){
        return new Actor(actor.slot,actor.spriteId,actor.x,actor.y,actor.direction,actor.flags,actor.frameAddress,actor.player,
                actor.drawOffsetX,actor.drawOffsetY,actor.paletteBank,rank);
    }

    private static Snapshot decode(byte[] records,byte[] state,byte[] scene,byte[] pool,long root,long now,Soc soc){
        int mapId=integer(state,4);
        if(mapId<0||mapId>=MAP_COUNT||integer(scene,12)!=mapId)return null;
        int record=mapId*32;
        long layout=word(records,record),buffer=word(scene,24);
        int tileset=integer(records,record+4),width=integer(scene,32),height=integer(scene,36);
        if(!rom(layout)||word(scene,20)!=layout||!ewram(buffer,8)
                ||word(scene,40)!=buffer+8||tileset<0||tileset>=60
                ||integer(records,record+8)!=integer(scene,48)
                ||width<1||height<1||width>512||height>512)return null;
        if(!ewram(buffer,8+width*height*2))return null;
        int playerX=signedHalf(state,12),playerY=signedHalf(state,14),direction=integer(state,16);
        if(playerX<0||playerY<0||playerX>=width*16||playerY>=height*16)return null;
        int playerFlags=(pool[0x88]&255)|((integer(pool,0x3c)&3)<<24),playerSprite=pool[0]&255;
        long playerFrame=word(pool,0x1c);
        Actor player=null;
        if((playerFlags&1)!=0&&rom(playerFrame))
            // The player uses its native draw anchor; NPC-only offsets at
            // +64/+66 are uninitialized padding in the shorter player record.
            player=new Actor(-1,playerSprite,playerX,playerY,direction,playerFlags,playerFrame,true,
                    signedHalf(pool,0x34)-120,signedHalf(pool,0x36)-80);
        int modeMask=integer(scene,48)!=1?0x18:(integer(scene,16)==0?0x10:0x08);
        List<Actor> actors=new ArrayList<>();
        for(int slot=0;slot<ACTOR_COUNT;slot++){
            int at=ACTOR_OFFSET-PLAYER_OFFSET+slot*ACTOR_SIZE;
            int flags=half(pool,at+0x88);
            long frame=word(pool,at+0x1c);
            // The native field draw loop requires both allocation and visibility.
            if((flags&3)!=3||(flags&modeMask)==0||!rom(frame))continue;
            int x=signedHalf(state,0x28+slot*8),y=signedHalf(state,0x2a+slot*8);
            if(x<0||y<0||x>=width*16||y>=height*16)continue;
            actors.add(new Actor(slot,pool[at]&255,x,y,integer(state,0x2c+slot*8),flags|((integer(pool,at+0x3c)&3)<<24),frame,false,signedHalf(pool,at+0x64),signedHalf(pool,at+0x66)-3));
        }
        int[] ranks=drawRanks(pool,actors,player);if(ranks==null)return null;
        if(player!=null)player=ordered(player,ranks[0]);
        List<Actor> orderedActors=new ArrayList<>();for(Actor actor:actors)orderedActors.add(ordered(actor,ranks[actor.slot+1]));
        boolean alternate=integer(scene,48)==1&&integer(scene,16)==1;
        byte[] chests=Arrays.copyOfRange(state,0x158,0x178);
        return new Snapshot(mapId,width*16,height*16,tileset,alternate,playerX,playerY,direction,
                root,layout,buffer,Collections.unmodifiableList(orderedActors),player,chests,Arrays.copyOfRange(state,0x178,0x198),modeMask,now,soc,new int[]{signedHalf(pool,0x74),signedHalf(pool,0x76),signedHalf(pool,0x78),signedHalf(pool,0x7a)},integer(pool,0x3c)&3);
    }

    /** Decode a saved EWRAM fixture using the same validation as live reads. */
    public static Snapshot decodeCaptured(byte[] romBytes,byte[] ram){
        if(romBytes==null||ram==null||romBytes.length<0x21f274+MAP_COUNT*32||ram.length<0x20b4)return null;
        try{
            if(!header(Arrays.copyOfRange(romBytes,0xa0,0xbe))
                    ||!Arrays.equals(Arrays.copyOfRange(romBytes,0x19a324,0x19a324+PATCH.length),PATCH))return null;
            byte[] state=Arrays.copyOfRange(ram,0x1f1c,0x1f1c+STATE_SIZE);
            long root=word(state,0)+16;
            if(!ewram(root,ACTOR_OFFSET+ACTOR_COUNT*ACTOR_SIZE))return null;
            int offset=(int)(root-0x02000000L);
            if(offset+ACTOR_OFFSET+ACTOR_COUNT*ACTOR_SIZE>ram.length)return null;
            Soc soc=Soc.NONE;
            if(integer(state,4)>=135&&ram.length>0x24b9){
                long temporary=word(ram,offset+0x768);
                int at=(int)(temporary-0x02000000L);
                if(ewram(temporary,6)&&at+6<=ram.length)
                    soc=Soc.decode(Arrays.copyOfRange(ram,0x24b8,0x24ba),Arrays.copyOfRange(ram,at,at+6));
            }
            return decode(Arrays.copyOfRange(romBytes,0x21f274,0x21f274+MAP_COUNT*32),state,
                    Arrays.copyOfRange(ram,offset+SCENE_OFFSET,offset+SCENE_OFFSET+0x40),
                    Arrays.copyOfRange(ram,offset+PLAYER_OFFSET,offset+PLAYER_OFFSET+ACTORS_SIZE),root,System.nanoTime(),soc);
        }catch(RuntimeException invalid){return null;}
    }
    private static final class Soc{
        static final Soc NONE=new Soc(-1,-1,0,0,false);
        final int dungeon,floor,presence,collected;final boolean valid;
        Soc(int dungeon,int floor,int presence,int collected,boolean valid){
            this.dungeon=dungeon;this.floor=floor;this.presence=presence;this.collected=collected;this.valid=valid;
        }
        static Soc decode(byte[] floor,byte[] flags){
            int dungeon=floor[0]&255,level=floor[1]&255;
            return dungeon<4&&level<40?new Soc(dungeon,level,half(flags,2),half(flags,4),true):NONE;
        }
    }
    public static final class Actor{
        public final int slot,spriteId,x,y,direction,flags,drawOffsetX,drawOffsetY,paletteBank,drawOrder;
        public final long frameAddress;
        public final boolean player;
        Actor(int slot,int spriteId,int x,int y,int direction,int flags,long frame,boolean player,int offsetX,int offsetY){
            this(slot,spriteId,x,y,direction,flags,frame,player,offsetX,offsetY,-1);
        }
        Actor(int slot,int spriteId,int x,int y,int direction,int flags,long frame,boolean player,int offsetX,int offsetY,int paletteBank){
            this(slot,spriteId,x,y,direction,flags,frame,player,offsetX,offsetY,paletteBank,Integer.MIN_VALUE);
        }
        Actor(int slot,int spriteId,int x,int y,int direction,int flags,long frame,boolean player,int offsetX,int offsetY,int paletteBank,int drawOrder){
            this.slot=slot;this.spriteId=spriteId;this.x=x;this.y=y;this.direction=direction;
            this.flags=flags;frameAddress=frame;this.player=player;drawOffsetX=offsetX;drawOffsetY=offsetY;this.paletteBank=paletteBank;this.drawOrder=drawOrder;
        }
    }
    public static final class Snapshot{
        public final int gamePart,worldVariant;
        public final Map<Integer,Integer> doorTiles;
        public final int mapId,width,height,tilesetId,playerX,playerY,playerDirection;
        public final boolean alternateTerrain,chestsVisible,socValid;
        public final int socDungeon,socFloor,socPresenceMask,socCollectedMask;
        public final int actorModeMask,objectPriority;
        public final int openDoorX,openDoorY,openDoorOtherX,openDoorOtherY;
        public final long rootAddress,layoutAddress,layoutBuffer,capturedAtNanos;
        public final List<Actor> actors;
        public final Actor player;
        public final byte[] chestFlags,eventFlags,objectPalette;
        private Snapshot(int mapId,int width,int height,int tilesetId,boolean alternate,int x,int y,int direction,
                long root,long layout,long buffer,List<Actor> actors,Actor player,byte[] chests,byte[] events,int modeMask,long now,Soc soc,int[] doors,int objectPriority){
            this.objectPriority=objectPriority;
            objectPalette=new byte[0];worldVariant=0;doorTiles=Collections.emptyMap();gamePart=1;this.mapId=mapId;this.width=width;this.height=height;this.tilesetId=tilesetId;
            alternateTerrain=alternate;playerX=x;playerY=y;playerDirection=direction;
            rootAddress=root;layoutAddress=layout;layoutBuffer=buffer;
            this.actors=actors;this.player=player;chestFlags=chests;capturedAtNanos=now;
            actorModeMask=modeMask;chestsVisible=(modeMask&0x10)!=0;eventFlags=events;
            socValid=soc.valid;socDungeon=soc.dungeon;socFloor=soc.floor;
            socPresenceMask=soc.presence;socCollectedMask=soc.collected;
            openDoorX=doors[0];openDoorY=doors[1];openDoorOtherX=doors[2];openDoorOtherY=doors[3];
        }
        private Snapshot(int mapId,int width,int height,int tilesetId,int x,int y,int direction,
                long root,long layout,List<Actor> actors,Actor player,byte[] chests,byte[] palette,int variant,Map<Integer,Integer> doors,long now){
            objectPriority=0;objectPalette=palette;worldVariant=variant;doorTiles=Collections.unmodifiableMap(new java.util.LinkedHashMap<>(doors));gamePart=2;this.mapId=mapId;this.width=width;this.height=height;this.tilesetId=tilesetId;
            alternateTerrain=false;playerX=x;playerY=y;playerDirection=direction;
            rootAddress=root;layoutAddress=layout;layoutBuffer=0;
            this.actors=Collections.unmodifiableList(new ArrayList<>(actors));this.player=player;
            chestFlags=chests;eventFlags=new byte[0];capturedAtNanos=now;
            actorModeMask=0x18;chestsVisible=true;socValid=false;socDungeon=-1;socFloor=-1;
            socPresenceMask=0;socCollectedMask=0;openDoorX=openDoorY=openDoorOtherX=openDoorOtherY=-1;
        }
        public static Snapshot forFinalFantasy2(int mapId,int width,int height,int tilesetId,int playerX,int playerY,int direction,
                long rootAddress,long layoutAddress,List<Actor> actors,Actor player,byte[] chestFlags,long capturedAtNanos){
            return new Snapshot(mapId,width,height,tilesetId,playerX,playerY,direction,rootAddress,layoutAddress,actors,player,chestFlags,new byte[0],0,Collections.emptyMap(),capturedAtNanos);
        }
        public static Snapshot forFinalFantasy2(int mapId,int width,int height,int tilesetId,int playerX,int playerY,int direction,
                long rootAddress,long layoutAddress,List<Actor> actors,Actor player,byte[] chestFlags,byte[] objectPalette,long capturedAtNanos){
            return new Snapshot(mapId,width,height,tilesetId,playerX,playerY,direction,rootAddress,layoutAddress,actors,player,chestFlags,objectPalette,0,Collections.emptyMap(),capturedAtNanos);
        }
        public static Snapshot forFinalFantasy2(int mapId,int width,int height,int tilesetId,int playerX,int playerY,int direction,
                long rootAddress,long layoutAddress,List<Actor> actors,Actor player,byte[] chestFlags,byte[] objectPalette,int worldVariant,long capturedAtNanos){
            return new Snapshot(mapId,width,height,tilesetId,playerX,playerY,direction,rootAddress,layoutAddress,actors,player,chestFlags,objectPalette,worldVariant,Collections.emptyMap(),capturedAtNanos);
        }
        public static Snapshot forFinalFantasy2(int mapId,int width,int height,int tilesetId,int playerX,int playerY,int direction,
                long rootAddress,long layoutAddress,List<Actor> actors,Actor player,byte[] chestFlags,byte[] objectPalette,int worldVariant,Map<Integer,Integer> doorTiles,long capturedAtNanos){
            return new Snapshot(mapId,width,height,tilesetId,playerX,playerY,direction,rootAddress,layoutAddress,actors,player,chestFlags,objectPalette,worldVariant,doorTiles,capturedAtNanos);
        }
        public boolean eventFlag(int id){return id>=0&&id<eventFlags.length*8&&(eventFlags[id>>>3]&(1<<(id&7)))!=0;}
        public boolean chestCollected(int id){
            if(id<0||id>=chestFlags.length*8)return false;
            boolean bit=(chestFlags[id>>>3]&(1<<(id&7)))!=0;
            return gamePart==2?!bit:bit;
        }
    }
}
