package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Pair;

public final class DawnOfSoulsStateTest {
    private static int checks;
    private static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    private static void put(byte[] data,int at,int value){for(int i=0;i<4;i++)data[at+i]=(byte)(value>>>(i*8));}
    public static final class Client{
        final byte[] rom,ram;
        public int calls,largest;
        int changeMapAt=-1;
        public Client(byte[] rom,byte[] ram){this.rom=rom;this.ram=ram;}
        public Map<Long,byte[]> readBatch(List<Pair<Long,Integer>> ranges,long timeout){
            calls++;
            if(calls==changeMapAt)put(ram,0x1f20,0);
            Map<Long,byte[]> values=new LinkedHashMap<>();
            for(Pair<Long,Integer> range:ranges){
                long address=range.getFirst();int count=range.getSecond();largest=Math.max(largest,count);
                byte[] source;int offset;
                if(address>=0x08000000L&&address<0x09000000L){source=rom;offset=(int)(address-0x08000000L);}
                else{source=ram;offset=(int)(address-0x02000000L);}
                if(offset>=0&&offset+count<=source.length)values.put(address,Arrays.copyOfRange(source,offset,offset+count));
            }
            return values;
        }
    }
    public static void main(String[] args)throws Exception{
        Path root=Path.of(args[0]);
        byte[] rom=Files.readAllBytes(root.resolve("build/romhacking/ff1-2-dos-mob22/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] captured=Files.readAllBytes(root.resolve("build/ff1-base-atlas/ff1-cornelia-ewram64.bin"));
        // Native constructor14AE8 initializes byte0 and vtable+4 only.
        for(int padding:new int[]{0xffffff00,0x40837400,0,0x12345600,0x80000000}){
            byte[] second=Arrays.copyOf(captured,0x40000);put(second,0x1f20,padding);put(second,0x1f24,0x08edc468);
            DawnOfSoulsState firstReader=new DawnOfSoulsState(new Client(rom,second));
            check(firstReader.readNative()==null&&firstReader.status.equals("Final Fantasy II"),"FF2 routing depended on uninitialized upper24 bits");
        }
        DawnOfSoulsState.Snapshot town=DawnOfSoulsState.decodeCaptured(rom,captured);
        check(town!=null,"Captured Cornelia rejected");
        check(town.mapId==58&&town.width==784&&town.height==608,"Incorrect native map identity or dimensions");
        check(town.playerX==344&&town.playerY==296,"Native player coordinate changed");
        check(town.player!=null&&town.player.spriteId==149&&town.player.frameAddress==0x084a8730L,"Native player sprite resource incorrect");
        check(town.player.y==296&&town.player.drawOffsetY==-3,"Player sprite anchor offset applied incorrectly");
        check(town.actors.size()==11,"Offscreen native actors missing");
        check(town.actors.get(0).spriteId==24&&town.actors.get(0).x==200&&town.actors.get(0).y==120,"Native NPC identity or position incorrect");
        check(town.actors.get(0).drawOffsetX==0&&town.actors.get(0).drawOffsetY==-3,"NPC native anchor incorrect");
        check(town.actors.stream().anyMatch(a->a.x==648&&a.y==296),"Actor outside viewport omitted");
        check(!town.alternateTerrain&&town.tilesetId==19,"Cornelia terrain selection incorrect");
        check(town.openDoorX==21&&town.openDoorY==18&&town.openDoorOtherX==21&&town.openDoorOtherY==18,"Native open door tile pairs incorrect");
        int field=(int)(town.rootAddress-0x02000000L),scene=field+0xbe0;
        byte[] ram=captured.clone();put(ram,scene+12,0);
        check(DawnOfSoulsState.decodeCaptured(rom,ram)==null,"Mixed scene/variable map identities published");
        ram=captured.clone();put(ram,scene+20,0x08559c54);
        check(DawnOfSoulsState.decodeCaptured(rom,ram)==null,"Old map layout published under new map ID");
        ram=captured.clone();put(ram,scene+48,1);
        check(DawnOfSoulsState.decodeCaptured(rom,ram)==null,"Mismatched native map mode accepted");
        ram=captured.clone();put(ram,scene+40,0x02010000);
        check(DawnOfSoulsState.decodeCaptured(rom,ram)==null,"Mismatched loaded tile buffer accepted");
        ram=captured.clone();put(ram,scene+32,0);
        check(DawnOfSoulsState.decodeCaptured(rom,ram)==null,"Incomplete map setup accepted");
        ram=captured.clone();put(ram,0x1f1c,0x08ffffff);
        check(DawnOfSoulsState.decodeCaptured(rom,ram)==null,"Invalid field object followed");
        ram=captured.clone();ram[field+0x90ec+0x88]&=~1;
        check(DawnOfSoulsState.decodeCaptured(rom,ram).actors.size()==10,"Inactive actor retained");
        ram=captured.clone();ram[field+0x90ec+0x88]&=~2;
        check(DawnOfSoulsState.decodeCaptured(rom,ram).actors.size()==10,"Hidden actor retained");
        ram=captured.clone();put(ram,field+0x90ec+0x1c,0);
        check(DawnOfSoulsState.decodeCaptured(rom,ram).actors.size()==10,"Unloaded actor frame retained");
        ram=captured.clone();ram[0x2074]=(byte)0x81;ram[0x2093]=(byte)0x80;
        DawnOfSoulsState.Snapshot chests=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(chests.chestCollected(0)&&chests.chestCollected(7)&&chests.chestCollected(255),"Collected chest bit order incorrect");
        check(!chests.chestCollected(1)&&!chests.chestCollected(-1)&&!chests.chestCollected(256),"Uncollected or invalid chest marked collected");
        ram=captured.clone();ram[0x2094]=8;ram[0x2095]=8;
        DawnOfSoulsState.Snapshot story=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(story.eventFlag(3)&&story.eventFlag(11)&&!story.eventFlag(2)&&!story.eventFlag(256),"Story event flag bank incorrect");
        ram=captured.clone();put(ram,0x1f20,0);put(ram,scene+12,0);
        put(ram,scene+20,(int)DawnOfSoulsState.word(rom,0x21f274));put(ram,scene+32,255);put(ram,scene+36,255);put(ram,scene+48,0);
        for(int slot=0;slot<38;slot++)ram[field+0x90ec+slot*0xac+0x88]=0;
        DawnOfSoulsState.Snapshot world=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(world!=null&&world.mapId==0&&world.width==4080&&world.height==4080,"Separate overworld descriptor not accepted");
        check(world.layoutAddress!=town.layoutAddress&&world.actors.isEmpty(),"World inherited Cornelia terrain or actors");
        ram=captured.clone();put(ram,0x1f20,1);put(ram,scene+12,1);
        put(ram,scene+20,(int)DawnOfSoulsState.word(rom,0x21f274+32));put(ram,scene+32,60);put(ram,scene+36,61);put(ram,scene+48,1);
        put(ram,scene+16,0);
        DawnOfSoulsState.Snapshot layer=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(layer!=null&&layer.actorModeMask==0x10&&layer.chestsVisible&&!layer.alternateTerrain&&layer.actors.isEmpty(),"Normal terrain mode visibility incorrect");
        put(ram,scene+16,1);layer=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(layer!=null&&layer.actorModeMask==0x08&&!layer.chestsVisible&&layer.alternateTerrain&&layer.actors.size()==11,"Alternate terrain mode visibility incorrect");
        ram=captured.clone();put(ram,0x1f20,135);put(ram,scene+12,135);
        put(ram,scene+20,(int)DawnOfSoulsState.word(rom,0x21f274+135*32));put(ram,scene+48,DawnOfSoulsState.integer(rom,0x21f274+135*32+8));
        put(ram,field+0x768,0x02002500);ram[0x24b8]=2;ram[0x24b9]=17;
        Arrays.fill(ram,0x2500,0x2506,(byte)0);ram[0x2502]=3;ram[0x2504]=2;
        DawnOfSoulsState.Snapshot soc=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(soc!=null&&soc.socValid&&soc.socDungeon==2&&soc.socFloor==17&&soc.socPresenceMask==3&&soc.socCollectedMask==2,"SOC chest temporary state decoded incorrectly");
        put(ram,field+0x768,0x08400000);soc=DawnOfSoulsState.decodeCaptured(rom,ram);
        check(soc!=null&&!soc.socValid,"Invalid SOC pointer followed");
        check(!town.socValid,"Normal map exposed scratch as SOC state");
        put(ram,field+0x768,0x02002500);
        Client socMemory=new Client(rom,ram.clone());DawnOfSoulsState socReader=new DawnOfSoulsState(socMemory);
        check(socReader.readNative().socValid&&socMemory.calls==3,"SOC dependent pointer read incorrect");
        socMemory=new Client(rom,ram.clone());socMemory.changeMapAt=3;socReader=new DawnOfSoulsState(socMemory);
        check(socReader.readNative()==null&&socReader.status.equals("Entering area"),"SOC floor transition published stale item state");
        byte[] wrong=rom.clone();wrong[0xa0]='X';
        check(DawnOfSoulsState.decodeCaptured(wrong,captured)==null,"Different game accepted in captured decoder");
        Client memory=new Client(rom,captured.clone());DawnOfSoulsState live=new DawnOfSoulsState(memory);
        check(live.readNative()!=null&&memory.calls==2,"Initial read requires unexpected batch count");
        check(memory.largest<=1024,"UDP response cap exceeded");
        check(live.readNative()!=null&&memory.calls==4,"Steady read requires unexpected batch count");
        memory=new Client(rom,captured.clone());memory.changeMapAt=2;live=new DawnOfSoulsState(memory);
        check(live.readNative()==null&&live.status.equals("Entering area"),"Transition during dependent reads published mixed actors");
        memory=new Client(wrong,captured.clone());live=new DawnOfSoulsState(memory);
        check(live.readNative()==null&&live.status.equals("Different game"),"Different game was not cleared");
        wrong=rom.clone();wrong[0x19a324]^=1;memory=new Client(wrong,captured.clone());live=new DawnOfSoulsState(memory);
        check(live.readNative()==null&&live.status.equals("Different game"),"Different patch accepted");
        wrong=rom.clone();wrong[0x21f274]^=4;memory=new Client(wrong,captured.clone());live=new DawnOfSoulsState(memory);
        check(live.readNative()==null&&live.status.equals("Different game"),"Different descriptor table accepted");
        byte[] shopRam=Files.readAllBytes(root.resolve("build/ff1-player-fix-20261030/current/checkpoint-ewram.bin"));
        DawnOfSoulsState.Snapshot shop=DawnOfSoulsState.decodeCaptured(rom,shopRam);
        check(shop!=null&&shop.mapId==60&&shop.playerX==200&&shop.playerY==136,"Current weapon-shop checkpoint rejected");
        check(shop.player!=null&&shop.player.spriteId==149&&shop.player.frameAddress==0x084a8710L,"Indoor native player sprite/frame missing");
        int shopField=(int)(shop.rootAddress-0x02000000L);
        check(DawnOfSoulsState.half(shopRam,shopField+0x9050+0x64)==0x2222,"Weapon-shop padding fixture lost its sentinel");
        check(shop.player.drawOffsetX==0&&shop.player.drawOffsetY==-3,"NPC-only sentinel padding moved indoor player offscreen");
        check(shop.actors.size()==1&&shop.actors.get(0).spriteId==64&&shop.actors.get(0).frameAddress==0x0849a144L&&shop.actors.stream().allMatch(a->a.drawOffsetX==0&&a.drawOffsetY==-3),"Indoor NPC offset semantics changed");
        check(((shop.player.flags>>>24)&3)==2&&shop.actors.stream().allMatch(a->((a.flags>>>24)&3)==2),"Native FF1 player/NPC OBJ priority missing");
        check(shop.objectPriority==2,"Native FF1 object priority missing");
        byte[] hiddenPlayer=shopRam.clone();hiddenPlayer[shopField+0x9050+0x88]&=~1;put(hiddenPlayer,shopField+0x9050+0x3c,1);
        DawnOfSoulsState.Snapshot hidden=DawnOfSoulsState.decodeCaptured(rom,hiddenPlayer);
        check(hidden.player==null&&hidden.objectPriority==1,"Doors/chests lost native priority while player sprite was hidden");
        byte[] front=shopRam.clone();put(front,shopField+0x9050+0x3c,1);put(front,shopField+0x90ec+0x3c,0);
        DawnOfSoulsState.Snapshot priorityActors=DawnOfSoulsState.decodeCaptured(rom,front);
        check(((priorityActors.player.flags>>>24)&3)==1&&((priorityActors.actors.get(0).flags>>>24)&3)==0,"Native front-of-foreground priorities ignored");
        byte[] anchor=shopRam.clone();put(anchor,shopField+0x9050+0x64,0x7fff8000);
        DawnOfSoulsState.Snapshot padding=DawnOfSoulsState.decodeCaptured(rom,anchor);
        check(padding.player.drawOffsetX==0&&padding.player.drawOffsetY==-3,"Player depends on unused NPC offset fields");
        anchor[shopField+0x9050+0x34]=124;anchor[shopField+0x9050+0x35]=0;anchor[shopField+0x9050+0x36]=75;anchor[shopField+0x9050+0x37]=0;
        DawnOfSoulsState.Snapshot nativeAnchor=DawnOfSoulsState.decodeCaptured(rom,anchor);
        check(nativeAnchor.player.drawOffsetX==4&&nativeAnchor.player.drawOffsetY==-5,"Native player draw-anchor changes ignored");
        anchor=shopRam.clone();put(anchor,shopField+0x90ec+0x64,0xfffc0002);
        DawnOfSoulsState.Snapshot npcAnchor=DawnOfSoulsState.decodeCaptured(rom,anchor);
        check(npcAnchor.actors.get(0).drawOffsetX==2&&npcAnchor.actors.get(0).drawOffsetY==-7,"Valid NPC offsets were replaced with player semantics");
        check(shop.actors.get(0).drawOrder<shop.player.drawOrder,"Native shop vendor/player Y queue reversed");
        byte[] queue=shopRam.clone();put(queue,shopField+0x90ec+0x44,300);
        DawnOfSoulsState.Snapshot lowerVendor=DawnOfSoulsState.decodeCaptured(rom,queue);
        check(lowerVendor.player.drawOrder<lowerVendor.actors.get(0).drawOrder,"Native sort key was replaced with image-bottom depth");
        put(queue,shopField+0x90ec+0x44,136);
        DawnOfSoulsState.Snapshot tiedActors=DawnOfSoulsState.decodeCaptured(rom,queue);
        check(tiedActors.actors.get(0).drawOrder<tiedActors.player.drawOrder,"Equal-key player-first native call did not become Canvas front");
        put(queue,shopField+0x90ec+0x60,1);
        DawnOfSoulsState.Snapshot groupedActors=DawnOfSoulsState.decodeCaptured(rom,queue);
        check(groupedActors.player.drawOrder<groupedActors.actors.get(0).drawOrder,"Native FF1 queue bucket order ignored");
        byte[] attached=captured.clone();int firstNpc=field+0x90ec,secondNpc=firstNpc+0xac;
        attached[firstNpc+0x89]|=(byte)0x80;attached[secondNpc+0x89]|=(byte)0x80;
        put(attached,firstNpc+0x44,50);put(attached,secondNpc+0x44,500);
        DawnOfSoulsState.Snapshot childActors=DawnOfSoulsState.decodeCaptured(rom,attached);
        DawnOfSoulsState.Actor firstChild=childActors.actors.stream().filter(a->a.slot==0).findFirst().get(),secondChild=childActors.actors.stream().filter(a->a.slot==1).findFirst().get();
        check(secondChild.drawOrder<firstChild.drawOrder,"Special8000 child was independently Y sorted instead of following native parent call");
        Client shopMemory=new Client(rom,shopRam.clone());DawnOfSoulsState shopReader=new DawnOfSoulsState(shopMemory);
        check(shopReader.readNative().player.drawOffsetX==0&&shopMemory.calls==2,"Live indoor player fix added a batch or lost the native anchor");
        System.out.println("PASS: "+checks+" Dawn of Souls captured-state and transition checks");
    }
}
