package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import android.os.SystemClock;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;
/** Observes production world reads without activity, input or game-memory writes. */
public final class Dq4WorldLiveTiming {
 public static void main(String[] args)throws Exception {
  File root=new File(args[0]).getCanonicalFile();if(!root.getPath().equals("/data/local/tmp/dq4-world-live-audit"))throw new IOException("Private audit folder required");root.mkdirs();
  Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class,space).newInstance(55355,space.getField("ACHIEVEMENT_RAM").get(null));
  DragonQuestIVState reader=new DragonQuestIVState(client);List<Long> times=new ArrayList<>();Set<String> positions=new LinkedHashSet<>(),keys=new LinkedHashSet<>();int samples=0,worlds=0,failures=0;JSONObject last=new JSONObject();long until=SystemClock.elapsedRealtime()+5000;
  try {
   while(SystemClock.elapsedRealtime()<until){DragonQuestIVState.Snapshot state=reader.readNative();if(state==null){failures++;SystemClock.sleep(4);continue;}samples++;times.add(state.readNanos);keys.add(state.fieldKey);if(state.world!=null){worlds++;positions.add(state.world.x+","+state.world.y+","+state.world.z);last=new JSONObject().put("x",state.world.x).put("y",state.world.y).put("z",state.world.z).put("heading",state.world.heading).put("fieldKey",state.fieldKey).put("nativePickups",state.pickups.size());}SystemClock.sleep(4);}
  }finally{client.getClass().getMethod("close").invoke(client);}
  if(samples<20||worlds<1)throw new AssertionError("World samples unavailable: "+reader.status+" samples="+samples);
  Collections.sort(times);JSONObject report=new JSONObject().put("passed",true).put("samples",samples).put("worldSamples",worlds).put("discardedSamples",failures).put("readMsP50",times.get(times.size()/2)/1e6).put("readMsP95",times.get((times.size()-1)*95/100)/1e6).put("uniqueWorldPositions",positions.size()).put("fieldKeys",new JSONArray(keys)).put("lastWorld",last).put("emulatorInputs",0).put("gameMemoryWrites",0).put("activitiesStarted",0);
  try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report);System.exit(0);
 }
}
