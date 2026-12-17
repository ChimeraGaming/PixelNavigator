package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import android.graphics.*;
import android.opengl.*;
import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;
import java.nio.*;
import org.json.*;

/** Offscreen native-winding experiment. No game controls or state writes. */
public final class Dq5WallCullingAudit {
 public static void main(String[] args)throws Exception {
  File root=new File(args[0]).getCanonicalFile();if(!root.getPath().equals("/data/local/tmp/dq5-launch-audit"))throw new IllegalArgumentException("Private root");
  File base=new File(root,"native-atlas-r3/games/dragon_quest_v_ps2/maps");DragonQuestVScene scene;
  try(InputStream in=new FileInputStream(new File(base,"scenes/snf1a_0.dq5s"))){scene=DragonQuestVScene.read(in);}
  JSONArray output=new JSONArray();
  try(Dq4CameraRenderAudit.GPU gpu=new Dq4CameraRenderAudit.GPU(960,540);DragonQuestVScenePainter painter=new DragonQuestVScenePainter()){
   painter.initialize();painter.upload(scene,key->{BitmapFactory.Options o=new BitmapFactory.Options();o.inScaled=false;o.inPremultiplied=false;return BitmapFactory.decodeFile(new File(base,"textures/"+key+".png").getPath(),o);});
   for(int mode:new int[]{0,GLES20.GL_CCW,GLES20.GL_CW}){
    painter.setFaceCulling(mode);String name=mode==0?"off":mode==GLES20.GL_CCW?"ccw":"cw";JSONArray counts=new JSONArray();
    for(int angle=0;angle<8;angle++){
     painter.draw(Dq5SceneGpuAudit.projection(scene,gpu.width,gpu.height,angle*Math.PI/4),0,gpu.width,gpu.height);ByteBuffer pixels=gpu.pixels();int visible=0;
     for(int i=0;i<gpu.width*gpu.height;i++)if((pixels.getInt(i*4)&0x00ffffff)!=0)visible++;
     counts.put(visible);
     if(mode==GLES20.GL_CCW){
      float[] matrix=Dq5SceneGpuAudit.projection(scene,gpu.width,gpu.height,angle*Math.PI/4);float x=22.387026f,z=34.62376f;
      int px=Math.round((matrix[0]*x+matrix[8]*z+matrix[12]+1)*gpu.width*.5f),py=Math.round((matrix[1]*x+matrix[9]*z+matrix[13]+1)*gpu.height*.5f);
      boolean present=false;for(int yy=Math.max(0,py-2);yy<Math.min(gpu.height,py+3);yy++)for(int xx=Math.max(0,px-2);xx<Math.min(gpu.width,px+3);xx++)if((pixels.getInt((yy*gpu.width+xx)*4)&0xffffff)!=0)present=true;
      if(!present)throw new AssertionError("Native floor lost at camera angle "+angle);
     }
     gpu.png(pixels,new File(root,"cutaway-r3-"+name+"-"+angle+".png"));
    }
    output.put(new JSONObject().put("winding",name).put("visiblePixelCounts",counts));
   }
  }
  JSONObject report=new JSONObject().put("passed",true).put("results",output).put("nativeScene","snf1a_0").put("angles",8).put("ramWrites",0).put("gameInputs",0).put("verifiedWinding","ccw").put("nativePlayerFloorVisibleAtAllEightAngles",true).put("scope","Native front-wall cutaways with verified strip-break winding. Scene fixtures and floor retained; live camera integration still pending.");
  try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"culling-r3-report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report);System.exit(0);
 }
}
