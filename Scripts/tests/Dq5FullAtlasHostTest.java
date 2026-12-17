import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
public final class Dq5FullAtlasHostTest {
 static long checks;static void check(boolean ok,String name){checks++;if(!ok)throw new AssertionError(name);}
 static int number(DataInputStream in)throws Exception{return Integer.reverseBytes(in.readInt());}
 public static void main(String[] args)throws Exception{
  int scenes=0,objects=0,stairs=0;long vertices=0,triangles=0;
  for(String row:Files.readAllLines(Paths.get(args[1]))){String[] fields=row.split("\t");DragonQuestVScene scene;try(InputStream in=Files.newInputStream(Paths.get(args[0],fields[0]))){scene=DragonQuestVScene.read(in);}check(scene.meshes.size()==Integer.parseInt(fields[1]),"Original mesh count");check(scene.vertexCount==Integer.parseInt(fields[2]),"Original vertex count");check(scene.triangleCount==Integer.parseInt(fields[3]),"Original triangle count");vertices+=scene.vertexCount;triangles+=scene.triangleCount;
   for(DragonQuestVScene.Mesh mesh:scene.meshes){float[] pose=mesh.pose(0),matrix=new float[16];DragonQuestVScenePainter.model(pose,matrix);for(float value:matrix)check(Float.isFinite(value),"Finite native scene transform");check(matrix[12]==pose[7]&&matrix[13]==pose[8]&&matrix[14]==pose[9],"Native placement preserved");check(matrix[15]==1,"Native homogeneous matrix");String name=mesh.name.toLowerCase(Locale.ROOT);if(name.contains("kaidan")||name.contains("kidan")||name.contains("hashigo")||name.contains("stair"))stairs++;objects++;}
   scenes++;if(scenes%16==0)System.gc();
  }
  try(DataInputStream in=new DataInputStream(new FileInputStream(args[2]))){int anchors=number(in);check(anchors==46,"All native captured matrix anchors");for(int n=0;n<anchors;n++){float[] pose=new float[10],actual=new float[16];for(int i=0;i<10;i++)pose[i]=Float.intBitsToFloat(number(in));DragonQuestVScenePainter.model(pose,actual);for(int i=0;i<16;i++){float expected=Float.intBitsToFloat(number(in));check(actual[i]==expected,"Exact native quaternion convention and magnitude");}}check(in.read()==-1,"Native fixture consumed");}
  System.out.println("PASS "+checks+" checks; "+scenes+" scenes, "+objects+" objects, "+stairs+" stair meshes, "+vertices+" vertices, "+triangles+" triangles; all46 captured matrices match exactly.");
 }
}
