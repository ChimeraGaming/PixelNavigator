package com.chimeragaming.pixelnavigator.games.legacy2;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Native ALFE field state. Actors and map identity are checked in the same batch. */
public final class Legacy2State {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private final Map<Long,byte[]> original = new HashMap<>();
    private Map<Long,Integer> prefetch = new HashMap<>();
    private boolean paused;
    public boolean isPaused() {return paused;}
    public Legacy2State(Object client) throws Exception {
        this.client = client;
        pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
        read = client.getClass().getMethod("readBatch", List.class, long.class);
    }
    @SuppressWarnings("unchecked")
    private Map<Long, byte[]> batch(List<Object> requests) throws Exception {
        return (Map<Long, byte[]>)read.invoke(client, requests, 100L);
    }
    private void request(List<Object> requests, long address, int length) throws Exception {
        requests.add(pair.newInstance(address, length));
    }
    private static boolean valid(byte[] bytes, int length) { return bytes != null && bytes.length == length; }
    private void reuse(List<Object> requests,Map<Long,byte[]> current,Map<Long,byte[]> first,
                       Map<Long,Integer> next,long address,int length) throws Exception {
        next.put(address,length);
        byte[] existing=current.get(address);
        if(existing!=null && existing.length>=length) return;
        byte[] early=first.get(address);
        if(valid(early,length)) current.put(address,early);
        else request(requests,address,length);
    }
    public Snapshot read() {
        paused=false;
        try {
            List<Object> requests = new ArrayList<>();
            request(requests, 0x080000a0L, 30);
            request(requests, 0x03001000L, 0x340);
            request(requests, 0x03001fa8L, 4);
            // Fetch last-known child visuals and door textures with the next globals.
            // Current pointers are checked below before any prefetched bytes are used.
            for(Map.Entry<Long,Integer> range:prefetch.entrySet()) request(requests,range.getKey(),range.getValue());
            Map<Long, byte[]> first = batch(requests);
            byte[] header = first.get(0x080000a0L), globals = first.get(0x03001000L);
            if (!valid(header, 30) || !valid(globals, 0x340)
                    || !new String(header, 0, 16, StandardCharsets.US_ASCII).equals("DBZLGCYGOKU2ALFE")
                    || (header[18] & 255) != 150 || header[28] != 0) return null;
            byte[] controlled = first.get(0x03001fa8L);
            if (!valid(controlled, 4)) return null;
            // The player constructor owns 03001FA8. 0300132C is the actor update cursor.
            long map = unsigned(globals, 0xe0), player = unsigned(controlled, 0);
            int count = integer(globals, 0x124);
            // The native Start menu replaces the field with this menu resource
            // and clears the actor list/player. Confirm both reads before holding.
            if(map==0x08673804L && count==0 && player==0) {
                requests.clear();request(requests,0x030010e0L,0x254);request(requests,0x03001fa8L,4);
                Map<Long,byte[]> menu=batch(requests);byte[] check=menu.get(0x030010e0L),pointer=menu.get(0x03001fa8L);
                paused=valid(check,0x254) && valid(pointer,4) && unsigned(check,0)==map
                        && integer(check,0x44)==0 && unsigned(pointer,0)==0;
                return null;
            }
            if (!rom(map) || !ram(player) || count < 1 || count > 128) return null;
            requests.clear();
            List<Long> children=new ArrayList<>();
            request(requests, 0x030010e0L, 0x254);
            request(requests, 0x03001fa8L, 4);
            for (int i = 0; i < count; i++) {
                long pointer = unsigned(globals, 0x128 + i * 4);
                if (ram(pointer)) request(requests, pointer, 0x190);
            }
            Map<Long, byte[]> second = batch(requests);
            byte[] check = second.get(0x030010e0L);
            if (!valid(check, 0x254) || unsigned(check, 0) != map
                    || integer(check, 0x44) != count
                    || !valid(second.get(0x03001fa8L), 4)
                    || unsigned(second.get(0x03001fa8L), 0) != player) return null;
            byte[] hero = second.get(player);
            if (!valid(hero,0x190) || (unsigned(hero,0)!=0x08025604L
                    && !(map==0x085c0814L && unsigned(hero,0)==0x08025f28L))) return null;
            for (int i = 0; i < count; i++)
                if (unsigned(globals, 0x128 + i * 4) != unsigned(check, 0x48 + i * 4)) return null;
            requests.clear();
            Map<Long,Integer> nextPrefetch=new HashMap<>();
            boolean doors=false;
            for (int i=0;i<count;i++) {
                byte[] actor=second.get(unsigned(globals,0x128+i*4));
                if (valid(actor,0x190) && unsigned(actor,0)==0x080252a4L) {
                    // All native enemy states share this character class.
                    // +180 owns the original definition; +188 is live HP.
                    long definition=unsigned(actor,0x180);
                    if (!rom(definition) || definition>0x087ffff8L) return null;
                    if (original.containsKey(definition)) second.put(definition,original.get(definition));
                    else request(requests,definition,8);
                }
                if (valid(actor,0x190) && unsigned(actor,0)==0x08025720L && (actor[0xc]&255)>0) {
                    long child=unsigned(actor,0x28);
                    if (ram(child)) {reuse(requests,second,first,nextPrefetch,child,0x30);children.add(child);}
                }
                if (valid(actor,0x190) && unsigned(actor,0)==0x08025be0L) {
                    long record=unsigned(actor,0x14), owner=unsigned(actor,0x10);
                    int tile=half(actor,0xc);
                    if (!rom(record) || !ram(owner) || tile>1008) continue;
                    byte[] visual=second.get(owner);
                    if(visual!=null && visual.length>=0x28 && integer(visual,0x10)==0) continue;
                    doors=true;
                    if (original.containsKey(record)) second.put(record,original.get(record));
                    else request(requests,record,8);
                    if (!second.containsKey(owner)) reuse(requests,second,first,nextPrefetch,owner,0x30);
                    reuse(requests,second,first,nextPrefetch,0x06010000L+tile*32,512);
                }
            }
            if (doors) {
                reuse(requests,second,first,nextPrefetch,0x03000e20L,4);
                if (original.containsKey(0x087fd104L)) second.put(0x087fd104L,original.get(0x087fd104L));
                else request(requests,0x087fd104L,1024);
            }
            if (!requests.isEmpty()) {
                Map<Long,byte[]> objects=batch(requests);
                for(Map.Entry<Long,byte[]> entry:objects.entrySet())
                    if (rom(entry.getKey()) && valid(entry.getValue(),entry.getKey()==0x087fd104L?1024:8)) original.put(entry.getKey(),entry.getValue());
                second.putAll(objects);
            }
            for(long child:children) {byte[] visual=second.get(child);if(visual==null || visual.length<0x30) return null;}
            prefetch=nextPrefetch;
            return decode(map, player, globals, second);
        } catch (Exception disconnected) { return null; }
    }
    public static Snapshot decode(long map, long player, byte[] globals, Map<Long, byte[]> memory) {
        int count = integer(globals, 0x124);
        if (count < 1 || count > 128) return null;
        List<Actor> actors = new ArrayList<>();
        Actor hero = null;
        for (int i = 0; i < count; i++) {
            long pointer = unsigned(globals, 0x128 + i * 4);
            byte[] bytes = memory.get(pointer);
            if (!ram(pointer) || !valid(bytes, 0x190)) continue;
            long type=unsigned(bytes,0);
            if (type==0x08025be0L) {
                long record=unsigned(bytes,0x14);
                byte[] descriptor=memory.get(record),owner=memory.get(unsigned(bytes,0x10));
                byte[] graphics=memory.get(0x06010000L+half(bytes,0xc)*32);
                byte[] clock=memory.get(0x03000e20L),sine=memory.get(0x087fd104L);
                if(owner!=null && owner.length>=0x28 && integer(owner,0x10)==0) continue;
                if (!valid(descriptor,8) || !valid(graphics,512) || owner==null || owner.length<0x28
                        || !valid(clock,4) || !valid(sine,1024)) return null;
                int x=half(descriptor,0)-16,y=half(descriptor,2)-8+(integer(sine,(integer(clock,0)&255)*4)>>14);
                if (x>=-128 && y>=-128 && x<=8192 && y<=8192)
                    actors.add(new Actor(pointer,record,x,y,false,graphics,integer(bytes,4)));
                continue;
            }
            if (type==0x08025720L) {
                if ((bytes[0xc]&255)==0) continue;
                byte[] child=memory.get(unsigned(bytes,0x28));
                if (child==null || child.length<0x30 || !rom(unsigned(child,0)) || integer(child,0x10)==0) continue;
                long record=unsigned(child,0x14);
                float x=integer(child,0x18), y=integer(child,0x1c);
                int w=integer(child,0x20)-(int)x, h=integer(child,0x24)-(int)y;
                if (rom(record) && x>=-128 && y>=-128 && x<=8192 && y<=8192 && w>0 && w<=256 && h>0 && h<=256)
                    actors.add(new Actor(pointer,record,x,y,false));
                continue;
            }
            // Map visuals can live directly in the actor list, as with chairs
            // and save pads, or be owned by a breakable collision controller.
            if (type==0x08025974L || type==0x08024ee4L || type==0x08024230L
                    || (map==0x085c0814L && (type==0x08025e5cL || type==0x08025fb8L))) {
                // Hidden visuals can remain allocated after a rock breaks or a chest opens.
                // Pickup images use +10 for OAM attributes, rather than a visibility flag.
                if (type!=0x08024230L && integer(bytes,0x10)==0) continue;
                long record=unsigned(bytes,0x14);
                int x=integer(bytes,0x18),y=integer(bytes,0x1c);
                int w=integer(bytes,0x20)-x,h=integer(bytes,0x24)-y;
                if (rom(record) && x>=-128 && y>=-128 && x<=8192 && y<=8192 && w>0 && w<=256 && h>0 && h<=256)
                    actors.add(new Actor(pointer,record,x,y,false));
                continue;
            }
            // World-menu controllers share the list with destination visuals.
            // Only the controlled flyer uses the character frame/position layout.
            if (map==0x085c0814L && pointer!=player) continue;
            long frame = unsigned(bytes, 0x3c);
            float x = integer(bytes, 0x158) / 256f, y = integer(bytes, 0x15c) / 256f;
            if (!rom(frame) || x < -128 || y < -128 || x > 8192 || y > 8192) continue;
            int hp=-1,maximum=0;
            if(type==0x080252a4L) {
                byte[] definition=memory.get(unsigned(bytes,0x180));
                if(!valid(definition,8)) return null;
                maximum=integer(definition,4);hp=integer(bytes,0x188);
                if(maximum<=0 || maximum>10000000 || hp<0 || hp>maximum) return null;
            }
            Actor actor = new Actor(pointer,frame,x,y,pointer==player,null,Float.NaN,hp,maximum);
            actors.add(actor);
            if (actor.player) hero = actor;
        }
        return hero == null ? null : new Snapshot(map, hero, actors);
    }
    private static boolean ram(long address) { return address >= 0x02000000L && address <= 0x0203fe70L && (address & 3) == 0; }
    private static boolean rom(long address) { return address >= 0x08000000L && address < 0x08800000L && (address & 3) == 0; }
    public static int integer(byte[] bytes, int offset) {
        return (bytes[offset] & 255) | ((bytes[offset + 1] & 255) << 8)
                | ((bytes[offset + 2] & 255) << 16) | (bytes[offset + 3] << 24);
    }
    private static long unsigned(byte[] bytes, int offset) { return integer(bytes, offset) & 0xffffffffL; }
    private static int half(byte[] bytes,int offset) {return (bytes[offset]&255)|((bytes[offset+1]&255)<<8);}
    public static final class Actor {
        public final long pointer, frame;
        public final float x, y;
        public final boolean player;
        public final byte[] graphics;
        public final float depth;
        public final int hp,maxHp;
        Actor(long pointer, long frame, float x, float y, boolean player) {
            this(pointer,frame,x,y,player,null,Float.NaN);
        }
        private Actor(long pointer,long frame,float x,float y,boolean player,byte[] graphics,float depth) {
            this(pointer,frame,x,y,player,graphics,depth,-1,0);
        }
        private Actor(long pointer,long frame,float x,float y,boolean player,byte[] graphics,float depth,int hp,int maxHp) {
            this.pointer = pointer; this.frame = frame; this.x = x; this.y = y; this.player = player;this.graphics=graphics;this.depth=depth;this.hp=hp;this.maxHp=maxHp;
        }
    }
    public static final class Snapshot {
        public final long map;
        public final boolean world;
        public final Actor player;
        public final List<Actor> actors;
        Snapshot(long map, Actor player, List<Actor> actors) { this.map = map; this.player = player; this.actors = actors;world=map==0x085c0814L; }
    }
}
