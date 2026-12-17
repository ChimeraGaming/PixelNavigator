package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** Exercises native overworld identity using private, read-only RAM captures. */
public final class Dq4WorldStateHostTest {
    static int checks, worlds, fields;
    static void check(boolean pass,String message){checks++;if(!pass)throw new AssertionError(message);}
    static byte[] slice(byte[] ram,long at,int count){return Arrays.copyOfRange(ram,(int)at,(int)at+count);}
    static int ptr(byte[] ram,long at){return(int)(DragonQuestIVState.word(ram,(int)at)&0x1fffffL);}
    static byte[] header(byte[] ram){return slice(ram,ptr(ram,DragonQuestIVState.MODULE),48);}
    static byte[] hex(String value){byte[] b=new byte[value.length()/2];for(int i=0;i<b.length;i++)b[i]=(byte)Integer.parseInt(value.substring(i*2,i*2+2),16);return b;}
    public static void main(String[] args)throws Exception{
        Path folder=Paths.get(args[0]), fixtures=Paths.get(args[1]);
        byte[] first=null;DragonQuestIVState.Snapshot example=null;
        for(String name:Arrays.asList("world-01-ram.bin","world-02-ram.bin")){
            byte[] ram=Files.readAllBytes(folder.resolve(name));Dq4StateHostTest.Client client=new Dq4StateHostTest.Client(ram);
            DragonQuestIVState reader=new DragonQuestIVState(client);DragonQuestIVState.Snapshot state=reader.readNative();
            check(state!=null,"World RAM reads through production state: "+reader.status);check("Live".equals(reader.status),"World is live");
            byte[] header=header(ram);DragonQuestIVWorldState.Data world=DragonQuestIVWorldState.decode(header,state);
            check(DragonQuestIVWorldState.moduleId(header)==1086,"Exact original overworld module");
            check("world:1086".equals(DragonQuestIVWorldState.key(header)),"Stable world identity");check(world!=null,"World data decoded");
            check("world:1086".equals(state.fieldKey)&&state.world!=null&&state.world.player==state.player&&state.world.camera==state.camera,"Production snapshot publishes coherent native world identity and Data");
            check(world.scriptId==state.scriptId&&world.player==state.player&&world.camera==state.camera,"Original native data retained");
            check(world.x==7135&&world.y==0&&world.z==17009,"Native world coordinates retained without conversion");check(world.heading==0,"Native camera heading");
            int[] matrix={4096,0,0,0,1350,-3951,0,4938,1080};for(int i=0;i<9;i++)check(world.camera.rotation[i]==matrix[i]/4096f,"Exact native camera coefficient "+i);
            check(state.actors.size()==1&&state.player.graphic==90,"Zero graphic inactive actor slots remain filtered");
            check(state.player.source!=null&&"df2dc515d5f4e26a8e4e9f7e54e6bf365a9aa1d2102446a892a362905f4d0b5a".equals(state.player.source.paletteSha256),"Exact original player palette");
            check("fc4f459f52079ea9ce688c77c1b36eaa9916a845f71fdf9f34c8d00bf4bdc384".equals(state.player.source.frameFingerprintSha256),"Exact original player frame layout");
            int before=client.calls;DragonQuestIVState.Snapshot again=reader.readNative();
            check(again!=null&&client.calls-before==2,"Steady world polling remains two serialized batches");
            check(DragonQuestIVWorldState.decode(header,again)!=null&&again.world!=null&&state.fieldKey.equals(again.fieldKey),"Repeated production sample remains live without idle gating");
            byte[] changed=ram.clone();changed[ptr(ram,DragonQuestIVState.COLLISION)+10]^=1;
            DragonQuestIVState.Snapshot dynamic=new DragonQuestIVState(new Dq4StateHostTest.Client(changed)).readNative();
            check(dynamic!=null,"Changing world collision window remains readable");
            check(!DragonQuestIVState.digest(slice(ram,ptr(ram,DragonQuestIVState.COLLISION),64)).equals(DragonQuestIVState.digest(slice(changed,ptr(changed,DragonQuestIVState.COLLISION),64))),"Collision fixture changes original hash");
            check("world:1086".equals(DragonQuestIVWorldState.key(header(changed)))&&DragonQuestIVWorldState.decode(header(changed),dynamic)!=null,"Dynamic collision does not invalidate world identity");
            check(state.fieldKey.equals(dynamic.fieldKey)&&dynamic.world!=null&&dynamic.world.x==state.world.x&&dynamic.world.z==state.world.z,"Production identity and world Data survive a changed native collision window");
            byte[] altered=header.clone();altered[4]^=1;check(DragonQuestIVWorldState.key(altered)==null,"Reject altered module body with same script ID");
            if(first==null){first=ram;example=state;}worlds++;
            System.out.println(name+" sha256="+DragonQuestIVState.digest(ram)+" player="+world.x+","+world.y+","+world.z+" heading="+world.heading+" batches="+(client.calls-before)+" hasPickups="+state.hasPickups+" pickups="+state.pickups.size());
            for(DragonQuestIVState.Pickup pickup:state.pickups)System.out.println(" worldPickup slot="+pickup.slot+" flag="+Integer.toHexString(pickup.flag)+" item="+pickup.item+" kind="+pickup.kind+" type="+pickup.type+" x="+pickup.x+" y="+pickup.y+" z="+pickup.z+" claimed="+state.isClaimed(pickup.flag)+" label="+pickup.label());
        }
        Set<Integer> supportedModules=new TreeSet<>();
        for(String line:Files.readAllLines(folder.resolve("world-module-headers.tsv"),StandardCharsets.UTF_8)){
            String[] row=line.split("\t");int id=Integer.parseInt(row[0]);byte[] original=hex(row[1]);
            supportedModules.add(id);check(DragonQuestIVWorldState.moduleId(original)==id,"Original source module "+id);check(("world:"+id).equals(DragonQuestIVWorldState.key(original)),"Separate native module identity "+id);
            DragonQuestIVState.Snapshot source=new DragonQuestIVState.Snapshot(id,"world:"+id,example.player,example.actors,example.sampledAt);source.camera=example.camera;
            DragonQuestIVWorldState.Data decoded=DragonQuestIVWorldState.decode(original,source);check(decoded!=null&&decoded.scriptId==id&&decoded.key.equals(source.fieldKey),"All verified native terrain variants decode with their original module identity "+id);
        }
        check(supportedModules.equals(new TreeSet<Integer>(Arrays.asList(415,499,520,523,525,966,996,1086,1180))),"All nine original terrain module variants are covered");
        byte[] field=null;
        for(String line:Files.readAllLines(fixtures,StandardCharsets.UTF_8)){
            byte[] ram=Files.readAllBytes(Paths.get(line.split("\t")[0]));check(DragonQuestIVWorldState.moduleId(header(ram))<0&&DragonQuestIVWorldState.key(header(ram))==null,"Ordinary field must not be classified as world");fields++;if(field==null)field=ram;
        }
        check(DragonQuestIVWorldState.key(null)==null&&DragonQuestIVWorldState.key(new byte[47])==null&&DragonQuestIVWorldState.key(new byte[49])==null,"Reject missing or incomplete module header");
        check(DragonQuestIVWorldState.decode(header(first),null)==null,"Reject absent coherent state");
        DragonQuestIVState.Snapshot missingCamera=new DragonQuestIVState.Snapshot(example.scriptId,example.fieldKey,example.player,example.actors,example.sampledAt);
        check(DragonQuestIVWorldState.decode(header(first),missingCamera)==null,"Reject incomplete camera");
        DragonQuestIVState.Snapshot mismatch=new DragonQuestIVState.Snapshot(123,example.fieldKey,example.player,example.actors,example.sampledAt);mismatch.camera=example.camera;
        check(DragonQuestIVWorldState.decode(header(first),mismatch)==null,"Reject incoherent module and actor sample");
        Dq4StateHostTest.Client race=new Dq4StateHostTest.Client(first);race.transition=field;race.flipAt=2;DragonQuestIVState reader=new DragonQuestIVState(race);
        check(reader.readNative()==null&&"Entering area".equals(reader.status),"Discard module pointer transition rather than publishing mixed world data");
        check(reader.readNative()!=null,"Recover immediately from a coherent ordinary field");
        System.out.println("checks="+checks+" worldFixtures="+worlds+" ordinaryFields="+fields+" nativeReadBounds="+Dq4StateHostTest.checks);
    }
}
