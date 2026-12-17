import android.content.Context;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.games.metroidfusion.*;
import org.json.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/** Native captures and copied-state tests. Never writes to emulator memory. */
public class FusionProbe {
 public static final class ReplayClient {
  final byte[] ram,iram,graphics,palette,header;
  boolean disconnected;
  ReplayClient(String capture)throws Exception {
   ram=bytes(capture+"-ram.bin");iram=bytes(capture+"-iram.bin");graphics=bytes(capture+"-vram.bin");palette=bytes(capture+"-pal.bin");header=bytes("header.bin");
  }
  static byte[] bytes(String name)throws Exception{return Files.readAllBytes(Paths.get("/data/local/tmp/fusion-"+name));}
  public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
   Map<Long,byte[]> values=new HashMap<>();if(disconnected)return values;
   for(Object pair:requests){long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
    byte[] base;long start;
    if(address==0x080000a0L){base=header;start=address;}
    else if(address>=0x06010000L){base=graphics;start=0x06010000L;}
    else if(address>=0x05000000L){base=palette;start=0x05000000L;}
    else if(address>=0x03000000L){base=iram;start=0x03000000L;}
    else{base=ram;start=0x02000000L;}
    int offset=(int)(address-start);Legacy1Probe.check(offset>=0 && offset+length<=base.length,"Out-of-capture read");values.put(address,Arrays.copyOfRange(base,offset,offset+length));
   }return values;
  }
 }
 static void half(byte[] bytes,int at,int value){bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>8);}
 static FusionSprites.Drawing hero(List<FusionSprites.Drawing> drawings){for(FusionSprites.Drawing d:drawings)if(d.player)return d;throw new AssertionError("Samus missing");}
 static FusionSprites.Drawing enemy(List<FusionSprites.Drawing> drawings){for(FusionSprites.Drawing d:drawings)if(d.hp>0)return d;throw new AssertionError("Enemy missing");}
 static void save(Bitmap image,String name)throws Exception {try(FileOutputStream out=new FileOutputStream("/data/local/tmp/fusion-"+name+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}}
 static JSONObject catalog()throws Exception{return new JSONObject(new String(Files.readAllBytes(Paths.get("/data/local/tmp/fusion-catalog.json")),"UTF-8"));}
 static Object update(FusionEntities.Snapshot state,Bitmap map,List<FusionSprites.Drawing> drawings,List<?> items)throws Exception {
  Constructor<?> c=Class.forName(MetroidFusionTrackingView.class.getName()+"$Update").getDeclaredConstructors()[0];c.setAccessible(true);return c.newInstance(state,map,drawings,items);
 }
 public static void main(String[] args)throws Exception {
  Context context=Legacy1Probe.context();JSONObject catalog=catalog();FusionSprites sprites=new FusionSprites(catalog);
  Legacy1Probe.check(catalog.getJSONObject("frames").length()>=4930 && catalog.getJSONObject("frames").has(Long.toString(0x08289c8cL)),"Original frame/cannon catalog incomplete");
  Iterator<String> keys=catalog.getJSONObject("animations").keys();int references=0;
  while(keys.hasNext()){JSONArray frames=catalog.getJSONObject("animations").getJSONArray(keys.next());for(int i=0;i<frames.length();i++){Legacy1Probe.check(catalog.getJSONObject("frames").has(Long.toString(frames.getLong(i))),"Animation references missing native frame");references++;}}
  ReplayClient replay=new ReplayClient("enemy");FusionEntities reader=new FusionEntities(replay);FusionEntities.Snapshot captured=reader.read();Legacy1Probe.check(captured!=null && captured.room==71,"Native enemy room rejected");
  List<FusionSprites.Drawing> draws=sprites.compose(captured);FusionSprites.Drawing samus=hero(draws),hornoad=enemy(draws);
  Legacy1Probe.check(hornoad.name.equals("Quarantine Bay Hornoad") && hornoad.hp==4 && hornoad.maxHp==4,"Native Hornoad HP/identity wrong");
  Legacy1Probe.near(hornoad.x,227.25f,"Enemy X incorrect");Legacy1Probe.near(hornoad.y,133f,"Enemy Y incorrect");
  Legacy1Probe.check(samus.image.getWidth()>8 && samus.image.getHeight()>20,"Samus body/arm missing");save(samus.image,"samus");save(hornoad.image,"hornoad");
  Arrays.fill(replay.graphics,(byte)0);Legacy1Probe.check(hero(sprites.compose(reader.read())).image.sameAs(samus.image),"Samus pose still depends on later VRAM frame");
  System.arraycopy(ReplayClient.bytes("enemy-vram.bin"),0,replay.graphics,0,replay.graphics.length);
  int at=0x140+2*56;
  half(replay.iram,at+0x14,2);FusionEntities.Snapshot injured=reader.read();Legacy1Probe.check(enemy(sprites.compose(injured)).hp==2,"Native damage not reflected");
  half(replay.iram,at+0x14,0);for(FusionSprites.Drawing d:sprites.compose(reader.read()))Legacy1Probe.check(d.hp==0,"Dead enemy retains health bar");
  half(replay.iram,at,0);Legacy1Probe.check(sprites.compose(reader.read()).size()==1,"Despawned enemy sprite remains");
  half(replay.iram,at,0x43);half(replay.iram,at+0x14,4);
  half(replay.iram,at,3);FusionSprites.Drawing normal=enemy(sprites.compose(reader.read()));half(replay.iram,at,0x43);
  Legacy1Probe.check(!normal.image.sameAs(hornoad.image),"Enemy facing did not change");
  long[] animation=new long[catalog.getJSONObject("animations").getJSONArray(Long.toString(captured.actors.get(captured.actors.size()-1).table)).length()];
  for(int n=0;n<animation.length;n++){half(replay.iram,at+0x16,n);enemy(sprites.compose(reader.read()));}half(replay.iram,at+0x16,0);
  Legacy1Probe.word(replay.iram,0x129c,0x082bcca6);Legacy1Probe.word(replay.iram,0x12c4,0x0828a0ac);FusionSprites.Drawing facing=hero(sprites.compose(reader.read()));Legacy1Probe.check(!samus.image.sameAs(facing.image),"Samus native facing retained stale frame");
  Legacy1Probe.word(replay.iram,0x129c,(int)captured.body);Legacy1Probe.word(replay.iram,0x12c4,(int)captured.arm);
  half(replay.iram,0xbde,0);Legacy1Probe.check(reader.read()==null,"Title state accepted");half(replay.iram,0xbde,1);
  replay.iram[0xb84]=1;Legacy1Probe.check(reader.read()==null,"Pause interpreted as live");replay.iram[0xb84]=0;
  replay.header[12]='X';Legacy1Probe.check(reader.read()==null,"Wrong ROM accepted");replay.header[12]='A';replay.disconnected=true;Legacy1Probe.check(reader.read()==null,"Disconnected reads accepted");replay.disconnected=false;
  System.out.println("Original catalog: "+catalog.getJSONObject("frames").length()+" frames, "+references+" animation references; captured Samus and Hornoad, native 4/4 to 2/4 to dead/despawn, both facings and all Hornoad frames passed");
  MetroidFusionTrackingView view=new MetroidFusionTrackingView(context);Class<?> updateClass=Class.forName(view.getClass().getName()+"$Update");Method apply=view.getClass().getDeclaredMethod("apply",updateClass);apply.setAccessible(true);
  Method itemMethod=view.getClass().getDeclaredMethod("items",FusionEntities.Snapshot.class);itemMethod.setAccessible(true);
  List<?> items=(List<?>)itemMethod.invoke(null,captured);int offset=(int)(FusionEntities.word(replay.iram,0x9c)-0x02000000L);
  int original=FusionEntities.half(replay.ram,offset);for(int tile:new int[]{0x62,0x63,0x64,0x65,0x66,0x67,0x68,0x69,0x6a,0x801c,0x801d,0x801e}){half(replay.ram,offset,tile);Legacy1Probe.check(((List<?>)itemMethod.invoke(null,reader.read())).size()==items.size()+1,"Tank missing: "+Integer.toHexString(tile));}half(replay.ram,offset,original);
  Bitmap map=BitmapFactory.decodeFile("/data/local/tmp/fusion-map.png");Legacy1Probe.check(map!=null && map.getWidth()==captured.width && map.getHeight()==captured.height,"Room pixels do not share native sprite coordinates");
  int tanksAt=0x37200;byte[] savedTanks=Arrays.copyOfRange(replay.ram,tanksAt,tanksAt+512);Arrays.fill(replay.ram,tanksAt,tanksAt+512,(byte)255);
  String emptySignature=FusionRooms.signature(reader.read());
  replay.ram[tanksAt]=(byte)captured.room;replay.ram[tanksAt+1]=0;replay.ram[tanksAt+2]=2;replay.ram[tanksAt+3]=3;
  FusionEntities.Snapshot collected=reader.read();Legacy1Probe.check(collected.collected.size()==1 && !FusionRooms.signature(collected).equals(emptySignature),"Persistent tank collection was not detected");
  replay.ram[tanksAt+4]=(byte)(captured.room-1);replay.ram[tanksAt+5]=1;replay.ram[tanksAt+6]=4;replay.ram[tanksAt+7]=5;
  Legacy1Probe.check(reader.read().collected.size()==1,"Collection from another room patched this room");
  Bitmap cleared=Bitmap.createBitmap(map.getWidth(),map.getHeight(),Bitmap.Config.ARGB_8888);cleared.eraseColor(Color.MAGENTA);
  Method patch=FusionRooms.class.getDeclaredMethod("patch",Bitmap.class,Bitmap.class,List.class);patch.setAccessible(true);
  Bitmap patched=(Bitmap)patch.invoke(null,map,cleared,collected.collected);
  for(int y=0;y<map.getHeight();y++)for(int x=0;x<map.getWidth();x++)Legacy1Probe.check(patched.getPixel(x,y)==(x>=32 && x<48 && y>=48 && y<64?Color.MAGENTA:map.getPixel(x,y)),"Collection altered unrelated room pixels");
  Legacy1Probe.check(sprites.backgroundPalette(captured.area,captured.room).length==512 && catalog.getJSONObject("roomPalettes").length()==382,"Original room palettes incomplete");
  System.arraycopy(savedTanks,0,replay.ram,tanksAt,512);
  System.out.println("Persistent collected tank records, room isolation, all 382 fixed palettes and exact pixel preservation outside collected cells passed");
  Object registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry").getField("INSTANCE").get(null);Object profile=registry.getClass().getMethod("find",String.class).invoke(registry,"metroid_fusion");
  Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
  for(int width:new int[]{1240,1920}) {
   Legacy1Probe.set(view,"zoom",1f);apply.invoke(view,update(captured,map,draws,items));hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);apply.invoke(view,update(captured,map,draws,items));
   Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(rendered));save(rendered,Integer.toString(width));
   Legacy1Probe.set(view,"zoom",4f);apply.invoke(view,update(captured,map,draws,items));CastlevaniaPanProbe.drag(view,view.getWidth()/2f,view.getHeight()/2f);Legacy1Probe.check(!(Boolean)Legacy1Probe.get(view,"following"),"Dragging does not suspend follow");float pan=(Float)Legacy1Probe.get(view,"panX");
   for(int n=0;n<20;n++)apply.invoke(view,update(captured,map,draws,items));Legacy1Probe.near(pan,(Float)Legacy1Probe.get(view,"panX"),"Stationary sprite animation recenters map");
   half(replay.iram,0x125a,FusionEntities.half(replay.iram,0x125a)+4);FusionEntities.Snapshot moved=reader.read();apply.invoke(view,update(moved,map,sprites.compose(moved),items));Legacy1Probe.check((Boolean)Legacy1Probe.get(view,"following"),"Player movement does not resume follow");half(replay.iram,0x125a,FusionEntities.half(replay.iram,0x125a)-4);
   apply.invoke(view,update(captured,map,draws,items));System.out.println(width+"x1080: original room/Samus/enemy render, live item classification, drag and movement-follow passed");
   Method bounds=view.getClass().getDeclaredMethod("healthBounds",FusionSprites.Drawing.class);bounds.setAccessible(true);float barWidth=0;
   for(float zoom:new float[]{1,4}) {
    Legacy1Probe.set(view,"zoom",zoom);List<FusionSprites.Drawing> hurt=sprites.compose(injured);FusionSprites.Drawing target=enemy(hurt);apply.invoke(view,update(injured,map,hurt,items));
    RectF bar=(RectF)bounds.invoke(view,target);if(barWidth==0)barWidth=bar.width();else Legacy1Probe.near(barWidth,bar.width(),"Health bar changes screen size on zoom");
    Legacy1Probe.set(view,"panX",(Float)Legacy1Probe.get(view,"panX")+view.getWidth()/2f-bar.centerX());Legacy1Probe.set(view,"panY",(Float)Legacy1Probe.get(view,"panY")+view.getHeight()/2f-bar.centerY());bar=(RectF)bounds.invoke(view,target);
    Bitmap content=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(content));
    Legacy1Probe.check(content.getPixel((int)(bar.left+bar.width()*.25f),(int)bar.centerY())==Color.rgb(245,75,54),"2/4 HP fill is absent");
    Legacy1Probe.check(content.getPixel((int)(bar.left+bar.width()*.75f),(int)bar.centerY())==Color.rgb(75,28,30),"2/4 HP ratio is incorrect");
   }
   System.out.println(width+"x1080: injured native health fill and fixed-size bar at both zoom levels passed");
  }
  if(Files.exists(Paths.get("/data/local/tmp/fusion-shot-iram.bin"))) {
   ReplayClient shotReplay=new ReplayClient("shot");FusionEntities shotReader=new FusionEntities(shotReplay);FusionEntities.Snapshot shot=shotReader.read();Legacy1Probe.check(shot!=null,"Captured blaster state rejected");
   List<FusionSprites.Drawing> shotDrawings=sprites.compose(shot);FusionSprites.Drawing shotImage=null;for(FusionSprites.Drawing d:shotDrawings)if(d.name.equals("Projectile"))shotImage=d;
   Legacy1Probe.check(shotImage!=null && shotImage.hp==0 && !shotImage.item,"Live shot is missing or receives enemy/item indicators");save(shotImage.image,"projectile");save(hero(shotDrawings).image,"shooting-samus");
   int projectileAt=-1;for(int slot=0;slot<16;slot++)if((shotReplay.iram[0x960+slot*32]&5)==1){projectileAt=0x960+slot*32;break;}Legacy1Probe.check(projectileAt>=0,"Captured shot slot missing");
   int flags=shotReplay.iram[projectileAt]&255;byte[] record=Arrays.copyOfRange(shotReplay.iram,projectileAt,projectileAt+32);
   long[] tables={0x0858d7acL,0x0858d7acL,0x0858d7dcL,0x0858d7dcL,0x0858d7c4L,0x0858d7c4L,0x0858d7c4L,0x0858d7c4L};
   int[] flips={0,64,0,32,0,64,32,96};String[] names={"left","right","up","down","up-left","up-right","down-left","down-right"};
   for(int n=0;n<8;n++) {
    Legacy1Probe.word(shotReplay.iram,projectileAt+4,(int)tables[n]);shotReplay.iram[projectileAt]=(byte)(3|flips[n]);half(shotReplay.iram,projectileAt+12,0);
    boolean present=false;for(FusionSprites.Drawing d:sprites.compose(shotReader.read()))if(d.name.equals("Projectile")){present=true;save(d.image,"shot-"+names[n]);}Legacy1Probe.check(present,"Native shot direction missing: "+names[n]);
   }
   System.arraycopy(record,0,shotReplay.iram,projectileAt,32);
   for(int width:new int[]{1240,1920}) {
    Legacy1Probe.set(view,"zoom",1f);apply.invoke(view,update(shot,map,shotDrawings,(List<?>)itemMethod.invoke(null,shot)));
    hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);apply.invoke(view,update(shot,map,shotDrawings,(List<?>)itemMethod.invoke(null,shot)));
    Bitmap shotRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(shotRender));save(shotRender,"shooting-"+width);
   }
   shotReplay.iram[projectileAt]=0;for(FusionSprites.Drawing d:sprites.compose(shotReader.read()))Legacy1Probe.check(!d.name.equals("Projectile"),"Expired blaster shot remains visible");
   int particleAt=0x7f8;shotReplay.iram[particleAt]=3;shotReplay.iram[particleAt+2]=3;half(shotReplay.iram,particleAt+6,0);half(shotReplay.iram,particleAt+8,280);half(shotReplay.iram,particleAt+10,1200);
   boolean impact=false;for(FusionSprites.Drawing d:sprites.compose(shotReader.read()))if(d.name.equals("Particle"))impact=true;Legacy1Probe.check(impact,"Original beam impact animation missing");
   System.out.println("Captured live shot, original eight-direction projectile frames, native shot removal, original beam impact and both-screen shooting renders passed; Samus pixels stay coherent with copied stale VRAM");
  }
  Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();FusionEntities live=new FusionEntities(client);long[] times=new long[80];int successes=0;Set<Long> poses=new HashSet<>();
  for(int i=0;i<times.length;i++){long start=android.os.SystemClock.uptimeMillis();FusionEntities.Snapshot s=live.read();times[i]=android.os.SystemClock.uptimeMillis()-start;if(s!=null){successes++;boolean player=false;for(FusionSprites.Drawing d:sprites.compose(s))if(d.player)player=true;if(!player)System.out.println("Hidden native body="+Long.toHexString(s.body)+" arm="+Long.toHexString(s.arm)+" pose="+s.pose+" tile0="+s.graphics[0]);poses.add(s.body);}}
  Arrays.sort(times);System.out.println("Live reads: "+successes+"/80; median="+times[40]+"ms, p95="+times[75]+"ms, max="+times[79]+"ms; Samus frames="+poses.size());
  if(args.length>0 && args[0].equals("live-room")) {
   Class<?> clientClass=client.getClass();Object nativeReader=Class.forName("com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionMemoryReader").getConstructor(clientClass).newInstance(client);
   Object room=nativeReader.getClass().getMethod("read").invoke(nativeReader);Legacy1Probe.check(room!=null,"Native room unavailable");
   Context rendererContext=new android.content.ContextWrapper(context){@Override public Context getApplicationContext(){return this;}};
   FusionEntities.Snapshot snapshot=live.read();Legacy1Probe.check(snapshot!=null,"Live sprite snapshot unavailable");
   FusionRooms rooms=new FusionRooms(rendererContext,client);long start=android.os.SystemClock.uptimeMillis();Bitmap nativeMap=rooms.render(room,snapshot,sprites);
   Legacy1Probe.check(nativeMap!=null,"Stable room render failed");save(nativeMap,"live-room");
   Bitmap baseline;try(InputStream in=context.getAssets().open("games/metroid_fusion/rooms/"+snapshot.area+"_"+snapshot.room+".png")){baseline=BitmapFactory.decodeStream(in);}
   for(int y=0;y<baseline.getHeight();y++)for(int x=0;x<baseline.getWidth();x++) {
    boolean tank=false;for(FusionEntities.Tank t:snapshot.collected)if(x/16==t.x && y/16==t.y)tank=true;
    if(!tank)Legacy1Probe.check(nativeMap.getPixel(x,y)==baseline.getPixel(x,y),"Live lighting changed original room colors");
   }
   System.out.println("Stable original room "+snapshot.area+":"+snapshot.room+" "+nativeMap.getWidth()+"x"+nativeMap.getHeight()+" in "+(android.os.SystemClock.uptimeMillis()-start)+"ms; all pixels outside "+snapshot.collected.size()+" collected tank cells match original artwork");
   List<FusionEntities.Tank> actual=snapshot.collected;Legacy1Probe.set(snapshot,"collected",collected.collected);
   Bitmap nativePatch=rooms.render(room,snapshot,sprites);Legacy1Probe.check(nativePatch!=null,"Fixed-palette native collection patch failed");
   for(int y=0;y<baseline.getHeight();y++)for(int x=0;x<baseline.getWidth();x++)if(x<32 || x>=48 || y<48 || y>=64)
       Legacy1Probe.check(nativePatch.getPixel(x,y)==baseline.getPixel(x,y),"Native collection patch changed unrelated colors");
   Legacy1Probe.set(snapshot,"collected",actual);
   System.out.println("Read-only copied collection state exercised fixed-palette native patch without changing unrelated room pixels");
  }
  client.getClass().getMethod("close").invoke(client);
 }
}
