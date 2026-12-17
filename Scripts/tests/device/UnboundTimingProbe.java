import android.content.*;
import android.graphics.*;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;

/** Complete tracker polls with read-only live timing or copied-memory movement replay. */
public class UnboundTimingProbe {
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static Object get(Object object,String field)throws Exception{return UnboundObjectsProbe.get(object,field);}
 static Object call(Object object,String method)throws Exception{return object.getClass().getMethod(method).invoke(object);}
 static int half(byte[] data,int offset){return (data[offset]&255)|((data[offset+1]&255)<<8);}
 static long word(byte[] data,int offset){return half(data,offset)|((long)half(data,offset+2)<<16);}
 static class Replay implements AutoCloseable {
  final DatagramSocket socket=new DatagramSocket(0,InetAddress.getByName("127.0.0.1"));
  final byte[] ram,iram,vram,pal,oam,rom;final Thread thread;volatile Throwable failure;boolean dropOam;volatile long requestedBytes;
  Replay(String path)throws Exception{
   ram=Files.readAllBytes(Paths.get(path,"ram.bin"));iram=Files.readAllBytes(Paths.get(path,"iram.bin"));vram=Files.readAllBytes(Paths.get(path,"vram.bin"));pal=Files.readAllBytes(Paths.get(path,"pal.bin"));oam=Files.readAllBytes(Paths.get(path,"oam.bin"));rom=Files.readAllBytes(Paths.get(path,"rom.gba"));
   thread=new Thread(()->{while(!socket.isClosed())try{
    DatagramPacket packet=new DatagramPacket(new byte[65507],65507);socket.receive(packet);String message=new String(packet.getData(),0,packet.getLength(),"US-ASCII");String[] commands=message.trim().split("\\n");
    for(String command:commands){String[] parts=command.trim().split("\\s+");check(parts[0].equals("READ_CORE_MEMORY"),"Probe attempted a game write");long address=Long.parseLong(parts[1],16);int count=Integer.parseInt(parts[2]);requestedBytes+=count;if(dropOam && commands.length>1 && address==0x07000000L){dropOam=false;continue;}
     byte[] data;long origin;if(address>=0x08000000L){data=rom;origin=0x08000000L;}else if(address>=0x07000000L){data=oam;origin=0x07000000L;}else if(address>=0x06000000L){data=vram;origin=0x06000000L;}else if(address>=0x05000000L){data=pal;origin=0x05000000L;}else if(address>=0x03000000L){data=iram;origin=0x03000000L;}else{data=ram;origin=0x02000000L;}int offset=(int)(address-origin);check(offset>=0 && offset+count<=data.length,"Unexpected memory range "+Long.toHexString(address)+" "+count);
     StringBuilder response=new StringBuilder(parts[0]+" "+parts[1]);for(int i=0;i<count;i++){int b=data[offset+i]&255;response.append(' ').append("0123456789ABCDEF".charAt(b>>4)).append("0123456789ABCDEF".charAt(b&15));}byte[] bytes=response.toString().getBytes("US-ASCII");socket.send(new DatagramPacket(bytes,bytes.length,packet.getAddress(),packet.getPort()));
    }
   }catch(Throwable error){if(!socket.isClosed())failure=error;}},"unbound-timing-replay");thread.start();
  }
  int player(){for(int i=0;i<16;i++){int at=0x36e38+i*36;if((ram[at]&1)!=0 && (ram[at+2]&1)!=0)return at;}throw new AssertionError("No captured player event");}
  void move(int x,int y){int save=(int)(word(iram,0x5008)-0x02000000L);UnboundObjectsProbe.half(ram,save,x);UnboundObjectsProbe.half(ram,save+2,y);int event=player();UnboundObjectsProbe.half(ram,event+16,x+7);UnboundObjectsProbe.half(ram,event+18,y+7);}
  public void close()throws Exception{socket.close();thread.join(1000);if(failure!=null)throw new AssertionError(failure);}
 }
 public static void main(String[] args){try{run(args);System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}}
 static void render(View view,String suffix)throws Exception{
  for(int width:new int[]{1240,1920}){view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));view.layout(0,0,width,1080);Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));try(FileOutputStream out=new FileOutputStream("/data/local/tmp/unbound-timing-"+suffix+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();}
 }
 static class LoopView extends View {
  volatile boolean shown;volatile int count,priority;final List<Long> starts=Collections.synchronizedList(new ArrayList<>());
  LoopView(Context context){super(context);}
  @Override public boolean isShown(){return shown;}
  @Override public int getWindowVisibility(){return View.VISIBLE;}
  private void poll(){starts.add(System.nanoTime());priority=android.os.Process.getThreadPriority(android.os.Process.myTid());count++;}
 }
 static void loopTest(Context context)throws Exception{
  Class<?> loop=Class.forName("com.chimeragaming.pixelnavigator.ui.UnboundPollLoop");Method delay=loop.getMethod("nextDelay",long.class,long.class,float.class);
  check((Long)delay.invoke(null,0L,4_000_000L,120f)==12_666_666L,"Fast polls ran above game/display cadence");
  check((Long)delay.invoke(null,0L,20_000_000L,60f)==1_000_000L,"Slow polls queued catch-up work");
  check((Long)delay.invoke(null,0L,4_000_000L,30f)==29_333_333L,"Low refresh display cadence ignored");
  Class<?> sprites=Class.forName("com.chimeragaming.pixelnavigator.ui.UnboundSpriteBitmaps");Method bitmap=sprites.getMethod("bitmap",int[].class,int.class,int.class);int[] pixels=new int[512];Arrays.fill(pixels,Color.RED);Bitmap first=(Bitmap)bitmap.invoke(null,pixels,16,32);check(first==bitmap.invoke(null,pixels.clone(),16,32),"Unchanged sprite allocated another GPU bitmap");pixels[0]=Color.BLUE;Bitmap changed=(Bitmap)bitmap.invoke(null,pixels,16,32);check(changed!=first && changed.getPixel(0,0)==Color.BLUE && first.getPixel(0,0)==Color.RED,"Sprite artwork retained stale or mutated pixels");for(int i=0;i<70;i++){pixels[1]=Color.rgb(i,0,0);bitmap.invoke(null,pixels,16,32);}check(first.getPixel(0,0)==Color.RED,"Cache eviction invalidated a published bitmap");
  LoopView view=new LoopView(context);ScheduledExecutorService worker=Executors.newSingleThreadScheduledExecutor();
  try{loop.getMethod("start",View.class,ScheduledExecutorService.class).invoke(null,view,worker);Thread.sleep(80);check(view.count==0,"Hidden tracker polled memory");view.shown=true;Thread.sleep(220);view.shown=false;Thread.sleep(32);int count=view.count;Thread.sleep(64);check(view.count==count && count>=3,"Hidden loop kept polling or visible loop stopped");check(view.priority==android.os.Process.THREAD_PRIORITY_BACKGROUND,"Tracker competes at emulator priority");for(int i=1;i<view.starts.size();i++)check(view.starts.get(i)-view.starts.get(i-1)>=15_000_000L,"Multiple tracker polls within one game frame");}finally{worker.shutdownNow();worker.awaitTermination(2,TimeUnit.SECONDS);}
 }
 static void run(String[] args)throws Exception{
  Context base=UnboundObjectsProbe.context(args[0]);base.getAssets().getClass().getMethod("addAssetPath",String.class).invoke(base.getAssets(),args[1]);
  Context context=new RomVersionsProbe.MemoryContext(base,base.getAssets()){
   @Override public Context getApplicationContext(){return this;}
   @Override public File getFilesDir(){File path=new File("/data/local/tmp/unbound-timing-files");path.mkdirs();return path;}
   @Override public File getCacheDir(){File path=new File("/data/local/tmp/unbound-timing-cache");path.mkdirs();return path;}
  };
  context.getSharedPreferences("pixelnavigator_settings",0).edit().putBoolean("game.pokemon_unbound.force_shiny_starter",false).apply();
  loopTest(context);
  Class<?> viewType=Class.forName(UnboundObjectsProbe.PKG+"UnboundTrackingView");View view=(View)viewType.getConstructor(Context.class).newInstance(context);
  ScheduledExecutorService worker=(ScheduledExecutorService)get(view,"worker");worker.shutdownNow();check(worker.awaitTermination(3,TimeUnit.SECONDS),"Tracker worker did not stop");Object client=get(view,"client");Method poll=viewType.getDeclaredMethod("poll");poll.setAccessible(true);
  try {
   if(args[2].equals("live")){
    List<Long> times=new ArrayList<>();int confirmed=0;Set<String> modes=new LinkedHashSet<>();for(int i=0;i<40;i++){long start=System.nanoTime();poll.invoke(view);times.add((System.nanoTime()-start)/1000000L);Object snapshot=call(get(view,"runtime"),"snapshot");String mode=call(snapshot,"getMode").toString();modes.add(mode);if(mode.equals("OVERWORLD") || mode.equals("BATTLE"))confirmed++;}
    Collections.sort(times);check(confirmed==40,"Live complete tracker gameplay unavailable: "+modes+"");System.out.println("READ ONLY COMPLETE POLL: "+confirmed+"/40 gameplay updates ("+modes+"); median "+times.get(20)+" ms, p95 "+times.get(37)+" ms, max "+times.get(39)+" ms. Includes fresh batched reads, party/badges, current gameplay detection and publication; overworld polls also read encounter surface, flags and live NPCs. Excludes display vsync. Shiny writes disabled in isolated preferences.");render(view,"live-");
   }else try(Replay replay=new Replay(args[2])){
    UnboundObjectsProbe.set(client,"port",replay.socket.getLocalPort());
    int save=(int)(word(replay.iram,0x5008)-0x02000000L),originalX=half(replay.ram,save),originalY=half(replay.ram,save+2);
    for(int i=0;i<8;i++){int x=originalX+i%3;replay.move(x,originalY);poll.invoke(view);Object scene=get(view,"displayedMap");check(scene!=null,"Replay map missing");Object location=call(scene,"getLocation");check(((Number)call(location,"getX")).intValue()==x,"Player movement skipped on poll "+i);}
    long before=replay.requestedBytes;poll.invoke(view);long payload=replay.requestedBytes-before;check(payload<24_000L,"Stable poll fetched unused sprite memory: "+payload);System.out.println("STABLE PAYLOAD: "+payload+" native bytes per complete route poll, excluding ASCII encoding.");
    Class<?> frame=Class.forName("com.chimeragaming.pixelnavigator.ui.UnboundMemoryFrame");Method begin=frame.getMethod("begin",Object.class),end=frame.getMethod("end"),read=client.getClass().getMethod("read",long.class,int.class);
    begin.invoke(null,client);byte[] first=(byte[])read.invoke(client,0x02024284L,1);replay.ram[0x24284]^=1;check(Arrays.equals(first,(byte[])read.invoke(client,0x02024284L,1)),"Snapshot changed within its poll");frame.getMethod("written",Object.class,long.class,byte[].class).invoke(null,client,0x02024284L,new byte[]{replay.ram[0x24284]});check(((byte[])read.invoke(client,0x02024284L,1))[0]==replay.ram[0x24284],"Write invalidation returned stale party data");end.invoke(null);
    replay.ram[0x24284]^=1;check(((byte[])read.invoke(client,0x02024284L,1))[0]==replay.ram[0x24284],"Ended frame retained cached data");
    begin.invoke(null,client);Object other=client.getClass().getConstructor(int.class,Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace")).newInstance(replay.socket.getLocalPort(),Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace").getField("SYSTEM_MEMORY").get(null));replay.ram[0x24284]^=1;check(((byte[])read.invoke(other,0x02024284L,1))[0]==replay.ram[0x24284],"Snapshot leaked to another client");call(other,"close");end.invoke(null);replay.ram[0x24284]^=1;
    replay.dropOam=true;begin.invoke(null,client);check(Arrays.equals((byte[])read.invoke(client,0x07000000L,1024),replay.oam),"Missing batch reply returned stale OAM");end.invoke(null);
    long graphic=0x06010100L;begin.invoke(null,client);byte[] graphicBytes=(byte[])read.invoke(client,graphic,128);end.invoke(null);replay.vram[0x10100]^=1;begin.invoke(null,client);check(((byte[])read.invoke(client,graphic,128))[0]==replay.vram[0x10100],"Prefetched sprite retained old pixels");end.invoke(null);replay.vram[0x10100]^=1;
    begin.invoke(null,client);read.invoke(client,0x02024284L,1);end.invoke(null);before=replay.requestedBytes;begin.invoke(null,client);check(replay.requestedBytes-before<16_000L,"Unused graphics stayed in prefetch plan");end.invoke(null);
    Object runtime=get(view,"runtime"),battleReader=get(view,"battleDexReader"),layout=get(battleReader,"layout");byte[] savedRam=replay.ram.clone(),savedOam=replay.oam.clone();
    Object active=call(layout,"getActiveStateAddress");if(active!=null)UnboundObjectsProbe.half(replay.ram,((Number)active).intValue()-0x02000000,((Number)call(layout,"getActiveStateValue")).intValue());
    Object substate=call(layout,"getBattleSubstateAddress");if(substate!=null){int value=0;int[] excluded=(int[])call(layout,"getExcludedBattleSubstates");for(int item:excluded)if(item==value)value++;UnboundObjectsProbe.half(replay.ram,((Number)substate).intValue()-0x02000000,value);}
    Object count=call(layout,"getBattlersCountAddress");if(count!=null)replay.ram[((Number)count).intValue()-0x02000000]=2;
    int mons=((Number)call(layout,"getBattleMonsAddress")).intValue()-0x02000000,size=((Number)call(layout,"getBattleMonSize")).intValue(),mon=mons+size;Arrays.fill(replay.ram,mons,mons+4*size,(byte)0);
    UnboundObjectsProbe.half(replay.ram,mon+((Number)call(layout,"getSpeciesOffset")).intValue(),496);UnboundObjectsProbe.half(replay.ram,mon+((Number)call(layout,"getMaxHpOffset")).intValue(),30);replay.ram[mon+((Number)call(layout,"getLevelOffset")).intValue()]=10;
    replay.ram[mon+((Number)call(layout,"getType1Offset")).intValue()]=16;replay.ram[mon+((Number)call(layout,"getType2Offset")).intValue()]=4;
    check(!((List<?>)call(battleReader,"read")).isEmpty(),"Copied battle layout rejected valid opponent");byte[] battleRam=replay.ram.clone();
    for(int i=0;i<128;i++)UnboundObjectsProbe.half(replay.oam,i*8,0x200);UnboundObjectsProbe.half(replay.oam,8,30);UnboundObjectsProbe.half(replay.oam,10,0xc000|150);
    UnboundObjectsProbe.set(view,"pollNumber",3L);poll.invoke(view);check(call(call(runtime,"snapshot"),"getMode").toString().equals("BATTLE"),"Real opponent sprite did not enter Battle Dex");
    UnboundObjectsProbe.half(replay.oam,8,0x200);
    for(int i=0;i<12;i++){poll.invoke(view);check(call(call(runtime,"snapshot"),"getMode").toString().equals("BATTLE"),"Move animation switched Battle Dex to map on poll "+i);}
    Arrays.fill(replay.ram,mons,mons+4*size,(byte)0);for(int i=0;i<4;i++){poll.invoke(view);check(call(call(runtime,"snapshot"),"getMode").toString().equals("BATTLE"),"Temporary missing opponent data cleared battle");}
    System.arraycopy(battleRam,0,replay.ram,0,battleRam.length);System.arraycopy(savedOam,0,replay.oam,0,savedOam.length);poll.invoke(view);check(call(call(runtime,"snapshot"),"getMode").toString().equals("OVERWORLD"),"Confirmed field player did not end battle on next poll");
    for(int i=0;i<128;i++){UnboundObjectsProbe.half(replay.oam,i*8,0xa0);UnboundObjectsProbe.half(replay.oam,i*8+2,0x130);UnboundObjectsProbe.half(replay.oam,i*8+4,0xc00);}
    for(int i=0;i<8;i++){poll.invoke(view);check(!call(call(runtime,"snapshot"),"getMode").toString().equals("BATTLE"),"Trainer Card incorrectly entered battle with retained opponent data");}
    System.arraycopy(savedRam,0,replay.ram,0,savedRam.length);System.arraycopy(savedOam,0,replay.oam,0,savedOam.length);poll.invoke(view);
    render(view, "");
    System.out.println("PASS: complete tracker publishes player movement on all eight consecutive polls; fresh snapshots, write invalidation, client isolation, missing-reply fallback, reduced payload, fresh sprite pages, visible-only display pacing, battle animation retention, immediate battle exit, menu isolation and both Thor renders. Copied-memory replay only.");
   }
  }finally{call(client,"close");}
 }
}
