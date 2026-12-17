package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Pair;

public final class DawnOfSouls2StateTest {
    private static int checks;
    private static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    private static void put(byte[] data,int at,int value){for(int i=0;i<4;i++)data[at+i]=(byte)(value>>>(i*8));}
    private static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
    private static DawnOfSoulsState.Actor actor(DawnOfSoulsState.Snapshot state,int slot){
        if(slot==0)return state.player;
        for(DawnOfSoulsState.Actor value:state.actors)if(value.slot==slot)return value;
        throw new AssertionError("Missing native actor slot "+slot);
    }
    private static byte[] linked(byte[] source,boolean reversed){
        byte[] data=source.clone();int game=(int)(DawnOfSoulsState.word(data,0x1f1c)-0x02000000L)+16;
        int pool=(int)(DawnOfSoulsState.word(data,game+0x1c8)-0x02000000L);
        for(int rank=0;rank<24;rank++){
            int slot=reversed?23-rank:rank,previous=reversed?slot+1:slot-1,next=reversed?slot-1:slot+1,at=pool+slot*12;
            put(data,at,rank==0?0:0x02000000+pool+previous*12);put(data,at+4,rank==23?0:0x02000000+pool+next*12);data[at+8]=(byte)slot;
        }
        data[0x7dd0+0x15643]=1;put(data,0x7dd0+0x15644,0x02000000+pool+(reversed?23*12:0));return data;
    }
    public static final class Client{
        final byte[] rom,ram,palette;int calls,largest,poolReads,changeAt=-1,layerChangeAt=-1,orderChangeAt=-1,poolChangeAt=-1,shapeChangeAt=-1,paletteChangeAt=-1;
        Client(byte[] rom,byte[] ram,byte[] palette){this.rom=rom;this.ram=ram;this.palette=palette;}
        public Map<Long,byte[]> readBatch(List<Pair<Long,Integer>> ranges,long timeout){
            calls++;
            if(calls==changeAt)half(ram,0x29a4+0x20,13);
            if(calls==layerChangeAt)put(ram,0x1cb8c,0x0885b894);
            if(calls==orderChangeAt)ram[0x7dd0+0x15643]=1;
            if(calls==poolChangeAt)put(ram,0x32e0+0x1c8,0x0203f000);
            if(calls==shapeChangeAt)put(ram,0x7dd0+0x8378,0x08685c04);
            if(calls==paletteChangeAt)ram[0x7dd0+0xb809]=9;
            Map<Long,byte[]> result=new LinkedHashMap<>();
            for(Pair<Long,Integer> range:ranges){
                long address=range.getFirst();int count=range.getSecond();largest=Math.max(largest,count);
                if(address==0x02003388L&&count==288)poolReads++;
                byte[] source;int offset;
                if(address>=0x08000000L){source=rom;offset=(int)(address-0x08000000L);}
                else if(address>=0x05000200L){source=palette;offset=(int)(address-0x05000200L);}
                else{source=ram;offset=(int)(address-0x02000000L);}
                if(offset>=0&&offset+count<=source.length)result.put(address,Arrays.copyOfRange(source,offset,offset+count));
            }
            return result;
        }
    }
    public static void main(String[] args)throws Exception{
        Path root=Path.of(args[0]),capture=root.resolve("build/ff2-probe/field");
        byte[] rom=Files.readAllBytes(root.resolve("build/romhacking/ff1-2-dos-mob22/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] ram=Files.readAllBytes(capture.resolve("03-none-ewram.bin"));
        byte[] palette=Arrays.copyOfRange(Files.readAllBytes(capture.resolve("03-none-palette.bin")),512,1024);
        for(int padding:new int[]{0xffffff00,0x40837400,0,0x12345600,0x80000000}){
            byte[] second=ram.clone();put(second,0x1f20,padding);
            check(DawnOfSouls2State.decodeCaptured(rom,second,palette)!=null,"Captured FF2 detection depended on upper24 padding");
            Client paddedClient=new Client(rom,second,palette);DawnOfSouls2State paddedReader=new DawnOfSouls2State(paddedClient);
            paddedReader.readNative();paddedReader.readNative();
            check(paddedReader.readNative()!=null&&paddedReader.status.equals("Live"),"Live FF2 detection depended on upper24 padding");
        }
        DawnOfSoulsState.Snapshot room=DawnOfSouls2State.decodeCaptured(rom,ram,palette);
        check(room!=null,"FF2 hospital fixture rejected");
        check(room.gamePart==2&&room.mapId==12&&room.width==768&&room.height==768,"FF2 map identity or dimensions incorrect");
        check(room.objectPriority==0,"FF2 inherited FF1 object priority");
        check(room.playerX==120&&room.playerY==120,"FF2 fixed-point top-left coordinates not centered");
        check(room.layoutAddress==0x0824a698L&&room.tilesetId==12,"FF2 descriptor identity incorrect");
        check(room.player!=null&&room.player.spriteId==0&&room.player.frameAddress==0x0867caacL,"FF2 native lead sprite frame incorrect");
        check(room.player.x==120&&room.player.y==120&&room.player.drawOffsetY==-3,"FF2 lead native anchor incorrect");
        check(room.actors.size()==2&&room.actors.get(0).slot==2&&room.actors.get(1).slot==3,"FF2 active actor slots incorrect");
        check(room.actors.get(0).x==88&&room.actors.get(0).y==120,"FF2 NPC coordinates incorrect");
        check(room.objectPalette.length==512&&Arrays.equals(room.objectPalette,palette),"Native object palette lost");
        check(room.chestFlags.length==36&&!room.chestCollected(0)&&!room.chestCollected(279),"FF2 available chest flags treated as collected");
        byte[] changed=ram.clone();changed[0x234c]&=~1;changed[0x234c+34]&=~(1<<7);
        DawnOfSoulsState.Snapshot opened=DawnOfSouls2State.decodeCaptured(rom,changed,palette);
        check(opened.chestCollected(0)&&opened.chestCollected(279)&&!opened.chestCollected(280),"FF2 inverse chest collection polarity incorrect");
        changed=ram.clone();half(changed,0x1cb86,13);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette)==null,"Native field/position map mismatch accepted");
        changed=ram.clone();put(changed,0x1cb8c,0x0885b894);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette)==null,"Old terrain layer under new descriptor accepted");
        changed=ram.clone();put(changed,0x1cb98,0x087b9a00);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette)==null,"Wrong TSA under native map accepted");
        changed=ram.clone();put(changed,0x7ce0+0xc4,0x08000000);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette)==null,"Invalid native field pointer followed");
        changed=ram.clone();half(changed,0x29a4+0x44+2*0x34,0xffff);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette).actors.size()==1,"Unallocated actor retained");
        changed=ram.clone();changed[0x29a4+0x44+2*0x34+4]&=~1;
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette).actors.size()==1,"Hidden FF2 actor retained");
        changed=ram.clone();put(changed,0x7dd0+0x8490+2*32+12,0);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette).actors.size()==1,"Unloaded FF2 actor frame retained");
        int[] visualIds={0,0,0,0,81,83,84,82,82,86};
        for(int mode=0;mode<visualIds.length;mode++){
            byte[] nativeUpdate=Files.readAllBytes(root.resolve("build/ff2-probe/actor-state-audit/mode-"+mode+"-ewram.bin"));
            DawnOfSoulsState.Snapshot vehicle=DawnOfSouls2State.decodeCaptured(rom,nativeUpdate,palette);
            int expectedPalette=mode==6?10:mode>=4?9:8;
            check(vehicle!=null&&vehicle.player!=null&&vehicle.player.spriteId==visualIds[mode],"Original native mode"+mode+" retained logical party art");
            check(vehicle.player.paletteBank==expectedPalette,"Original native mode"+mode+" retained stale actor palette");
        }
        changed=ram.clone();put(changed,0x7dd0+0x8490,0x02000000);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette).player==null,"Uninitialized animator shape-object link accepted");
        changed=ram.clone();put(changed,0x7dd0+0x8378,0x08000000);
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette).player==null,"Unknown cached shape guessed from logical ID");
        changed=ram.clone();changed[0x7dd0+0xb809]=(byte)16;
        check(DawnOfSouls2State.decodeCaptured(rom,changed,palette).player==null,"Invalid published palette was masked into a valid bank");
        changed=ram.clone();half(changed,0x29a4+0x44,45);put(changed,0x7dd0+0x8378,DawnOfSoulsState.integer(rom,0x243398+97*4));
        int specialShape=DawnOfSoulsState.integer(rom,0x243398+97*4)-0x08000000;
        int specialTable=specialShape+DawnOfSoulsState.half(rom,specialShape+8)*2;
        put(changed,0x7dd0+0x849c,0x08000000+specialShape+DawnOfSoulsState.half(rom,specialTable)*2);changed[0x7dd0+0xb809]=15;
        DawnOfSoulsState.Snapshot soulLead=DawnOfSouls2State.decodeCaptured(rom,changed,palette);
        check(soulLead.player.spriteId==45&&soulLead.player.paletteBank==15,"Native special lead45/visual97 alias lost");
        byte[] actualAltair=Files.readAllBytes(root.resolve("build/ff2-current-altair-20261030/current/checkpoint-ewram.bin"));
        byte[] actualPalette=Arrays.copyOfRange(Files.readAllBytes(root.resolve("build/ff2-current-altair-20261030/current/checkpoint-palette.bin")),512,1024);
        DawnOfSoulsState.Snapshot actualRoom=DawnOfSouls2State.decodeCaptured(rom,actualAltair,actualPalette);
        check(actualRoom!=null&&actualRoom.mapId==1&&actualRoom.playerX==296&&actualRoom.playerY==424,"Exact current Altair checkpoint rejected");
        check(actualRoom.player!=null&&actualRoom.actors.size()==5,"Exact Altair player/NPC resources lost");
        Client actualClient=new Client(rom,actualAltair,actualPalette);DawnOfSouls2State actualReader=new DawnOfSouls2State(actualClient);
        actualReader.readNative();actualReader.readNative();
        check(actualReader.readNative()!=null&&actualClient.calls==4,"Exact current Altair native reader did not publish after warmup");
        Client resourceClient=new Client(rom,ram.clone(),palette);DawnOfSouls2State resourceReader=new DawnOfSouls2State(resourceClient);
        resourceReader.readNative();resourceReader.readNative();resourceReader.readNative();resourceClient.shapeChangeAt=6;
        check(resourceReader.readNative()==null&&resourceReader.status.equals("Entering area"),"Mid-poll sprite replacement published mixed art/frame");
        resourceClient=new Client(rom,ram.clone(),palette);resourceReader=new DawnOfSouls2State(resourceClient);
        resourceReader.readNative();resourceReader.readNative();resourceReader.readNative();resourceClient.paletteChangeAt=6;
        check(resourceReader.readNative()==null&&resourceReader.status.equals("Entering area"),"Mid-poll palette replacement published mixed colors");
        Client memory=new Client(rom,ram.clone(),palette);DawnOfSouls2State reader=new DawnOfSouls2State(memory);
        check(reader.readNative()==null&&reader.status.equals("Entering area"),"FF2 root warmup failed");
        check(reader.readNative()==null&&reader.status.equals("Entering area"),"FF2 field warmup failed");
        check(reader.readNative()!=null&&memory.calls==4,"FF2 initial dependent read failed");
        check(memory.largest<=1024,"FF2 UDP response cap exceeded");
        check(reader.readNative()!=null&&memory.calls==6,"FF2 steady state does not use two batches");
        Map<Integer,int[]> probes=new LinkedHashMap<>();probes.put(12,new int[]{5*48+13,(1<<12)|5*48+13});
        reader.setDoorProbes(probes);probes.get(12)[0]=0;
        DawnOfSoulsState.Snapshot doors=reader.readNative();
        check(doors!=null&&doors.doorTiles.size()==2&&memory.calls==8,"Door probes added extra batches or were not copied");
        check(doors.doorTiles.get(5*48+13)==((ram[0x7dd0+0x4d70+(5*48+13)*2]&255)|((ram[0x7dd0+0x4d70+(5*48+13)*2+1]&255)<<8)),"Native first visual grid door probe incorrect");
        check(doors.doorTiles.get((1<<12)|5*48+13)==((ram[0x7dd0+0x5f70+(5*48+13)*2]&255)|((ram[0x7dd0+0x5f70+(5*48+13)*2+1]&255)<<8)),"Native second visual grid door probe incorrect");
        memory.changeAt=10;
        check(reader.readNative()==null&&reader.status.equals("Entering area"),"FF2 transition published stale actors");
        Client mixed=new Client(rom,ram.clone(),palette);DawnOfSouls2State mixedReader=new DawnOfSouls2State(mixed);
        mixedReader.readNative();mixedReader.readNative();mixedReader.readNative();mixed.layerChangeAt=6;
        check(mixedReader.readNative()==null&&mixedReader.status.equals("Entering area"),"Same-ID resource transition published mixed native data");
        byte[] first=Arrays.copyOf(Files.readAllBytes(root.resolve("build/ff1-base-atlas/ff1-cornelia-ewram64.bin")),0x40000);
        memory=new Client(rom,first,palette);reader=new DawnOfSouls2State(memory);
        check(reader.readNative()==null&&reader.status.equals("Final Fantasy I"),"FF2 reader did not request a switch back to FF1");
        byte[] wrong=rom.clone();wrong[0x24a2a8]^=1;
        memory=new Client(wrong,ram.clone(),palette);reader=new DawnOfSouls2State(memory);
        check(reader.readNative()==null&&reader.status.equals("Different game"),"Different FF2 map revision accepted");
        byte[] hideout=Files.readAllBytes(root.resolve("build/ff2-probe/throne-escape/09-none-ewram.bin"));
        byte[] hidePalette=Arrays.copyOfRange(Files.readAllBytes(root.resolve("build/ff2-probe/throne-escape/09-none-palette.bin")),512,1024);
        DawnOfSoulsState.Snapshot next=DawnOfSouls2State.decodeCaptured(rom,hideout,hidePalette);
        check(next!=null&&next.mapId==13&&next.layoutAddress!=room.layoutAddress,"Natural FF2 hospital/hideout map transition rejected");
        Path worldPath=root.resolve("build/ff2-probe/exit-west-correct");
        byte[] worldRam=Files.readAllBytes(worldPath.resolve("06-left-ewram.bin"));
        byte[] worldPalette=Arrays.copyOfRange(Files.readAllBytes(worldPath.resolve("06-left-palette.bin")),512,1024);
        DawnOfSoulsState.Snapshot world=DawnOfSouls2State.decodeCaptured(rom,worldRam,worldPalette);
        check(world!=null&&world.mapId==0&&world.width==4096&&world.height==4096,"Natural FF2 world transition rejected");
        check(world.playerX==1450&&world.playerY==1864&&world.worldVariant==1,"World coordinates or native texture profile incorrect");
        check(world.player!=null&&world.player.frameAddress==0x0867c79cL&&world.player.paletteBank==8,"Native world lead sprite incorrect");
        byte[] wrongMode=worldRam.clone();wrongMode[0x7dd0+0x14db4]=0;
        check(DawnOfSouls2State.decodeCaptured(rom,wrongMode,worldPalette)==null,"World descriptor under normal-mode renderer accepted");
        wrongMode=ram.clone();wrongMode[0x7dd0+0x14db4]=1;
        check(DawnOfSouls2State.decodeCaptured(rom,wrongMode,palette)==null,"Normal descriptor under world-mode renderer accepted");
        int objects=0;DawnOfSoulsState.Actor landmark=null;
        for(DawnOfSoulsState.Actor actor:world.actors)if(actor.slot>=24){objects++;if(actor.slot==24)landmark=actor;check(actor.spriteId!=106,"Native bit10 did not hide slot9 kind6");}
        check(objects==9,"Native world objects outside the viewport were dropped");
        check(landmark!=null&&landmark.spriteId==100&&landmark.frameAddress==0x085bebaaL&&landmark.x==3200&&landmark.y==1736,"Native landmark identity or8px coordinates incorrect");
        check(landmark.drawOffsetX==0&&landmark.drawOffsetY==0&&landmark.paletteBank==0,"Native landmark anchor or original palette base incorrect");
        check(((landmark.flags>>>24)&3)==2,"Landmark above player should use native OBJ priority2");
        byte[] allObjects=worldRam.clone();half(allObjects,0x23e4,0);
        DawnOfSoulsState.Snapshot allWorld=DawnOfSouls2State.decodeCaptured(rom,allObjects,worldPalette);objects=0;
        for(DawnOfSoulsState.Actor actor:allWorld.actors)if(actor.slot>=24)objects++;
        check(objects==10,"Clearing native bit10 did not restore the tenth world object");
        half(allObjects,0x29a4+0x26,1600*16);
        allWorld=DawnOfSouls2State.decodeCaptured(rom,allObjects,worldPalette);
        for(DawnOfSoulsState.Actor actor:allWorld.actors)if(actor.slot==24)check(((actor.flags>>>24)&3)==0,"Landmark below player should use native OBJ priority0");
        byte[] wrongFlags=worldRam.clone();half(wrongFlags,0x23d4,0x60);half(wrongFlags,0x23de,2);
        check(DawnOfSouls2State.decodeCaptured(rom,wrongFlags,worldPalette).worldVariant==1,"Semantic flags omitted the native getter's additional16bytes");
        Client worldClient=new Client(rom,worldRam.clone(),worldPalette);DawnOfSouls2State worldReader=new DawnOfSouls2State(worldClient);
        worldReader.readNative();worldReader.readNative();DawnOfSoulsState.Snapshot liveWorld=worldReader.readNative();
        check(liveWorld!=null&&liveWorld.actors.size()==world.actors.size()&&worldClient.calls==4,"World objects added a round trip or were not read in the guard batch");
        for(int profile=0;profile<8;profile++){
            byte[] variantRam=worldRam.clone();half(variantRam,0x23e4,((profile&1)!=0?0x20:0)|((profile&2)!=0?0x40:0));
            half(variantRam,0x23ee,(profile&4)!=0?1:0);
            check(DawnOfSouls2State.decodeCaptured(rom,variantRam,worldPalette).worldVariant==profile,"Native world texture profile "+profile+" incorrect");
        }
        byte[] returned=Files.readAllBytes(worldPath.resolve("07-none-ewram.bin"));
        check(DawnOfSouls2State.decodeCaptured(rom,returned,worldPalette).mapId==1,"Natural FF2 world/town return rejected");
        check(actor(room,2).drawOrder<room.player.drawOrder&&room.player.drawOrder<actor(room,3).drawOrder,"Ordinary native X+Y Canvas ordering incorrect");
        byte[] ordered=ram.clone();half(ordered,0x29a4+0x44+2*0x34+0x1c,400);half(ordered,0x29a4+0x44+2*0x34+0x1e,400);
        DawnOfSoulsState.Snapshot offsetOrder=DawnOfSouls2State.decodeCaptured(rom,ordered,palette);
        check(actor(offsetOrder,2).drawOrder<offsetOrder.player.drawOrder,"Visual offsets changed raw-coordinate native sorting");
        ordered=ram.clone();half(ordered,0x29a4+0x44+2*0x34+0xe,DawnOfSoulsState.half(ram,0x29a4+0x44+0xe));half(ordered,0x29a4+0x44+2*0x34+0x10,DawnOfSoulsState.half(ram,0x29a4+0x44+0x10));
        DawnOfSoulsState.Snapshot tied=DawnOfSouls2State.decodeCaptured(rom,ordered,palette);
        check(actor(tied,2).drawOrder<tied.player.drawOrder,"Equal-coordinate Canvas slot tie must reverse native slot iteration");
        ordered=ram.clone();half(ordered,0x29a4+0x44+2*0x34+0xe,200*16);half(ordered,0x29a4+0x44+2*0x34+0x10,200*16);ordered[0x29a4+0x44+2*0x34+0x2d]=2;
        DawnOfSoulsState.Snapshot grouped=DawnOfSouls2State.decodeCaptured(rom,ordered,palette);
        check(actor(grouped,2).drawOrder<grouped.player.drawOrder,"Native group did not take precedence over coordinates");
        check(((actor(grouped,2).flags>>>18)&15)==2&&((actor(grouped,2).flags>>>24)&3)==3,"Native normal group/priority metadata incorrect");
        ordered[0x29a4+0x44+2*0x34+0x2d]=1;
        DawnOfSoulsState.Snapshot priority=DawnOfSouls2State.decodeCaptured(rom,ordered,palette);
        check(actor(priority,2).drawOrder>priority.player.drawOrder,"Native OBJ priority did not take precedence over group");
        ordered[0x29a4+0x44+2*0x34+0x2d]=9;
        DawnOfSoulsState.Actor combined=actor(DawnOfSouls2State.decodeCaptured(rom,ordered,palette),2);
        check(((combined.flags>>>18)&15)==4&&((combined.flags>>>24)&3)==1,"Native bit0 group precedence or separate bit3 priority override incorrect");
        byte[] linkedRam=linked(ram,false);
        DawnOfSoulsState.Snapshot headOrder=DawnOfSouls2State.decodeCaptured(rom,linkedRam,palette);
        check(actor(headOrder,3).drawOrder<actor(headOrder,2).drawOrder&&actor(headOrder,2).drawOrder<headOrder.player.drawOrder,"Native linked order was replaced with coordinate sorting");
        DawnOfSoulsState.Snapshot reverseOrder=DawnOfSouls2State.decodeCaptured(rom,linked(ram,true),palette);
        check(reverseOrder.player.drawOrder<actor(reverseOrder,2).drawOrder&&actor(reverseOrder,2).drawOrder<actor(reverseOrder,3).drawOrder,"Reordered native head/next links not respected");
        ordered=linkedRam.clone();put(ordered,0x7dd0+0x15644,0);
        DawnOfSoulsState.Snapshot emptyHead=DawnOfSouls2State.decodeCaptured(rom,ordered,palette);
        check(actor(emptyHead,3).drawOrder<actor(emptyHead,2).drawOrder,"Native linked-mode null-head slot fallback incorrect");
        ordered=linkedRam.clone();put(ordered,0x3388+4,0x02003388);
        check(DawnOfSouls2State.decodeCaptured(rom,ordered,palette)==null,"Cyclic native order list accepted");
        ordered=linkedRam.clone();put(ordered,0x32e0+0x1c8,0x08000000);
        check(DawnOfSouls2State.decodeCaptured(rom,ordered,palette)==null,"Invalid native order pool pointer followed");
        Client linkedClient=new Client(rom,linkedRam.clone(),palette);DawnOfSouls2State linkedReader=new DawnOfSouls2State(linkedClient);
        linkedReader.readNative();linkedReader.readNative();DawnOfSoulsState.Snapshot linkedLive=linkedReader.readNative();
        check(linkedLive!=null&&linkedClient.calls==4&&linkedClient.poolReads==1,"Native24-node pool did not use one existing guard-batch read");
        check(actor(linkedLive,3).drawOrder<actor(linkedLive,2).drawOrder,"Live reader discarded native linked rank");
        linkedClient.poolChangeAt=6;
        check(linkedReader.readNative()==null&&linkedReader.status.equals("Entering area"),"Native order-pool transition published mixed ranks");
        Client orderClient=new Client(rom,ram.clone(),palette);DawnOfSouls2State orderReader=new DawnOfSouls2State(orderClient);
        orderReader.readNative();orderReader.readNative();orderReader.readNative();orderClient.orderChangeAt=6;
        check(orderReader.readNative()==null&&orderReader.status.equals("Entering area"),"Native sort-mode transition published mixed ranks");
        check(world.player.drawOrder==Integer.MIN_VALUE&&landmark.drawOrder==Integer.MIN_VALUE,"World draw-order behavior changed with normal-state ranks");
        System.out.println("PASS: "+checks+" FF2 captured-state and transition checks");
    }
}
