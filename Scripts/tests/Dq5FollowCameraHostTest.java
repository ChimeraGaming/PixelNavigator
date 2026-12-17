import com.chimeragaming.pixelnavigator.games.dragonquestv.*;import java.io.*;import java.util.*;
public final class Dq5FollowCameraHostTest {
 static int checks;static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
 public static void main(String[] args)throws Exception {
  DragonQuestVScene scene;try(InputStream in=new FileInputStream(args[0])){scene=DragonQuestVScene.read(in);}DragonQuestVCamera camera=new DragonQuestVCamera(scene);
  if(args.length>1){if(!args[1].equals("small")&&!args[1].equals("large"))throw new IllegalArgumentException("Expected small or large");check(camera.isSmallRoom()==args[1].equals("small"),"Verified native room classification: "+scene.id);}
  for(int[] size:new int[][]{{1920,1080},{1240,1080}})for(int angle=0;angle<8;angle++){
   double yaw=angle*Math.PI/4,c=Math.cos(yaw),s=Math.sin(yaw),cp=.7880107536,sp=.6156614753;float[] view={(float)c,(float)(-s*sp),(float)(-s*cp),0,0,(float)cp,(float)-sp,0,(float)s,(float)(c*sp),(float)(c*cp),0,0,0,0,1};
   for(float zoom:new float[]{1,1.05f,2,2.4501963f,4,16})for(float[] point:new float[][]{{22.3f,1,34.6f},{-18,5,42},{67,-3,-81}}){
    float[] original=new float[16],follow=new float[16];camera.fit(view,size[0],size[1],camera.isSmallRoom()?1:zoom,original);camera.fitFollowing(view,size[0],size[1],zoom,point[0],point[1],point[2],follow);
    if(zoom==1||camera.isSmallRoom())check(Arrays.equals(original,follow),"Full map remains centered independently of player");else {float x=follow[0]*point[0]+follow[4]*point[1]+follow[8]*point[2]+follow[12],y=follow[1]*point[0]+follow[5]*point[1]+follow[9]*point[2]+follow[13];check(Math.abs(x)<.00001&&Math.abs(y)<.00001,"Player centered at selected zoom and camera direction");}
    for(int i=0;i<16;i++)if(i!=12&&i!=13)check(original[i]==follow[i],"Selected scale, orientation and depth retained");
   }
  }System.out.println("PASS "+checks+" camera-follow checks on both Thor sizes and eight native camera directions");
 }
}
