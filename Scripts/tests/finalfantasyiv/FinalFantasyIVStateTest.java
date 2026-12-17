package com.chimeragaming.pixelnavigator.games.finalfantasyiv;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public final class FinalFantasyIVStateTest {
    static byte[] read(Path root,String file)throws Exception{return Files.readAllBytes(root.resolve(file));}
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static FinalFantasyIVState.Snapshot capture(Path root,byte[] rom,String name)throws Exception{
        return FinalFantasyIVState.decodeCaptured(rom,read(root,name+"-ewram.bin"),read(root,name+"-vram.bin"),read(root,name+"-palette.bin"),read(root,name+"-oam.bin"),read(root,name+"-io.bin"));
    }
    public static final class Client {
        final java.util.Map<Long,byte[]> blocks=new java.util.LinkedHashMap<>();
        int calls,largest,vramBytes,changeMapAt=-1;boolean changeDuringActorRead;
        Client(byte[] rom,Path fixtures)throws Exception{
            String name="story2/pulse-080";blocks.put(0x08000000L,rom);blocks.put(0x02000000L,read(fixtures,name+"-ewram.bin"));
            blocks.put(0x06000000L,read(fixtures,name+"-vram.bin"));blocks.put(0x05000000L,read(fixtures,name+"-palette.bin"));
            blocks.put(0x07000000L,read(fixtures,name+"-oam.bin"));blocks.put(0x04000000L,read(fixtures,name+"-io.bin"));
        }
        public java.util.Map<Long,byte[]> readBatch(java.util.List<kotlin.Pair<Long,Integer>> ranges,long timeout){
            calls++;if(calls==changeMapAt){byte[] ram=blocks.get(0x02000000L);ram[0xe04c]=6;ram[0xe04e]=6;}
            java.util.Map<Long,byte[]> output=new java.util.HashMap<>();
            for(kotlin.Pair<Long,Integer> range:ranges){
                long address=range.getFirst();int size=range.getSecond();
                if(changeDuringActorRead&&address==0x0200e3b4L){blocks.get(0x02000000L)[0xe04c]=6;blocks.get(0x02000000L)[0xe04e]=6;}
                largest=Math.max(largest,size);
                if(address>=0x06000000L&&address<0x06018000L)vramBytes+=size;
                for(java.util.Map.Entry<Long,byte[]> block:blocks.entrySet()){
                    long at=address-block.getKey();if(at>=0&&at+size<=block.getValue().length){output.put(address,java.util.Arrays.copyOfRange(block.getValue(),(int)at,(int)at+size));break;}
                }
            }
            return output;
        }
    }
    public static void main(String[] args)throws Exception{
        Path root=Paths.get(args[0]),fixtures=root.resolve("build/ff4-advance/state-research");
        byte[] rom=Files.readAllBytes(Paths.get(args[1]));
        FinalFantasyIVState.Snapshot field=capture(fixtures,rom,"story2/pulse-080");
        check(field!=null&&field.field&&!field.battle&&!field.menu,"Field mode");
        check(field.mapId==7&&field.targetMapId==7&&field.width==31&&field.height==13,"Native map and dimensions");
        check(field.cameraX==128&&field.cameraY==24,"Native camera");
        check(field.actors.size()==8&&field.player!=null,"Complete native actor roster includes offscreen NPCs");
        check(field.player.worldX==248&&field.player.worldY==104,"Actual player position");
        check(field.player.spriteId==0&&field.player.paletteBank==1&&field.player.tiles.length==128,"Native player asset");
        check(field.party.size()==1&&field.party.get(0).slot==2&&field.party.get(0).characterId==0,"Native five-slot party order");
        check(field.party.get(0).hp==189&&field.party.get(0).maxHp==200&&field.party.get(0).level==10,"Party agrees with native menu");
        int oamIndex=0,visible=0;
        for(FinalFantasyIVState.Actor actor:field.actors){
            if(actor.hidden)continue;
            float screenX=actor.worldX-field.cameraX,screenY=actor.worldY-field.cameraY;
            if(screenX<0||screenX>=240||screenY<0||screenY>=160)continue;
            visible++;
            for(FinalFantasyIVState.Chunk chunk:actor.chunks){
                int at=oamIndex++*8,attribute0=FinalFantasyIVState.half(field.oam,at),attribute1=FinalFantasyIVState.half(field.oam,at+2),attribute2=FinalFantasyIVState.half(field.oam,at+4);
                check((attribute1&511)==(((int)screenX+actor.drawOffsetX+chunk.x)&511),"Native OAM X slot "+actor.index);
                check((attribute0&255)==(((int)screenY+actor.drawOffsetY+chunk.y)&255),"Native OAM Y slot "+actor.index);
                check((attribute2>>>12)==actor.paletteBank,"Native palette bank slot "+actor.index);
                check((attribute2&1023)==((actor.graphicsAddress-0x06010000L)/32+chunk.tile),"Native graphics tile slot "+actor.index);
            }
        }
        check(visible==3&&oamIndex==12,"Cecil and both native guards exactly account for visible OAM");
        for(int frame=4;frame<=32;frame+=4){
            FinalFantasyIVState.Snapshot moving=capture(fixtures,rom,String.format("motion-right/frame-%02d",frame));
            FinalFantasyIVState.Actor actor=moving.player;check(actor.hardwarePosition,"Native OAM identity for walking player");
            for(FinalFantasyIVState.Chunk chunk:actor.chunks){
                int tile=(actor.packedAttributes+chunk.flags)&511,expectedX=((int)actor.worldX-moving.cameraX+actor.drawOffsetX+chunk.x)&511;
                int expectedY=((int)actor.worldY-moving.cameraY+actor.drawOffsetY+chunk.y)&255;boolean found=false;
                for(int slot=0;slot<128;slot++){
                    int at=slot*8;if((FinalFantasyIVState.half(moving.oam,at)&0x300)==0&&(FinalFantasyIVState.half(moving.oam,at+4)&1023)==tile
                            &&(FinalFantasyIVState.half(moving.oam,at+2)&511)==expectedX&&(FinalFantasyIVState.half(moving.oam,at)&255)==expectedY)found=true;
                }
                check(found,"Walking player chunk agrees with displayed OAM at frame "+frame);
            }
        }
        FinalFantasyIVState.Snapshot menu=capture(fixtures,rom,"menu/01-none-61");
        check(menu.menu&&menu.previousMode==6&&menu.actors.size()==8,"Menu retains field identity");
        FinalFantasyIVState.Snapshot battle=capture(fixtures,rom,"opening-battle/pulse-008");
        check(battle.battle&&!battle.field&&battle.actors.isEmpty(),"Battle excludes stale field actors");
        FinalFantasyIVState.Snapshot transition=capture(fixtures,rom,"story/pulse-010");
        check(transition.mapId==3&&transition.targetMapId==4&&transition.transitioning&&transition.actors.isEmpty(),"Transition excludes mismatched map actors");
        FinalFantasyIVState.Snapshot first=capture(fixtures,rom,"downstairs/01-none-150");
        check(first.mapId==6&&first.width==20&&first.height==18,"Natural map transition 7 to 6");
        FinalFantasyIVState.Snapshot title=capture(fixtures,rom,"start/05-none-2003");
        check(title.title&&title.actors.isEmpty(),"Title excludes stale actors");
        FinalFantasyIVState.Snapshot world=capture(fixtures,rom,"story/pulse-060");
        check(world.world&&world.mapId==0&&world.player==null,"World cutscene does not invent a player");
        byte[] trajectory=read(fixtures,"motion-right/ewram-trajectory.bin");
        float previous=248;boolean fraction=false;
        for(int i=0;i<33;i++){
            byte[] ram=java.util.Arrays.copyOfRange(trajectory,i*0x40000,(i+1)*0x40000);
            FinalFantasyIVState.Snapshot current=FinalFantasyIVState.decodeCaptured(rom,ram,null,null,null,null);
            check(current.player.worldX>=previous,"Continuous actual movement");previous=current.player.worldX;
            fraction|=previous!=(int)previous;
        }
        check(previous==322&&fraction,"Subpixel coordinates preserve native half pixels");
        byte[] flags=read(fixtures,"story2/pulse-080-ewram.bin");int game=(int)(FinalFantasyIVState.word(flags,0x400)-0x02000000L);
        flags[game+0x8dc+(0x640>>>3)]|=1;
        FinalFantasyIVState.Snapshot flagCheck=FinalFantasyIVState.decodeCaptured(rom,flags,null,null,null,null);
        check(flagCheck.eventSwitch(0x640)&&!flagCheck.eventSwitch(0x641),"Native event-switch bit accessor");
        FinalFantasyIVState.Snapshot beforeChest=capture(fixtures,rom,"chest-switch-east/07-none-212");
        FinalFantasyIVState.Snapshot afterChest=capture(fixtures,rom,"chest-switch-east/09-none-338");
        check(!beforeChest.eventSwitch(0x641)&&afterChest.eventSwitch(0x641),"Natural Ether pickup sets native switch 0x641");
        check(!afterChest.eventSwitch(0x640)&&!afterChest.eventSwitch(0x642),"Unopened neighboring treasures remain closed");
        FinalFantasyIVState.Snapshot controllableWorld=capture(fixtures,rom,"night/pulse-100");
        check(controllableWorld.world&&controllableWorld.worldRecord==0&&controllableWorld.width==256&&controllableWorld.height==256,"Native overworld descriptor dimensions replace stale castle bounds");
        check(controllableWorld.player!=null&&controllableWorld.player.worldX==1720&&controllableWorld.player.worldY==2328,"Natural controllable overworld player at Baron");
        check(controllableWorld.party.size()==2&&controllableWorld.partySlots[0]==1&&controllableWorld.partySlots[2]==0,"Native Cecil and Kain party after original overnight story");
        FinalFantasyIVState.Snapshot worldDown=capture(fixtures,rom,"world-motion-down/frame-16");
        check(worldDown.player!=null&&worldDown.player.worldX==1720&&worldDown.player.worldY>2328&&worldDown.player.worldY<2349,"Natural overworld movement uses actual player coordinates");
        Client client=new Client(rom,fixtures);FinalFantasyIVState reader=new FinalFantasyIVState(client);
        FinalFantasyIVState.Snapshot live=reader.readNative();
        check(live!=null&&live.actors.size()==8&&live.player.tiles.length==128,"Live batch reader matches captured native state: "+reader.status);
        check(client.largest<=1024&&client.vramBytes==1024,"Native reader requests only used actor VRAM and bounded UDP responses");
        int beforeWarm=client.calls;client.vramBytes=0;
        FinalFantasyIVState.Snapshot warm=reader.readNative();
        check(warm!=null&&warm.actors.size()==8&&client.calls==beforeWarm+1,"Steady native polling uses one batched request");
        check(client.vramBytes==1024,"Steady polling reads only used actor VRAM");
        client.changeMapAt=client.calls+1;
        check(reader.readNative()==null&&reader.status.equals("Entering area"),"Cached addresses cannot publish old actors for a new map");
        Client midRead=new Client(rom,fixtures);FinalFantasyIVState midReader=new FinalFantasyIVState(midRead);
        check(midReader.readNative()!=null,"Initial state before in-batch map change");midRead.changeDuringActorRead=true;
        check(midReader.readNative()==null&&midReader.status.equals("Entering area"),"Map identity guards reject a change during actor reads in the same batch");
        Client changing=new Client(rom,fixtures);changing.changeMapAt=3;FinalFantasyIVState changedReader=new FinalFantasyIVState(changing);
        check(changedReader.readNative()==null&&changedReader.status.equals("Entering area"),"Live map change cannot reuse old actor roster");
        System.out.println("FFIV native captured-state checks passed");
    }
}
