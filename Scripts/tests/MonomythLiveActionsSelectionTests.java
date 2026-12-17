import java.nio.file.*;
import java.util.*;
/** Private selection checks; no client connects to a device. */
public final class MonomythLiveActionsSelectionTests {
 static int checks;static final int KEY=0x8912;
 public static final class Client {final byte[] rom;Client(byte[] rom){this.rom=rom;}public byte[] read(long address,int size){int at=(int)(address-0x08000000L);return Arrays.copyOfRange(rom,at,at+size);}}
 static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
 static byte[] inventory(){byte[] result=new byte[0x67e];for(int at=2;at+3<result.length;at+=4)half(result,at+2,KEY);return result;}
 static void item(byte[] data,int at,int id,int quantity){half(data,at-0x49a,id);half(data,at-0x49a+2,quantity^KEY);}
 static void check(boolean okay,String label){checks++;if(!okay)throw new AssertionError(label);}
 public static void main(String[] args)throws Exception{
  byte[] rom=Files.readAllBytes(Paths.get(args[0],"build/monomyth-053/rom/monomyth_v1_0.gba"));MonomythLiveActionsAudit.client=new Client(rom);
  byte[] data=inventory();item(data,0x564,32,3);item(data,0x6f4,4,6);check(MonomythLiveActionsAudit.heldItemCandidate(data,KEY)[0]==32,"Prefer owned Potion");
  item(data,0x564,32,1);check(MonomythLiveActionsAudit.heldItemCandidate(data,KEY)[0]==4,"Fallback to owned Ball with stable first stack");
  data=inventory();item(data,0x948,133,3);check(MonomythLiveActionsAudit.heldItemCandidate(data,KEY)[0]==133,"Owned Berry is holdable");
  data=inventory();item(data,0x85c,332,2);item(data,0x7bc,120,2);check(MonomythLiveActionsAudit.heldItemCandidate(data,KEY)==null,"TM and native Key Item never selected");
  data=inventory();item(data,0x564,32,1);item(data,0x568,32,9);item(data,0x6f4,4,6);check(MonomythLiveActionsAudit.heldItemCandidate(data,KEY)[0]==4,"Duplicate later stack cannot bypass first-stack restoration condition");
  System.out.println("PASS "+checks+" owned-item selection cases; actual game writes0");
 }
}
