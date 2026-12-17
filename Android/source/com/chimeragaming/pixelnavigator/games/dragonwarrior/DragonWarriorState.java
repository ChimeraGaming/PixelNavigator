package com.chimeragaming.pixelnavigator.games.dragonwarrior;

import java.lang.reflect.*;
import java.util.*;

/** Native cartridge state. Positions are draw coordinates, never movement targets. */
public final class DragonWarriorState {
    public static final int RAM_START=0xc700, RAM_SIZE=0xa00;
    final Object client;
    final Constructor<?> pair;
    final Method read;
    final byte[] header;
    public volatile String status="Waiting for Dragon Warrior I & II";
    public DragonWarriorState(Object client,byte[] header)throws Exception{
        this.client=client;this.header=header.clone();
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    void request(List<Object> ranges,long address,int count)throws Exception{
        for(int off=0;off<count;){int size=chunk(address+off,count-off);ranges.add(pair.newInstance(address+off,size));off+=size;}
    }
    static int chunk(long address,int remaining){return Math.min(512,Math.min(remaining,0x1000-(int)(address&4095)));}
    static byte[] collect(Map<Long,byte[]> values,long address,int size){
        byte[] data=new byte[size];
        for(int off=0;off<size;){byte[] row=values.get(address+off);int count=chunk(address+off,size-off);
            if(row==null||row.length!=count)return null;System.arraycopy(row,0,data,off,count);off+=count;}
        return data;
    }
    @SuppressWarnings("unchecked") public Snapshot readNative(){
        try{
            List<Object> ranges=new ArrayList<>();request(ranges,0x100,80);
            request(ranges,RAM_START,RAM_SIZE);request(ranges,0xff80,64);
            request(ranges,0xd230,80);request(ranges,0xfe00,160);
            request(ranges,0x8000,2048);request(ranges,0x90a0,16);request(ranges,0x97f0,16);
            Map<Long,byte[]> rows=(Map<Long,byte[]>)read.invoke(client,ranges,250L);
            byte[] actual=collect(rows,0x100,80);
            if(actual==null){status="Connection interrupted";return null;}
            if(!Arrays.equals(header,actual)){status="Different game";return null;}
            byte[] ram=collect(rows,RAM_START,RAM_SIZE),high=collect(rows,0xff80,64),flags=collect(rows,0xd230,80);
            byte[] oam=collect(rows,0xfe00,160),sprites=collect(rows,0x8000,2048);
            byte[] tile138=collect(rows,0x90a0,16),tile255=collect(rows,0x97f0,16);
            if(ram==null||high==null||flags==null||oam==null||sprites==null||tile138==null||tile255==null){status="Connection interrupted";return null;}
            ranges=new ArrayList<>();request(ranges,0xc8d3,82);request(ranges,0xc872,7);
            Map<Long,byte[]> end=(Map<Long,byte[]>)read.invoke(client,ranges,100L);
            byte[] identity=collect(end,0xc8d3,82),mode=collect(end,0xc872,7);
            if(identity==null||mode==null){status="Connection interrupted";return null;}
            if(!Arrays.equals(Arrays.copyOf(identity,14),Arrays.copyOfRange(ram,0x1d3,0x1e1))||identity[0x17]!=ram[0x1ea]||identity[80]!=ram[0x223]||identity[81]!=ram[0x224]||mode[0]!=ram[0x172]){
                status="Entering area";return null;
            }
            Snapshot state=decode(ram,high,flags,oam,sprites,tile138,tile255);
            status=state==null?"Entering area":state.selection>=0?"Select a game":state.field?"Live":state.battle?"Battle":"Waiting for gameplay";
            return state;
        }catch(Exception missing){status="Connection interrupted";return null;}
    }
    public static int u(byte[] b,int at){return b[at]&255;}
    public static int word(byte[] b,int at){return u(b,at)|(u(b,at+1)<<8);}
    public static Snapshot decode(byte[] ram,byte[] high,byte[] flags,byte[] oam,byte[] sprites,byte[] tile138,byte[] tile255){
        if(ram.length!=RAM_SIZE||high.length!=64||flags.length!=80||oam.length!=160||sprites.length!=2048)return null;
        int part=u(ram,0x1ea);if(part>1)return null;
        int mode=u(ram,0x172),selection=mode==0&&u(ram,0x1a8)==2&&u(ram,0x1a9)==3?(u(ram,0x1b0)&127):-1;
        if(selection>1)selection=-1;
        List<Actor> actors=new ArrayList<>();List<Terrain> terrain=new ArrayList<>();
        boolean field=mode==1;
        int x=word(high,0x12),y=word(high,0x15),cameraX=word(high,0x33),cameraY=word(high,0x37);
        if(field){
            for(int index=0;index<32;index++){
                int at=0x577+index*32,active=u(ram,at);if(active==255)break;
                if((active&0x20)!=0){if((active&0x11)==0)terrain.add(new Terrain(index,u(ram,at+1),u(ram,at+2),u(ram,at+3)));continue;}
                if((active&0x80)!=0)continue;
                int ax=word(ram,at+24),ay=word(ram,at+26);
                actors.add(new Actor(index,u(ram,at+1),u(ram,at+6)&3,ax,ay,u(ram,at+22),u(ram,at+23),animation(oam,u(ram,at+22),(u(ram,0x191)>>4)&1),false,false));
            }
            int partyCount=Math.min(3,u(ram,0x3f7));
            for(int index=0;index<partyCount;index++){
                int at=0x3fb+index*3,tile=u(ram,at+2)*8,ax=x,ay=y,palette=-1;boolean visible=false;
                for(int p=0;p<160;p+=4){
                    if((u(oam,p+2)&0xf8)!=tile||u(oam,p)==0||u(oam,p+1)==0)continue;
                    if((u(oam,p+2)&3)!=0)continue;
                    ax=cameraX+u(oam,p+1);ay=cameraY+u(oam,p)-8;palette=u(oam,p+3)&7;visible=true;break;
                }
                if(index>0&&!visible)continue;
                if(index==0){ax=x;ay=y;}
                actors.add(new Actor(32+index,u(ram,at),u(ram,at+1)&3,ax,ay,tile,palette,animation(oam,tile,(u(ram,0x191)>>4)&1),true,index==0));
            }
        }
        return new Snapshot(part+1,mode,selection,field,mode>1,u(ram,0x223),u(ram,0x224),x,y,cameraX,cameraY,
            (u(ram,0x191)>>4)&1,u(flags,6),u(flags,0x46),ram,oam,sprites,tile138,tile255,actors,terrain);
    }
    static int animation(byte[] oam,int tile,int fallback){
        for(int i=0;i<160;i+=4)if(u(oam,i)!=0&&u(oam,i+1)!=0&&(u(oam,i+2)&0xfb)==tile)return (u(oam,i+2)>>2)&1;
        return fallback;
    }
    public static final class Snapshot{
        public final int part,mode,selection,group,variant,x,y,cameraX,cameraY,frame,storyFlag,worldPatch,brightness;
        public final boolean field,battle;
        public final byte[] ram,oam,sprites,tile138,tile255;
        public final List<Actor> actors;public final List<Terrain> terrain;
        Snapshot(int part,int mode,int selection,boolean field,boolean battle,int group,int variant,int x,int y,int cameraX,int cameraY,int frame,int storyFlag,int worldPatch,byte[] ram,byte[] oam,byte[] sprites,byte[] tile138,byte[] tile255,List<Actor> actors,List<Terrain> terrain){
            this.part=part;this.mode=mode;this.selection=selection;this.field=field;this.battle=battle;this.group=group;this.variant=variant;this.x=x;this.y=y;this.cameraX=cameraX;this.cameraY=cameraY;this.frame=frame;this.storyFlag=storyFlag;this.worldPatch=worldPatch;this.brightness=((u(ram,0x135)&128)==0?1:-1)*Math.min(31,u(ram,0x13a));this.ram=ram;this.oam=oam;this.sprites=sprites;this.tile138=tile138;this.tile255=tile255;this.actors=Collections.unmodifiableList(actors);this.terrain=Collections.unmodifiableList(terrain);
        }
        public String mapKey(){return group!=0?String.format(Locale.ROOT,"local-%02x-%02x",group,variant):part==1?(worldPatch==0?"world-1":"world-1-1"):"world-2-"+((storyFlag&128)==0?0:1);}
    }
    public static final class Actor{
        public final int index,character,direction,x,y,tile,palette,frame;public final boolean party,player;
        Actor(int index,int character,int direction,int x,int y,int tile,int palette,int frame,boolean party,boolean player){this.index=index;this.character=character;this.direction=direction;this.x=x;this.y=y;this.tile=tile;this.palette=palette;this.frame=frame;this.party=party;this.player=player;}
    }
    public static final class Terrain{
        public final int index,tile,x,y;
        Terrain(int index,int tile,int x,int y){this.index=index;this.tile=tile;this.x=x;this.y=y;}
        public boolean chest(){return tile==0x22||tile==0x23;}
        public boolean closed(){return tile==0x22;}
    }
}
