package com.chimeragaming.pixelnavigator.games.legacyofgoku;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Validated original ALGE actor state, including native direction and animation indices. */
public final class Legacy1State {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    public Legacy1State(Object client) throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> requests,long address,int length) throws Exception {requests.add(pair.newInstance(address,length));}
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> requests) throws Exception {return (Map<Long,byte[]>)read.invoke(client,requests,100L);}
    private static boolean valid(byte[] bytes,int size) {return bytes!=null && bytes.length==size;}
    public Snapshot read() {
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x080000a0L,30);request(requests,0x03000000L,0x7c0);request(requests,0x02003840L,96*64);
            Map<Long,byte[]> first=batch(requests);
            byte[] header=first.get(0x080000a0L),globals=first.get(0x03000000L),pool=first.get(0x02003840L);
            if(!valid(header,30) || !new String(header,0,16,StandardCharsets.US_ASCII).equals("DBZ LGCYGOKUALGE")
                    || header[18]!=(byte)150 || header[28]!=0 || !valid(globals,0x7c0) || !valid(pool,96*64)) return null;
            int map=integer(globals,0x5fc),width=half(globals,0x5f8),height=half(globals,0x5fa),count=integer(globals,0x610);
            long player=word(globals,0x7b8);
            if(map<0 || map>=42 || word(globals,0x600)!=0x081c7c48L+map*52L || word(globals,0x604)!=0x081c9214L+map*44L
                    || width<160 || height<160 || width>8192 || height>8192 || count<1 || count>96 || player!=0x02003880L) return null;
            Set<Long> pointers=new HashSet<>();requests.clear();request(requests,0x030005f0L,0x1d0);
            for(int i=0;i<count;i++) {
                long pointer=word(globals,0x614+i*4);
                if(pointer<0x02003840L || pointer>0x02005000L || (pointer-0x02003840L)%64!=0 || !pointers.add(pointer)) return null;
                int offset=(int)(pointer-0x02003840L);
                if(word(pool,offset+0x38)==0x08005605L) {
                    long combat=word(pool,offset+0x3c);
                    if(!ram(combat,0xa0)) return null;
                    request(requests,combat,0xa0);
                }
            }
            if(!pointers.contains(player)) return null;
            Map<Long,byte[]> second=batch(requests);byte[] check=second.get(0x030005f0L);
            if(!valid(check,0x1d0)) return null;
            for(int i=8;i<24;i++) if(check[i]!=globals[0x5f0+i]) return null;
            if(integer(check,0x20)!=count || word(check,0x1c8)!=player) return null;
            for(int i=0;i<count;i++) if(word(check,0x24+i*4)!=word(globals,0x614+i*4)) return null;
            List<Actor> actors=new ArrayList<>();Actor hero=null;
            for(int i=0;i<count;i++) {
                long pointer=word(globals,0x614+i*4);int offset=(int)(pointer-0x02003840L);
                int x=(short)half(pool,offset+0x20),y=(short)half(pool,offset+0x22),graphics=pool[offset+0x15]&255;
                long callback=word(pool,offset+0x38);
                if(x< -128 || y< -128 || x>width+128 || y>height+128 || callback==0x08002553L) continue;
                boolean isPlayer=pointer==player;
                int hp=-1,maxHp=0;
                if(callback==0x08005605L && !isPlayer) {
                    byte[] combat=second.get(word(pool,offset+0x3c));
                    if(!valid(combat,0xa0) || half(combat,0x9a)!=2 || half(combat,0)>34) return null;
                    hp=integer(combat,0x4c);maxHp=integer(combat,0x50);
                    if(hp<0 || hp>maxHp || maxHp<=0) return null;
                }
                Actor actor=new Actor(pointer,x,y,graphics,word(pool,offset+8),pool[offset+0x13]&255,pool[offset+0x12]&255,
                        word(pool,offset+0x1c),callback,pool[offset+0x14]&255,hp,maxHp,isPlayer);
                actors.add(actor);if(isPlayer)hero=actor;
            }
            if(hero==null || hero.x<0 || hero.y<0 || hero.x>=width || hero.y>=height) return null;
            return new Snapshot(map,width,height,hero,actors);
        } catch(Exception disconnected) {return null;}
    }
    private static boolean ram(long address,int length) {return address>=0x02000000L && address+length<=0x02040000L && (address&3)==0;}
    public static int half(byte[] b,int o) {return (b[o]&255)|((b[o+1]&255)<<8);}
    public static int integer(byte[] b,int o) {return half(b,o)|(half(b,o+2)<<16);}
    private static long word(byte[] b,int o) {return integer(b,o)&0xffffffffL;}
    public static final class Actor {
        public final long pointer,table,resource,callback;
        public final int x,y,graphics,direction,index,type,hp,maxHp;
        public final boolean player;
        Actor(long pointer,int x,int y,int graphics,long table,int direction,int index,long resource,long callback,int type,int hp,int maxHp,boolean player) {
            this.pointer=pointer;this.x=x;this.y=y;this.graphics=graphics;this.table=table;this.direction=direction;this.index=index;
            this.resource=resource;this.callback=callback;this.type=type;this.hp=hp;this.maxHp=maxHp;this.player=player;
        }
    }
    public static final class Snapshot {
        public final int map,width,height;
        public final Actor player;
        public final List<Actor> actors;
        Snapshot(int map,int width,int height,Actor player,List<Actor> actors) {this.map=map;this.width=width;this.height=height;this.player=player;this.actors=Collections.unmodifiableList(actors);}
    }
}
