package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import android.content.*;
import android.graphics.*;
import android.hardware.display.*;
import android.opengl.*;
import android.util.DisplayMetrics;
import android.view.Display;
import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.*;
import java.util.*;
import org.json.*;

/** Private original-character GPU replay and normal-core timing; no game input or writes. */
public final class Dq5ActorGpuAudit {
 static int checks;static void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
 static final class Memory implements DragonQuestVState.Memory,DragonQuestVActors.Memory,AutoCloseable{
  final RandomAccessFile file;Memory(File path)throws Exception{file=new RandomAccessFile(path,"r");}
  public byte[] read(int address,int count)throws IOException{byte[] out=new byte[count];file.seek(address);file.readFully(out);return out;}
  public byte[][] readMany(int[] addresses,int[] counts)throws IOException{byte[][] out=new byte[addresses.length][];for(int i=0;i<out.length;i++)out[i]=read(addresses[i],counts[i]);return out;}
  public void close()throws IOException{file.close();}
 }
 public static void main(String[] args){try{audit(args);}catch(Throwable failure){failure.printStackTrace(System.out);System.exit(1);}System.exit(0);}
 static void audit(String[] args)throws Exception{
  File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq5-launch-audit"),"Private fixture root");File maps=new File(root,"native-atlas-r7/games/dragon_quest_v_ps2/maps");Map<String,DragonQuestVActorModel> models=new HashMap<>();
  for(String name:new String[]{"hero_child","papas","snb1a_hkop1","snb1a_hkop2","snb1a_taru","snb1a_br_taru","snf1a_d1op1"})try(InputStream in=new FileInputStream(new File(maps,"actors/"+name+".dq5a"))){DragonQuestVActorModel model=DragonQuestVActorModel.read(in);models.put(model.name,model);}
  DragonQuestVState.Field state;List<DragonQuestVActors.Actor> actors;
  try(Memory memory=new Memory(new File(root,"field-ee-ram-08.bin"))){check(DragonQuestVState.matchesExecutable(memory),"Native translated executable");state=DragonQuestVState.readField(memory);check(state!=null&&state.sceneId.equals("snb1a"),"Captured cabin");actors=new DragonQuestVActors(models::get).read(memory,state);check(actors.size()==13,"Exact active native characters");check(state.isClaimed(0x16c4)&&!state.isClaimed(0x16c3),"Seed claimed and herb unclaimed");}
  DragonQuestVScene scene;try(InputStream in=new FileInputStream(new File(maps,"scenes/snb1a_0.dq5s"))){scene=DragonQuestVScene.read(in);}DragonQuestVCamera camera=new DragonQuestVCamera(scene);
  Method shell=Dq4OffscreenAudit.class.getDeclaredMethod("shell");shell.setAccessible(true);Context context=(Context)shell.invoke(null);DisplayManager displays=(DisplayManager)context.getSystemService(Context.DISPLAY_SERVICE);JSONArray results=new JSONArray();
  DragonQuestVScenePainter.Textures textures=key->{BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPremultiplied=false;return BitmapFactory.decodeFile(new File(maps,"textures/"+key+".png").getPath(),options);};
  for(int displayId:new int[]{0,4}){
   Display display=displays.getDisplay(displayId);check(display!=null,"Actual Thor display");DisplayMetrics size=new DisplayMetrics();display.getRealMetrics(size);
   try(Dq4CameraRenderAudit.GPU gpu=new Dq4CameraRenderAudit.GPU(size.widthPixels,size.heightPixels);DragonQuestVScenePainter painter=new DragonQuestVScenePainter();DragonQuestVActorPainter characters=new DragonQuestVActorPainter()){
    painter.initialize();characters.initialize();painter.upload(scene,textures);float[] projection=new float[16];camera.fit(state.camera(),gpu.width,gpu.height,1,projection);painter.draw(projection,0,gpu.width,gpu.height);ByteBuffer before=gpu.pixels();characters.draw(actors,projection,textures);ByteBuffer after=gpu.pixels();int changed=0;for(int i=0;i<gpu.width*gpu.height;i++)if(before.getInt(i*4)!=after.getInt(i*4))changed++;check(changed>100,"Original characters and props draw over room");check(GLES20.glGetError()==GLES20.GL_NO_ERROR,"Actor GPU state clean");gpu.png(after,new File(root,"native-actors-props-r7-display-"+displayId+".png"));
    double[] times=new double[30];for(int i=0;i<times.length;i++){long start=System.nanoTime();painter.draw(projection,0,gpu.width,gpu.height);characters.draw(actors,projection,textures);GLES20.glFinish();times[i]=(System.nanoTime()-start)/1000000d;}Arrays.sort(times);
    results.put(new JSONObject().put("display",displayId).put("changedActorPixels",changed).put("medianRoomSkinDrawMs",times[15]).put("p95RoomSkinDrawMs",times[28]));
   }
  }
  double[] reads=new double[60];JSONArray liveActors=new JSONArray();
  try(DragonQuestVMemory memory=new DragonQuestVMemory()){
   DragonQuestVActors reader=new DragonQuestVActors(models::get);for(int i=0;i<reads.length;i++){long start=System.nanoTime();DragonQuestVMemory.Snapshot snapshot=memory.readSnapshot(reader);check(snapshot!=null,"Live native field");List<DragonQuestVActors.Actor> current=snapshot.actors;reads[i]=(System.nanoTime()-start)/1000000d;if(i==reads.length-1)for(DragonQuestVActors.Actor actor:current)liveActors.put(actor.model.name);}
  }
  Arrays.sort(reads);JSONObject report=new JSONObject().put("passed",true).put("checks",checks+Dq4CameraRenderAudit.checks).put("gpu",results).put("nativeLiveModels",liveActors).put("medianFieldAndActorsReadMs",reads[30]).put("p95FieldAndActorsReadMs",reads[57]).put("firstDiscoveryMs",reads[59]).put("ramWrites",0).put("gameInputs",0).put("scope","Original player and Papas meshes, native active membership and skin matrices. Auxiliary face/cloth morphs, full native lighting and additional actors remain pending.");
  try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"actor-gpu-props-r7-report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report);
 }
}
