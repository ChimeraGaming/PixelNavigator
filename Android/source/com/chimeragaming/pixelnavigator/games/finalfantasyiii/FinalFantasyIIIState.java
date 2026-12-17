package com.chimeragaming.pixelnavigator.games.finalfantasyiii;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Original FFIII field engine state, read through Mesen's CPU memory descriptors. */
public final class FinalFantasyIIIState {
    public static final int RAM_SIZE=0x800,SRAM_SIZE=0x2000;
    private static final int[] RAM_PAGES={0,1,2,3,4};
    private static final int[] SRAM_PAGES={0,1,0x10,0x11,0x14,0x15,0x16,0x17,0x1f};
    private final Object client;
    private final Constructor<?> pair;
    private final Method read;
    public volatile String status="Waiting for Final Fantasy III";

    public FinalFantasyIIIState(Object client)throws Exception{
        this.client=client;
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    // Mesen exposes 256-byte CPU pages. Keep each request within one page
    // for RetroArch versions that clamp a command at descriptor boundaries.
    private void request(List<Object> ranges,long address,int size)throws Exception{
        ranges.add(pair.newInstance(address,size));
    }
    private static byte[] projected(Map<Long,byte[]> values,long base,int size,int[] pages){
        byte[] result=new byte[size];
        for(int page:pages){byte[] part=values.get(base+page*256L);if(part==null||part.length!=256)return null;System.arraycopy(part,0,result,page*256,256);}
        return result;
    }
    private static byte[] exact(Map<Long,byte[]> values,long address,int size){
        byte[] value=values.get(address);return value!=null&&value.length==size?value:null;
    }
    @SuppressWarnings("unchecked") public Snapshot readNative(){
        try{
            List<Object> ranges=new ArrayList<>();
            // Only pages used by the native field, actors, party guard and atlas.
            for(int page:RAM_PAGES)request(ranges,page*256L,256);
            for(int page:SRAM_PAGES)request(ranges,0x6000+page*256L,256);
            // These stamps only describe identity. Player, camera and animation may
            // advance normally while this batch is being collected.
            request(ranges,0x2d,1);request(ranges,0x48,1);request(ranges,0x78,1);request(ranges,0x101,2);
            Map<Long,byte[]> values=(Map<Long,byte[]>)read.invoke(client,ranges,250L);
            byte[] ram=projected(values,0,RAM_SIZE,RAM_PAGES),sram=projected(values,0x6000,SRAM_SIZE,SRAM_PAGES);
            byte[] kind=exact(values,0x2d,1),map=exact(values,0x48,1),world=exact(values,0x78,1),engine=exact(values,0x101,2);
            if(ram==null||sram==null||kind==null||map==null||world==null||engine==null){status="Connection interrupted";return null;}
                        // The NMI opcode changes twice every field frame. Its target stays
            // FF2A; battle instead installs FB57. Do not wait for the opcode or
            // the player's movement to stop changing.
            if(engine[0]!=ram[0x101]||engine[1]!=ram[0x102]){status="Entering area";return null;}
            if(word(ram,0x101)==0xff2a&&((kind[0]&1)!=(ram[0x2d]&1)||map[0]!=ram[0x48]||world[0]!=ram[0x78])){status="Entering area";return null;}
            Snapshot state=decode(ram,sram);
            status=state==null?"Waiting for gameplay":state.battle?"Battle":state.field?"Live":"Entering area";
            return state;
        }catch(Exception unavailable){status="Connection interrupted";return null;}
    }
    public static int u(byte[] data,int at){return data[at]&255;}
    public static int word(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    private static boolean party(byte[] sram){
        for(int index=0;index<4;index++){
            int at=0x100+index*64;
            if(u(sram,at)>21||u(sram,at+1)>98||word(sram,at+14)==0||word(sram,at+14)>9999||word(sram,at+12)>9999)return false;
        }
        return true;
    }
    public static Snapshot decode(byte[] ram,byte[] sram){
        if(ram==null||ram.length!=RAM_SIZE||sram==null||sram.length!=SRAM_SIZE)return null;
        int worldId=u(ram,0x78),mapId=u(ram,0x48),kind=u(ram,0x2d)&1;
        boolean fieldNmi=(u(ram,0x100)==0x40||u(ram,0x100)==0x4c)&&word(ram,0x101)==0xff2a;
        boolean battle=u(ram,0x100)==0x4c&&word(ram,0x101)==0xfb57&&u(ram,0x103)==0x4c&&word(ram,0x104)==0xfb30;
        // FA is the cartridge's reset marker. SRAM is live work RAM; no game
        // memory is ever written and no save file is used for tracking.
        if((u(ram,0xfa)!=0x77&&!battle)||!party(sram))return null;
        if(worldId>4&&!battle)return null;
        boolean world=kind==0,subtiles=u(ram,0x35)<16&&u(ram,0x36)<16;
        boolean facing=u(ram,0x33)==1||u(ram,0x33)==2||u(ram,0x33)==4||u(ram,0x33)==8;
        boolean palette=false;
        for(int i=0;i<32;i++)if((u(ram,0x3c0+i)&15)<13){palette=true;break;}
        boolean field=fieldNmi&&worldId<=4&&subtiles&&facing&&u(ram,0x37)==0&&u(ram,0x50)<0x80&&palette&&(u(ram,0xff)&8)!=0;
        int mask=world?255:63,left=u(ram,world?0x27:0x29)&mask,top=u(ram,world?0x28:0x2a)&mask;
        int tileX=(left+7)&mask,tileY=(top+7)&mask;
        int x=((tileX<<4)+u(ram,0x35)+8)&((mask<<4)|15),y=((tileY<<4)+u(ram,0x36)+8)&((mask<<4)|15);
        List<Actor> actors=new ArrayList<>();
        if(field&&!world){
            for(int index=0;index<12;index++){
                int at=0x1000+index*16,id=u(sram,at);if(id==0)continue;
                int tx=u(sram,at+4),ty=u(sram,at+5),sx=u(sram,at+6),sy=u(sram,at+7);
                if(tx>=64||ty>=64||sx>=16||sy>=16)continue;
                int px=tx*16+sx,py=ty*16+sy;
                // The native sprite producer uses current tile plus subtile.
                // Left/up movement already advances the stored tile base.
                actors.add(new Actor(index,id,u(sram,at+10),px,py,u(sram,at+1),word(sram,at+14),u(sram,0x1105+index*16),u(sram,at+13),sx,sy));
            }
        }
        return new Snapshot(ram,sram,mapId,worldId,world,field,battle,left,top,tileX,tileY,x,y,actors);
    }
    public static final class Snapshot{
        public final byte[] ram,sram,palette;
        public final int mapId,worldId,cameraX,cameraY,tileX,tileY,x,y,direction,frame,vehicle;
        public final boolean world,field,battle,transitioning,playerVisible;
        public final List<Actor> actors;
        Snapshot(byte[] ram,byte[] sram,int map,int worldId,boolean world,boolean field,boolean battle,int left,int top,int tileX,int tileY,int x,int y,List<Actor> actors){
            this.ram=ram;this.sram=sram;palette=Arrays.copyOfRange(ram,0x3c0,0x3e0);
            mapId=map;this.worldId=worldId;this.world=world;this.field=field;this.battle=battle;transitioning=!field&&!battle;
            cameraX=((!world&&left>=32?left-64:left)<<4)+u(ram,0x35);cameraY=((!world&&top>=32?top-64:top)<<4)+u(ram,0x36);this.tileX=tileX;this.tileY=tileY;this.x=x;this.y=y;
            direction=u(ram,0x33);frame=word(ram,0xf0);vehicle=world?u(ram,0x42):0;playerVisible=(u(ram,0x7e)&128)==0;
            this.actors=Collections.unmodifiableList(actors);
        }
        public String mapKey(){return world?"w"+worldId:worldId==1?"m1-"+mapId:"m"+(mapId+(worldId>=2?256:0));}
        public boolean treasureCollected(int id){return id>=0&&id<512&&(u(sram,0x40+(id>>3))&(1<<(id&7)))==0;}
        public int job(){int offset=u(sram,0xe)&0xc0,status=u(sram,0x102+offset);return(status&32)!=0?22:(status&8)!=0?23:u(sram,0x100+offset);}
    }
    public static final class Actor{
        public final int index,id,graphicsId,x,y,movement,animation,palette,interaction,subX,subY;
        Actor(int index,int id,int graphicsId,int x,int y,int movement,int animation,int palette,int interaction,int subX,int subY){
            this.index=index;this.id=id;this.graphicsId=graphicsId;this.x=x;this.y=y;this.movement=movement;this.animation=animation;this.palette=palette;this.interaction=interaction;this.subX=subX;this.subY=subY;
        }
    }
}
