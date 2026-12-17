package com.chimeragaming.pixelnavigator.games.metroidfusion;

import java.lang.reflect.*;
import java.util.*;
import java.nio.charset.StandardCharsets;

/** Original USA Fusion sprite pool, graphics state and collectible clipdata. */
public final class FusionEntities {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    public volatile String status="Waiting for gameplay";
    public FusionEntities(Object client) throws Exception {
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> requests,long address,int length) throws Exception {requests.add(pair.newInstance(address,length));}
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> requests) throws Exception {return (Map<Long,byte[]>)read.invoke(client,requests,160L);}
    public Snapshot read() {
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x080000a0L,30); request(requests,0x03000000L,0x1440);
            request(requests,0x05000200L,512);request(requests,0x06010000L,0x4000);request(requests,0x06014000L,0x4000);
            Map<Long,byte[]> values=batch(requests);
            byte[] header=values.get(0x080000a0L),iram=values.get(0x03000000L),palette=values.get(0x05000200L);
            byte[] first=values.get(0x06010000L),second=values.get(0x06014000L);
            if(!valid(header,30) || !new String(header,12,4,StandardCharsets.US_ASCII).equals("AMTE") || header[28]!=0
                ) {status=valid(header,30)?"Different game":"Waiting for gameplay";return null;}
            if(!valid(iram,0x1440) || !valid(palette,512) || !valid(first,0x4000) || !valid(second,0x4000)) {status="Waiting for gameplay";return null;}
            int area=iram[0x2c]&255,room=iram[0x2d]&255,width=half(iram,0x90)*16,height=half(iram,0x92)*16;
            if(half(iram,0xbde)==1 && iram[0xb84]!=0){status="Paused";return null;}
            status="Waiting for gameplay";
            if(area>6 || room>100 || half(iram,0xbde)!=1 || width<16 || height<16 || width>2048 || height>2048) return null;
            int x=half(iram,0x125a),y=half(iram,0x125c),pose=iram[0x1245]&255;
            if(x>width*4+128 || y>height*4+128 || pose>64) return null;
            int clipWidth=half(iram,0xa0),clipHeight=half(iram,0xa2);long clipPointer=word(iram,0x9c);
            if(clipWidth<1 || clipHeight<1 || clipWidth*clipHeight>8192 || clipPointer<0x02000000L || clipPointer+clipWidth*clipHeight*2>0x02040000L) return null;
            requests.clear();request(requests,clipPointer,clipWidth*clipHeight*2);request(requests,0x0300002cL,2);
            long tanksPointer=0x02037200L+(area==0?0:(area+1)*256);int tanksLength=area==0?512:256;
            request(requests,tanksPointer,tanksLength);
            Map<Long,byte[]> check=batch(requests);byte[] clip=check.get(clipPointer),roomCheck=check.get(0x0300002cL);
            if(!valid(clip,clipWidth*clipHeight*2) || !valid(roomCheck,2) || roomCheck[0]!=iram[0x2c] || roomCheck[1]!=iram[0x2d]) return null;
            byte[] tanks=check.get(tanksPointer);if(!valid(tanks,tanksLength))return null;
            List<Tank> collected=new ArrayList<>();
            for(int at=0;at<tanks.length;at+=4){int tankRoom=tanks[at]&255;if(tankRoom==255)break;
                int type=tanks[at+1]&255,tx=tanks[at+2]&255,ty=tanks[at+3]&255;
                if(tankRoom==room && type<=2 && tx<clipWidth && ty<clipHeight)collected.add(new Tank(tx,ty,type));}
            byte[] graphics=new byte[0x8000];System.arraycopy(first,0,graphics,0,0x4000);System.arraycopy(second,0,graphics,0x4000,0x4000);
            List<Actor> actors=new ArrayList<>();
            for(int slot=0;slot<24;slot++) {
                int at=0x140+slot*56,status=half(iram,at),properties=iram[at+0x34]&255;
                if((status&1)==0 || (properties&0x20)!=0) continue;
                int ax=half(iram,at+4),ay=half(iram,at+2);
                if(ax>width*4+512 || ay>height*4+512) continue;
                actors.add(new Actor(slot,ax/4f,ay/4f,status,properties,iram[at+0x1d]&255,
                    half(iram,at+0x14),half(iram,at+0x16),word(iram,at+0x18),iram[at+0x1f]&255,
                    iram[at+0x20]&255,iram[at+0x2a]&255,half(iram,at+0x12),iram[at+0x2b]&255));
            }
            List<Effect> effects=new ArrayList<>();
            for(int slot=0;slot<16;slot++) {
                int at=0x960+slot*32,flags=iram[at]&255;
                if((flags&5)==1)effects.add(new Effect(half(iram,at+10)/4f,half(iram,at+8)/4f,word(iram,at+4),half(iram,at+12),
                    iram[at+17]&255,(flags&64)!=0,(flags&32)!=0,0,0,"Projectile"));
                at=0x7f8+slot*12;flags=iram[at]&255;
                if((flags&0x49)==1)effects.add(new Effect(half(iram,at+10)/4f,half(iram,at+8)/4f,0,half(iram,at+6),0,false,false,
                    iram[at+2]&255,iram[at+3]&255,"Particle"));
            }
            for(int slot=0;slot<2;slot++) {
                int at=0x12f0+slot*16;
                if(iram[at]!=0)effects.add(new Effect(half(iram,at+8)/4f,half(iram,at+10)/4f+2,word(iram,at+12),-1,0,false,false,0,0,"Environment"));
            }
            status="Live";
            return new Snapshot(area,room,width,height,x/4f,y/4f,pose,half(iram,0x1262),
                word(iram,0x129c),word(iram,0x12c4),half(iram,0x12c2),
                (short)half(iram,0x12be),(short)half(iram,0x12c0),actors,effects,collected,Arrays.copyOfRange(iram,0x129c,0x12d8),graphics,palette,clip,clipWidth,clipHeight);
        } catch(Exception disconnected) {status="Waiting for gameplay";return null;}
    }
    public static final class Effect {
        public final float x,y;public final long table;public final int frame,palette,type,stage;public final boolean flipX,flipY;public final String name;
        Effect(float x,float y,long table,int frame,int palette,boolean flipX,boolean flipY,int type,int stage,String name){
            this.x=x;this.y=y;this.table=table;this.frame=frame;this.palette=palette;this.flipX=flipX;this.flipY=flipY;this.type=type;this.stage=stage;this.name=name;
        }
    }
    public static final class Tank {
        public final int x,y,type;
        Tank(int x,int y,int type){this.x=x;this.y=y;this.type=type;}
    }
    public static boolean valid(byte[] bytes,int size) {return bytes!=null && bytes.length==size;}
    public static int half(byte[] b,int at) {return (b[at]&255)|((b[at+1]&255)<<8);}
    public static long word(byte[] b,int at) {return half(b,at)|((long)half(b,at+2)<<16);}
    public static final class Actor {
        public final int slot,status,properties,id,hp,frame,gfxSlot,paletteRow,spritesetProperties,scaling,rotation;
        public final long table;
        public final float x,y;
        Actor(int slot,float x,float y,int status,int properties,int id,int hp,int frame,long table,int gfxSlot,int paletteRow,int spritesetProperties,int scaling,int rotation) {
            this.slot=slot;this.x=x;this.y=y;this.status=status;this.properties=properties;this.id=id;this.hp=hp;this.frame=frame;this.table=table;
            this.gfxSlot=gfxSlot;this.paletteRow=paletteRow;this.spritesetProperties=spritesetProperties;this.scaling=scaling;this.rotation=rotation;
        }
    }
    public static final class Snapshot {
        public final int area,room,width,height,pose,slope,armFlags,armX,armY,clipWidth,clipHeight;
        public final float x,y;
        public final long body,arm;
        public final List<Actor> actors;
        public final List<Effect> effects;
        public final List<Tank> collected;
        public final byte[] samusInfo,graphics,palette,clip;
        Snapshot(int area,int room,int width,int height,float x,float y,int pose,int slope,long body,long arm,int armFlags,int armX,int armY,
                List<Actor> actors,List<Effect> effects,List<Tank> collected,byte[] samusInfo,byte[] graphics,byte[] palette,byte[] clip,int clipWidth,int clipHeight) {
            this.area=area;this.room=room;this.width=width;this.height=height;this.x=x;this.y=y;this.pose=pose;this.slope=slope;
            this.body=body;this.arm=arm;this.armFlags=armFlags;this.armX=armX;this.armY=armY;this.actors=Collections.unmodifiableList(actors);
            this.effects=Collections.unmodifiableList(effects);this.samusInfo=samusInfo;
            this.collected=Collections.unmodifiableList(collected);
            this.graphics=graphics;this.palette=palette;this.clip=clip;this.clipWidth=clipWidth;this.clipHeight=clipHeight;
        }
    }
}
