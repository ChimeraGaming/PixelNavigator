package com.chimeragaming.pixelnavigator.games.finalfantasyv;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.HashMap;
import java.util.Map;
import java.util.List;

public final class FinalFantasyVStateTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static byte[] read(Path directory,String file)throws Exception{return Files.readAllBytes(directory.resolve(file));}
    static FinalFantasyVState.Snapshot capture(Path directory,byte[] rom,String name)throws Exception{
        return FinalFantasyVState.decodeCaptured(rom,read(directory,name+"-ewram.bin"),read(directory,name+"-vram.bin"),read(directory,name+"-palette.bin"),read(directory,name+"-oam.bin"),read(directory,name+"-io.bin"));
    }
    public static final class Client {
        final Map<Long,byte[]> blocks=new LinkedHashMap<>();
        int calls,largest,vramBytes;boolean changeMap,changeRoot,changeScene,disconnect;
        Client(byte[] rom,Path directory,String name)throws Exception{
            blocks.put(0x08000000L,rom.clone());blocks.put(0x02000000L,read(directory,name+"-ewram.bin"));
            blocks.put(0x06000000L,read(directory,name+"-vram.bin"));blocks.put(0x05000000L,read(directory,name+"-palette.bin"));
            blocks.put(0x07000000L,read(directory,name+"-oam.bin"));blocks.put(0x04000000L,read(directory,name+"-io.bin"));
        }
        public Map<Long,byte[]> readBatch(List<kotlin.Pair<Long,Integer>> ranges,long timeout){
            calls++;Map<Long,byte[]> result=new HashMap<>();byte[] ram=blocks.get(0x02000000L);
            long root=FinalFantasyVState.word(ram,0xfd4),save=FinalFantasyVState.word(ram,(int)(root-0x02000000L)+0x4360);
            for(kotlin.Pair<Long,Integer> range:ranges){
                long address=range.getFirst();int size=range.getSecond();largest=Math.max(largest,size);
                if(address>=0x06010000L&&address<0x06018000L)vramBytes+=size;
                if(changeMap&&address==save+0x7f2){ram[(int)(save-0x02000000L)+0x7f2]++;changeMap=false;}
                if(changeRoot&&address==FinalFantasyVState.ROOT_POINTER-4){ram[0xfd4]+=4;changeRoot=false;}
                if(changeScene&&address==0x02000030L){ram[0x30]+=4;changeScene=false;}
                if(disconnect)continue;
                for(Map.Entry<Long,byte[]> block:blocks.entrySet()){
                    long at=address-block.getKey();if(at>=0&&at+size<=block.getValue().length){result.put(address,Arrays.copyOfRange(block.getValue(),(int)at,(int)at+size));break;}
                }
            }
            return result;
        }
    }
    public static void main(String[] args)throws Exception{
        Path project=Paths.get(args[0]),fixtures=project.resolve("build/ff5-advance/state-research");byte[] rom=Files.readAllBytes(Paths.get(args[1]));
        FinalFantasyVState.Snapshot first=capture(fixtures,rom,"story/pulse-010");
        check(first!=null&&first.field&&first.mapId==7&&first.targetMapId==7,"Native local map identity");
        check(first.rootBase==0x020096e0L&&first.saveBase==0x0200dabcL,"Constructor-derived singleton and SaveData");
        check(first.cameraX==408&&first.cameraY==104,"Camera proven against all 38,400 native background pixels");
        check(first.layouts!=null&&first.layouts.length==3&&first.layouts[0].length==4096,"Native mutable three-layer map buffers");
        check(Arrays.equals(first.layouts[0],read(project.resolve("build/ff5-advance/atlas-research/native"),"mapLayouts/009.bin")),"First local layout equals its decompressed ROM resource");
        FinalFantasyVState.Snapshot later=capture(fixtures,rom,"story/pulse-040");
        check((first.layouts[0][16*64+29]&255)==3&&(later.layouts[0][16*64+29]&255)==4&&(first.layouts[0][17*64+29]&255)==19&&(later.layouts[0][17*64+29]&255)==20,"Natural cutscene door edits come from actual mutable tiles");
        check(Arrays.equals(first.layouts[1],later.layouts[1])&&Arrays.equals(first.layouts[2],later.layouts[2]),"Unchanged native layers stay exact");
        FinalFantasyVState.Snapshot castle=capture(fixtures,rom,"story/pulse-020");
        check(castle.logicalActors.size()==4,"Native NPC count and all four logical allocation records");
        check(castle.logicalActors.get(0).worldX==512&&castle.logicalActors.get(0).worldY==400,"NPC fixed-point coordinates");
        check(castle.player==null&&!castle.partyVisible,"Native party visibility gate prevents following an NPC during the opening scene");
        check(castle.logicalActors.get(2).worldX==464&&castle.logicalActors.get(2).worldY==352&&castle.logicalActors.get(2).graphicsWord==0x20d0,"Native Lenna slot links matching position and current graphics");
        check(castle.logicalActors.get(0).graphicsWord==0x2050&&castle.logicalActors.get(0).authoredFlags==0x88,"Preserve native NPC graphics and authored flags");
        check(castle.actors.size()>5&&castle.actors.get(0).priority==0&&castle.actors.get(5).priority==1,"Exact displayed native OBJ priorities");
        for(FinalFantasyVState.Actor actor:castle.actors){
            int at=actor.index*8;check(actor.attr0==FinalFantasyVState.half(castle.oam,at)&&actor.attr1==FinalFantasyVState.half(castle.oam,at+2)&&actor.attr2==FinalFantasyVState.half(castle.oam,at+4),"OAM attributes preserved");
            check(actor.worldX-castle.cameraX==actor.screenX&&actor.worldY-castle.cameraY==actor.screenY,"Visible OAM placement anchored to native camera");
            check(actor.index>=0&&!actor.player,"Do not turn an NPC into the player");
        }
        FinalFantasyVState.Snapshot shrine=capture(fixtures,rom,"story/pulse-060"),forest=capture(fixtures,rom,"story/pulse-070");
        check(shrine.cameraX==616&&shrine.cameraY==300&&forest.cameraX==168&&forest.cameraY==360,"Canonical local camera follows source layer one rather than routed hardware BG0");
        check(shrine.backgroundProfile==30&&forest.backgroundProfile==8&&castle.backgroundProfile==127,"Native live renderer background profiles");
        FinalFantasyVState.Snapshot transition=capture(fixtures,rom,"story/pulse-080");
        check(transition.transitioning&&!transition.field&&transition.actors.isEmpty()&&transition.player==null,"Transitions exclude stale field frames");
        FinalFantasyVState.Snapshot battle=capture(fixtures,rom,"fixed-first-battle/pulse-003");
        check(battle.battle&&battle.mode==10&&battle.previousMode==5&&!battle.field&&battle.actors.isEmpty()&&battle.player==null&&"Battle".equals(battle.statusString),"Natural first battle identifies native mode ten and excludes stale field actors");
        FinalFantasyVState.Snapshot title=capture(fixtures,rom,"fixed-boot/02-none-786");
        check(title.title&&!title.field&&title.actors.isEmpty(),"Title excludes gameplay objects");
        FinalFantasyVState.Snapshot world=capture(fixtures,rom,"story/pulse-100");
        check(world.world&&world.field&&world.logicalActors.isEmpty(),"World excludes stale local NPC pool");
        check(world.cameraX==2408&&world.cameraY==2328,"World camera independently proven by native atlas alignment");
        check(world.player.worldX==2520&&world.player.worldY==2408,"World player uses native tile center");
        check(world.actors.size()==4&&world.actors.get(0).screenX==104&&world.actors.get(0).screenY==70,"Native mounted player OAM geometry");
        FinalFantasyVState.Snapshot mounted=capture(fixtures,rom,"fixed-meteor-path/10-none-994");
        check(mounted.mapId==122&&mounted.player.worldX==168&&mounted.player.worldY==424,"Actual mounted party follows its native screen anchor, not stale NPC0 at624,240");
        FinalFantasyVState.Snapshot bartz=capture(fixtures,rom,"fixed-bartz-motion/00-none-1"),bartzUpFirst=capture(fixtures,rom,"fixed-bartz-motion/01-up-2"),bartzUp=capture(fixtures,rom,"fixed-bartz-motion/02-up-9"),bartzRight=capture(fixtures,rom,"fixed-bartz-motion/06-right-26");
        check(bartz.player.worldX==264&&bartz.player.worldY==328&&bartzUpFirst.player.worldY==328,"Actual Bartz identity and displayed movement boundary");
        check(bartzUp.player.worldX==264&&bartzUp.player.worldY==321&&bartzRight.player.worldX==271&&bartzRight.player.worldY==312,"Actual local party follows native displayed camera through fractional movement");
        check(bartz.backgroundSources.length==4&&bartz.backgroundCameras.length==8&&bartz.vramBg.length==0x8000&&bartz.vramObj.length==0x8000,"Exact native background routing, displayed cameras and full graphics banks");
        FinalFantasyVState.Snapshot down=capture(fixtures,rom,"motion/02-down-9");
        check(down.player.worldX==2520&&down.player.worldY==2422,"World movement follows displayed affine frame rather than one-frame-ahead RAM");
        FinalFantasyVState.Snapshot left=capture(fixtures,rom,"motion-negative/02-left-9");
        check(left.player.worldX==2522&&left.player.worldY==2424,"Reverse movement preserves native fractional phase");
        FinalFantasyVState.Snapshot fixed=capture(fixtures,rom,"fixed-story/pulse-020");
        check(fixed.field&&fixed.mapId==7&&fixed.logicalActors.size()==4,"Independent repaired Ian new game uses the exact same native state layout");
        FinalFantasyVState.Snapshot fixedWorld=capture(fixtures,rom,"fixed-story/pulse-160");
        check(fixedWorld.world&&fixedWorld.player.worldX==2520&&fixedWorld.player.worldY==2408,"Independent repaired Ian world capture");
        FinalFantasyVState.Snapshot beforeChest=capture(fixtures,rom,"fixed-native-chest-path/before-chest"),afterChest=capture(fixtures,rom,"fixed-native-chest-path/after-chest");
        check(beforeChest.mapId==122&&!beforeChest.chestOpened(56)&&afterChest.chestOpened(56)&&!afterChest.chestOpened(55)&&!afterChest.chestOpened(57),"Naturally obtained Phoenix Down sets only the correct native chest flag");
        check((beforeChest.layouts[0][32*64+52]&255)==2&&(afterChest.layouts[0][32*64+52]&255)==18&&Arrays.equals(beforeChest.layouts[1],afterChest.layouts[1])&&Arrays.equals(beforeChest.layouts[2],afterChest.layouts[2]),"Natural opened chest uses the exact mutable native tile");
        check(beforeChest.actors.size()==4&&afterChest.actors.size()==10,"Hardware actors preserve the four party quads and all six dialogue UI objects");
        check(beforeChest.uiPrefixVerified&&beforeChest.uiSpriteCount==0&&afterChest.uiPrefixVerified&&afterChest.uiSpriteCount==6&&beforeChest.fieldActors.size()==4&&afterChest.fieldActors.size()==4,"Native UI buffer prefix removes only the six proven dialogue objects");
        for(FinalFantasyVState.Actor actor:afterChest.fieldActors)check(actor.index>=6&&actor.index>=10,"All four actual Bartz quads remain after the native UI prefix");
        byte[] uiRam=read(fixtures,"fixed-native-chest-path/after-chest-ewram.bin"),uiVram=read(fixtures,"fixed-native-chest-path/after-chest-vram.bin");int scene=(int)(afterChest.sceneBase-0x02000000L);
        byte[] invalidUi=uiRam.clone();invalidUi[scene+0x9cc]++;
        FinalFantasyVState.Snapshot badUiPointer=FinalFantasyVState.decodeCaptured(rom,invalidUi,uiVram,afterChest.palette,afterChest.oam,afterChest.io);
        check(!badUiPointer.uiPrefixVerified&&badUiPointer.fieldActors.size()==10,"Unproven native UI buffer pointer retains all hardware objects");
        invalidUi=uiRam.clone();invalidUi[scene+0x5cc+6]++;
        FinalFantasyVState.Snapshot badUiPrefix=FinalFantasyVState.decodeCaptured(rom,invalidUi,uiVram,afterChest.palette,afterChest.oam,afterChest.io);
        check(!badUiPrefix.uiPrefixVerified&&badUiPrefix.fieldActors.size()==10,"All eight bytes of each physical OAM prefix record must match");
        invalidUi=uiRam.clone();invalidUi[scene+0xc0c]=40;
        FinalFantasyVState.Snapshot badUiCount=FinalFantasyVState.decodeCaptured(rom,invalidUi,uiVram,afterChest.palette,afterChest.oam,afterChest.io);
        check(!badUiCount.uiPrefixVerified&&badUiCount.fieldActors.size()==10,"UI completed count and native field append offset must agree");
        invalidUi=uiRam.clone();invalidUi[scene+4]++;
        FinalFantasyVState.Snapshot badUiClass=FinalFantasyVState.decodeCaptured(rom,invalidUi,uiVram,afterChest.palette,afterChest.oam,afterChest.io);
        check(!badUiClass.uiPrefixVerified&&badUiClass.fieldActors.size()==10,"Another scene implementation cannot authorize field prefix filtering");
        byte[] highPaletteOam=afterChest.oam.clone();highPaletteOam[10*8+5]|=(byte)0xf0;
        FinalFantasyVState.Snapshot highPaletteActor=FinalFantasyVState.decodeCaptured(rom,uiRam,uiVram,afterChest.palette,highPaletteOam,afterChest.io);
        check(highPaletteActor.uiPrefixVerified&&highPaletteActor.fieldActors.size()==4&&highPaletteActor.fieldActors.get(0).paletteBank==15,"Field roles depend on the proven buffer boundary, preserving objects in every palette bank");
        Client treasureClient=new Client(rom,fixtures,"fixed-native-chest-path/before-chest");FinalFantasyVState treasureReader=new FinalFantasyVState(treasureClient);check(!treasureReader.readNative().chestOpened(56),"Live initial closed chest");int treasureCalls=treasureClient.calls;
        treasureClient.blocks.put(0x02000000L,read(fixtures,"fixed-native-chest-path/after-chest-ewram.bin"));treasureClient.blocks.put(0x06000000L,read(fixtures,"fixed-native-chest-path/after-chest-vram.bin"));treasureClient.blocks.put(0x05000000L,read(fixtures,"fixed-native-chest-path/after-chest-palette.bin"));treasureClient.blocks.put(0x07000000L,read(fixtures,"fixed-native-chest-path/after-chest-oam.bin"));treasureClient.blocks.put(0x04000000L,read(fixtures,"fixed-native-chest-path/after-chest-io.bin"));
        FinalFantasyVState.Snapshot immediateChest=treasureReader.readNative();check(immediateChest.chestOpened(56)&&(immediateChest.layouts[0][32*64+52]&255)==18&&immediateChest.uiPrefixVerified&&immediateChest.actors.size()==10&&immediateChest.fieldActors.size()==4&&treasureClient.calls==treasureCalls+1,"Chest flag and native opened tile update together on the very next single-batch poll");
        byte[] hiddenParty=read(fixtures,"fixed-bartz-motion/00-none-1-ewram.bin");int partySave=(int)(bartz.saveBase-0x02000000L);hiddenParty[partySave+0x8e2]=1;
        FinalFantasyVState.Snapshot disabledParty=FinalFantasyVState.decodeCaptured(rom,hiddenParty,read(fixtures,"fixed-bartz-motion/00-none-1-vram.bin"),bartz.palette,bartz.oam,bartz.io);
        check(disabledParty.player==null&&!disabledParty.partyVisible,"Native party suppression gate clears the follow target");
        byte[] ram=read(fixtures,"fixed-story/pulse-020-ewram.bin");int save=(int)(fixed.saveBase-0x02000000L);
        ram[save+0x6ac+(336>>>3)]|=(byte)(1<<(336&7));
        FinalFantasyVState.Snapshot flags=FinalFantasyVState.decodeCaptured(rom,ram,read(fixtures,"fixed-story/pulse-020-vram.bin"),fixed.palette,fixed.oam,fixed.io);
        check(flags.chestOpened(336)&&!flags.chestOpened(335)&&!flags.chestOpened(337)&&!flags.chestOpened(-1),"Native chest getter bitfield and repaired table bounds");
        byte[] wrong=rom.clone();wrong[0x141d6c]=(byte)102;
        check(capture(fixtures,wrong,"fixed-story/pulse-020")==null,"Reject un-repaired Ian chest indexes");
        wrong=rom.clone();wrong[0x37b3a]=7;
        check(capture(fixtures,wrong,"fixed-story/pulse-020")==null,"Reject another ROM with incompatible asset metadata");
        Client client=new Client(rom,fixtures,"fixed-story/pulse-020");FinalFantasyVState reader=new FinalFantasyVState(client);
        FinalFantasyVState.Snapshot live=reader.readNative();
        check(live!=null&&live.logicalActors.size()==4,"Live batched reader: "+reader.status);
        check(client.largest<=1024&&client.vramBytes==0x8000,"Bounded UDP reads include exact complete local OBJ memory");
        int calls=client.calls;client.vramBytes=0;
        check(reader.readNative()!=null&&client.calls==calls+1,"Steady polling uses one batch");
        check(client.vramBytes==0x8000,"Steady local polling includes offscreen NPC tile data");
        client.changeMap=true;check(reader.readNative()==null&&"Entering area".equals(reader.status),"Reject a map changing during one batch");
        Client moved=new Client(rom,fixtures,"fixed-story/pulse-020");FinalFantasyVState movedReader=new FinalFantasyVState(moved);check(movedReader.readNative()!=null,"Initial root guard fixture");
        moved.changeRoot=true;check(movedReader.readNative()==null&&"Entering area".equals(movedReader.status),"Reject a singleton moving during one batch");
        Client changedScene=new Client(rom,fixtures,"fixed-native-chest-path/after-chest");FinalFantasyVState changedSceneReader=new FinalFantasyVState(changedScene);check(changedSceneReader.readNative().fieldActors.size()==4,"Initial scene guard fixture");
        changedScene.changeScene=true;check(changedSceneReader.readNative()==null&&"Entering area".equals(changedSceneReader.status),"Reject a scene moving between early and late batch guards");
        Client missing=new Client(rom,fixtures,"fixed-story/pulse-020");missing.disconnect=true;FinalFantasyVState missingReader=new FinalFantasyVState(missing);
        check(missingReader.readNative()==null&&"Connection interrupted".equals(missingReader.status),"Missing signature reads are a connection failure");
        Client incompatible=new Client(rom,fixtures,"fixed-story/pulse-020");incompatible.blocks.get(0x08000000L)[0x141d6c]=(byte)102;
        FinalFantasyVState incompatibleReader=new FinalFantasyVState(incompatible);check(incompatibleReader.readNative()==null&&"Different ROM version".equals(incompatibleReader.status),"Live incompatible version status");
        System.out.println("FFV native captured-state and guarded-reader checks passed");
    }
}