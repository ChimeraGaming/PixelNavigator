import com.chimeragaming.pixelnavigator.games.dragonquestv.DragonQuestVState;
import java.nio.file.*;
import java.util.*;
public final class Dq5PickupStateHostTest{
 static int checks;static void check(boolean value,String name){checks++;if(!value)throw new AssertionError(name);}
 public static void main(String[] args)throws Exception{
  String[] labels={"01","05","07","08"};boolean[][] expected={{true,false},{true,true},{false,false},{false,true}};
  for(int i=0;i<labels.length;i++){
   byte[] data=Files.readAllBytes(Paths.get(args[0],"field-ee-ram-"+labels[i]+".bin"));
   DragonQuestVState.Memory memory=(address,count)->Arrays.copyOfRange(data,address,address+count);
   check(DragonQuestVState.matchesExecutable(memory),"Verified translated executable");DragonQuestVState.Field field=DragonQuestVState.readField(memory);check(field!=null,"Native cabin state");check(field.sceneId.equals("snb1a"),"Correct native area");
   check(field.isClaimed(0x16c3)==expected[i][0],"Independent herb flag "+labels[i]);check(field.isClaimed(0x16c4)==expected[i][1],"Independent seed flag "+labels[i]);check(!field.isClaimed(-1)&&!field.isClaimed(10240),"Flag bounds");
  }
  System.out.println("PASS "+checks+" native state and collection flag checks across four captures");
 }
}
