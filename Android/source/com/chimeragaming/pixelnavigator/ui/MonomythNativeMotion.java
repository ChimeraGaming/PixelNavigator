package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.PointF;
import android.view.View;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/** Reads Monomyth's actual camera and sprite pixels on the location worker. */
public final class MonomythNativeMotion {
    private static final long SAVE1=0x03001240L, FIELD=0x02038210L,
            SPRITES=0x020214d0L, PALETTES=0x05000200L, BATTLE=0x02020601L;
    private static final WeakHashMap<Object,Boolean> GAMES=new WeakHashMap<>();
    private static final WeakHashMap<Object,State> STATES=new WeakHashMap<>();
    private MonomythNativeMotion() {}

    public static boolean isGame(Object tracker) {
        synchronized(GAMES) {
            Boolean known=GAMES.get(tracker);if(known!=null)return known;
            boolean matches=false;
            try {Object config=PokemonRamReader.field(tracker,"config");matches="pokemon_monomyth".equals(config.getClass().getMethod("getGameId").invoke(config));}catch(Exception unavailable) {}
            GAMES.put(tracker,matches);return matches;
        }
    }
    private static State state(Object tracker) throws Exception {
        synchronized(STATES) {State state=STATES.get(tracker);if(state==null){state=new State(tracker);STATES.put(tracker,state);}return state;}
    }
    /** A single batch replaces serial location, camera, and actor round trips. */
    public static Object readLocation(Object tracker) {
        if(!isGame(tracker))return null;
        try {return state(tracker).read(tracker);}catch(Exception unavailable){return null;}
    }
    public static PointF position(Object tracker,Object sprite,Object location) {
        if(!isGame(tracker)||location==null)return null;
        State state;synchronized(STATES){state=STATES.get(tracker);}if(state==null)return null;
        Sample sample=state.sample;
        try {
            if(sample==null||System.nanoTime()-sample.capturedNanos>750000000L||sample.group!=number(location,"getMapGroup")||sample.map!=number(location,"getMapNumber"))return null;
            int key=sprite==null?sample.playerKey:number(sprite,"getLocalId");Actor actor=sample.actors.get(key);
            if(actor==null||sprite!=null&&actor.graphics!=number(sprite,"getGraphicsId"))return null;
            if(sprite!=null)MonomythActorAssets.priority(sprite,actor.priority);
            return new PointF(actor.x,actor.y);
        }catch(Exception unavailable){return null;}
    }
    public static Bitmap frame(Object tracker,Object sprite,Object location,Bitmap previous) {
        if(!isGame(tracker)||location==null)return previous;
        State state;synchronized(STATES){state=STATES.get(tracker);}if(state==null)return previous;
        Sample sample=state.sample;
        try {
            if(sample==null||System.nanoTime()-sample.capturedNanos>750000000L||sample.group!=number(location,"getMapGroup")||sample.map!=number(location,"getMapNumber"))return previous;
            int key=sprite==null?sample.playerKey:number(sprite,"getLocalId");Actor actor=sample.actors.get(key);
            if(actor==null||sprite!=null&&actor.graphics!=number(sprite,"getGraphicsId"))return previous;
            return actor.bitmap==null?previous:actor.bitmap;
        }catch(Exception unavailable){return previous;}
    }
    public static void redraw(Object tracker) {
        if(!(tracker instanceof View))return;
        if(!isGame(tracker)){((View)tracker).postInvalidate();return;}
        State state;synchronized(STATES){state=STATES.get(tracker);}if(state==null)return;
        synchronized(state){if(state.drawRevision==state.revision)return;state.drawRevision=state.revision;}
        ((View)tracker).postInvalidate();
    }
    public static String diagnostics(Object tracker) {
        State state;synchronized(STATES){state=STATES.get(tracker);}return state==null?"No motion samples":state.diagnostics();
    }
    private static int number(Object owner,String getter)throws Exception{return((Number)owner.getClass().getMethod(getter).invoke(owner)).intValue();}
    private static int half(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
    private static int signed(byte[] b,int at){return(short)half(b,at);}
    private static long word(byte[] b,int at){return(half(b,at)&65535L)|((half(b,at+2)&65535L)<<16);}
    private static int signedWord(byte[] b,int at){return(int)word(b,at);}
    private static boolean save(long address){return address>=0x02000000L&&address+0x38<=0x02040000L;}

    private static final class State {
        final Object client,scene;final Method read,batch;final Constructor<?> pair,location;
        long saveAddress,samples,totalNanos,maxNanos,lastSample,totalInterval,maxInterval,revision,drawRevision;
        int signature;
        volatile Sample sample;
        State(Object tracker)throws Exception {
            client=PokemonRamReader.field(tracker,"locationClient");scene=PokemonRamReader.field(tracker,"sceneReader");
            read=client.getClass().getMethod("read",long.class,int.class);
            batch=client.getClass().getMethod("readBatch",List.class,long.class);
            pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
            location=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonclover.CloverLocation").getConstructor(int.class,int.class,int.class,int.class,Integer.class);
        }
        byte[] exact(Map<Long,byte[]> data,long address,int count)throws Exception {
            byte[] bytes=data.get(address);if(bytes==null||bytes.length!=count)throw new IllegalStateException("Incomplete native motion snapshot");return bytes;
        }
        @SuppressWarnings("unchecked") Object read(Object tracker)throws Exception {
            long started=System.nanoTime();
            if(!save(saveAddress)) {byte[] ptr=(byte[])read.invoke(client,SAVE1,4);if(ptr==null||ptr.length!=4)return null;saveAddress=word(ptr,0);if(!save(saveAddress))return null;}
            List<Object> requests=new ArrayList<>(6);
            requests.add(pair.newInstance(SAVE1,4));requests.add(pair.newInstance(FIELD,0x2b0));
            requests.add(pair.newInstance(SPRITES,64*68));requests.add(pair.newInstance(PALETTES,512));
            requests.add(pair.newInstance(BATTLE,1));requests.add(pair.newInstance(saveAddress,0x38));
            Map<Long,byte[]> data=(Map<Long,byte[]>)batch.invoke(client,requests,120L);
            if(data==null)return null;
            byte[] ptr=exact(data,SAVE1,4);long actual=word(ptr,0);
            if(actual!=saveAddress){saveAddress=actual;sample=null;return null;}
            byte[] where=exact(data,saveAddress,0x38),field=exact(data,FIELD,0x2b0),sprites=exact(data,SPRITES,64*68),palettes=exact(data,PALETTES,512);
            int group=where[8]&255,map=where[9]&255,x=signed(where,4),y=signed(where,6),layout=half(where,0x36);
            if(group>=34||x<0||y<0||x>2047||y>2047||word(field,0)<0x08000000L||word(field,0)>=0x0a000000L)return null;
            Object current=location.newInstance(x,y,group,map,layout==0?null:Integer.valueOf(layout));
            if((exact(data,BATTLE,1)[0]&2)!=0){publish(null,current.hashCode());return current;}
            int subX=signedWord(field,0x60),subY=signedWord(field,0x64);
            if(Math.abs(subX)>=16||Math.abs(subY)>=16){sample=null;return current;}
            int adjustX=signed(field,0x6a)+subX-Integer.signum(subX)*16;
            int adjustY=signed(field,0x68)+subY-Integer.signum(subY)*16;
            Map<Integer,Actor> actors=new HashMap<>();int playerKey=-1;
            for(int i=0;i<16;i++) {
                int at=0x70+i*36;
                if((field[at]&1)==0||(field[at+1]&0x20)!=0||(field[at+9]&255)!=map||(field[at+10]&255)!=group)continue;
                int graphics=half(field,at+4),slot=field[at+35]&255;if(graphics>=592||slot>=64)continue;
                int nativeAt=slot*68;
                if((sprites[nativeAt+0x3e]&3)!=3||signed(sprites,nativeAt+0x2e)!=i)continue;
                int centerY=sprites[nativeAt+0x29];
                float worldX=x-7+(short)(signed(sprites,nativeAt+0x20)-8+adjustX+signed(sprites,nativeAt+0x24))/16f;
                float worldY=y-7+(short)(signed(sprites,nativeAt+0x22)-16-centerY+adjustY+signed(sprites,nativeAt+0x26))/16f;
                int targetX=signed(field,at+16)-7,targetY=signed(field,at+18)-7;
                if(Math.abs(worldX-targetX)>4f||Math.abs(worldY-targetY)>4f)continue;
                int local=field[at+8]&255,priority=(half(sprites,nativeAt+4)>>>10)&3;
                Bitmap bitmap=MonomythActorScene.frame(scene,graphics,sprites,nativeAt,palettes);
                actors.put(local,new Actor(graphics,worldX,worldY,priority,bitmap));
                if((field[at+2]&1)!=0)playerKey=local;
            }
            Sample next=playerKey<0?null:new Sample(group,map,playerKey,actors,System.nanoTime());
            publish(next,current.hashCode());
            long ended=System.nanoTime(),elapsed=ended-started;
            synchronized(this){samples++;totalNanos+=elapsed;maxNanos=Math.max(maxNanos,elapsed);if(lastSample!=0){long interval=ended-lastSample;totalInterval+=interval;maxInterval=Math.max(maxInterval,interval);}lastSample=ended;}
            return current;
        }
        synchronized void publish(Sample next,int locationHash){
            int nextSignature=locationHash;
            if(next!=null)for(Map.Entry<Integer,Actor> entry:next.actors.entrySet()){
                Actor actor=entry.getValue();nextSignature+=entry.getKey()*31+actor.graphics*17+Float.floatToIntBits(actor.x)*7+Float.floatToIntBits(actor.y)*11+actor.priority*13+System.identityHashCode(actor.bitmap);
            }
            if(sample==null&&next!=null||sample!=null&&next==null||signature!=nextSignature){signature=nextSignature;revision++;}
            sample=next;
        }
        synchronized String diagnostics(){return"samples="+samples+" batchMs="+(samples==0?0:totalNanos/samples/1000000.0)+" maxBatchMs="+maxNanos/1000000.0+" intervalMs="+(samples<2?0:totalInterval/(samples-1)/1000000.0)+" maxIntervalMs="+maxInterval/1000000.0;}
    }
    private static final class Sample {
        final int group,map,playerKey;final Map<Integer,Actor> actors;final long capturedNanos;
        Sample(int group,int map,int playerKey,Map<Integer,Actor> actors,long capturedNanos){this.group=group;this.map=map;this.playerKey=playerKey;this.actors=actors;this.capturedNanos=capturedNanos;}
    }
    private static final class Actor {
        final int graphics,priority;final float x,y;final Bitmap bitmap;
        Actor(int graphics,float x,float y,int priority,Bitmap bitmap){this.graphics=graphics;this.x=x;this.y=y;this.priority=priority;this.bitmap=bitmap;}
    }
}
