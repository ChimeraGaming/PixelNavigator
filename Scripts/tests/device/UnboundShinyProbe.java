import java.io.*;
import java.net.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

public class UnboundShinyProbe {
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static long u32(byte[] b,int at){return (b[at]&255L)|((b[at+1]&255L)<<8)|((b[at+2]&255L)<<16)|((b[at+3]&255L)<<24);}
 static int u16(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8);}
 static class Replay implements AutoCloseable {
  final DatagramSocket socket=new DatagramSocket(0,InetAddress.getByName("127.0.0.1"));
  final Thread thread;
  byte[] slot; int count=1,writes=0; volatile Exception failure;
  Replay(byte[] fixture)throws Exception {
   slot=fixture.clone();
   thread=new Thread(()->{
    while(!socket.isClosed())try {
     DatagramPacket packet=new DatagramPacket(new byte[4096],4096);socket.receive(packet);
     String[] fields=new String(packet.getData(),0,packet.getLength(),"US-ASCII").trim().split("\\s+");
     long address=Long.parseLong(fields[1],16);
     StringBuilder response=new StringBuilder(fields[0]+" "+fields[1]);
     if(fields[0].equals("READ_CORE_MEMORY")) {
      int length=Integer.parseInt(fields[2]);
      byte[] bytes=address==0x02024029L?new byte[]{(byte)count}:slot;
      check(length==bytes.length,"Unexpected memory range");
      for(byte b:bytes)response.append(String.format(" %02X",b&255));
     } else {
      check(fields[0].equals("WRITE_CORE_MEMORY") && address==0x02024284L,"Unexpected write target");
      check(fields.length==102,"Unexpected write length");
      for(int i=0;i<100;i++)slot[i]=(byte)Integer.parseInt(fields[i+2],16);
      writes++; response.append(" 100");
     }
     byte[] bytes=response.toString().getBytes("US-ASCII");
     socket.send(new DatagramPacket(bytes,bytes.length,packet.getAddress(),packet.getPort()));
    } catch(Exception exception){if(!socket.isClosed())failure=exception;}
   },"unbound-shiny-replay");thread.start();
  }
  public void close()throws Exception{socket.close();thread.join(1000);if(failure!=null)throw failure;}
 }
 public static void main(String[] args)throws Exception {
  byte[] ram=Files.readAllBytes(Paths.get(args[0]));
  byte[] original=Arrays.copyOfRange(ram,0x24284,0x24284+100);
  check((ram[0x24029]&255)==1 && u16(original,32)==398 && (original[84]&255)==10,"French Beldum fixture differs");
  Class<?> clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
  Class<?> spaceType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
  Class<?> enforcerType=Class.forName("com.chimeragaming.pixelnavigator.games.generic.CompressedExpansionShinyStarterEnforcer");
  try(Replay replay=new Replay(original)) {
   Object client=clientType.getConstructor(int.class,spaceType).newInstance(replay.socket.getLocalPort(),spaceType.getField("SYSTEM_MEMORY").get(null));
   Object enforcer=enforcerType.getConstructor(clientType,long.class,long.class,int.class,Set.class,Integer.class)
     .newInstance(client,0x02024029L,0x02024284L,100,new HashSet<>(Arrays.asList(246,398,496)),15);
   Method poll=enforcerType.getMethod("poll",boolean.class);
   poll.invoke(enforcer,false);check(replay.writes==0,"Disabled setting wrote memory");
   poll.invoke(enforcer,true);check(replay.writes==1,"Enabled French starter did not update");
   long pid=u32(replay.slot,0),trainer=u32(replay.slot,4);
   check(((pid>>>16)^(pid&65535)^(trainer>>>16)^(trainer&65535))<8,"Starter remains non-shiny");
   check(pid%25==u32(original,0)%25 && pid%10==u32(original,0)%10 && (pid&255)==(u32(original,0)&255),"Personality traits changed");
   check((u32(replay.slot,72)&0x3fffffffL)==0x3fffffffL,"IVs not maxed");
   for(int i=0;i<100;i++)if(i>=4 && i!=30 && i!=31 && (i<72||i>=76))check(original[i]==replay.slot[i],"Unrelated starter data changed at "+i);
   poll.invoke(enforcer,true);check(replay.writes==1,"Completed starter rewritten");
   replay.slot=original.clone();replay.count=2;poll.invoke(enforcer,true);check(replay.writes==1,"Multiple-party guard failed");
   replay.count=1;replay.slot[84]=16;poll.invoke(enforcer,true);check(replay.writes==1,"Level guard failed");
   replay.slot=original.clone();replay.slot[32]=1;replay.slot[33]=0;poll.invoke(enforcer,true);check(replay.writes==1,"Species guard failed");
   clientType.getMethod("close").invoke(client);
  }
  System.out.println("PASS: captured French Beldum becomes shiny with max IVs, personality traits and other fields preserved; disabled, repeat, party-count, level and species guards pass. Replay writes only.");
 }
}
