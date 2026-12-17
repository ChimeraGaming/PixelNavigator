package com.chimeragaming.pixelnavigator.games.metroidzero;

import java.lang.reflect.*;
import java.util.*;
import java.nio.charset.StandardCharsets;

/** USA Rev0 native state. Positions use quarter pixels, not screen coordinates. */
public final class ZeroEntities {
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    public volatile String status="Waiting for gameplay";
    public ZeroEntities(Object client) throws Exception {
        this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    private void request(List<Object> requests,long address,int length) throws Exception {requests.add(pair.newInstance(address,length));}
    @SuppressWarnings("unchecked") private Map<Long,byte[]> batch(List<Object> requests) throws Exception {return (Map<Long,byte[]>)read.invoke(client,requests,180L);}
    public Snapshot read() {
        try {
            List<Object> requests=new ArrayList<>();
            request(requests,0x080000a0L,30);request(requests,0x03000000L,0x1600);
            request(requests,0x05000200L,512);request(requests,0x06010000L,0x4000);request(requests,0x06014000L,0x4000);
            Map<Long,byte[]> values=batch(requests);
            byte[] header=values.get(0x080000a0L),iram=values.get(0x03000000L),palette=values.get(0x05000200L);
            if(!valid(header,30) || !new String(header,12,4,StandardCharsets.US_ASCII).equals("BMXE") || header[28]!=0) {
                status=valid(header,30)?"Different game":"Waiting for gameplay";return null;
            }
            byte[] first=values.get(0x06010000L),second=values.get(0x06014000L);
            status="Waiting for gameplay";
            if(!valid(iram,0x1600) || !valid(palette,512) || !valid(first,0x4000) || !valid(second,0x4000))return null;
            int mode=half(iram,0xc70),sub=half(iram,0xc72);
            if(mode==5 || (mode==4 && iram[0xbf0]!=0)){status="Paused";return null;}
            if(mode!=4 && mode!=7 && mode!=9){status="Waiting for gameplay";return null;}
            if(sub!=2 && sub!=6){status="Changing rooms";return null;}
            int area=iram[0x54]&255,room=iram[0x55]&255,width=half(iram,0xa8)*16,height=half(iram,0xaa)*16;
            int cw=half(iram,0xb8),ch=half(iram,0xba),x=half(iram,0x13e6),y=half(iram,0x13e8),pose=iram[0x13d4]&255;
            long clip=word(iram,0xb4),bg=word(iram,0xa4);
            if(area>6 || room>100 || width<16 || height<16 || width>4096 || height>4096 || cw*ch>8192 || cw<1 || ch<1 || pose>100
                || x>width*4+128 || y>height*4+128 || !ram(clip,cw*ch*2) || !ram(bg,width/16*height/16*2))return null;
            requests.clear();request(requests,clip,cw*ch*2);request(requests,bg,width/16*height/16*2);request(requests,0x03000054L,2);
            Map<Long,byte[]> layers=batch(requests);byte[] check=layers.get(0x03000054L),clipdata=layers.get(clip),bg1=layers.get(bg);
            if(!valid(check,2) || check[0]!=iram[0x54] || check[1]!=iram[0x55] || !valid(clipdata,cw*ch*2) || !valid(bg1,width/16*height/16*2))return null;
            List<Actor> actors=new ArrayList<>();
            for(int slot=0;slot<24;slot++) {
                int at=0x1ac+slot*56,flags=half(iram,at),properties=iram[at+0x32]&255;
                if((flags&1)==0 || (properties&0x20)!=0)continue;
                actors.add(new Actor(slot,half(iram,at+4)/4f,half(iram,at+2)/4f,flags,properties,iram[at+0x1d]&255,
                    half(iram,at+0x14),half(iram,at+0x16),word(iram,at+0x18),iram[at+0x1f]&255,iram[at+0x20]&255,half(iram,at+0x12),iram[at+0x2a]&255));
            }
            List<Effect> effects=new ArrayList<>();
            for(int slot=0;slot<16;slot++) {
                int at=0xa2c+slot*28,flags=iram[at]&255;
                if((flags&5)==1)effects.add(new Effect(half(iram,at+10)/4f,half(iram,at+8)/4f,word(iram,at+4),half(iram,at+12),
                    (flags&64)!=0,(flags&32)!=0,0,0,"Projectile"));
                at=0x840+slot*12;flags=iram[at]&255;
                if((flags&0x49)==1)effects.add(new Effect(half(iram,at+10)/4f,half(iram,at+8)/4f,0,half(iram,at+6),
                    (flags&128)!=0,false,iram[at+2]&255,iram[at+3]&255,"Particle"));
            }
            for(int slot=0;slot<5;slot++) {
                int at=0x154c+slot*12;
                if(iram[at]!=0)effects.add(new Effect(half(iram,at+4)/4f,half(iram,at+6)/4f+2,word(iram,at+8),-1,false,false,0,0,"Environment"));
            }
            for(int slot=0;slot<8;slot++) {
                int at=0x770+slot*20;
                if(iram[at+11]!=0 && iram[at+13]!=0)effects.add(new Effect(half(iram,at+8)/4f,half(iram,at+6)/4f,
                    word(iram,at),half(iram,at+4),false,false,0,0,"Debris"));
            }
            byte[] graphics=new byte[0x8000];System.arraycopy(first,0,graphics,0,0x4000);System.arraycopy(second,0,graphics,0x4000,0x4000);
            status="Live";
            return new Snapshot(area,room,width,height,x/4f,y/4f,pose,half(iram,0x13ee),word(iram,0x1588),word(iram,0x15ac),half(iram,0x15aa),
                word(iram,0x15c0),iram[0x15be]&255,actors,effects,Arrays.copyOfRange(iram,0x1588,0x1600),iram,graphics,palette,clipdata,cw,ch,bg1,iram[0x2d]!=0);
        }catch(Exception disconnected){status="Waiting for gameplay";return null;}
    }
    private static boolean ram(long p,int length){return p>=0x02000000L && p+length<=0x02040000L;}
    public static boolean valid(byte[] b,int size){return b!=null && b.length==size;}
    public static int half(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8);}
    public static long word(byte[] b,int at){return half(b,at)|((long)half(b,at+2)<<16);}
    public static final class Actor {
        public final int slot,status,properties,id,hp,frame,gfxSlot,paletteRow,scaling,rotation;
        public final long table;public final float x,y;
        Actor(int slot,float x,float y,int status,int properties,int id,int hp,int frame,long table,int gfxSlot,int paletteRow,int scaling,int rotation){
            this.slot=slot;this.x=x;this.y=y;this.status=status;this.properties=properties;this.id=id;this.hp=hp;this.frame=frame;this.table=table;
            this.gfxSlot=gfxSlot;this.paletteRow=paletteRow;this.scaling=scaling;this.rotation=rotation;
        }
    }
    public static final class Effect {
        public final float x,y;public final long table;public final int frame,type,stage;public final boolean flipX,flipY;public final String name;
        Effect(float x,float y,long table,int frame,boolean flipX,boolean flipY,int type,int stage,String name){
            this.x=x;this.y=y;this.table=table;this.frame=frame;this.flipX=flipX;this.flipY=flipY;this.type=type;this.stage=stage;this.name=name;
        }
    }
    public static final class Snapshot {
        public final int area,room,width,height,pose,slope,armFlags,screwFlags,clipWidth,clipHeight;
        public final float x,y;public final long body,arm,screw;public final boolean mothership;
        public final List<Actor> actors;public final List<Effect> effects;
        public final byte[] samusInfo,iram,graphics,palette,clip,bg1;
        Snapshot(int area,int room,int width,int height,float x,float y,int pose,int slope,long body,long arm,int armFlags,long screw,int screwFlags,
            List<Actor> actors,List<Effect> effects,byte[] samusInfo,byte[] iram,byte[] graphics,byte[] palette,byte[] clip,int clipWidth,int clipHeight,byte[] bg1,boolean mothership){
            this.area=area;this.room=room;this.width=width;this.height=height;this.x=x;this.y=y;this.pose=pose;this.slope=slope;this.body=body;this.arm=arm;
            this.armFlags=armFlags;this.screw=screw;this.screwFlags=screwFlags;this.actors=Collections.unmodifiableList(actors);this.effects=Collections.unmodifiableList(effects);
            this.samusInfo=samusInfo;this.iram=iram;this.graphics=graphics;this.palette=palette;this.clip=clip;this.clipWidth=clipWidth;this.clipHeight=clipHeight;this.bg1=bg1;this.mothership=mothership;
        }
    }
}
