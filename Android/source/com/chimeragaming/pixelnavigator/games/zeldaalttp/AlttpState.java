package com.chimeragaming.pixelnavigator.games.zeldaalttp;

import java.lang.reflect.*;
import java.util.*;

/** Read-only native USA GBA field state. */
public final class AlttpState {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    public boolean recognizedGame;
    public long backgroundRevision;
    private Snapshot previous;
    private int scanCursor;
    private final Map<Long,Integer> graphicsHashes=new HashMap<>();
    public AlttpState(Object client) throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> ranges) throws Exception {
        return (Map<Long,byte[]>)read.invoke(client,ranges,150L);
    }
    private void request(List<Object> ranges,long address,int size) throws Exception {
        ranges.add(pair.newInstance(address,size));
    }
    public Snapshot read() throws Exception {
        List<Object> ranges=new ArrayList<>();
        request(ranges,0x080000a0L,32);
        request(ranges,0x03002b80L,512);
        request(ranges,0x03003102L,352);
        request(ranges,0x030038e4L,32);
        request(ranges,0x0300388eL,1);
        request(ranges,0x03002ec9L,1);
        request(ranges,0x03002e82L,12);
        long scan=-1;
        if(previous!=null){
            scan=(previous.indoors?0x0600c000L:0x02018000L)+(scanCursor++%(previous.indoors?4:8))*4096L;
            request(ranges,scan,4096);request(ranges,0x05000000L,512);
        }
        Map<Long,byte[]> values=batch(ranges);
        recognizedGame=headerValid(values.get(0x080000a0L));
        Snapshot snapshot=decode(values.get(0x080000a0L),values.get(0x03002b80L),
            values.get(0x03003102L),values.get(0x030038e4L),values.get(0x0300388eL));
        if(snapshot==null)return null;
        byte[] theme=values.get(0x03002ec9L);snapshot.theme=theme!=null && theme.length==1?theme[0]&255:-1;
        byte[] chests=values.get(0x03002e82L);
        if(valid(chests,12))for(int i=0;i<6;i++)snapshot.chestLocations[i]=word(chests,i*2);
        snapshot.chestFlags=word(values.get(0x03002b80L),0x158);
        ranges.clear();request(ranges,0x03002b80L,512);
        byte[] check=batch(ranges).get(0x03002b80L);
        if(!valid(check,512) || u(check,0x5c)!=snapshot.module ||
                u(check,0x5d)!=0 || (u(check,0x62)!=0)!=snapshot.indoors ||
                word(check,0x1e6)!=snapshot.room || word(check,0x160)!=snapshot.area || word(check,0x76)!=snapshot.map)
            return null;
        if(previous==null || !previous.key().equals(snapshot.key())){graphicsHashes.clear();scanCursor=0;}
        else{
            if(scan>=0)observe(scan,values.get(scan),4096);
            observe(0x05000000L,values.get(0x05000000L),512);
        }
        previous=snapshot;return snapshot;
    }
    private void observe(long address,byte[] data,int length){
        if(!valid(data,length))return;
        int hash=Arrays.hashCode(data);Integer old=graphicsHashes.put(address,hash);
        if(old!=null && old!=hash)backgroundRevision++;
    }
    public int[] background(Snapshot snapshot,int size) throws Exception {
        List<Object> ranges=new ArrayList<>();
        for(long address=0x06000000L;address<0x06010000L;address+=16384)request(ranges,address,16384);
        request(ranges,0x05000000L,512);request(ranges,0x04000000L,96);
        if(!snapshot.indoors){request(ranges,0x02018000L,16384);request(ranges,0x0201c000L,16384);}
        request(ranges,0x03002b80L,512);
        Map<Long,byte[]> values=batch(ranges);
        byte[] check=values.get(0x03002b80L),vram=new byte[65536];
        if(!valid(check,512) || u(check,0x5c)!=snapshot.module || u(check,0x5d)!=0 ||
                (u(check,0x62)!=0)!=snapshot.indoors || word(check,0x1e6)!=snapshot.room ||
                word(check,0x160)!=snapshot.area || word(check,0x76)!=snapshot.map)return null;
        for(int part=0;part<4;part++){
            byte[] bytes=values.get(0x06000000L+part*16384L);if(!valid(bytes,16384))return null;
            System.arraycopy(bytes,0,vram,part*16384,16384);
        }
        byte[] palette=values.get(0x05000000L),io=values.get(0x04000000L);
        if(!valid(palette,512) || !valid(io,96))return null;
        graphicsHashes.put(0x05000000L,Arrays.hashCode(palette));
        if(snapshot.indoors){
            for(int i=0;i<4;i++)graphicsHashes.put(0x0600c000L+i*4096L,Arrays.hashCode(Arrays.copyOfRange(vram,0xc000+i*4096,0xd000+i*4096)));
            return AlttpBackground.dungeon(vram,palette,io);
        }
        byte[] maps=new byte[32768],a=values.get(0x02018000L),b=values.get(0x0201c000L);
        if(!valid(a,16384) || !valid(b,16384))return null;
        System.arraycopy(a,0,maps,0,16384);System.arraycopy(b,0,maps,16384,16384);
        for(int i=0;i<8;i++)graphicsHashes.put(0x02018000L+i*4096L,Arrays.hashCode(Arrays.copyOfRange(maps,i*4096,(i+1)*4096)));
        return AlttpBackground.world(vram,palette,io,maps,size);
    }
    public static Snapshot decode(byte[] header,byte[] globals,byte[] slots,byte[] player,byte[] phase) {
        if(!valid(header,32) || !valid(globals,512) || !valid(slots,352) ||
                !valid(player,32) || !valid(phase,1))return null;
        if(!headerValid(header))return null;
        int module=u(globals,0x5c);
        if((module!=7 && module!=9 && module!=11) || u(globals,0x5d)!=0)return null;
        boolean indoors=u(globals,0x62)!=0;
        int room=word(globals,0x1e6),area=word(globals,0x160);
        if((indoors && room>=384) || (!indoors && area>=144))return null;
        ArrayList<Actor> actors=new ArrayList<>();
        for(int i=0;i<16;i++)if(u(slots,0xd0+i)!=0) {
            int type=u(slots,0x120+i);
            if(type>=249)continue;
            actors.add(new Actor(i,type,u(slots,0x10+i)+256*u(slots,0x30+i),
                u(slots,i)+256*u(slots,0x20+i),u(slots,0x150+i),u(slots,0x80+i)));
        }
        return new Snapshot(module,indoors,room,area,word(globals,0x76),
            word(player,16),word(player,12),word(globals,0),word(globals,8),
            u(phase,0),u(player,1),actors);
    }
    private static boolean headerValid(byte[] header){
        if(!valid(header,32))return false;
        return !(header[0]!='G' || header[1]!='B' || header[2]!='A' || header[3]!='Z' ||
                header[12]!='A' || header[13]!='Z' || header[14]!='L' || header[15]!='E' ||
                header[28]!=0);
    }
    private static boolean valid(byte[] data,int size){return data!=null && data.length==size;}
    private static int u(byte[] data,int offset){return data[offset]&255;}
    private static int word(byte[] data,int offset){return u(data,offset)+256*u(data,offset+1);}
    public static final class Actor {
        public final int slot,type,x,y,hp,state;
        public Actor(int slot,int type,int x,int y,int hp,int state){
            this.slot=slot;this.type=type;this.x=x;this.y=y;this.hp=hp;this.state=state;
        }
    }
    public static final class Snapshot {
        public final int module,room,area,map,x,y,cameraX,cameraY,phase,riddle;
        public final boolean indoors;
        public int theme=-1;
        public int chestFlags;
        public final int[] chestLocations=new int[6];
        public final List<Actor> actors;
        Snapshot(int module,boolean indoors,int room,int area,int map,int x,int y,
                 int cameraX,int cameraY,int phase,int riddle,List<Actor> actors){
            this.module=module;this.indoors=indoors;this.room=room;this.area=area;
            this.map=map;this.x=x;this.y=y;this.cameraX=cameraX;this.cameraY=cameraY;
            this.phase=phase;this.riddle=riddle;this.actors=Collections.unmodifiableList(actors);
        }
        public String key(){return (indoors?"room:":"world:")+(indoors?room:map);}
        public String displayKey(){return !indoors && map<128?"atlas:"+(map/64):key();}
    }
}
