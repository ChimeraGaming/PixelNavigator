import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;
import java.nio.*;
import java.nio.file.*;

public final class Dq5SceneHostTest {
 static int checks;
 static void check(boolean v,String m){checks++;if(!v)throw new AssertionError(m);}
 static void reject(byte[] data)throws Exception {checks++;try{DragonQuestVScene.read(new ByteArrayInputStream(data));}catch(IOException expected){return;}throw new AssertionError("Invalid native scene accepted");}
 public static void main(String[] args)throws Exception {
  int vertices=0,triangles=0,untextured=0,aux=0;
  for(String path:args){
   byte[] raw=Files.readAllBytes(Paths.get(path));DragonQuestVScene scene=DragonQuestVScene.read(new ByteArrayInputStream(raw));
   check(scene.id.equals(path.contains("snb1a")?"snb1a_0":"snf1a_0"),"Native scene identity");
   check(scene.meshes.size()==(path.contains("snb1a")?10:3),"Original mesh count");
   for(DragonQuestVScene.Mesh mesh:scene.meshes){
    check(mesh.pose(0).length==10,"All original transform channels");
    if(mesh.name.equals("Frame")){float[] pose=mesh.pose(0);check(pose[7]==0&&pose[8]==0&&pose[9]==0,"Native room root remains at origin");}
    if(scene.id.equals("snb1a_0")&&mesh.name.equals("m_table1_2")){float[] pose=mesh.pose(0);check(pose[7]==-15&&pose[8]==0&&pose[9]==40,"Table bound to its own native transform");}
    if(scene.id.equals("snb1a_0")&&mesh.name.equals("bed1_6")){float[] pose=mesh.pose(0);check(pose[7]==35&&pose[8]==0&&pose[9]==25,"Second bed bound to its own native transform");}

    for(DragonQuestVScene.Part part:mesh.parts){
     check(part.vertices().isReadOnly()&&part.indices().isReadOnly(),"Immutable native geometry");
     check(part.vertices().remaining()==part.vertexCount*12,"Native vertex layout");
     check(part.indices().remaining()==part.indexCount,"Native triangle count");
     if(part.texture.isEmpty())untextured++;aux+=part.auxiliaryPackets;
    }
   }
   vertices+=scene.vertexCount;triangles+=scene.triangleCount;
   byte[] truncated=new byte[raw.length-1];System.arraycopy(raw,0,truncated,0,truncated.length);reject(truncated);
   byte[] badMagic=raw.clone();badMagic[0]^=1;reject(badMagic);
   byte[] extra=new byte[raw.length+1];System.arraycopy(raw,0,extra,0,raw.length);reject(extra);
  }
  check(vertices==6642&&triangles==3606,"Complete native mesh totals");check(untextured>0,"Untextured native materials retained");check(aux==35,"Native auxiliary packet count retained");
  System.out.println("{\"passed\":true,\"checks\":"+checks+",\"vertices\":"+vertices+",\"triangles\":"+triangles+",\"auxiliaryPackets\":"+aux+",\"untexturedParts\":"+untextured+",\"scope\":\"Native scene loading; GPU rendering and auxiliary animation remain pending.\"}");
 }
}
