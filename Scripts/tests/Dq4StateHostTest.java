package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import kotlin.Pair;

/** Replays captured native RAM through the production reader with no game writes. */
public final class Dq4StateHostTest {
    static int checks,actors,sources,fixtures;
    static final Set<String> missing=new TreeSet<>();
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    public static final class Client {
        byte[] ram,transition;
        int calls,flipAt=-1;
        Long dropped;
        Client(byte[] ram){this.ram=ram;}
        public Map<Long,byte[]> readBatch(List<?> ranges,long timeout){
            calls++;if(calls==flipAt)ram=transition;
            Map<Long,byte[]> result=new HashMap<>();
            for(Object item:ranges){Pair<?,?> range=(Pair<?,?>)item;long address=((Number)range.getFirst()).longValue();int count=((Number)range.getSecond()).intValue();
                check(address>=0&&count>0&&address+count<=ram.length,"Bounded native read");
                if(dropped!=null&&dropped.longValue()==address)continue;
                result.put(address,Arrays.copyOfRange(ram,(int)address,(int)address+count));}
            return result;
        }
    }
    static String sourceKey(DragonQuestIVState.SpriteSource source){return source.paletteSha256+":"+source.frameFingerprintSha256;}
    public static void main(String[] args)throws Exception{
        Path folder=Paths.get(args[0]);Set<String> known=new HashSet<>(Files.readAllLines(folder.resolve("sprite-fingerprints.txt"),StandardCharsets.UTF_8));
        byte[] first=null,second=null;String firstKey=null;
        for(String line:Files.readAllLines(folder.resolve("fixture-index.tsv"),StandardCharsets.UTF_8)){
            String[] row=line.split("\t");byte[] ram=Files.readAllBytes(Paths.get(row[0]));
            Client client=new Client(ram);DragonQuestIVState reader=new DragonQuestIVState(client);
            DragonQuestIVState.Snapshot state=reader.readNative();
            check(state!=null,"Native fixture field: "+row[0]+" / "+reader.status);
            check(state.fieldKey.equals(row[1]),"Exact original map signature");
            check(state.actors.size()>=1&&state.actors.get(0).slot==0,"Native player remains first");
            check(state.readNanos>0,"Read timing recorded");
            for(DragonQuestIVState.Actor actor:state.actors){
                actors++;check(actor.slot>=0&&actor.slot<36,"Native actor table bounds");
                if(actor.source!=null&&known.contains(sourceKey(actor.source)))sources++;
                else missing.add(row[0]+" slot="+actor.slot+" graphic="+actor.graphic+" source="+(actor.source==null?"none":sourceKey(actor.source)));
            }
            if(first==null){first=ram;firstKey=state.fieldKey;}else if(second==null&&!firstKey.equals(state.fieldKey))second=ram;
            DragonQuestIVState.Snapshot again=reader.readNative();check(again!=null&&again.fieldKey.equals(state.fieldKey),"Steady held gameplay is not gated by idle controls");
            check(client.calls<=5,"Cached native sprite reads stay out of the steady polling path");fixtures++;
        }
        check(first!=null&&second!=null,"Native replay contains a real map transition");
        Client race=new Client(first);race.transition=second;race.flipAt=2;DragonQuestIVState reader=new DragonQuestIVState(race);
        check(reader.readNative()==null&&"Entering area".equals(reader.status),"Discard mixed transition data");
        check(reader.readNative()!=null,"Recover immediately after a coherent transition");
        byte[] different=first.clone();different[0x918f4]^=1;reader=new DragonQuestIVState(new Client(different));
        check(reader.readNative()==null&&"Different game".equals(reader.status),"Reject a different executable");
        Client interrupted=new Client(first);interrupted.dropped=DragonQuestIVState.MODULE;reader=new DragonQuestIVState(interrupted);
        check(reader.readNative()==null&&"Connection interrupted".equals(reader.status),"Reject an incomplete memory batch");
        Files.write(folder.resolve("unmatched-native-sprites.txt"),missing,StandardCharsets.UTF_8);
        System.out.println("checks="+checks+" nativeFixtures="+fixtures+" actors="+actors+" exactSpriteSources="+sources+" unmatched="+missing.size());
        check(missing.isEmpty(),"All visible native actors resolve to original palette and frame data; see unmatched-native-sprites.txt");
    }
}
