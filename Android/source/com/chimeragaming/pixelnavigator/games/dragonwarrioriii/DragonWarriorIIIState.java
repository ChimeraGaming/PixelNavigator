package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;

import java.lang.reflect.*;
import java.util.*;

/** Read-only state for the USA Dragon Warrior III cartridge.
 * Gambatte exposes physical WRAM banks: D000 is bank 1 even while SVBK selects 7.
 * The extra CGB memory descriptor maps banks 2..7 consecutively at 10000.
 */
public final class DragonWarriorIIIState {
    public static final int WRAM_SIZE=4096;
    final Object client;
    final Constructor<?> pair;
    final Method read;
    final byte[] cartridgeHeader;
    public volatile String status="Waiting for Dragon Warrior III";
    public volatile boolean trackingResetSuggested;

    public DragonWarriorIIIState(Object client, byte[] cartridgeHeader) throws Exception {
        if(cartridgeHeader==null||cartridgeHeader.length!=80)throw new IllegalArgumentException("Cartridge header");
        this.client=client;this.cartridgeHeader=cartridgeHeader.clone();
        pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        read=client.getClass().getMethod("readBatch",List.class,long.class);
    }
    static int chunk(long address,int remaining){return Math.min(512,Math.min(remaining,4096-(int)(address&4095)));}
    void request(List<Object> ranges,long address,int count)throws Exception{
        for(int off=0;off<count;){int size=chunk(address+off,count-off);ranges.add(pair.newInstance(address+off,size));off+=size;}
    }
    static byte[] collect(Map<Long,byte[]> rows,long address,int count){
        byte[] result=new byte[count];
        for(int off=0;off<count;){int size=chunk(address+off,count-off);byte[] part=rows.get(address+off);
            if(part==null||part.length!=size)return null;System.arraycopy(part,0,result,off,size);off+=size;}
        return result;
    }
    public static long bankAddress(int bank){
        if(bank<0||bank>7)throw new IllegalArgumentException("WRAM bank");
        return bank<2?0xc000L+bank*4096L:0x10000L+(bank-2)*4096L;
    }
    @SuppressWarnings("unchecked") public Snapshot readNative(){
        trackingResetSuggested=false;
        try{
            List<Object> ranges=new ArrayList<>();request(ranges,0x100,80);
            for(int bank=0;bank<8;bank++)if(bank!=4&&bank!=5)request(ranges,bankAddress(bank),4096);
            // Gambatte select=FFFFA000 has address holes at 12000/13000. Its
            // descriptor remains physically contiguous: this matching start safely
            // reads through both banks in a single bounded loopback UDP response.
            ranges.add(pair.newInstance(0x11fffL,8193));
            request(ranges,0xff00,128);request(ranges,0xff80,128);request(ranges,0xfe00,160);request(ranges,0x8000,8192);
            // Native animation is queued, then DMAed on VBlank. Tail stamps belong to
            // this same batch: the subsequent identity batch may be on the next frame.
            request(ranges,0xc180,1);request(ranges,0xc2ab,1);request(ranges,0xc2ad,2);request(ranges,0xcd7b,3);
            Map<Long,byte[]> rows=(Map<Long,byte[]>)read.invoke(client,ranges,350L);
            byte[] header=collect(rows,0x100,80);
            if(header==null){status="Connection interrupted";return null;}
            if(!Arrays.equals(cartridgeHeader,header)){status="Different game";return null;}
            byte[][] banks=new byte[8][];
            for(int bank=0;bank<8;bank++)if(bank!=4&&bank!=5){banks[bank]=collect(rows,bankAddress(bank),4096);if(banks[bank]==null){status="Connection interrupted";return null;}}
            byte[] middle=rows.get(0x11fffL),lower=collect(rows,0xff00,128),upper=collect(rows,0xff80,128);
            if(middle==null||middle.length!=8193||lower==null||upper==null){status="Connection interrupted";return null;}
            banks[4]=Arrays.copyOfRange(middle,1,4097);banks[5]=Arrays.copyOfRange(middle,4097,8193);
            byte[] high=Arrays.copyOf(lower,256);System.arraycopy(upper,0,high,128,128);
            byte[] oam=collect(rows,0xfe00,160),vram=collect(rows,0x8000,8192);
            if(high==null||oam==null||vram==null){status="Connection interrupted";return null;}
            byte[] queue=collect(rows,0xc180,1),busy=collect(rows,0xc2ab,1),clock=collect(rows,0xc2ad,2),animation=collect(rows,0xcd7b,3);
            if(queue==null||busy==null||clock==null||animation==null){status="Connection interrupted";return null;}
            if(queue[0]!=banks[0][0x180]||busy[0]!=banks[0][0x2ab]||
                !Arrays.equals(clock,Arrays.copyOfRange(banks[0],0x2ad,0x2af))||
                !Arrays.equals(animation,Arrays.copyOfRange(banks[0],0xd7b,0xd7e))){status="Entering area";return null;}
            // Mode 7 uses its own native waterfall renderer; the cartridge deliberately
            // leaves the last field header, camera and collection data untouched.
            // Check its actual dispatch/phase instead of treating that stale field as live.
            if(u(banks[0],0x295)==7){
                ranges=new ArrayList<>();request(ranges,0xc295,6);request(ranges,0xccd2,1);request(ranges,0xcdbc,1);
                Map<Long,byte[]> end=(Map<Long,byte[]>)read.invoke(client,ranges,100L);
                byte[] mode=collect(end,0xc295,6),phase=collect(end,0xccd2,1),flow=collect(end,0xcdbc,1);
                if(mode==null||phase==null||flow==null){status="Connection interrupted";return null;}
                if(mode[0]!=banks[0][0x295]||mode[4]!=banks[0][0x299]){
                    trackingResetSuggested=true;status="Entering area";return null;
                }
                if(phase[0]!=banks[0][0xcd2]||flow[0]!=banks[0][0xdbc]){status="Entering area";return null;}
                Snapshot state=decode(banks,high,oam,vram,new byte[0]);
                status=state!=null&&state.scene?"Live":"Entering area";
                return state;
            }
            // Re-read identity after the large batch: never combine two different map loads.
            ranges=new ArrayList<>();request(ranges,0xc295,6);request(ranges,0xcc78,8);request(ranges,0xccc0,3);request(ranges,0xccd3,28);request(ranges,0xcbbb,80);
            Map<Long,byte[]> end=(Map<Long,byte[]>)read.invoke(client,ranges,100L);
            byte[] mode=collect(end,0xc295,6),map=collect(end,0xcc78,8),identity=collect(end,0xccc0,3),mapHeader=collect(end,0xccd3,28),treasures=collect(end,0xcbbb,80);
            if(mode==null||map==null||identity==null||mapHeader==null||treasures==null){status="Connection interrupted";return null;}
            if(mode[0]!=banks[0][0x295]||mode[4]!=banks[0][0x299]||
                map[0]!=banks[0][0xc78]||map[2]!=banks[0][0xc7a]||
                !Arrays.equals(identity,Arrays.copyOfRange(banks[0],0xcc0,0xcc3))||
                !Arrays.equals(Arrays.copyOf(mapHeader,23),Arrays.copyOfRange(banks[0],0xcd3,0xcea))){
                trackingResetSuggested=true;status="Entering area";return null;
            }
            // Collection state and mutable room words must still match this capture.
            // The camera may advance normally before this identity-only batch. Keep
            // the camera captured with OAM/high above rather than waiting for motion to stop.
            if(!Arrays.equals(mapHeader,Arrays.copyOfRange(banks[0],0xcd3,0xcef))||
                !Arrays.equals(treasures,Arrays.copyOfRange(banks[0],0xbbb,0xc0b))){status="Entering area";return null;}
            Snapshot state=decode(banks,high,oam,vram,new byte[0]);
            status=state==null?"Entering area":state.field?"Live":state.battle?"Battle":state.title?"Waiting for gameplay":"Entering area";
            return state;
        }catch(Exception unavailable){status="Connection interrupted";return null;}
    }
    public static int u(byte[] data,int at){return data[at]&255;}
    public static int word(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    static boolean scenePlayerKnown(byte[] high,byte[] oam){
        // Native 0D:495E owns C000/C004 for the controlled character. Validate
        // both actual DMA records: dialogue may overwrite its producer scratch.
        return (u(high,0x40)&4)!=0&&u(oam,0)>0&&u(oam,0)<160&&u(oam,1)>0&&u(oam,1)<168&&
            u(oam,4)==u(oam,0)&&u(oam,5)==u(oam,1)+8&&u(oam,2)<64&&(u(oam,2)&3)==0&&
            u(oam,6)==u(oam,2)+2&&u(oam,3)==0&&u(oam,7)==0;
    }
    public static Snapshot decode(byte[][] banks,byte[] high,byte[] oam,byte[] vram0,byte[] vram1){
        if(banks==null||banks.length!=8||high==null||high.length!=256||oam==null||oam.length!=160||vram0==null||vram0.length!=8192)return null;
        for(byte[] bank:banks)if(bank==null||bank.length!=4096)return null;
        if(vram1==null)vram1=new byte[0];if(vram1.length!=0&&vram1.length!=8192)return null;
        byte[] ram=banks[0];int mode=u(ram,0x295),group=u(ram,0xc78),variant=u(ram,0xc7a);
        int bank=u(ram,0xcc0),pointer=word(ram,0xcc1),width=u(ram,0xcd3)*16,height=u(ram,0xcd4)*16;
        // Original mode 7 dispatcher 0D:46FC selects the waterfall routines.
        // Both initializers 0D:4631/4FF7 load the same original 256x256 background.
        boolean scene=mode==7&&u(ram,0xcd2)<=3&&u(ram,0x299)==0&&(u(high,0x40)&0x80)!=0;
        // Common STAT 0:0475 copies these shadows for the background raster phase;
        // actual SCX/SCY may instead describe the temporary dialogue phase.
        int cameraX=scene?u(high,0x96):word(high,0xb8),cameraY=scene?u(high,0x9a):word(high,0xba);
        boolean world=group==0x7f;
        boolean loaded=pointer>=0x4000&&pointer<0x8000&&width>0&&height>0&&width<=256&&height<=256&&
            (world||width*height<=4096);
        // 0217 dispatches mode 2 to native field loader 1FC4 and mode 1 to bank 10 battle initialization.
        boolean field=mode==2&&loaded&&(u(high,0x40)&0x80)!=0&&u(ram,0x299)==0;
        boolean battle=mode==1,title=mode==0||mode==3||mode==9;
        int x=(cameraX+88+ram[0xca7])&65535,y=(cameraY+80+ram[0xca6])&65535;
        // Use the actual original pair, not producer scratch that dialogue can reuse.
        boolean scenePlayer=scene&&scenePlayerKnown(high,oam);
        if(scene){x=scenePlayer?cameraX+u(oam,1):0;y=scenePlayer?cameraY+u(oam,0):0;}
        if(world){x&=4095;y&=4095;}
        List<Actor> raw=new ArrayList<>();
        int spriteHeight=(u(high,0x40)&4)!=0?16:8;
        if((field||scene)&&(u(high,0x40)&2)!=0){
            for(int index=0;index<40;index++){
                int at=index*4,ry=u(oam,at),rx=u(oam,at+1);
                if(ry==0||ry>=160||rx==0||rx>=168)continue;
                raw.add(new Actor(index,ry,rx,u(oam,at+2),u(oam,at+3),spriteHeight,rx-8,ry-16,cameraX+rx-8,cameraY+ry-16,false,scenePlayer&&index<2));
            }
        }
        return new Snapshot(mode,group,variant,bank,pointer,width,height,cameraX,cameraY,x,y,field,battle,title,!field&&!battle&&!title,world&&field,
            banks,high,oam,vram0,vram1,raw);
    }
    public static final class Snapshot {
        public final int mode,mapGroup,mapVariant,headerBank,headerPointer,widthTiles,heightTiles,cameraX,cameraY,x,y;
        public final boolean field,battle,title,transitioning,world,scene,scenePlayerKnown;
        public final int scenePhase;
        public final byte[] ram,high,palette,oam,vram0,vram1,header;
        public final byte[][] wramBanks;
        public final List<Actor> rawActors,actors;
        Snapshot(int mode,int group,int variant,int bank,int pointer,int width,int height,int cameraX,int cameraY,int x,int y,
            boolean field,boolean battle,boolean title,boolean transitioning,boolean world,byte[][] banks,byte[] high,byte[] oam,byte[] vram0,byte[] vram1,List<Actor> raw){
            this.mode=mode;mapGroup=group;mapVariant=variant;headerBank=bank;headerPointer=pointer;widthTiles=width;heightTiles=height;
            this.cameraX=cameraX;this.cameraY=cameraY;this.x=x;this.y=y;this.field=field;this.battle=battle;this.title=title;this.world=world;
            scene=mode==7&&u(banks[0],0xcd2)<=3&&u(banks[0],0x299)==0&&(u(high,0x40)&0x80)!=0;
            scenePhase=u(banks[0],0xcd2);scenePlayerKnown=scene&&DragonWarriorIIIState.scenePlayerKnown(high,oam);this.transitioning=transitioning&&!scene;
            wramBanks=banks;ram=banks[0];this.high=high;palette=Arrays.copyOfRange(ram,0x100,0x180);this.oam=oam;this.vram0=vram0;this.vram1=vram1;
            header=Arrays.copyOfRange(ram,0xcd3,0xcef);rawActors=Collections.unmodifiableList(raw);actors=rawActors;
        }
        public String sceneKey(){return scene?"scene-waterfall":"";}
        public String mapKey(){return String.format(Locale.ROOT,"map-%02x-%04x",headerBank,headerPointer);}
        /** Global native collection flag, or -1 when this object has no proven reward record. */
        public int treasureStatus(int kind,int id){
            int base,limit;
            if(kind==0x0c){base=0xbbb;limit=256;}
            else if(kind==0x0d){base=0xbdb;limit=122;}
            else if(kind>=0x21&&kind<=0x24){base=0xbeb;limit=107;}
            else if(kind==0x25){base=0xbfb;limit=103;}
            else return -1;
            if(id<0||id>=limit)return -1;
            return (u(ram,base+(id>>3))&(1<<(id&7)))!=0?1:0;
        }
        public boolean treasureCollected(int kind,int id){return treasureStatus(kind,id)==1;}

    }
    /** One original hardware glyph; explicit coordinates also preserve native offscreen actors. */
    public static final class Actor {
        public final int index,rawY,rawX,tile,flags,height,width=8,screenX,screenY,worldX,worldY,x,y,bank,palette;
        public final boolean flipX,flipY,behindBG,nativeActor,player;
        public Actor(int index,int rawY,int rawX,int tile,int flags,int height){this(index,rawY,rawX,tile,flags,height,rawX-8,rawY-16,rawX-8,rawY-16,false,false);}
        public Actor(int index,int rawY,int rawX,int tile,int flags,int height,int screenX,int screenY,int worldX,int worldY,boolean nativeActor,boolean player){
            this.index=index;this.rawY=rawY;this.rawX=rawX;this.tile=tile;this.flags=flags;this.height=height;this.screenX=screenX;this.screenY=screenY;
            this.worldX=worldX;this.worldY=worldY;x=worldX;y=worldY;bank=(flags>>3)&1;palette=flags&7;flipX=(flags&32)!=0;flipY=(flags&64)!=0;behindBG=(flags&128)!=0;
            this.nativeActor=nativeActor;this.player=player;
        }
    }
}
