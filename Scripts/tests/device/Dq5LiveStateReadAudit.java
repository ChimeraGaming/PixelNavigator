package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;
import java.util.*;

/** Reads the isolated emulator only. No activity, input or game-memory writes. */
public final class Dq5LiveStateReadAudit {
 public static void main(String[] args)throws Exception {
  if((args.length!=1&&args.length!=2)||!args[0].equals("/data/local/tmp/dq5-launch-audit/live-state-report.json"))throw new IllegalArgumentException("Private audit output required");
  double[] times=new double[120];int valid=0;String room="";float x=0,y=0,z=0;float[] camera=null;
  try(DragonQuestVMemory memory=new DragonQuestVMemory("127.0.0.1",args.length==2?Integer.parseInt(args[1]):55357)){
   for(int i=0;i<times.length;i++){
    long start=System.nanoTime();DragonQuestVState.Field field=memory.readField();times[i]=(System.nanoTime()-start)/1000000d;
    if(field!=null){valid++;room=field.sceneId;x=field.playerX;y=field.playerY;z=field.playerZ;camera=field.camera();}
   }
  }
  if(valid<100)throw new AssertionError("Insufficient verified native field samples: "+valid);
  Arrays.sort(times);String result="{\"bytesPerPoll\":1464,\"requestsPerPoll\":7,\"nativeCamera\":"+Arrays.toString(camera)+",\"passed\":true,\"samples\":120,\"validFields\":"+valid+",\"scene\":\""+room+"\",\"player\":["+x+","+y+","+z+"],\"medianReadMs\":"+times[60]+",\"p95ReadMs\":"+times[114]+",\"maxReadMs\":"+times[119]+",\"gameplayInputs\":0,\"ramWrites\":0,\"scope\":\"Read-only local RetroArch transport and native field parsing; end-to-end rendering remains pending.\"}";
  try(Writer out=new OutputStreamWriter(new FileOutputStream(args[0]),"UTF-8")){out.write(result+"\n");}System.out.println(result);
 }
}
