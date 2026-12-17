package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;

/** Reads FF2 field state using its own native map and actor engine. */
public final class DawnOfSouls2State {
    private static final long GLOBAL=0x02001f20L,STATE=0x02001f1cL,TABLE=0x0824a2a8L;
    private static final int MAP_COUNT=393,RECORD_SIZE=84,POSITION_OFFSET=0xa84,POSITION_SIZE=0x524;
    private static final long[] WORLD_FRAMES={0x085bebaaL,0x085bebe2L,0x085bec06L,0x085bec2aL,0x085bec4eL,
            0x085bec7eL,0x085beca2L,0x085becc6L,0x085becf2L,0x085bed16L};
    private static final int CONTROL_OFFSET=0x14d88,POINTER_OFFSET=0x15624,ANIMATION_OFFSET=0x8490,SHAPE_OFFSET=0x8370,DRAW_OFFSET=0xb804;
    private static final String TABLE_HASH="ae010d73eb5bd5540cbf0aa54c5991fd7be8d35eb5ea9f5593db83052a04ee63";
    private static final byte[] PATCH={(byte)0x6c,(byte)0x82,(byte)0x89,(byte)0x82,(byte)0x8e,(byte)0x82,(byte)0x84,(byte)0x81,
            (byte)0x40,(byte)0x82,(byte)0x61,(byte)0x82,(byte)0x81,(byte)0x82,(byte)0x8c,(byte)0x82};
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private byte[] records,resourceTables,tsaPointers,spriteShapes;
    private long gameRoot,context,fieldRoot,verifiedAt;
    private volatile Map<Integer,int[]> doorProbes=Collections.emptyMap();
    public volatile String status="Waiting for Final Fantasy II";

    public DawnOfSouls2State(Object client)throws Exception{
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    public void setDoorProbes(Map<Integer,int[]> probes){
        Map<Integer,int[]> validated=new LinkedHashMap<>();
        if(probes!=null)for(Map.Entry<Integer,int[]> entry:probes.entrySet()){
            if(entry.getKey()==null||entry.getKey()<1||entry.getKey()>=MAP_COUNT||entry.getValue()==null)continue;
            int[] cells=entry.getValue().clone();boolean valid=cells.length<=256;
            for(int cell:cells)if(cell<0||(cell>>>12)>1||(cell&0xfff)>=48*48)valid=false;
            if(valid)validated.put(entry.getKey(),cells);
        }
        doorProbes=Collections.unmodifiableMap(validated);
    }
    private static long cellAddress(long field,int cell){return field+((cell>>>12)==0?0x4d70:0x5f70)+(cell&0xfff)*2L;}
    private void request(List<Object> ranges,long address,int size)throws Exception{
        for(int at=0;at<size;at+=1024)ranges.add(pair.newInstance(address+at,Math.min(1024,size-at)));
    }
    private static byte[] bytes(Map<Long,byte[]> values,long address,int size){
        byte[] output=new byte[size];
        for(int at=0;at<size;at+=1024){
            int count=Math.min(1024,size-at);byte[] value=values.get(address+at);
            if(value==null||value.length!=count)return null;
            System.arraycopy(value,0,output,at,count);
        }
        return output;
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> ranges)throws Exception{
        return (Map<Long,byte[]>)read.invoke(client,ranges,250L);
    }
    private static int half(byte[] data,int at){return DawnOfSoulsState.half(data,at);}
    private static int signed(byte[] data,int at){return DawnOfSoulsState.signedHalf(data,at);}
    private static int integer(byte[] data,int at){return DawnOfSoulsState.integer(data,at);}
    private static long word(byte[] data,int at){return DawnOfSoulsState.word(data,at);}
    private static boolean ewram(long value,int size){return (value&3)==0&&value>=0x02000000L&&value+size<=0x02040000L;}
    private static boolean rom(long value){return (value&1)==0&&value>=0x08000000L&&value<0x09000000L;}
    private static boolean isSecond(byte[] state){return state[4]==0&&word(state,8)==0x08edc468L;}
    private static boolean header(byte[] value){return value!=null&&value.length==30
            &&"FF1&2DAWNOFS".equals(new String(value,0,12,StandardCharsets.US_ASCII))
            &&"BFFE".equals(new String(value,12,4,StandardCharsets.US_ASCII))&&value[18]==(byte)0x96&&value[28]==0;}
    private static String digest(byte[] data)throws Exception{
        StringBuilder text=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(data))text.append(String.format(Locale.ROOT,"%02x",b&255));return text.toString();
    }
    private DawnOfSoulsState.Snapshot entering(){status="Entering area";return null;}
    private void reset(){gameRoot=context=fieldRoot=verifiedAt=0;records=resourceTables=tsaPointers=spriteShapes=null;}

    public DawnOfSoulsState.Snapshot readNative(){
        try{
            long now=System.nanoTime();boolean verify=verifiedAt==0||now-verifiedAt>=1_000_000_000L;
            List<Object> ranges=new ArrayList<>();
            request(ranges,STATE,12);request(ranges,0x0200099cL,4);request(ranges,GLOBAL+0x139c,4);
            if(verify){request(ranges,0x080000a0L,30);request(ranges,0x0819a324L,PATCH.length);}
            if(records==null){request(ranges,TABLE,MAP_COUNT*RECORD_SIZE);request(ranges,0x08249540L,0xd68);request(ranges,0x08247d94L,72*4);request(ranges,0x08243398L,100*4);}
            if(ewram(gameRoot,0x1cc)){request(ranges,gameRoot,4);request(ranges,gameRoot+0x1c8,4);}
            if(ewram(context,0xd0))request(ranges,context,0xd0);
            if(ewram(fieldRoot,0x198a0)){
                request(ranges,fieldRoot+4,4);request(ranges,fieldRoot+CONTROL_OFFSET,0x50);
                request(ranges,fieldRoot+POINTER_OFFSET,36);request(ranges,fieldRoot+SHAPE_OFFSET,24*12);
                request(ranges,fieldRoot+ANIMATION_OFFSET,24*32);request(ranges,fieldRoot+DRAW_OFFSET,24*16);
            }
            request(ranges,GLOBAL+POSITION_OFFSET,POSITION_SIZE);request(ranges,GLOBAL+0x42c,36);request(ranges,GLOBAL+0x4c4,12);request(ranges,0x05000200L,512);
            Map<Long,byte[]> first=batch(ranges);byte[] state=bytes(first,STATE,12);
            if(state==null){status="Connection interrupted";return null;}
            if(!isSecond(state)){
                int map=integer(state,4);reset();status=DawnOfSoulsTitleState.shell(state)?"Title Select":map>=0&&map<212?"Final Fantasy I":"Waiting for Final Fantasy II";return null;
            }
            if(verify){
                byte[] game=bytes(first,0x080000a0L,30),patch=bytes(first,0x0819a324L,PATCH.length);
                if(game==null||patch==null){status="Connection interrupted";return null;}
                if(!header(game)||!Arrays.equals(patch,PATCH)){reset();status="Different game";return null;}
                verifiedAt=now;
            }
            if(records==null){byte[] loaded=bytes(first,TABLE,MAP_COUNT*RECORD_SIZE);
                if(loaded==null){status="Connection interrupted";return null;}
                if(!TABLE_HASH.equals(digest(loaded))){reset();status="Different game";return null;}
                byte[] resources=bytes(first,0x08249540L,0xd68),tsa=bytes(first,0x08247d94L,72*4),shapes=bytes(first,0x08243398L,100*4);
                if(resources==null||tsa==null||shapes==null){status="Connection interrupted";return null;}
                if(!"d486b2258a40bea541154fbd37122796c9fd078f4163e87b685baf3155f98566".equals(digest(shapes))){reset();status="Different game";return null;}
                records=loaded;resourceTables=resources;tsaPointers=tsa;spriteShapes=shapes;}
            byte[] global=bytes(first,0x0200099cL,4),nativeContext=bytes(first,GLOBAL+0x139c,4);
            if(global==null||nativeContext==null){status="Connection interrupted";return null;}
            if(word(global,0)!=GLOBAL){status="Waiting for Final Fantasy II gameplay";return null;}
            long gameAddress=word(state,0)+16,contextAddress=word(nativeContext,0);
            if(!ewram(gameAddress,0x1cc)||!ewram(contextAddress,0xd0)){status="Waiting for Final Fantasy II gameplay";return null;}
            if(gameAddress!=gameRoot||contextAddress!=context){gameRoot=gameAddress;context=contextAddress;fieldRoot=0;return entering();}
            byte[] gameData=bytes(first,gameRoot,4),contextData=bytes(first,context,0xd0),poolPointer=bytes(first,gameRoot+0x1c8,4);
            if(gameData==null||contextData==null||poolPointer==null){status="Connection interrupted";return null;}
            long field=word(contextData,0xc4);
            if(!ewram(field,0x198a0)||word(gameData,0)!=field){fieldRoot=0;return entering();}
            if(field!=fieldRoot){fieldRoot=field;return entering();}
            byte[] fieldType=bytes(first,fieldRoot+4,4),control=bytes(first,fieldRoot+CONTROL_OFFSET,0x50);
            byte[] pointers=bytes(first,fieldRoot+POINTER_OFFSET,36),animations=bytes(first,fieldRoot+ANIMATION_OFFSET,24*32);
            byte[] position=bytes(first,GLOBAL+POSITION_OFFSET,POSITION_SIZE),chests=bytes(first,GLOBAL+0x42c,36),palette=bytes(first,0x05000200L,512);
            byte[] worldFlags=bytes(first,GLOBAL+0x4c4,12),shapes=bytes(first,fieldRoot+SHAPE_OFFSET,24*12),drawings=bytes(first,fieldRoot+DRAW_OFFSET,24*16);
            if(fieldType==null||control==null||pointers==null||animations==null||position==null||chests==null||palette==null||worldFlags==null||shapes==null||drawings==null){status="Connection interrupted";return null;}
            if(word(fieldType,0)!=0x08ede010L||word(pointers,8)!=GLOBAL+POSITION_OFFSET||word(pointers,12)!=context+0x94)return entering();
            int mapId=half(control,0x2e);
            if(mapId>=MAP_COUNT||half(position,0x20)!=mapId||half(contextData,0x94)!=mapId)return entering();
            long poolAddress=word(poolPointer,0),orderHead=word(pointers,32);
            boolean linkedOrder=mapId!=0&&pointers[31]!=0;
            if(linkedOrder&&orderHead!=0&&!ewram(poolAddress,24*12))return entering();
            ranges=new ArrayList<>();int[] doorCells=doorProbes.get(mapId);
            if(linkedOrder&&orderHead!=0)request(ranges,poolAddress,24*12);
            if(mapId==0)request(ranges,fieldRoot+0xb988,120);
            if(doorCells!=null)for(int cell:doorCells)request(ranges,cellAddress(fieldRoot,cell),2);
            request(ranges,fieldRoot+SHAPE_OFFSET,24*12);request(ranges,fieldRoot+DRAW_OFFSET,24*16);
            request(ranges,STATE,12);request(ranges,GLOBAL+0x139c,4);
            request(ranges,gameRoot,4);request(ranges,gameRoot+0x1c8,4);request(ranges,context+0x94,0x3c);request(ranges,fieldRoot+POINTER_OFFSET,36);
            request(ranges,fieldRoot+CONTROL_OFFSET,0x50);request(ranges,GLOBAL+POSITION_OFFSET+0x20,4);request(ranges,GLOBAL+0x4c4,12);
            Map<Long,byte[]> guard=batch(ranges);byte[] after=bytes(guard,STATE,12);
            byte[] afterContext=bytes(guard,GLOBAL+0x139c,4),afterGame=bytes(guard,gameRoot,4),afterDescriptor=bytes(guard,context+0x94,0x3c);
            byte[] afterPoolPointer=bytes(guard,gameRoot+0x1c8,4),afterShapes=bytes(guard,fieldRoot+SHAPE_OFFSET,24*12),afterDrawings=bytes(guard,fieldRoot+DRAW_OFFSET,24*16);
            byte[] afterPointers=bytes(guard,fieldRoot+POINTER_OFFSET,36),afterControl=bytes(guard,fieldRoot+CONTROL_OFFSET,0x50);
            byte[] afterPosition=bytes(guard,GLOBAL+POSITION_OFFSET+0x20,4),afterWorldFlags=bytes(guard,GLOBAL+0x4c4,12);
            if(after==null||afterContext==null||afterGame==null||afterDescriptor==null||afterPointers==null||afterControl==null||afterPosition==null||afterWorldFlags==null||afterPoolPointer==null||afterShapes==null||afterDrawings==null){status="Connection interrupted";return null;}
            if(!Arrays.equals(state,after)||!Arrays.equals(worldFlags,afterWorldFlags)||!sameSpriteResources(shapes,afterShapes,drawings,afterDrawings)
                    ||control[0x2c]!=afterControl[0x2c]||!Arrays.equals(Arrays.copyOfRange(control,0x34,0x44),Arrays.copyOfRange(afterControl,0x34,0x44))||word(afterContext,0)!=context||word(afterGame,0)!=fieldRoot
                    ||word(afterPoolPointer,0)!=poolAddress||afterPointers[31]!=pointers[31]||word(afterPointers,32)!=orderHead
                    ||word(afterPointers,8)!=GLOBAL+POSITION_OFFSET||word(afterPointers,12)!=context+0x94
                    ||half(afterDescriptor,0)!=mapId||half(afterControl,0x2e)!=mapId||half(afterPosition,0)!=mapId
                    ||word(afterDescriptor,0x30)!=fieldRoot
                    ||half(afterDescriptor,4)!=half(contextData,0x98)||half(afterDescriptor,6)!=half(contextData,0x9a))return entering();
            byte[] worldObjects=mapId==0?bytes(guard,fieldRoot+0xb988,120):new byte[0];
            if(worldObjects==null){status="Connection interrupted";return null;}
            byte[] orderPool=linkedOrder&&orderHead!=0?bytes(guard,poolAddress,24*12):new byte[0];
            if(orderPool==null){status="Connection interrupted";return null;}
            int[] drawOrders=mapId==0?null:canvasRanks(position,linkedOrder,orderHead,poolAddress,orderPool);
            if(mapId!=0&&drawOrders==null)return entering();
            Map<Integer,Integer> doorTiles=new LinkedHashMap<>();
            if(doorCells!=null)for(int cell:doorCells){
                byte[] value=bytes(guard,cellAddress(fieldRoot,cell),2);
                if(value==null){status="Connection interrupted";return null;}
                doorTiles.put(cell,half(value,0));
            }
            DawnOfSoulsState.Snapshot value=decode(records,resourceTables,tsaPointers,fieldRoot,Arrays.copyOfRange(contextData,0x94,0xd0),control,position,animations,spriteShapes,shapes,drawings,chests,palette,worldFlags,worldObjects,drawOrders,doorTiles,now);
            status=value==null?"Entering area":"Live";return value;
        }catch(Exception invalid){status="Connection interrupted";return null;}
    }
    private static DawnOfSoulsState.Snapshot decode(byte[] records,byte[] resources,byte[] tsa,long field,byte[] descriptor,byte[] control,
            byte[] position,byte[] animations,byte[] spriteShapes,byte[] shapes,byte[] drawings,byte[] chests,byte[] palette,byte[] worldFlags,byte[] worldObjects,int[] drawOrders,Map<Integer,Integer> doorTiles,long now){
        int mapId=half(descriptor,0),width=half(descriptor,4)*16,height=half(descriptor,6)*16;
        if(mapId>=MAP_COUNT||mapId!=half(position,0x20)||mapId!=half(control,0x2e))return null;
        if((mapId==0&&(width!=4096||height!=4096||control[0x2c]!=1))
                ||(mapId!=0&&(width!=768||height!=768||control[0x2c]!=0)))return null;
        int tileset=half(records,mapId*RECORD_SIZE+0x40)&0x7fff;if(tileset>=72)return null;
        if(mapId!=0){
            int[] tables={0x4b4,0x90c,0};int[] selectors={0x42,0x44,0x46};
            if(word(control,0x40)!=word(tsa,tileset*4))return null;
            for(int index=0;index<3;index++){
                int id=half(records,mapId*RECORD_SIZE+selectors[index])&0x7fff;
                int at=tables[index]+id*4;
                if(at<0||at+4>resources.length||word(control,0x34+index*4)!=word(resources,at))return null;
            }
        }
        int playerX=(half(position,0x24)>>4)+8,playerY=(half(position,0x26)>>4)+8;
        if(mapId==0){playerX%=width;playerY%=height;}
        if(playerX>=width||playerY>=height)return null;
        List<DawnOfSoulsState.Actor> actors=new ArrayList<>();DawnOfSoulsState.Actor player=null;
        for(int slot=0;slot<24;slot++){
            int at=0x44+slot*0x34,id=half(position,at),flags=half(position,at+4);
            long frame=word(animations,slot*32+12);
            if(id==0xffff||id==0xff||(flags&1)==0||!rom(frame)||frame==0x08ede198L)continue;
            // E4088 can replace party graphics and palette without changing the
            // logical actor ID or actor+2F. Read the native resources it publishes.
            if(word(animations,slot*32)!=field+SHAPE_OFFSET+slot*12)continue;
            id=effectiveSprite(spriteShapes,word(shapes,slot*12+8),id);
            int paletteBank=drawings[slot*16+5]&255;
            if(id<0||paletteBank>15)continue;
            int x=(half(position,at+0x0e)>>4)+8,y=(half(position,at+0x10)>>4)+8;
            if(mapId==0){x%=width;y%=height;}if(x>=width||y>=height)continue;
            if(control[0x2c]==0)flags|=((position[at+0x32]&3)<<16)|(drawGroup(position[at+0x2d]&255)<<18)|(drawPriority(position[at+0x2d]&255)<<24);
            DawnOfSoulsState.Actor actor=new DawnOfSoulsState.Actor(slot,id,x,y,position[at+9]&255,flags,frame,slot==0,
                    signed(position,at+0x1c),signed(position,at+0x1e)-3,paletteBank,drawOrders==null?Integer.MIN_VALUE:drawOrders[slot]);
            if(slot==0)player=actor;else actors.add(actor);
        }
        if(mapId==0){
            if(worldObjects.length!=120)return null;
            int count=(half(worldFlags,0)&0x10)!=0?9:10;
            for(int slot=0;slot<count;slot++){
                int at=slot*12,kind=worldObjects[at]&255;
                if(kind>=WORLD_FRAMES.length)continue;
                int x=half(worldObjects,at+2)*8+8,y=half(worldObjects,at+4)*8+8;
                if(x>=width||y>=height)continue;
                int priority=slot<=4&&y+(byte)position[0x33]>playerY?0:2;
                actors.add(new DawnOfSoulsState.Actor(24+slot,100+kind,x,y,0,1|(priority<<24),WORLD_FRAMES[kind],false,0,0,0));
            }
        }
        int direction=position[0x44+9]&255;
        return DawnOfSoulsState.Snapshot.forFinalFantasy2(mapId,width,height,tileset,playerX,playerY,direction,field,
                TABLE+mapId*RECORD_SIZE,actors,player,chests,palette,worldVariant(worldFlags),doorTiles,now);
    }
    private static int effectiveSprite(byte[] table,long shape,int logicalId){
        if(logicalId>=0&&logicalId<100&&word(table,logicalId*4)==shape)return logicalId;
        // Lead and late-party resource45 has a native override identical to97.
        if(logicalId==45&&word(table,97*4)==shape)return 45;
        for(int id=0;id<100;id++)if(word(table,id*4)==shape)return id;
        return -1;
    }
    private static boolean sameSpriteResources(byte[] before,byte[] after,byte[] drawings,byte[] afterDrawings){
        for(int slot=0;slot<24;slot++)if(word(before,slot*12+8)!=word(after,slot*12+8)
                ||drawings[slot*16+5]!=afterDrawings[slot*16+5])return false;
        return true;
    }
    private static int drawGroup(int bits){
        int group=(bits&1)!=0?4:(bits&8)!=0?7:1;
        if((bits&4)!=0)group--;if((bits&2)!=0)group++;
        return group;
    }
    private static int drawPriority(int bits){return (bits&8)!=0?1:(bits&1)!=0?2:3;}
    private static int drawSum(byte[] position,int slot){
        int at=0x44+slot*0x34;return (half(position,at+0xe)>>4)+(half(position,at+0x10)>>4);
    }
    private static int[] canvasRanks(byte[] position,boolean linked,long head,long poolAddress,byte[] pool){
        int[] iteration=new int[24];
        for(int slot=0;slot<24;slot++)iteration[slot]=slot;
        if(linked&&head!=0){
            if(!ewram(poolAddress,24*12)||pool.length!=24*12)return null;
            boolean[] seen=new boolean[24];long node=head,previous=0;
            for(int rank=0;rank<24;rank++){
                long offset=node-poolAddress;
                if(offset<0||offset>=pool.length||offset%12!=0)return null;
                int at=(int)offset,slot=pool[at+8]&255;
                if(slot>=24||seen[slot]||word(pool,at)!=previous)return null;
                seen[slot]=true;iteration[rank]=slot;previous=node;node=word(pool,at+4);
            }
            if(node!=0)return null;
        }
        int[][] groups=new int[9][24];int[] counts=new int[9];int count=0;
        for(int slot:iteration){
            int at=0x44+slot*0x34;if(half(position,at)==0xffff)continue;
            int group=drawGroup(position[at+0x2d]&255);groups[group][counts[group]++]=slot;count++;
        }
        int[] nativeRanks=new int[24];Integer[] slots=new Integer[count];int next=0;
        for(int group=0;group<9;group++){
            // Preserve the original E31BE nested-swap operation, including its
            // slot comparison. Linked mode bypasses this coordinate sorting.
            if(!linked)for(int i=0;i<counts[group];i++)for(int j=i;j<counts[group];j++){
                int a=groups[group][i],b=groups[group][j];
                if(drawSum(position,a)<drawSum(position,b)||b<a){groups[group][i]=b;groups[group][j]=a;}
            }
            for(int index=0;index<counts[group];index++){
                int slot=groups[group][index];nativeRanks[slot]=next;slots[next++]=slot;
            }
        }
        Arrays.sort(slots,(a,b)->{
            int aa=0x44+a*0x34,bb=0x44+b*0x34;
            int order=Integer.compare(drawPriority(position[bb+0x2d]&255),drawPriority(position[aa+0x2d]&255));
            return order!=0?order:Integer.compare(nativeRanks[b],nativeRanks[a]);
        });
        int[] ranks=new int[24];Arrays.fill(ranks,Integer.MIN_VALUE);
        for(int rank=0;rank<count;rank++)ranks[slots[rank]]=rank;
        return ranks;
    }
    private static int worldVariant(byte[] flags){
        int bits=half(flags,0),landmark=half(flags,10);
        return ((bits&0x20)!=0?1:0)|((bits&0x40)!=0?2:0)|((landmark==1||landmark==2)?4:0);
    }
    public static DawnOfSoulsState.Snapshot decodeCaptured(byte[] romBytes,byte[] ram,byte[] objectPalette){
        if(romBytes==null||ram==null||ram.length<0x40000||romBytes.length<0x25239c||objectPalette==null||objectPalette.length!=512)return null;
        try{
            byte[] state=Arrays.copyOfRange(ram,0x1f1c,0x1f28);if(!isSecond(state)||word(ram,0x99c)!=GLOBAL)return null;
            if(!header(Arrays.copyOfRange(romBytes,0xa0,0xbe))||!Arrays.equals(PATCH,Arrays.copyOfRange(romBytes,0x19a324,0x19a334)))return null;
            long context=word(ram,0x1f20+0x139c),game=word(state,0)+16;
            if(!ewram(context,0xd0)||!ewram(game,0x1cc))return null;
            int ctx=(int)(context-0x02000000L);long field=word(ram,ctx+0xc4);
            if(!ewram(field,0x198a0)||word(ram,(int)(game-0x02000000L))!=field)return null;
            int root=(int)(field-0x02000000L);
            if(word(ram,root+4)!=0x08ede010L||word(ram,root+POINTER_OFFSET+8)!=GLOBAL+POSITION_OFFSET
                    ||word(ram,root+POINTER_OFFSET+12)!=context+0x94)return null;
            byte[] position=Arrays.copyOfRange(ram,0x1f20+POSITION_OFFSET,0x1f20+POSITION_OFFSET+POSITION_SIZE);
            byte[] pointers=Arrays.copyOfRange(ram,root+POINTER_OFFSET,root+POINTER_OFFSET+36);
            long poolAddress=word(ram,(int)(game-0x02000000L)+0x1c8),head=word(pointers,32);
            boolean linked=half(position,0x20)!=0&&pointers[31]!=0;
            if(linked&&head!=0&&!ewram(poolAddress,24*12))return null;
            byte[] pool=linked&&head!=0?Arrays.copyOfRange(ram,(int)(poolAddress-0x02000000L),(int)(poolAddress-0x02000000L)+24*12):new byte[0];
            int[] orders=half(position,0x20)==0?null:canvasRanks(position,linked,head,poolAddress,pool);
            if(half(position,0x20)!=0&&orders==null)return null;
            return decode(Arrays.copyOfRange(romBytes,0x24a2a8,0x25239c),Arrays.copyOfRange(romBytes,0x249540,0x24a2a8),
                    Arrays.copyOfRange(romBytes,0x247d94,0x247eb4),field,Arrays.copyOfRange(ram,ctx+0x94,ctx+0xd0),
                    Arrays.copyOfRange(ram,root+CONTROL_OFFSET,root+CONTROL_OFFSET+0x50),
                    position,
                    Arrays.copyOfRange(ram,root+ANIMATION_OFFSET,root+ANIMATION_OFFSET+24*32),
                    Arrays.copyOfRange(romBytes,0x243398,0x243528),Arrays.copyOfRange(ram,root+SHAPE_OFFSET,root+SHAPE_OFFSET+24*12),
                    Arrays.copyOfRange(ram,root+DRAW_OFFSET,root+DRAW_OFFSET+24*16),
                    Arrays.copyOfRange(ram,0x234c,0x2370),objectPalette.clone(),Arrays.copyOfRange(ram,0x23e4,0x23f0),Arrays.copyOfRange(ram,root+0xb988,root+0xb988+120),orders,Collections.emptyMap(),System.nanoTime());
        }catch(RuntimeException invalid){return null;}
    }
}
