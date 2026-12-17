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

/** Private native-geometry GPU replay; starts no activities and sends no game input. */
public final class Dq5SceneGpuAudit {
 static int checks;
 static void check(boolean condition,String label){checks++;if(!condition)throw new AssertionError(label);}
 static float[] projection(DragonQuestVScene scene,int width,int height,double yaw){
  double cy=Math.cos(yaw),sy=Math.sin(yaw),cp=Math.cos(Math.PI/3),sp=Math.sin(Math.PI/3);double[] minimum={Double.POSITIVE_INFINITY,Double.POSITIVE_INFINITY,Double.POSITIVE_INFINITY},maximum={Double.NEGATIVE_INFINITY,Double.NEGATIVE_INFINITY,Double.NEGATIVE_INFINITY};
  for(DragonQuestVScene.Mesh mesh:scene.meshes){
   float[] model=new float[16];DragonQuestVScenePainter.model(mesh.pose(0),model);
   for(DragonQuestVScene.Part part:mesh.parts){FloatBuffer v=part.vertices();for(int i=0;i<part.vertexCount;i++){
    float x=v.get(i*12),y=v.get(i*12+1),z=v.get(i*12+2);double wx=model[0]*x+model[4]*y+model[8]*z+model[12],wy=model[1]*x+model[5]*y+model[9]*z+model[13],wz=model[2]*x+model[6]*y+model[10]*z+model[14];double rz=-wx*sy+wz*cy;double[] p={wx*cy+wz*sy,rz*cp-wy*sp,rz*sp+wy*cp};
    for(int a=0;a<3;a++){minimum[a]=Math.min(minimum[a],p[a]);maximum[a]=Math.max(maximum[a],p[a]);}
   }}
  }
  double scale=Math.min((width-80)/Math.max(1,maximum[0]-minimum[0]),(height-80)/Math.max(1,maximum[1]-minimum[1])),range=maximum[2]-minimum[2]+200;float[] m=new float[16];
  m[0]=(float)(2*scale*cy/width);m[8]=(float)(2*scale*sy/width);m[1]=(float)(2*scale*sy*cp/height);m[5]=(float)(2*scale*sp/height);m[9]=(float)(-2*scale*cy*cp/height);m[2]=(float)(2*sy*sp/range);m[6]=(float)(-2*cp/range);m[10]=(float)(-2*cy*sp/range);
  m[12]=(float)(-scale*(minimum[0]+maximum[0])/width);m[13]=(float)(scale*(minimum[1]+maximum[1])/height);m[14]=(float)((minimum[2]+maximum[2])/range);m[15]=1;return m;
 }
 public static void main(String[] args)throws Exception {
  File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq5-launch-audit"),"Private audit root");
  Method method=Dq4OffscreenAudit.class.getDeclaredMethod("shell");method.setAccessible(true);Context context=(Context)method.invoke(null);DisplayManager manager=(DisplayManager)context.getSystemService(Context.DISPLAY_SERVICE);JSONArray results=new JSONArray();
  File base=new File(root,"native-atlas-r3/games/dragon_quest_v_ps2/maps");
  for(int displayId:new int[]{0,4}){
   Display display=manager.getDisplay(displayId);check(display!=null,"Actual display exists");DisplayMetrics size=new DisplayMetrics();display.getRealMetrics(size);
   try(Dq4CameraRenderAudit.GPU gpu=new Dq4CameraRenderAudit.GPU(size.widthPixels,size.heightPixels);DragonQuestVScenePainter painter=new DragonQuestVScenePainter()){
    painter.initialize();painter.setFaceCulling(GLES20.GL_CCW);String renderer=GLES20.glGetString(GLES20.GL_RENDERER);check(renderer.contains("Adreno"),"Actual Thor GPU");
    for(String name:new String[]{"snb1a_0","snf1a_0"}){
     DragonQuestVScene scene;try(InputStream in=new FileInputStream(new File(base,"scenes/"+name+".dq5s"))){scene=DragonQuestVScene.read(in);}
     painter.upload(scene,key->{BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPremultiplied=false;options.inPreferredConfig=Bitmap.Config.ARGB_8888;return BitmapFactory.decodeFile(new File(base,"textures/"+key+".png").getPath(),options);});
     for(int angle=0;angle<4;angle++){
      float[] matrix=projection(scene,gpu.width,gpu.height,angle*Math.PI/4);painter.draw(matrix,0,gpu.width,gpu.height);ByteBuffer pixels=gpu.pixels();File image=new File(root,"native-r3-"+name+"-display-"+displayId+"-angle-"+angle+".png");gpu.png(pixels,image);check(GLES20.glGetError()==GLES20.GL_NO_ERROR,"Native draw clean");
     }
     double[] times=new double[24];float[] matrix=projection(scene,gpu.width,gpu.height,Math.PI/4);
     for(int i=0;i<times.length;i++){long start=System.nanoTime();painter.draw(matrix,0,gpu.width,gpu.height);GLES20.glFinish();times[i]=(System.nanoTime()-start)/1000000d;}
     Arrays.sort(times);results.put(new JSONObject().put("display",displayId).put("width",gpu.width).put("height",gpu.height).put("scene",name).put("vertices",scene.vertexCount).put("triangles",scene.triangleCount).put("renderer",renderer).put("medianGpuDrawMs",times[12]).put("maxGpuDrawMs",times[23]));
    }
   }
  }
  JSONObject report=new JSONObject().put("passed",true).put("checks",checks+Dq4CameraRenderAudit.checks).put("results",results).put("activitiesStarted",0).put("gameInputs",0).put("ramWrites",0).put("scope","Original native mesh, transform, material and texture GPU replay on both display sizes. These use explicit private test projections; live camera, lights, auxiliary effects and actors are not certified.");
  try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"native-gpu-r3-report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report);System.exit(0);
 }
}
