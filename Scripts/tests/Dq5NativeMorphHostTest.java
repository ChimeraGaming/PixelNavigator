import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.nio.*;import java.nio.file.*;import java.io.*;import java.util.*;
public final class Dq5NativeMorphHostTest{
 static int checks;static void check(boolean v,String m){checks++;if(!v)throw new AssertionError(m);}
 static float get(ByteBuffer b){return b.getFloat();}
 public static void main(String[] args)throws Exception{
  ByteBuffer records=ByteBuffer.wrap(Files.readAllBytes(Paths.get(args[0],"native-weight-fixtures.bin"))).order(ByteOrder.LITTLE_ENDIAN);int weights=records.getInt();
  for(int i=0;i<weights;i++){byte[] row=new byte[44];records.get(row);float expected=records.getFloat();check(Float.floatToRawIntBits(DragonQuestVActors.morphWeight(row,0))==Float.floatToRawIntBits(expected),"Native MIPS interpolation "+i);}
  ByteBuffer in=ByteBuffer.wrap(Files.readAllBytes(Paths.get(args[0],"native-morph-fixtures.bin"))).order(ByteOrder.LITTLE_ENDIAN);byte[] magic=new byte[8];in.get(magic);check(Arrays.equals(magic,"DQ5MORPH".getBytes("US-ASCII")),"Fixture signature");int count=in.getInt(),vertices=0;Map<String,DragonQuestVScene> scenes=new HashMap<>();
  for(int sample=0;sample<count;sample++){
   byte[] name=new byte[in.getShort()&65535];in.get(name);String id=new String(name,"US-ASCII");int mesh=in.getInt(),part=in.getInt(),nw=in.getInt(),nv=in.getInt();in.get();float[] w=new float[nw];for(int i=0;i<nw;i++)w[i]=in.getFloat();
   DragonQuestVScene scene=scenes.get(id);if(scene==null){try(InputStream file=Files.newInputStream(Paths.get(args[0],"production-fixtures/maps/scenes/"+id+".dq5s"))){scene=DragonQuestVScene.read(file);}scenes.put(id,scene);}
   check(mesh<scene.meshes.size()&&part<scene.meshes.get(mesh).parts.size(),"Fixture binding "+sample+":"+id+":"+mesh+":"+part);DragonQuestVScene.Part p=scene.meshes.get(mesh).parts.get(part);check(nv==p.vertexCount*8,"Original sparse part count");FloatBuffer original=p.vertices();FloatBuffer output=ByteBuffer.allocateDirect(p.vertexCount*48).order(ByteOrder.nativeOrder()).asFloatBuffer();p.vertices(w,output);
   for(int i=0;i<p.vertexCount;i++)for(int c=0;c<12;c++){float actual=output.get(i*12+c);if(c<8){float expected=in.getFloat();float tolerance=c>=3&&c<6?1.1f/4096:Math.max(.00001f,Math.abs(expected)*.000001f);check(Math.abs(actual-expected)<=tolerance,"Original VU result "+id+":"+mesh+":"+part+":"+sample+":"+i+":"+c+" "+actual+" vs "+expected);}else check(Float.floatToRawIntBits(actual)==Float.floatToRawIntBits(original.get(i*12+c)),"Native vertex color retained");}
   vertices+=p.vertexCount;
  }
  check(!in.hasRemaining(),"All fixture bytes consumed");System.out.println("PASS "+checks+" checks, "+weights+" original MIPS weights, "+count+" native VU fixtures, "+vertices+" animated vertices");
 }
}
