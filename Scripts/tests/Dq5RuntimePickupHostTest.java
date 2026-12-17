import com.chimeragaming.pixelnavigator.games.dragonquestv.*;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.atomic.*;

public final class Dq5RuntimePickupHostTest {
 static int checks;static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
 static final int COUNTS=0x843b10,CAST=0x843b30,TABLE=0x84be70;
 static final class Ram implements DragonQuestVActors.Memory,DragonQuestVState.Memory {
  final byte[] bytes;int calls,readBytes;Ram(byte[] b){bytes=b;}
  public byte[] read(int address,int count)throws IOException{calls++;readBytes+=count;if(address<0||count<1||count>16384||address>bytes.length-count)throw new IOException("Fixture bounds");return Arrays.copyOfRange(bytes,address,address+count);}
  public byte[][] readMany(int[] addresses,int[] counts)throws IOException{byte[][] out=new byte[addresses.length][];for(int i=0;i<out.length;i++)out[i]=read(addresses[i],counts[i]);return out;}
 }
 static void word(byte[] b,int at,int value){for(int i=0;i<4;i++)b[at+i]=(byte)(value>>>(8*i));}
 static void half(byte[] b,int at,int value){b[at]=(byte)value;b[at+1]=(byte)(value>>>8);}
 static void reject(RunnableChecked action,String why)throws Exception{try{action.run();throw new AssertionError(why);}catch(IOException good){checks++;}}
 interface RunnableChecked{void run()throws Exception;}
 static DragonQuestVState.Field field(Ram ram)throws IOException{DragonQuestVState.Field field=DragonQuestVState.readField(ram);check(field!=null,"Real native field");return field;}
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);String[] captures={"07","08","01","05","02","04","09"};int[] counts={2,1,1,0,0,0,2};
  DragonQuestVPickups reader=new DragonQuestVPickups();byte[] cabin=null,deck=null;
  for(int i=0;i<captures.length;i++){
   byte[] raw=Files.readAllBytes(root.resolve("field-ee-ram-"+captures[i]+".bin"));Ram ram=new Ram(raw);DragonQuestVState.Field state=field(ram);
   List<DragonQuestVPickups.Pickup> rows=reader.read(ram,state);check(rows.size()==counts[i],"Actual native unclaimed count "+captures[i]);
   for(DragonQuestVPickups.Pickup row:rows){check(!state.isClaimed(row.flag),"Flag excludes claimed pickup");check(row.mode==0&&row.extra==0,"Verified native registration mode");}
   if(captures[i].equals("07")){cabin=raw;check(rows.get(0).item==175&&rows.get(0).flag==5828&&rows.get(0).source==2&&rows.get(0).x==-43&&rows.get(0).z==75,"Seed source actor and exact position");check(rows.get(1).item==162&&rows.get(1).flag==5827&&rows.get(1).x==-31,"Herb uses separate actor and flag");}
   if(captures[i].equals("09")){deck=raw;check(rows.get(0).item==162&&rows.get(0).flag==5831&&rows.get(0).source==15&&rows.get(0).x==62&&rows.get(0).z==-46,"Deck herb exact native registration");check(rows.get(1).item==180&&rows.get(1).flag==5832&&rows.get(1).source==21&&rows.get(1).x==80&&rows.get(1).z==196,"Deck ticket exact native registration");check(rows.size()==2,"Stale third registration ignored");}
   int calls=ram.calls,bytes=ram.readBytes;check(reader.read(ram,state).size()==rows.size(),"Stable cached layout");int planBytes=0;for(int n:reader.requests()[1])planBytes+=n;check(ram.readBytes-bytes==planBytes,"Cache reads only planned native bytes");check(ram.calls-calls==reader.requests()[0].length,"No hidden sequential reads in steady frame");
  }
  Ram mutable=new Ram(cabin.clone());DragonQuestVState.Field state=field(mutable);reader=new DragonQuestVPickups();reader.read(mutable,state);word(mutable.bytes,CAST,Float.floatToIntBits(-42));check(reader.read(mutable,state).get(0).x==-42,"Native moving pickup position refreshes every frame");
  mutable.bytes[0x84ca80+(5828>>>3)]|=(byte)(1<<(5828&7));state=field(mutable);List<DragonQuestVPickups.Pickup> remaining=reader.read(mutable,state);check(remaining.size()==1&&remaining.get(0).flag==5827,"Claim removes row without claiming other item");
  half(mutable.bytes,TABLE+8+2,-1250);remaining=reader.read(mutable,state);check(remaining.get(0).gold()==250,"Native gold encoding");half(mutable.bytes,TABLE+8+2,-4);check(reader.read(mutable,state).get(0).gold()==0,"Native trap does not become gold");half(mutable.bytes,TABLE+8+2,0);check(reader.read(mutable,state).get(0).gold()==0,"Empty item not gold");
  final DragonQuestVPickups cache=reader;final DragonQuestVState.Field current=state;half(mutable.bytes,CAST+112+94,0);reject(()->cache.read(mutable,current),"Changed actor registration must invalidate cache");check(!cache.ready(current.sceneAddress),"Changed cast cache invalidated");
  for(int bad:new int[]{-1,301,Integer.MAX_VALUE}){Ram invalid=new Ram(cabin.clone());word(invalid.bytes,COUNTS,bad);DragonQuestVPickups test=new DragonQuestVPickups();reject(()->test.read(invalid,current),"Cast count bound");}
  for(int bad:new int[]{-1,65,32767}){Ram invalid=new Ram(cabin.clone());half(invalid.bytes,COUNTS+4,bad);DragonQuestVPickups test=new DragonQuestVPickups();reject(()->test.read(invalid,current),"Pickup count bound");}
  Ram maximum=new Ram(cabin.clone());word(maximum.bytes,COUNTS,300);half(maximum.bytes,COUNTS+4,64);for(int i=0;i<300;i++)half(maximum.bytes,CAST+i*112+94,-1);check(new DragonQuestVPickups().read(maximum,current).isEmpty(),"Maximum native cast count is chunked safely");
  transport(cabin,deck);
  System.out.println("PASS "+checks+" runtime pickup checks; seven native captures, independent claim flags, ship pickups, cache bounds and batched UDP transition replay. No game inputs or live RAM writes.");
 }
 static void transport(byte[] cabin,byte[] deck)throws Exception{
  AtomicReference<byte[]> selected=new AtomicReference<>(cabin);AtomicReference<Throwable> failure=new AtomicReference<>();AtomicInteger packets=new AtomicInteger();DatagramSocket server=new DatagramSocket(0,InetAddress.getLoopbackAddress());server.setSoTimeout(1000);
  Thread worker=new Thread(()->{try{byte[] receive=new byte[65535];while(!server.isClosed()){DatagramPacket request=new DatagramPacket(receive,receive.length);try{server.receive(request);}catch(SocketTimeoutException waiting){continue;}packets.incrementAndGet();String commands=new String(request.getData(),0,request.getLength(),StandardCharsets.US_ASCII);for(String command:commands.trim().split("\\n")){String[] parts=command.trim().split(" ");if(parts.length!=3||!parts[0].equals("READ_CORE_RAM"))throw new IOException("Unexpected transport command");int address=Integer.parseInt(parts[1],16),count=Integer.parseInt(parts[2]);byte[] ram=selected.get();StringBuilder response=new StringBuilder("READ_CORE_RAM "+parts[1]+" ");for(int i=0;i<count;i++){int value=ram[address+i]&255;response.append(Character.forDigit(value>>>4,16)).append(Character.forDigit(value&15,16)).append(' ');}response.append('\n');byte[] bytes=response.toString().getBytes(StandardCharsets.US_ASCII);server.send(new DatagramPacket(bytes,bytes.length,request.getAddress(),request.getPort()));}}}catch(Throwable error){if(!server.isClosed())failure.set(error);}});worker.setDaemon(true);worker.start();
  try(DragonQuestVMemory memory=new DragonQuestVMemory("127.0.0.1",server.getLocalPort())){
   DragonQuestVActors actors=new DragonQuestVActors(name->null);DragonQuestVPickups pickups=new DragonQuestVPickups();DragonQuestVMemory.Snapshot first=memory.readSnapshot(actors,pickups);check(first!=null&&first.pickups.size()==2,"Transport native cabin pickups");
   int before=packets.get();DragonQuestVMemory.Snapshot next=memory.readSnapshot(actors,pickups);check(next!=null&&next.pickups.size()==2,"Transport prefetched pickup reads");check(packets.get()-before==1,"Field, actors and pickups share one UDP command batch");
   selected.set(deck);DragonQuestVMemory.Snapshot changed=memory.readSnapshot(actors,pickups);DragonQuestVMemory.Snapshot settled=null;for(int i=0;i<4&&settled==null;i++)settled=memory.readSnapshot(actors,pickups);check(settled!=null&&settled.field.sceneId.equals("snout")&&settled.pickups.size()==2&&settled.pickups.get(1).item==180,"Transition rediscovery excludes previous cabin registrations");
   if(failure.get()!=null)throw new Exception(failure.get());
  }finally{server.close();worker.join(2000);}
 }
}
