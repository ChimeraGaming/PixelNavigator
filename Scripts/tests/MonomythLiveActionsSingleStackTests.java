import com.chimeragaming.pixelnavigator.ui.*;
import java.nio.file.*;
import java.util.*;
/** Exact production semantic-action round trips on copied native memory only. */
public final class MonomythLiveActionsSingleStackTests {
 static int checks;static void check(boolean okay,String name){checks++;if(!okay)throw new AssertionError(name);}
 static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);byte[] ram=Files.readAllBytes(root.resolve("build/monomyth-053/emulator/leave-center/town-ewram.bin")),iram=Files.readAllBytes(root.resolve("build/monomyth-053/emulator/leave-center/town-iwram.bin")),rom=Files.readAllBytes(root.resolve("build/monomyth-053/rom/monomyth_v1_0.gba"));
  for(int target:new int[]{1,2,0}){
   MonomythRamActionsFixtureTests.Memory memory=new MonomythRamActionsFixtureTests.Memory(ram,iram,rom);int save=memory.save(),key=memory.key();for(int p=0;p<8;p++)for(int n=0;n<MonomythLiveActionsAudit.CAPACITY[p];n++){int at=save+MonomythLiveActionsAudit.OFFSETS[p]+n*4;half(memory.ram,at,0);half(memory.ram,at+2,key);}Arrays.fill(memory.ram,save+0xab4,save+0xb18,(byte)0);
   int[] ids=target==1?new int[]{33,32,34}:target==2?new int[]{33,34,32}:new int[]{32,33,34};for(int n=0;n<ids.length;n++){half(memory.ram,save+0x564+n*4,ids[n]);half(memory.ram,save+0x564+n*4+2,1^key);}
   MonomythLiveActionsAudit.client=new MonomythLiveActionsSelectionTests.Client(rom);byte[] original=memory.ram.clone(),inventory=memory.read(save+0x02000000L+0x49a,0x67e);int[] candidate=MonomythLiveActionsAudit.heldItemCandidate(inventory,key);check(candidate[0]==32&&candidate[1]==1&&candidate[3]==target,"Unique single-stack candidate exact row "+target);
   MonomythLiveActionsAudit.actions=new MonomythRamActions(memory);MonomythLiveActionsAudit.apply("give",MonomythRamActionsFixtureTests.expected(memory),32);MonomythLiveActionsAudit.apply("take",MonomythRamActionsFixtureTests.expected(memory),0);byte[] returned=memory.read(save+0x02000000L+0x49a,0x67e);check(Arrays.equals(returned,MonomythLiveActionsAudit.expectedSingleStackReturn(inventory,key,candidate)),"Exact native remove-and-append permutation "+target);
   int actions=2;if(!Arrays.equals(inventory,returned)){int row=MonomythLiveActionsAudit.occupied(returned,candidate[2],key)-1;MonomythLiveActionsAudit.apply("bag_move",null,32,(1<<16)|row,target);actions++;}
   check(Arrays.equals(original,memory.ram),"Entire native EWRAM restored "+target);check(actions==(target==2?2:3),"Bounded semantic action count "+target);
  }
  System.out.println("PASS "+checks+" single-stack native middle/last/first round-trip checks; actual game writes0");
 }
}
