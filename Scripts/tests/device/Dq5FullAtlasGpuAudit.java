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
public final class Dq5FullAtlasGpuAudit{
 static int checks;static void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
 public static void main(String[] args){try{audit(args);}catch(Throwable error){error.printStackTrace(System.out);System.exit(1);}System.exit(0);}
 static void audit(String[] args)throws Exception{
  File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq5-launch-audit"),"Private GPU root");File maps=new File(root,"full-atlas-r9");Dq5ActorGpuAudit.Memory memory=new Dq5ActorGpuAudit.Memory(new File(root,"field-ee-ram-08.bin"));DragonQuestVState.Field state=DragonQuestVState.readField(memory);check(state!=null,"Original native field");Method shell=Dq4OffscreenAudit.class.getDeclaredMethod("shell");shell.setAccessible(true);Context context=(Context)shell.invoke(null);DisplayManager displays=(DisplayManager)context.getSystemService(Context.DISPLAY_SERVICE);JSONArray cases=new JSONArray();
  DragonQuestVScenePainter.Textures textures=key->{BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPremultiplied=false;return BitmapFactory.decodeFile(new File(maps,"textures/"+key+".png").getPath(),options);};
  for(int displayId:new int[]{0,4}){Display display=displays.getDisplay(displayId);DisplayMetrics size=new DisplayMetrics();display.getRealMetrics(size);try(Dq4CameraRenderAudit.GPU gpu=new Dq4CameraRenderAudit.GPU(size.widthPixels,size.heightPixels);DragonQuestVScenePainter painter=new DragonQuestVScenePainter()){
   painter.initialize();for(String name:new String[]{"snb1a_0","snf1a_0","mdout_0","cfout_0"}){DragonQuestVScene scene;try(InputStream in=new FileInputStream(new File(maps,"scenes/"+name+".dq5s"))){scene=DragonQuestVScene.read(in);}painter.upload(scene,textures);DragonQuestVCamera camera=new DragonQuestVCamera(scene);double[] draws=new double[8];int minimumPixels=Integer.MAX_VALUE;
    for(int yaw=0;yaw<8;yaw++){float[] turn=new float[16],view=new float[16],projection=new float[16];android.opengl.Matrix.setRotateM(turn,0,yaw*45,0,1,0);android.opengl.Matrix.multiplyMM(view,0,state.camera(),0,turn,0);camera.fit(view,gpu.width,gpu.height,1,projection);long start=System.nanoTime();painter.draw(projection,0,gpu.width,gpu.height);GLES20.glFinish();draws[yaw]=(System.nanoTime()-start)/1000000d;ByteBuffer pixels=gpu.pixels();int changed=0;for(int i=0;i<gpu.width*gpu.height;i++)if((pixels.getInt(i*4)&0xffffff)!=0)changed++;check(changed>1000,"Native scene visible in all eight directions");check(GLES20.glGetError()==GLES20.GL_NO_ERROR,"Full scene GPU state clean");minimumPixels=Math.min(minimumPixels,changed);if(yaw==0&&(name.equals("snb1a_0")||name.equals("mdout_0")))gpu.png(pixels,new File(root,"full-atlas-"+name+"-display-"+displayId+".png"));}
    Arrays.sort(draws);cases.put(new JSONObject().put("display",displayId).put("scene",name).put("vertices",scene.vertexCount).put("minimumVisiblePixels",minimumPixels).put("medianDrawMs",draws[4]).put("maxDrawMs",draws[7]));
   }
  }}memory.close();JSONObject proof=new JSONObject().put("passed",true).put("checks",checks+Dq4CameraRenderAudit.checks).put("cases",cases).put("ramWrites",0).put("gameInputs",0).put("scope","Original corrected scene transforms; eight yaw directions on both Thor GPU sizes, including largest native scenes. This is a bounded render audit, not a live walkthrough of every map.");try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"full-atlas-gpu-report.json")),"UTF-8")){out.write(proof.toString(2));}System.out.println(proof);
 }
}
