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

/** Replays native camera captures without opening activities or controlling the game. */
public final class Dq5NativeCameraAudit {
 static int checks;
 static void check(boolean condition,String label){checks++;if(!condition)throw new AssertionError(label);}
 static float[] camera(double yaw){
  double c=Math.cos(yaw),s=Math.sin(yaw),cp=.7880107536,sp=.6156614753;
  return new float[]{(float)c,(float)(-s*sp),(float)(-s*cp),0,0,(float)cp,(float)-sp,0,(float)s,(float)(c*sp),(float)(c*cp),0,0,0,0,1};
 }
 public static void main(String[] args)throws Exception{
  File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq5-launch-audit"),"Private audit root");
  Method shell=Dq4OffscreenAudit.class.getDeclaredMethod("shell");shell.setAccessible(true);Context context=(Context)shell.invoke(null);DisplayManager manager=(DisplayManager)context.getSystemService(Context.DISPLAY_SERVICE);
  File base=new File(root,"native-atlas-r3/games/dragon_quest_v_ps2/maps");DragonQuestVScene scene;
  try(InputStream in=new FileInputStream(new File(base,"scenes/snf1a_0.dq5s"))){scene=DragonQuestVScene.read(in);}
  DragonQuestVCamera fitting=new DragonQuestVCamera(scene);JSONArray results=new JSONArray();
  ByteBuffer captures=ByteBuffer.wrap(Dq4OffscreenAudit.bytes(new FileInputStream(new File(root,"native-camera-captures.bin")))).order(ByteOrder.LITTLE_ENDIAN);
  float[][] nativeViews=new float[2][16];for(float[] nativeView:nativeViews)for(int i=0;i<16;i++)nativeView[i]=captures.getFloat();
  for(int displayId:new int[]{0,4}){
   Display display=manager.getDisplay(displayId);check(display!=null,"Actual Thor display");DisplayMetrics size=new DisplayMetrics();display.getRealMetrics(size);
   try(Dq4CameraRenderAudit.GPU gpu=new Dq4CameraRenderAudit.GPU(size.widthPixels,size.heightPixels);DragonQuestVScenePainter painter=new DragonQuestVScenePainter()){
    painter.initialize();painter.setFaceCulling(GLES20.GL_CW);painter.upload(scene,key->{BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPremultiplied=false;return BitmapFactory.decodeFile(new File(base,"textures/"+key+".png").getPath(),options);});
    JSONArray counts=new JSONArray();float[] projection=new float[16];
    for(int angle=0;angle<10;angle++){
     float[] view=angle<8?camera(angle*Math.PI/4):nativeViews[angle-8];check(DragonQuestVState.validCamera(view),"Rigid native camera");
     fitting.fit(view,gpu.width,gpu.height,1,projection);painter.draw(projection,0,gpu.width,gpu.height);ByteBuffer pixels=gpu.pixels();
     int visible=0;for(int i=0;i<gpu.width*gpu.height;i++)if((pixels.getInt(i*4)&0xffffff)!=0)visible++;check(visible>gpu.width*gpu.height/40,"Native floor and room visible");counts.put(visible);
     float x=22.387026f,z=34.62376f;int px=Math.round((projection[0]*x+projection[8]*z+projection[12]+1)*gpu.width*.5f),py=Math.round((projection[1]*x+projection[9]*z+projection[13]+1)*gpu.height*.5f);
     boolean present=false;for(int yy=Math.max(0,py-2);yy<Math.min(gpu.height,py+3);yy++)for(int xx=Math.max(0,px-2);xx<Math.min(gpu.width,px+3);xx++)if((pixels.getInt((yy*gpu.width+xx)*4)&0xffffff)!=0)present=true;
     check(present,"Native player floor survives view "+angle);check(GLES20.glGetError()==GLES20.GL_NO_ERROR,"Native camera draw clean");
     if(angle<2||angle>=8)gpu.png(pixels,new File(root,"native-camera-display-"+displayId+"-view-"+angle+".png"));
    }
    double[] times=new double[60];for(int i=0;i<times.length;i++){long start=System.nanoTime();fitting.fit(camera(i*.017),gpu.width,gpu.height,1,projection);painter.draw(projection,0,gpu.width,gpu.height);GLES20.glFinish();times[i]=(System.nanoTime()-start)/1000000d;}Arrays.sort(times);
    results.put(new JSONObject().put("display",displayId).put("width",gpu.width).put("height",gpu.height).put("visiblePixels",counts).put("medianFitAndDrawMs",times[30]).put("p95FitAndDrawMs",times[57]));
   }
  }
  JSONArray live=new JSONArray();
  try(DragonQuestVMemory memory=new DragonQuestVMemory("127.0.0.1",55357)){
   for(int displayId:new int[]{0,4}){
    DisplayMetrics size=new DisplayMetrics();manager.getDisplay(displayId).getRealMetrics(size);
    try(Dq4CameraRenderAudit.GPU gpu=new Dq4CameraRenderAudit.GPU(size.widthPixels,size.heightPixels);DragonQuestVScenePainter painter=new DragonQuestVScenePainter()){
     painter.initialize();painter.upload(scene,key->{BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPremultiplied=false;return BitmapFactory.decodeFile(new File(base,"textures/"+key+".png").getPath(),options);});
     double[] times=new double[60];float[] projection=new float[16];DragonQuestVState.Field last=null;
     for(int i=0;i<times.length;i++){
      long start=System.nanoTime();DragonQuestVState.Field field=memory.readField();check(field!=null&&field.sceneId.equals("snf1a"),"Current native upstairs room");
      fitting.fit(field.camera(),gpu.width,gpu.height,1,projection);painter.draw(projection,0,gpu.width,gpu.height);GLES20.glFinish();times[i]=(System.nanoTime()-start)/1000000d;last=field;
     }
     gpu.png(gpu.pixels(),new File(root,"live-native-cutaway-display-"+displayId+".png"));Arrays.sort(times);
     live.put(new JSONObject().put("display",displayId).put("samples",times.length).put("scene",last.sceneId).put("nativeCamera",new JSONArray(last.camera())).put("medianReadFitDrawMs",times[30]).put("p95ReadFitDrawMs",times[57]).put("maximumReadFitDrawMs",times[59]));
    }
   }
  }
  JSONObject report=new JSONObject().put("liveReadAndRender",live).put("passed",true).put("checks",checks+Dq4CameraRenderAudit.checks).put("results",results).put("capturedNativeViews",2).put("controlledYawAngles",8).put("frontFace","GL_CW for native positive-Z view basis").put("floorRetained",true).put("activitiesStarted",0).put("gameInputs",0).put("ramWrites",0).put("scope","Native camera orientation, original scene bounds and front-wall backface cutaways on both actual display sizes. Live read-to-offscreen-render also checked; companion installation, actors, lights and effects remain pending.");
  try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"native-camera-report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report);System.exit(0);
 }
}
