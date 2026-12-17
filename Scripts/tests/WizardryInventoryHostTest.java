import java.nio.file.*;import java.util.*;import com.chimeragaming.pixelnavigator.games.wizardry.WizardryState;import kotlin.Pair;
public final class WizardryInventoryHostTest {
 static int checks;static void check(boolean b,String s){checks++;if(!b)throw new AssertionError(s);}
 public static final class Client {
  final byte[] m=new byte[65536];boolean mutateTail;int requests;
  Client(byte[] ram,byte[] sram){System.arraycopy(ram,0,m,0,ram.length);System.arraycopy(sram,0,m,0x6000,sram.length);}
  public Map<Long,byte[]> readBatch(List<Pair<Long,Integer>> q,long timeout){Map<Long,byte[]> b=new HashMap<>();requests++;for(Pair<Long,Integer> p:q){int a=p.getFirst().intValue(),n=p.getSecond();check(n>0&&(a>>>8)==((a+n-1)>>>8),"Native request page safe");if(mutateTail&&a==0x7ddb){m[0x7ddc]=0x73;mutateTail=false;}b.put((long)a,Arrays.copyOfRange(m,a,a+n));}return b;}
 }
 public static void main(String[] args)throws Exception {
  Path root=Paths.get(args[0]);byte[] ram=Files.readAllBytes(root.resolve("native-walk-a.ram.bin")),sram=Files.readAllBytes(root.resolve("native-walk-a.sram.bin"));
  for(int n=1;n<=6;n++)for(int member=0;member<n;member++)for(int slot=0;slot<8;slot++)for(int id:new int[]{95,96,97,98,99,100}){
   byte[] s=sram.clone();s[0x1def]=(byte)n;for(int i=0;i<6;i++){s[0x1ddc+i]=(byte)(0x60+i);Arrays.fill(s,i*256+0x54,i*256+0x5d,(byte)0);}s[member*256+0x5c]=(byte)(slot+1);s[member*256+0x54+slot]=(byte)id;
   WizardryState.Snapshot direct=WizardryState.decode(ram,s);check(direct!=null&&direct.inventoryReady&&direct.hasItem(id),"Every native member and inventory slot");Client client=new Client(ram,s);WizardryState reader=new WizardryState(client);WizardryState.Snapshot warm=reader.readNative(),live=reader.readNative();check(warm!=null&&!warm.inventoryReady,"Pose publishes before inventory identity warms");check(live!=null&&live.inventoryReady&&live.hasItem(id),"Batched inventory agrees with captured SRAM");check(client.requests==2,"One batch each read; no nested requests");
   client.m[0x6000+member*256+0x54+slot]=0;check(!reader.readNative().hasItem(id),"Marker available immediately after original item removed");check(!direct.hasItem(id==95?96:95),"Unrelated item not owned");
  }
  Client c=new Client(ram,sram);WizardryState state=new WizardryState(c);state.readNative();check(state.readNative().inventoryReady,"Captured native inventory");c.m[0x735c]=1;c.m[0x7354]=100;c.mutateTail=true;WizardryState.Snapshot during=state.readNative();check(during!=null&&!during.inventoryReady,"Concurrent native reorder does not publish mismatched inventory");state.readNative();check(state.readNative().hasItem(100),"Native roster page73 accepted after identity update");
  c.m[0x7ddc]=0x74;check(!state.readNative().inventoryReady,"Page beyond native twenty-character roster rejected");c.m[0x7ddc]=0x61;check(!state.readNative().inventoryReady,"Duplicate native party pointer rejected");c.m[0x7ddc]=0x60;state.readNative();c.m[0x605c]=9;check(!state.readNative().inventoryReady,"Overlarge inventory cannot fabricate ownership");c.m[0x605c]=1;c.m[0x6054]=(byte)255;check(!state.readNative().inventoryReady,"Invalid native item index rejected");
  System.out.println("PASS "+checks+" native inventory and batched-coherence checks; no live writes");
 }
}
