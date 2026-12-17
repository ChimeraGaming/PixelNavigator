package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;
import java.nio.file.*;
import java.util.*;
import org.json.*;

/** Read-only capture of actual native game state without changing emulator progress. */
public final class DragonWarriorIIILiveCapture {
 public static void main(String[] args)throws Exception {
  Path root=Paths.get(args[0]);Files.createDirectories(root);
  Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
  DragonWarriorIIIState reader=new DragonWarriorIIIState(client,Files.readAllBytes(root.resolve("header.bin")));
  JSONArray samples=new JSONArray();int count=0;
  try {
   for(int i=0;i<24;i++){
    long start=System.nanoTime();DragonWarriorIIIState.Snapshot state=reader.readNative();
    JSONObject row=new JSONObject().put("sample",i).put("status",reader.status).put("ms",(System.nanoTime()-start)/1000000);
    if(state!=null){
     count++;row.put("mode",state.mode).put("field",state.field).put("transitioning",state.transitioning).put("mapKey",state.mapKey()).put("group",state.mapGroup).put("variant",state.mapVariant).put("cameraX",state.cameraX).put("cameraY",state.cameraY).put("x",state.x).put("y",state.y);
     for(int bank=0;bank<8;bank++)Files.write(root.resolve("current-wram"+bank+".bin"),state.wramBanks[bank]);
     Files.write(root.resolve("current-high.bin"),state.high);Files.write(root.resolve("current-oam.bin"),state.oam);Files.write(root.resolve("current-vram0.bin"),state.vram0);
    }
    samples.put(row);
   }
  } finally{client.getClass().getMethod("close").invoke(client);}
  Files.write(root.resolve("live.json"),new JSONObject().put("scope","Read-only current Thor game capture; stock core exposes no VRAM1").put("samples",samples).toString(2).getBytes("UTF-8"));
  System.out.println("Captured "+count+"/24 native states; "+samples.getJSONObject(samples.length()-1));System.exit(count==0?1:0);
 }
}
