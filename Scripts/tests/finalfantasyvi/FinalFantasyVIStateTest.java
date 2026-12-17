package com.chimeragaming.pixelnavigator.games.finalfantasyvi;
import java.nio.file.*;
import java.util.*;
public final class FinalFantasyVIStateTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static byte[] read(Path base,String name)throws Exception{return Files.readAllBytes(base.resolve(name));}
    static FinalFantasyVIState.Snapshot capture(Path base,byte[] rom,String name)throws Exception{return FinalFantasyVIState.decodeCaptured(rom,read(base,name+"-ewram.bin"),read(base,name+"-iwram.bin"),read(base,name+"-vram.bin"),read(base,name+"-palette.bin"),read(base,name+"-oam.bin"),read(base,name+"-io.bin"));}
    public static final class Client {
        final Map<Long,byte[]> blocks=new LinkedHashMap<>();int calls,largest,bytes;boolean disconnect,mapChange,leaderChange,sceneChange;
        Client(Path base,byte[] rom,String name)throws Exception{blocks.put(0x08000000L,rom.clone());for(String kind:new String[]{"ewram","iwram","vram","palette","oam","io"}){long at=kind.equals("ewram")?0x02000000L:kind.equals("iwram")?0x03000000L:kind.equals("vram")?0x06000000L:kind.equals("palette")?0x05000000L:kind.equals("oam")?0x07000000L:0x04000000L;blocks.put(at,read(base,name+"-"+kind+".bin"));}}
        public Map<Long,byte[]> readBatch(List<kotlin.Pair<Long,Integer>> ranges,long timeout){
            calls++;Map<Long,byte[]> result=new HashMap<>();for(kotlin.Pair<Long,Integer> range:ranges){long at=range.getFirst();int count=range.getSecond();largest=Math.max(largest,count);bytes+=count;if(disconnect)continue;
                if(mapChange&&at==0x02000081L){blocks.get(0x02000000L)[0x82]++;mapChange=false;}
                if(leaderChange&&at==0x02000801L){blocks.get(0x02000000L)[0x803]+=41;leaderChange=false;}
                if(sceneChange&&at==0x04000001L){blocks.get(0x04000000L)[1]^=1;sceneChange=false;}
                for(Map.Entry<Long,byte[]> block:blocks.entrySet()){long off=at-block.getKey();if(off>=0&&off+count<=block.getValue().length){result.put(at,Arrays.copyOfRange(block.getValue(),(int)off,(int)off+count));break;}}
            }return result;
        }
    }
    public static void main(String[] args)throws Exception{
        Path repo=Paths.get(args[0]),base=repo.resolve("build/ff6-advance/state-research");byte[] rom=Files.readAllBytes(Paths.get(args[1]));
        FinalFantasyVIState.Snapshot field=capture(base,rom,"usa-story/pulse-120");check(field!=null&&field.field&&field.mapId==19&&field.targetMapId==19,"Native Narshe current and saved map IDs");
        check(field.cameraX==496&&field.cameraY==704,"Native 32-pixel GBA crop; 2400 visible BG words independently exact");
        check(field.player!=null&&field.selectedActor==0&&field.player.worldX==616&&field.player.worldY==784,"First native active-list object is the actual followed party leader");
        check(field.widthTiles==64&&field.heightTiles==64&&field.layouts.length==3,"Native variable map dimensions");
        byte[] ram=read(base,"usa-story/pulse-120-ewram.bin");for(int l=0;l<3;l++)for(int y=0;y<64;y++)for(int x=0;x<64;x++)check(field.layouts[l][y*64+x]==ram[0x10000+l*0x4000+y*256+x],"Exact padded native mutable layout");
        check(field.vramBg.length==0x8000&&field.vramObj.length==0x8000&&field.nativeActorContext.length==0x8000,"Exact proven char banks and sparse native conversion context");
        check(field.actors.size()==19&&field.fieldActors.size()==19&&field.uiPrefixVerified,"Preserve native BG-to-OBJ geometry; native UI builder proves an empty prefix");
        for(FinalFantasyVIState.Actor actor:field.actors){check(actor.attr0==FinalFantasyVIState.half(field.oam,actor.index*8)&&actor.attr1==FinalFantasyVIState.half(field.oam,actor.index*8+2)&&actor.attr2==FinalFantasyVIState.half(field.oam,actor.index*8+4),"Raw native OAM attributes");check(actor.worldX-field.cameraX==actor.screenX&&actor.worldY-field.cameraY==actor.screenY&&!actor.player,"Hardware geometry never invents a player role");}
        FinalFantasyVIState.Snapshot moving=capture(base,rom,"usa-motion/02-up-11");check(moving.player.worldY==779&&moving.cameraY==699,"Continuous native leader and camera movement");
        check(FinalFantasyVIState.half(moving.saveData,0x1f66)==FinalFantasyVIState.half(field.saveData,0x1f66),"Movement does not use stale saved map entry coordinates");
        check(!capture(base,rom,"usa-story/pulse-015").field&&!capture(base,rom,"usa-story/pulse-065").field,"Native brightness zero prevents publishing mid-rebuild layouts");
        FinalFantasyVIState.Snapshot menu=capture(base,rom,"usa-motion/09-none-203"),title=capture(base,rom,"usa-boot/08-none-1224"),battle=capture(base,rom,"usa-battle/07-none-1132");
        check(menu.menu&&!menu.field&&menu.mapId==19&&menu.player==null&&menu.actors.isEmpty(),"Real menu excludes stale field map and actors");
        check(title.title&&!title.field&&title.player==null&&title.actors.isEmpty(),"Actual title excludes stale intro map and objects");
        check(battle.battle&&!battle.field&&battle.mapId==19&&battle.player==null&&battle.actors.isEmpty(),"Actual first battle excludes stale local map");
        byte[] synthetic=ram.clone();synthetic[0x803]=41;synthetic[0x804]=0;synthetic[0x867+41]=(byte)0x80;synthetic[0x867+44]=100;synthetic[0x867+45]=0;synthetic[0x867+47]=(byte)200;synthetic[0x867+48]=0;
        FinalFantasyVIState.Snapshot selected=FinalFantasyVIState.decodeCaptured(rom,synthetic,read(base,"usa-story/pulse-120-vram.bin"),field.palette,field.oam,field.io);check(selected.selectedActor==1&&selected.player.worldX==108&&selected.player.worldY==200,"Native selector follows a different party slot instead of NPC0");
        synthetic[0x1e40+511/8]|=(byte)(1<<(511&7));selected=FinalFantasyVIState.decodeCaptured(rom,synthetic,read(base,"usa-story/pulse-120-vram.bin"),field.palette,field.oam,field.io);check(selected.chestOpened(511)&&!selected.chestOpened(512)&&!selected.chestOpened(-1),"Native 9-bit treasure flag bounds");
        synthetic=ram.clone();synthetic[0x82]++;check(!FinalFantasyVIState.decodeCaptured(rom,synthetic,read(base,"usa-story/pulse-120-vram.bin"),field.palette,field.oam,field.io).field,"Different native current/entry map rejects transitions");
        Client client=new Client(base,rom,"usa-story/pulse-120");FinalFantasyVIState reader=new FinalFantasyVIState(client);check(reader.readNative()!=null&&client.calls==1,"Initial native read fits one ordered batch");int prior=client.calls;check(reader.readNative()!=null&&client.calls==prior+1&&client.largest<=1024,"Warm native read is one batched poll with bounded UDP requests");
        client.mapChange=true;check(reader.readNative()==null&&reader.status.equals("Entering area"),"Late current-map change rejects mixed snapshots");
        client=new Client(base,rom,"usa-story/pulse-120");reader=new FinalFantasyVIState(client);client.leaderChange=true;check(reader.readNative()==null,"Late party selector change rejects mixed actor identity");
        client=new Client(base,rom,"usa-story/pulse-120");reader=new FinalFantasyVIState(client);client.sceneChange=true;check(reader.readNative()==null,"Late display-program change rejects mixed scenes");
        client=new Client(base,rom,"usa-story/pulse-120");reader=new FinalFantasyVIState(client);client.disconnect=true;check(reader.readNative()==null&&reader.status.equals("Connection interrupted"),"Interrupted native reads return no fabricated state");
        byte[] bad=rom.clone();bad[0x13d5e4]^=1;check(FinalFantasyVIState.decodeCaptured(bad,ram,read(base,"usa-story/pulse-120-vram.bin"),field.palette,field.oam,field.io)==null,"Unsupported engine signature rejected");
        System.out.println("FFVI native state: field/menu/title/battle, continuous party, native layouts/OAM/chest bounds and ordered polling guards passed.");
    }
}
