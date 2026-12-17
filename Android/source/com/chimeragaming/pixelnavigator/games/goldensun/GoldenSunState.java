package com.chimeragaming.pixelnavigator.games.goldensun;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Read-only AGSE revision 0 field state. Child pointers are checked before use. */
public final class GoldenSunState {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    private final Map<Long,byte[]> original = new HashMap<>();
    private long lastField, lastGraphics, lastActors, terrainAt;
    private Terrain terrain;
    private byte[] events;
    private byte[] directions;
    private long eventAddress;
    public GoldenSunState(Object client) throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> requests,long address,int length) throws Exception {
        requests.add(pair.newInstance(address,length));
    }
    private void range(List<Object> requests,long address,int length) throws Exception {
        for(int offset=0;offset<length;offset+=0x4000) request(requests,address+offset,Math.min(0x4000,length-offset));
    }
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> requests) throws Exception {
        return (Map<Long,byte[]>)read.invoke(client,requests,250L);
    }
    private static byte[] bytes(Map<Long,byte[]> memory,long address,int length) {
        for(Map.Entry<Long,byte[]> entry:memory.entrySet()) {
            int at=(int)(address-entry.getKey()); byte[] page=entry.getValue();
            if(page!=null && at>=0 && at<=page.length-length) return Arrays.copyOfRange(page,at,at+length);
        }
        return null;
    }
    private static byte[] join(Map<Long,byte[]> memory,long address,int length) {
        byte[] result=new byte[length];
        for(int offset=0;offset<length;offset+=0x4000) {
            byte[] page=bytes(memory,address+offset,Math.min(0x4000,length-offset));
            if(page==null) return null;
            System.arraycopy(page,0,result,offset,page.length);
        }
        return result;
    }
    public Snapshot read() {
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x080000a0L,30); request(requests,0x02000400L,4); request(requests,0x03001e50L,0x80);request(requests,0x02000040L,0x200);
            request(requests,0x05000000L,0x400); request(requests,0x04000000L,0x60);request(requests,0x06010000L,128);request(requests,0x07000000L,0x400);
            if(directions==null) request(requests,0x0801307cL,0xd0);
            if(ram(lastField,0x1d0)) request(requests,lastField,0x1d0);
            if(ram(lastGraphics,0x194)) request(requests,lastGraphics,0x194);
            if(ram(lastActors,0x1c00)) request(requests,lastActors,0x1c00);
            range(requests,0x03002000L,0x5800);
            Map<Long,byte[]> memory=batch(requests);
            byte[] header=bytes(memory,0x080000a0L,30), globals=bytes(memory,0x03001e50L,0x80);
            byte[] mapBytes=bytes(memory,0x02000400L,4), palette=bytes(memory,0x05000000L,0x400), io=bytes(memory,0x04000000L,0x60), oam=bytes(memory,0x07000000L,0x400);
            if(header==null || globals==null || mapBytes==null || palette==null || io==null || oam==null
                    || !new String(header,0,16,StandardCharsets.US_ASCII).equals("Golden_Sun_AAGSE")
                    || (header[18]&255)!=150 || header[28]!=0) return null;
            if(directions==null) directions=bytes(memory,0x0801307cL,0xd0);
            if(directions==null) return null;
            byte[] combat=bytes(memory,0x02000060L,1);if(combat==null || (combat[0]&8)!=0)return null;
            int map=half(mapBytes,0);
            long field=unsigned(globals,0x6c), graphics=unsigned(globals,0x20), actors=unsigned(globals,0x14);
            if(map<3 || map>=205 || !ram(field,0x1d0) || !ram(graphics,0x194) || !ram(actors,0x1c00)) return null;
            requests.clear();
            if(field!=lastField) request(requests,field,0x1d0);
            if(graphics!=lastGraphics) request(requests,graphics,0x194);
            if(actors!=lastActors) request(requests,actors,0x1c00);
            boolean refresh=terrain==null || terrain.map!=map || lastField!=field || lastGraphics!=graphics
                    || System.nanoTime()-terrainAt>=150000000L;
            if(refresh) { range(requests,0x02010000L,0x10000); range(requests,0x02020000L,0x8000); range(requests,0x06000000L,0x10000); }
            if(!requests.isEmpty()) memory.putAll(batch(requests));
            byte[] owner=bytes(memory,field,0x1d0), view=bytes(memory,graphics,0x194), actorBytes=bytes(memory,actors,0x1c00);
            if(owner==null || view==null || actorBytes==null || unsigned(owner,0x14)<actors || unsigned(owner,0x14)>=actors+0x1c00) return null;
            int originX=integer(view,0xec)>>16, originY=integer(view,0xf0)>>16;
            int width=(integer(view,0xf4)>>16)-originX, height=(integer(view,0xf8)>>16)-originY;
            if(width<16 || height<16 || width>2048 || height>2048) return null;
            List<Actor> visible=new ArrayList<>(); Actor player=null; requests.clear();
            long currentEvents=unsigned(owner,0x10);
            if((refresh || eventAddress!=currentEvents) && (ram(currentEvents,0x1800) || rom(currentEvents,0x1800)))request(requests,currentEvents,0x1800);
            for(int slot=0;slot<65;slot++) {
                long address=unsigned(owner,0x14+slot*4);
                byte[] actor=bytes(memory,address,112);
                if(actor==null || (actor[0x54]&15)!=1 || unsigned(actor,0)==0) continue;
                float x=integer(actor,8)/65536f, y=(integer(actor,16)-integer(actor,12))/65536f;
                if(x==0 && integer(actor,16)==0) continue;
                long spriteAddress=unsigned(actor,0x50); byte[] sprite=bytes(memory,spriteAddress,56);
                if(sprite==null || sprite[0x20]==0 || sprite[0x21]==0 || (sprite[0x27]&255)>4) continue;
                List<Layer> layers=new ArrayList<>();
                boolean current=true,mirror=false;
                for(int j=0;j<(sprite[0x27]&255);j++) {
                    byte[] layer=bytes(memory,unsigned(sprite,0x28+j*4),24);
                    if(layer==null || layer[4]==0 || (layer[6]&255)>3) continue;
                    int facing=directionOffset(directions,layer[4]&255,half(actor,6));
                    int frame=layer[0x16]&255;
                    if(frame==255) {current=false;frame=(layer[0x17]&255)+(facing&7);}
                    if(j==0) mirror=(facing&0x80)!=0;
                    long table=unsigned(layer,8), entry=table+frame*4L;
                    if(!rom(entry,4)) continue;
                    byte[] pointer=original.get(entry);
                    if(pointer==null) request(requests,entry,4);
                    layers.add(new Layer(entry,layer[5]&255,layer[6]&255));
                }
                if(layers.isEmpty()) continue;
                boolean nativeFrame=current && onScreen(sprite);
                Actor decoded=new Actor(x,y,(sprite[0x20]&255),(sprite[0x21]&255),sprite[0x22],sprite[0x23],
                        integer(actor,0x18)/65536f,integer(actor,0x1c)/65536f,half(sprite,0x1e),
                        nativeFrame?horizontalFlip(sprite,oam):mirror,(half(sprite,8)>>10)&3,slot==0,layers,
                        (sprite[0x26]&1)!=0,(integer(actor,16)-integer(actor,0x14))/65536f,(half(sprite,4)&0xc00)==0x400,
                        half(sprite,8)&0x3ff,(half(sprite,4)&0x2000)!=0,nativeFrame);
                visible.add(decoded); if(slot==0) player=decoded;
            }
            if(player==null) return null;
            if(!requests.isEmpty()) {
                Map<Long,byte[]> pointers=batch(requests);
                memory.putAll(pointers);
                for(Map.Entry<Long,byte[]> entry:pointers.entrySet()) if(entry.getValue()!=null && entry.getValue().length==4) original.put(entry.getKey(),entry.getValue());
            }
            for(Actor actor:visible) for(Layer layer:actor.layers) {
                byte[] pointer=original.get(layer.entry); if(pointer==null) return null; layer.frame=unsigned(pointer,0);
            }
            // Recheck identity after following pointers, including the field's
            // player slot. A transition must not combine two map allocations.
            requests.clear(); request(requests,0x02000400L,4); request(requests,0x03001e50L,0x80);request(requests,field+0x10,8);request(requests,0x02000040L,0x200);
            range(requests,0x06010000L,0x8000);
            Map<Long,byte[]> check=batch(requests);
            byte[] checkedGlobals=bytes(check,0x03001e50L,0x80);
            if(checkedGlobals==null || unsigned(checkedGlobals,0x6c)!=field || unsigned(checkedGlobals,0x20)!=graphics || unsigned(checkedGlobals,0x14)!=actors || !Arrays.equals(mapBytes,bytes(check,0x02000400L,4))
                    || !Arrays.equals(Arrays.copyOfRange(owner,0x10,0x18),bytes(check,field+0x10,8))) return null;
            byte[] flags=bytes(check,0x02000040L,0x200);if(flags==null || (flags[0x103>>3]&(1<<(0x103&7)))!=0)return null;
            if(refresh) {
                byte[] grid=join(memory,0x02010000L,0x10000), meta=join(memory,0x02020000L,0x8000), tiles=join(memory,0x06000000L,0x10000);
                if(grid==null || meta==null || tiles==null) return null;
                Terrain next=new Terrain(map,originX,originY,width,height,grid,meta,tiles,palette,view,io);
                if(terrain==null || !terrain.same(next)) terrain=next;
                terrainAt=System.nanoTime();
            }
            lastField=field; lastGraphics=graphics; lastActors=actors;
            byte[] nextEvents=bytes(memory,currentEvents,0x1800);
            if(nextEvents!=null){events=nextEvents;eventAddress=currentEvents;}else if(eventAddress!=currentEvents){events=null;eventAddress=currentEvents;}
            return new Snapshot(map,player,visible,palette,terrain,join(check,0x06010000L,0x8000),oam,io,GoldenSunItems.read(terrain,events,flags,owner,actors,actorBytes));
        } catch(Exception disconnected) { return null; }
    }
    private static boolean ram(long address,int length) {return (address&3)==0 && ((address>=0x02000000L && address+length<=0x02040000L) || (address>=0x03002000L && address+length<=0x03007800L));}
    private static boolean rom(long address,int length) {return address>=0x08000000L && address+length<=0x08800000L;}
    public static int half(byte[] b,int o) {return (b[o]&255)|((b[o+1]&255)<<8);}
    private static int directionOffset(byte[] lookup,int type,int facing) {
        int start,shift;
        switch(type) {
            case 1:start=0;shift=13;break;
            case 2:case 20:start=0x18;shift=13;break;
            case 3:start=0x20;shift=12;break;
            case 4:start=0x50;shift=10;break;
            case 5:start=0x30;shift=12;break;
            case 6:start=0x90;shift=10;break;
            case 8:start=0x40;shift=13;facing+=0x8000;break;
            case 22:start=0x10;shift=13;break;
            case 88:start=0x48;shift=13;facing+=0x8000;break;
            default:return 0;
        }
        return lookup[start+((facing&0xffff)>>shift)]&255;
    }
    private static boolean onScreen(byte[] sprite) {
        int x=half(sprite,6)&511,y=half(sprite,4)&255;
        if(x>=256)x-=512;
        if(y>=160)y-=256;
        return x+(sprite[0x20]&255)/2>=0 && x+(sprite[0x20]&255)/2<240
                && y+(sprite[0x21]&255)/2>=0 && y+(sprite[0x21]&255)/2<160;
    }
    static boolean horizontalFlip(byte[] sprite,byte[] oam) {
        int attr0=half(sprite,4),attr1=half(sprite,6);
        if((attr0&0x100)==0) return (attr1&0x1000)!=0;
        int matrix=(attr1>>9)&31;
        return (short)half(oam,matrix*32+6)<0;
    }
    public static int integer(byte[] b,int o) {return half(b,o)|(half(b,o+2)<<16);}
    private static long unsigned(byte[] b,int o) {return integer(b,o)&0xffffffffL;}
    public static final class Layer {final long entry; public long frame;public final int swap,priority;Layer(long entry,int swap,int priority){this.entry=entry;this.swap=swap;this.priority=priority;}}
    public static final class Actor {
        public final float x,y,scaleX,scaleY,shadowY; public final int width,height,offsetX,offsetY,rotation,priority,objTile; public final boolean flip,player,shadow,semi,obj8bpp,nativeFrame; public final List<Layer> layers;
        Actor(float x,float y,int width,int height,int offsetX,int offsetY,float sx,float sy,int rotation,boolean flip,int priority,boolean player,List<Layer> layers,boolean shadow,float shadowY,boolean semi,int objTile,boolean obj8bpp,boolean nativeFrame) {
            this.x=x;this.y=y;this.width=width;this.height=height;this.offsetX=offsetX;this.offsetY=offsetY;scaleX=sx;scaleY=sy;this.rotation=rotation;this.flip=flip;this.priority=priority;this.player=player;this.layers=layers;this.shadow=shadow;this.shadowY=shadowY;this.semi=semi;this.objTile=objTile;this.obj8bpp=obj8bpp;this.nativeFrame=nativeFrame;
        }
    }
    public static final class Terrain {
        public final int map,x,y,width,height;public final byte[] grid,meta,tiles,palette;public final int[] startX=new int[3],startY=new int[3],charBase=new int[3],priority=new int[3];
        Terrain(int map,int x,int y,int width,int height,byte[] grid,byte[] meta,byte[] tiles,byte[] palette,byte[] view,byte[] io) {
            this.map=map;this.x=x;this.y=y;this.width=width;this.height=height;this.grid=grid;this.meta=meta;this.tiles=tiles;this.palette=palette;
            for(int k=0;k<3;k++) {startX[k]=integer(view,0x10c+k*0x30)>>16;startY[k]=integer(view,0x110+k*0x30)>>16;int cnt=half(io,14-k*2);charBase[k]=((cnt>>2)&3)*0x4000;priority[k]=cnt&3;}
        }
        boolean same(Terrain other) {return map==other.map && x==other.x && y==other.y && width==other.width && height==other.height && Arrays.equals(grid,other.grid) && Arrays.equals(meta,other.meta) && Arrays.equals(tiles,other.tiles) && Arrays.equals(startX,other.startX) && Arrays.equals(startY,other.startY) && Arrays.equals(charBase,other.charBase) && Arrays.equals(priority,other.priority);}
    }
    public static final class Snapshot {public final int map;public final Actor player;public final List<Actor> actors;public final List<GoldenSunItems.Marker> items;public final byte[] palette,shadow,objVram,oam,io;public final Terrain terrain;Snapshot(int map,Actor player,List<Actor> actors,byte[] palette,Terrain terrain,byte[] objVram,byte[] oam,byte[] io,List<GoldenSunItems.Marker> items){this.map=map;this.player=player;this.actors=actors;this.palette=palette;this.terrain=terrain;this.objVram=objVram;this.oam=oam;this.shadow=objVram==null?null:Arrays.copyOf(objVram,128);this.io=io;this.items=items;}}
}
