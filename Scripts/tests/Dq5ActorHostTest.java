import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;
import java.nio.*;
import java.nio.file.*;
import java.util.*;
public final class Dq5ActorHostTest{
 static int checks;static void check(boolean ok,String name){checks++;if(!ok)throw new AssertionError(name);}
 static final class Memory implements DragonQuestVState.Memory,DragonQuestVActors.Memory{
  final byte[] data;Memory(byte[] data){this.data=data;}
  public byte[] read(int address,int count)throws IOException{if(address<0||address>data.length-count)throw new IOException("Bounds");return Arrays.copyOfRange(data,address,address+count);}
  public byte[][] readMany(int[] addresses,int[] counts)throws IOException{byte[][] out=new byte[addresses.length][];for(int i=0;i<out.length;i++)out[i]=read(addresses[i],counts[i]);return out;}
 }
 public static void main(String[] args)throws Exception{
  Map<String,DragonQuestVActorModel> models=new HashMap<>();for(String file:new String[]{"hero_child","papas","snb1a_hkop1","snb1a_hkop2","snb1a_taru","snb1a_br_taru","snf1a_d1op1"})try(InputStream in=new FileInputStream(Paths.get(args[0],"actors",file+".dq5a").toFile())){DragonQuestVActorModel model=DragonQuestVActorModel.read(in);models.put(model.name,model);check(model.bones==(file.equals("papas")?38:file.equals("hero_child")?59:4),"Native bone count");}
  for(String label:new String[]{"01","02","04","05","07","08"}){
   Memory memory=new Memory(Files.readAllBytes(Paths.get(args[1],"field-ee-ram-"+label+".bin")));check(DragonQuestVState.matchesExecutable(memory),"Verified native executable");DragonQuestVState.Field field=DragonQuestVState.readField(memory);check(field!=null,"Valid native field");DragonQuestVActors reader=new DragonQuestVActors(models::get);List<DragonQuestVActors.Actor> actors=reader.read(memory,field);
   System.out.println("Capture "+label+" native actors "+actors.size()+" "+actors.stream().map(actor->actor.model.name).collect(java.util.stream.Collectors.toList()));check(actors.size()==(label.equals("02")||label.equals("04")?2:13),"Exact current room actor count "+label);check(actors.get(0).model.name.equals("hero_child_base"),"Player native model");
   for(DragonQuestVActors.Actor actor:actors)for(DragonQuestVActorModel.Part part:actor.model.parts){FloatBuffer output=ByteBuffer.allocateDirect(part.count*36).order(ByteOrder.nativeOrder()).asFloatBuffer();part.skin(actor.matrices,output);for(int i=0;i<part.count;i++)for(int c=0;c<3;c++){float value=output.get(i*9+c);check(Float.isFinite(value),"Finite native skin vertex");check(Math.abs(value-(c==0?field.playerX:c==1?field.playerY:field.playerZ))<200,"Actor stays in native room coordinates");}}
   check(reader.read(memory,field).size()==actors.size(),"Cached native membership rechecked");
  }
  System.out.println("PASS "+checks+" native model, active membership and skin checks across six captured states");
 }
}
