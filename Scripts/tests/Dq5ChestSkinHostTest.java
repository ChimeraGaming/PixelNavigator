import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;import java.nio.*;import java.nio.file.*;import java.util.*;
/** Compare the production skin path with captured native closed-chest transforms. */
public final class Dq5ChestSkinHostTest {
 public static void main(String[] args)throws Exception{
  DragonQuestVActorModel model;try(InputStream in=new FileInputStream(args[0])){model=DragonQuestVActorModel.read(in);}
  if(!model.name.equals("tbop1")||!Arrays.equals(model.usedBones,new int[]{2,3}))throw new AssertionError("Original base/lid bone bindings");
  ByteBuffer nativeMatrices=ByteBuffer.wrap(Files.readAllBytes(Paths.get(args[1]))).order(ByteOrder.LITTLE_ENDIAN);float[] matrices=new float[model.bones*16];for(int i=0;i<matrices.length;i++)matrices[i]=nativeMatrices.getFloat();
  ByteBuffer expected=ByteBuffer.wrap(Files.readAllBytes(Paths.get(args[2]))).order(ByteOrder.LITTLE_ENDIAN);int checks=1,vertices=0;double maximum=0;
  for(DragonQuestVActorModel.Part part:model.parts){FloatBuffer out=ByteBuffer.allocateDirect(part.count*36).order(ByteOrder.nativeOrder()).asFloatBuffer();part.skin(matrices,out);
   for(int i=0;i<part.count;i++){vertices++;for(int axis=0;axis<3;axis++){checks++;double error=Math.abs(out.get(i*9+axis)-expected.getFloat());maximum=Math.max(maximum,error);if(error>.00001)throw new AssertionError("Captured native closed-chest skin position");}}
  }
  if(expected.hasRemaining()||vertices!=82)throw new AssertionError("Original chest complete vertex count");
  System.out.println("PASS "+checks+" production skin checks, "+vertices+" chest vertices, maximum native error "+maximum);
 }
}
