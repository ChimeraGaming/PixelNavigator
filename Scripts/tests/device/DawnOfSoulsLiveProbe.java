package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.os.SystemClock;
import java.util.Arrays;
import java.util.Map;

/** Read-only live timing probe. Game-state setup and restoration are external to this program. */
public final class DawnOfSoulsLiveProbe {
    static void check(boolean value,String message){DawnOfSoulsProbe.check(value,message);}
    static void validate(DawnOfSoulsState.Snapshot state,int part,int map,int x,int y,DawnOfSoulsAtlas atlas,
            DawnOfSouls2Doors doors,Map<Integer,int[]> probes)throws Exception{
        check(state!=null,"Live snapshot unavailable");
        check(state.gamePart==part&&state.mapId==map&&state.playerX==x&&state.playerY==y,
                "Expected part/map/position "+part+"/"+map+"/("+x+","+y+"), received "+state.gamePart+"/"+state.mapId+"/("+state.playerX+","+state.playerY+")");
        check(state.player!=null,"Native live player frame missing");
        for(DawnOfSoulsState.Actor actor:DawnOfSouls2Probe.actors(state))check(atlas.actor(actor,state)!=null,"Native live actor resource missing for slot"+actor.slot);
        atlas.map(state);
        if(part==2){
            int[] cells=probes.get(map);if(cells!=null)for(int cell:cells)check(state.doorTiles.containsKey(cell),"Sparse live door cell missing: "+cell);
            doors.drawings(state);doors.foregroundDrawings(state);
        }
    }
    public static void main(String[] args)throws Exception{
        check(args.length==4,"Usage: DawnOfSoulsLiveProbe expectedPart expectedMap expectedX expectedY");
        int part=Integer.parseInt(args[0]),map=Integer.parseInt(args[1]),x=Integer.parseInt(args[2]),y=Integer.parseInt(args[3]);
        check(part==1||part==2,"Expected game part1 or2");Context context=DawnOfSoulsProbe.context();
        DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);DawnOfSouls2Doors doors=new DawnOfSouls2Doors(context);Map<Integer,int[]> probes=doors.probes();
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        try{
            DawnOfSoulsReader reader=new DawnOfSoulsReader(client);reader.setFinalFantasy2DoorProbes(probes);
            DawnOfSoulsState.Snapshot warm=null;int consecutive=0;long deadline=SystemClock.uptimeMillis()+10000;
            for(int attempt=0;attempt<50&&SystemClock.uptimeMillis()<deadline;attempt++){
                DawnOfSoulsState.Snapshot state=reader.readNative();if(state==null){consecutive=0;continue;}
                validate(state,part,map,x,y,atlas,doors,probes);warm=state;if(++consecutive>=5)break;
            }
            check(warm!=null&&consecutive>=5,"Live reader did not warm up: "+reader.status);
            long[] times=new long[100];int actorCount=0,doorCells=0;
            for(int i=0;i<times.length;i++){
                long start=System.nanoTime();DawnOfSoulsState.Snapshot state=reader.readNative();times[i]=System.nanoTime()-start;
                validate(state,part,map,x,y,atlas,doors,probes);actorCount=DawnOfSouls2Probe.actors(state).size();doorCells=state.doorTiles.size();
            }
            Arrays.sort(times);System.out.printf(java.util.Locale.ROOT,
                    "PASS: live part%d map%d position(%d,%d), 100/100 validated reads, %d actor frames, %d sparse door cells; native-read median=%.3fms p95=%.3fms max=%.3fms%n",
                    part,map,x,y,actorCount,doorCells,times[50]/1000000.0,times[94]/1000000.0,times[99]/1000000.0);
            System.out.println("Scope: read-only shared reader, original atlas frames and sparse door tiles; no game input, state loading or save writes");
        }finally{client.getClass().getMethod("close").invoke(client);}
    }
}
