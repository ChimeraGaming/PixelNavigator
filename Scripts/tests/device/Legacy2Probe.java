import android.content.Context;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import com.chimeragaming.pixelnavigator.games.legacy2.*;
import org.json.*;
import java.lang.reflect.*;
import java.io.*;
import java.util.*;

public class Legacy2Probe {
 public static final class ReplayClient {
  final byte[] ram,iram,header,objects,doorRecords,sine,enemyDefinitions; long cursor; boolean broken,missingGraphics,missingHealth;int batches;
  ReplayClient()throws Exception {this("latest");}
  ReplayClient(String capture)throws Exception {
   ram=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log2-"+capture+"-ram.bin"));
   iram=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log2-"+capture+"-iram.bin"));
   header=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log2-header.bin"));
   java.nio.file.Path objectFile=java.nio.file.Paths.get("/data/local/tmp/log2-"+capture+"-obj.bin");objects=java.nio.file.Files.exists(objectFile)?java.nio.file.Files.readAllBytes(objectFile):new byte[0];
   doorRecords=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log2-door-records.bin"));
   sine=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log2-sine.bin"));
   enemyDefinitions=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log2-enemy-definitions.bin"));
  }
  public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
   batches++;
   Map<Long,byte[]> result=new HashMap<>();
   for(Object pair:requests){long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
    byte[] data;
    if(address==0x080000a0L)data=header.clone();
    else if(address>=0x06010000L && address+length<=0x06018000L)data=Arrays.copyOfRange(objects,(int)(address-0x06010000L),(int)(address-0x06010000L)+length);
    else if(address==0x087fd104L)data=sine.clone();
    else if(address>=0x083ee000L && address+length<=0x083ee040L)data=Arrays.copyOfRange(doorRecords,(int)(address-0x083ee000L),(int)(address-0x083ee000L)+length);
    else if(address>=0x086d5000L && address+length<=0x086d8000L)data=Arrays.copyOfRange(enemyDefinitions,(int)(address-0x086d5000L),(int)(address-0x086d5000L)+length);
    else {byte[] base=address>=0x03000000L?iram:ram;int at=(int)(address-(address>=0x03000000L?0x03000000L:0x02000000L));data=Arrays.copyOfRange(base,at,at+length);
     long slot=0x0300132cL-address;if(slot>=0 && slot+4<=length)for(int n=0;n<4;n++)data[(int)slot+n]=(byte)(cursor>>(8*n));
    }
    if(!broken && !(missingGraphics && address>=0x06010000L && address<0x06018000L)
       && !(missingHealth && address>=0x086d5000L && address<0x086d8000L))result.put(address,data);
   }
   cursor=cursor==0x0203bd04L?0x0203bb5cL:0x0203bd04L;
   return result;
  }
 }
 static Object get(Object object,String name)throws Exception { Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object); }
 static void set(Object object,String name,Object value)throws Exception { Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);f.set(object,value); }
 static void check(boolean value,String text){if(!value)throw new AssertionError(text);}
 static void near(float a,float b,String text){check(Math.abs(a-b)<.02f,text+": "+a+" != "+b);}
 static void word(byte[] memory,int offset,int value){for(int n=0;n<4;n++)memory[offset+n]=(byte)(value>>(n*8));}
 static Legacy2State.Actor enemy(Legacy2State.Snapshot snapshot){for(Legacy2State.Actor actor:snapshot.actors)if(actor.pointer==0x0203bc3cL)return actor;throw new AssertionError("Enemy missing");}
 static Bitmap image(Context context,String file)throws Exception {try(InputStream input=context.getAssets().open("games/dragon_ball_z_legacy_of_goku_ii/"+file)){Bitmap image=BitmapFactory.decodeStream(input);check(image!=null,"Artwork missing");return image;}}
 static Legacy2State.Snapshot moved(Legacy2State.Snapshot snapshot,float dx,float dy)throws Exception {
  Constructor<?> actor=Legacy2State.Actor.class.getDeclaredConstructor(long.class,long.class,float.class,float.class,boolean.class);actor.setAccessible(true);
  Legacy2State.Actor hero=(Legacy2State.Actor)actor.newInstance(snapshot.player.pointer,snapshot.player.frame,snapshot.player.x+dx,snapshot.player.y+dy,true);
  Constructor<?> state=Legacy2State.Snapshot.class.getDeclaredConstructors()[0];state.setAccessible(true);
  return (Legacy2State.Snapshot)state.newInstance(snapshot.map,hero,Collections.singletonList(hero));
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  Context context=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
  Field opPackage=context.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(context,"com.android.shell");
  android.app.Application app=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(app,context);
  Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,app);Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
  context.setTheme(context.getApplicationInfo().theme);
  context=new ContextThemeWrapper(context,context.getApplicationInfo().theme){@Override public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}};
  ReplayClient replay=new ReplayClient();Legacy2State replayReader=new Legacy2State(replay);
  for(int n=0;n<100;n++){Legacy2State.Snapshot state=replayReader.read();check(state!=null && state.player.pointer==0x0203bb5cL,"Actor cursor stole player identity");check(state.player.frame==0x08380250L,"Wrong native player frame");}
  replay.broken=true;check(replayReader.read()==null,"Partial/disconnected memory was accepted");replay.broken=false;
  replay.header[12]='X';check(replayReader.read()==null,"Wrong ROM was accepted");replay.header[12]='A';
  System.out.println("100 alternating NPC/player update cursors preserve controlled player; partial reads and wrong ROM rejected");
  Legacy2State.Snapshot intact=new Legacy2State(new ReplayClient("intact")).read();
  Legacy2State.Snapshot destroyed=new Legacy2State(new ReplayClient("broken")).read();
  check(intact!=null && destroyed!=null,"Rock captures failed to decode");
  int before=0,after=0,players=0;boolean distant=false;
  for(Legacy2State.Actor actor:intact.actors){
   if(actor.player)players++;
   if(actor.frame==0x086add28L){before++;near(actor.x,155,"Rock X");near(actor.y,520,"Rock Y");}
   if(actor.frame==0x086add40L){before++;near(actor.x,197,"Second rock X");near(actor.y,392,"Second rock Y");}
   if(actor.frame==0x086add58L){before++;distant=true;near(actor.x,117,"Distant rock X");near(actor.y,258,"Distant rock Y");}
  }
  for(Legacy2State.Actor actor:destroyed.actors){check(actor.frame!=0x086add28L,"Destroyed rock remains visible");if(actor.frame==0x086add40L || actor.frame==0x086add58L)after++;}
  check(before==3 && after==2 && distant && players==1,"Rock lifetime, distant coverage or player identity failed");
  System.out.println("Captured intact/broken states: three native rocks become two; destroyed rock removed, distant rock retained, one controlled player");
  Legacy2State.Snapshot house=new Legacy2State(new ReplayClient("house")).read();boolean chair=false;
  check(house!=null,"Story room capture failed");
  for(Legacy2State.Actor actor:house.actors)if(actor.frame==0x0868c774L){chair=true;near(actor.x,120,"Chair X");near(actor.y,88,"Chair Y");check(!actor.player,"Chair received player identity");}
  check(chair,"Direct map-object chair is missing");System.out.println("Story room: native chair record and placement decoded independently of the player");
  for(String capture:new String[]{"chest","openchest"}) {
   Legacy2State.Snapshot chest=new Legacy2State(new ReplayClient(capture)).read();
   check(chest!=null,"Chest capture failed");int visible=0;boolean open=capture.equals("openchest");
   for(Legacy2State.Actor actor:chest.actors)if(actor.frame==0x08698a48L || actor.frame==0x08698a60L){
    visible++;check(actor.frame==(open?0x08698a48L:0x08698a60L),"Hidden chest state remains visible");
    near(actor.x,184,"Chest X");near(actor.y,open?144:160,"Chest Y");check(!actor.player,"Chest received player pulse");
   }
   check(visible==1,"Chest must show exactly one native state");
  }
  System.out.println("Captured chest states: closed lid switches to open base, hidden state omitted, placement and player pulse preserved");
  Legacy2State.Snapshot book=new Legacy2State(new ReplayClient("book")).read();
  Legacy2State.Snapshot collected=new Legacy2State(new ReplayClient("collectedbook")).read();
  check(book!=null && collected!=null,"Book captures failed");int books=0;
  for(Legacy2State.Actor actor:book.actors)if(actor.frame==0x086ae644L){books++;near(actor.x,168,"Book X");near(actor.y,240,"Book Y");check(!actor.player,"Book received player pulse");}
  check(books==1,"Visible book pickup missing or duplicated");
  for(Legacy2State.Actor actor:collected.actors)check(actor.frame!=0x086ae644L,"Collected book remains visible");
  System.out.println("Captured book pickup: native image and world placement retained, collection removes the item, player identity preserved");
  ReplayClient doorReplay=new ReplayClient("leveldoor");Legacy2State doorReader=new Legacy2State(doorReplay);
  Legacy2State.Snapshot doors=doorReader.read(),opened=new Legacy2State(new ReplayClient("openleveldoor")).read();
  check(doors!=null && opened!=null,"Level door captures failed");int closedLabels=0,openLabels=0;boolean distantDoor=false;
  int timer=Legacy2State.integer(doorReplay.iram,0xe20)&255,bob=Legacy2State.integer(doorReplay.sine,timer*4)>>14;
  for(Legacy2State.Actor actor:doors.actors)if(actor.graphics!=null){
   closedLabels++;check(actor.graphics.length==512 && !actor.player,"Door graphics or pulse identity incorrect");near(actor.x,344,"Door number X");
   if(actor.frame==0x083ee00cL){near(actor.y,284+bob,"Level 1 bobbing position");near(actor.depth,311,"Level 1 draw depth");}
   else {check(actor.frame==0x083ee014L,"Unexpected door record");near(actor.y,100+bob,"Level 2 bobbing position");distantDoor=true;}
  }
  for(Legacy2State.Actor actor:opened.actors){check(actor.frame!=0x0869c774L && actor.frame!=0x083ee00cL,"Opened barrier or its number remains visible");if(actor.graphics!=null){openLabels++;check(actor.frame==0x083ee014L,"Wrong surviving door");}}
  check(closedLabels==2 && openLabels==1 && distantDoor,"Door lifetime or off-screen coverage failed");
  int priorBatches=doorReplay.batches;check(doorReader.read()!=null,"Cached original door resources failed");
  check(doorReplay.batches-priorBatches==2,"Steady door reads retain an unnecessary third round trip");
  doorReplay.objects[944*32]=(byte)6;Legacy2State.Snapshot refreshed=doorReader.read();boolean fresh=false;
  for(Legacy2State.Actor actor:refreshed.actors)if(actor.frame==0x083ee00cL)fresh=actor.graphics[0]==6;
  check(fresh,"Prefetched door graphics stayed stale");
  doorReplay.missingGraphics=true;check(doorReader.read()==null,"Missing door textures were accepted");doorReplay.missingGraphics=false;
  ReplayClient openReplay=new ReplayClient("openleveldoor");System.arraycopy(openReplay.ram,0,doorReplay.ram,0,doorReplay.ram.length);System.arraycopy(openReplay.iram,0,doorReplay.iram,0,doorReplay.iram.length);System.arraycopy(openReplay.objects,0,doorReplay.objects,0,doorReplay.objects.length);
  Legacy2State.Snapshot transition=doorReader.read();check(transition!=null,"Prefetched door opening transition failed");
  for(Legacy2State.Actor actor:transition.actors)check(actor.frame!=0x083ee00cL && actor.frame!=0x0869c774L,"Prefetched old door reappeared after opening");
  doorReplay.broken=true;check(doorReader.read()==null,"Incomplete door read was accepted");
  System.out.println("Native level doors: both numbers including distant door retained, original bobbing/depth read, opened barrier and number removed, partial reads rejected");
  ReplayClient healthReplay=new ReplayClient("enemyhp");Legacy2State healthReader=new Legacy2State(healthReplay);
  Legacy2State.Snapshot enemyState=healthReader.read();check(enemyState!=null,"Enemy capture rejected");
  check(enemy(enemyState).hp==59 && enemy(enemyState).maxHp==130,"Native current/max HP incorrect");
  for(Legacy2State.Actor actor:enemyState.actors)if(actor.pointer!=0x0203bc3cL)check(actor.hp==-1 && actor.maxHp==0,"Health leaked to player/scenery/native HUD");
  int priorHealthBatches=healthReplay.batches;check(healthReader.read()!=null && healthReplay.batches-priorHealthBatches==2,"Cached enemy definition added a steady read round trip");
  word(healthReplay.ram,0x3bc3c+0x188,130);check(enemy(healthReader.read()).hp==130,"Healing stayed stale");
  word(healthReplay.ram,0x3bc3c+0x188,13);check(enemy(healthReader.read()).hp==13,"Damage stayed stale");
  word(healthReplay.ram,0x3bc3c+0x188,0);Legacy2State.Snapshot deadEnemy=healthReader.read();check(enemy(deadEnemy).hp==0,"Death HP stayed stale");
  word(healthReplay.ram,0x3bc3c+0x180,0x086d5acc);word(healthReplay.ram,0x3bc3c+0x188,6400);
  Legacy2State.Snapshot largeEnemy=healthReader.read();check(largeEnemy!=null && enemy(largeEnemy).maxHp==6400,"Large native health definition rejected");
  word(healthReplay.ram,0x3bc3c,0x080255cc);Legacy2State.Snapshot friendly=healthReader.read();check(friendly!=null && enemy(friendly).hp==-1,"Friendly NPC inherited enemy HP");
  ReplayClient missingHealth=new ReplayClient("enemyhp");missingHealth.missingHealth=true;check(new Legacy2State(missingHealth).read()==null,"Incomplete enemy health accepted");
  System.out.println("Enemy health: captured 59/130, fresh damage/heal/death, native 6400 maximum, friendly/player/HUD exclusion, missing definitions and two-batch steady reads passed");
  ReplayClient worldReplay=new ReplayClient("world");Legacy2State worldReader=new Legacy2State(worldReplay);Legacy2State.Snapshot world=worldReader.read();
  check(world!=null && world.world && world.player.pointer==0x0203a7ccL && world.player.frame==0x0828e430L,"World player/mode/frame rejected");
  near(world.player.x,2936,"World player X");near(world.player.y,1908,"World player Y");int destinations=0;
  for(Legacy2State.Actor actor:world.actors)if(!actor.player){destinations++;check(actor.frame==0x085beb20L || actor.frame==0x085beb38L,"Locked destination displayed: "+Long.toHexString(actor.frame));if(actor.frame==0x085beb20L){near(actor.x,2930,"Destination X");near(actor.y,1853,"Destination Y");}}
  check(destinations==2,"Available destination missing or duplicated");int worldBatches=worldReplay.batches;check(worldReader.read()!=null && worldReplay.batches-worldBatches==2,"World mode needs extra memory round trips");
  word(worldReplay.ram,0x3be94+0x10,1);Legacy2State.Snapshot unlocked=worldReader.read();check(unlocked.actors.size()==world.actors.size()+1,"Newly unlocked destination missing");
  word(worldReplay.ram,0x3a7cc+0x158,2950*256);word(worldReplay.ram,0x3a7cc+0x15c,1914*256);Legacy2State.Snapshot flying=worldReader.read();near(flying.player.x,2950,"World movement stayed stale");near(flying.player.y,1914,"World movement stayed stale");
  ReplayClient fieldReplay=new ReplayClient("chestitem");System.arraycopy(fieldReplay.ram,0,worldReplay.ram,0,worldReplay.ram.length);System.arraycopy(fieldReplay.iram,0,worldReplay.iram,0,worldReplay.iram.length);
  Legacy2State.Snapshot landed=worldReader.read();check(landed!=null && !landed.world && landed.map==0x08698ab0L,"Landing did not restore field tracking");
  System.out.println("World mode: original flyer/frame, native coordinates, unlocked destination visibility, immediate movement, two-batch reads and landing transition passed");
  ReplayClient pauseReplay=new ReplayClient("pause");Legacy2State pauseReader=new Legacy2State(pauseReplay);check(pauseReader.read()==null && pauseReader.isPaused(),"Captured Start menu not recognized");
  pauseReplay.broken=true;check(pauseReader.read()==null && !pauseReader.isPaused(),"Disconnected game mistaken for pause");pauseReplay.broken=false;
  System.arraycopy(fieldReplay.ram,0,pauseReplay.ram,0,pauseReplay.ram.length);System.arraycopy(fieldReplay.iram,0,pauseReplay.iram,0,pauseReplay.iram.length);check(pauseReader.read()!=null && !pauseReader.isPaused(),"Closing menu did not resume field state");
  Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
  Legacy2State reader=new Legacy2State(client);Legacy2State.Snapshot snapshot=null;long[] times=new long[300];int success=0,pausedReads=0;
  try {for(int i=0;i<times.length;i++){long start=System.nanoTime();Legacy2State.Snapshot next=reader.read();times[i]=(System.nanoTime()-start)/1000000;if(next!=null){snapshot=next;success++;}else if(reader.isPaused())pausedReads++;}}
  finally {client.getClass().getMethod("close").invoke(client);}
  Arrays.sort(times);check(success+pausedReads>=290,"Native ALFE reads failed: "+success+" live, "+pausedReads+" paused /300");
  if(snapshot==null){snapshot=landed;System.out.println("Live Start menu recognized "+pausedReads+"/300; field rendering uses captured gameplay while the user remains paused");}
  check(snapshot.player.player,"Controlled player identity is missing");
  System.out.println("ALFE reads: "+success+" live + "+pausedReads+" paused /300, median="+times[150]+"ms, p95="+times[284]+"ms, max="+times[299]+"ms; render actors="+snapshot.actors.size()+"; player frame="+Long.toHexString(snapshot.player.frame));
  Legacy2TrackingView view=new Legacy2TrackingView(context);
  Method json=view.getClass().getDeclaredMethod("json",String.class);json.setAccessible(true);
  JSONObject catalog=(JSONObject)json.invoke(view,"maps/catalog.json");JSONArray maps=catalog.getJSONArray("maps");JSONObject mapJson=null;
  for(int i=0;i<maps.length();i++){JSONObject candidate=maps.getJSONObject(i);if(Long.parseLong(candidate.getString("descriptor"),16)==snapshot.map)mapJson=candidate;}
  check(mapJson!=null,"Active map is absent");JSONObject spriteCatalog=(JSONObject)json.invoke(view,"sprites/catalog.json");JSONObject frames=spriteCatalog.getJSONObject("frames");
  check(maps.length()==335 && frames.length()==8477,"Catalog coverage changed");
  JSONObject objects=spriteCatalog.getJSONObject("objects");Iterator<String> objectKeys=objects.keys();while(objectKeys.hasNext()){String key=objectKeys.next();frames.put(key,objects.get(key));}
  check(objects.length()==710,"Object artwork coverage changed");
  JSONObject pickups=spriteCatalog.getJSONObject("pickups");Iterator<String> pickupKeys=pickups.keys();while(pickupKeys.hasNext()){String key=pickupKeys.next();frames.put(key,pickups.get(key));}
  check(pickups.length()==97 && pickups.has("086ae644"),"Native pickup image coverage changed");
  check(objects.getJSONObject("08698a60").getString("kind").equals("item") && objects.getJSONObject("08606070").getString("kind").equals("item"),"Closed chest variants are not items");
  for(String key:new String[]{"08698a48","08606088","0868c774"})check(!objects.getJSONObject(key).optString("kind").equals("item"),"Open chest/chair counted as loot");
  Iterator<String> allPickups=pickups.keys();while(allPickups.hasNext())check(pickups.getJSONObject(allPickups.next()).getString("kind").equals("item"),"Pickup not classified as item");
  for(String record:new String[]{"086add28","086add40","086add58"}){Bitmap rock=image(context,objects.getJSONObject(record).getString("file"));check(rock.getWidth()==32 && rock.getHeight()==32,"Native rock dimensions changed");rock.recycle();}
  Class<?> areaClass=Class.forName(view.getClass().getName()+"$Area"), artClass=Class.forName(view.getClass().getName()+"$Art"), drawClass=Class.forName(view.getClass().getName()+"$DrawActor");
  Constructor<?> areaCtor=areaClass.getDeclaredConstructors()[0];areaCtor.setAccessible(true);Object area=areaCtor.newInstance(mapJson);
  Constructor<?> artCtor=artClass.getDeclaredConstructor(JSONObject.class);artCtor.setAccessible(true);Constructor<?> drawCtor=drawClass.getDeclaredConstructors()[0];drawCtor.setAccessible(true);
  Method doorBitmap=view.getClass().getDeclaredMethod("doorBitmap",byte[].class,int[].class);doorBitmap.setAccessible(true);int[] doorPalette=new int[256];JSONArray originalPalette=spriteCatalog.getJSONArray("palette");for(int i=0;i<256;i++)doorPalette[i]=(int)originalPalette.getLong(i);
  Constructor<?> doorArt=artClass.getDeclaredConstructor();doorArt.setAccessible(true);
  Method itemCount=view.getClass().getDeclaredMethod("itemCount");itemCount.setAccessible(true);
  for(String capture:new String[]{"chestitem","openchest","book","collectedbook"}) {
   Legacy2State.Snapshot fixture=new Legacy2State(new ReplayClient(capture)).read();List<Object> fixtureActors=new ArrayList<>();
   for(Legacy2State.Actor actor:fixture.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);if(frames.has(key)){Object art=artCtor.newInstance(frames.getJSONObject(key));fixtureActors.add(drawCtor.newInstance(actor,art,image(context,(String)get(art,"file"))));}}
   set(view,"actors",fixtureActors);set(view,"state",fixture);
   check((Integer)itemCount.invoke(view)==(capture.equals("chestitem") || capture.equals("book")?1:0),"Item counter failed closed/open or collected transition: "+capture);
  }
  System.out.println("Loot classification: both closed chest variants and all 97 pickups; opened chests/chairs excluded; captured opening/collection remove item count");
  List<Object> actors=new ArrayList<>();for(Legacy2State.Actor actor:snapshot.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);if(actor.graphics!=null){actors.add(drawCtor.newInstance(actor,doorArt.newInstance(),doorBitmap.invoke(null,actor.graphics,doorPalette)));continue;}if(!frames.has(key))continue;Object art=artCtor.newInstance(frames.getJSONObject(key));actors.add(drawCtor.newInstance(actor,art,image(context,(String)get(art,"file"))));}
  check(actors.size()>=1,"Original player sprite is absent");Bitmap map=image(context,mapJson.getString("file"));
  Class<?> sessionClass=Class.forName(view.getClass().getName()+"$Session");Constructor<?> sessionCtor=sessionClass.getDeclaredConstructor();sessionCtor.setAccessible(true);Object session=sessionCtor.newInstance();
  set(session,"lastValid",android.os.SystemClock.uptimeMillis());set(view,"active",session);set(view,"detected",true);set(view,"state",snapshot);
  Method waiting=view.getClass().getDeclaredMethod("waiting",sessionClass,String.class);waiting.setAccessible(true);
  for(int n=0;n<100;n++)waiting.invoke(view,session,"Waiting for gameplay");
  check((Boolean)get(view,"detected") && get(view,"state")==snapshot,"Brief read gaps cleared valid gameplay");
  Field queue=View.class.getDeclaredField("mRunQueue");queue.setAccessible(true);check(queue.get(view)==null,"Transient gaps queued blank frames");
  ((java.util.concurrent.ScheduledExecutorService)get(session,"worker")).shutdownNow();set(view,"active",null);
  Method apply=view.getClass().getDeclaredMethod("apply",Legacy2State.Snapshot.class,areaClass,Bitmap.class,List.class);apply.setAccessible(true);
  Bitmap clear=Bitmap.createBitmap(map.getWidth(),map.getHeight(),Bitmap.Config.ARGB_8888);
  view.setBackgroundColor(Color.TRANSPARENT);view.layout(0,0,900,900);
  Constructor<?> actorCtor=Legacy2State.Actor.class.getDeclaredConstructor(long.class,long.class,float.class,float.class,boolean.class);actorCtor.setAccessible(true);
  Constructor<?> snapshotCtor=Legacy2State.Snapshot.class.getDeclaredConstructors()[0];snapshotCtor.setAccessible(true);
  Method mapScale=view.getClass().getDeclaredMethod("scale");mapScale.setAccessible(true);
  for(long frame:new long[]{0x08380220L,0x08380238L,0x08380250L,0x08380268L}) {
   Object art=artCtor.newInstance(frames.getJSONObject(String.format(java.util.Locale.US,"%08x",frame)));Bitmap nativeImage=image(context,(String)get(art,"file"));
   Legacy2State.Actor pose=(Legacy2State.Actor)actorCtor.newInstance(snapshot.player.pointer,frame,snapshot.player.x,snapshot.player.y,false);
   Object draw=drawCtor.newInstance(pose,art,nativeImage);
   for(float zoom:new float[]{1,8}) {
    set(view,"zoom",zoom);apply.invoke(view,snapshot,area,clear,Collections.singletonList(draw));float factor=(Float)mapScale.invoke(view);
    set(view,"panX",400-(pose.x+(Integer)get(art,"x")+nativeImage.getWidth()/2f-(Integer)get(area,"x"))*factor);set(view,"panY",400-(pose.y+(Integer)get(art,"y")+nativeImage.getHeight()-(Integer)get(area,"y"))*factor);
    Bitmap actual=Bitmap.createBitmap(900,900,Bitmap.Config.ARGB_8888),expected=Bitmap.createBitmap(900,900,Bitmap.Config.ARGB_8888);view.draw(new Canvas(actual));
    float spriteScale=snapshot.world?Math.max(factor,context.getResources().getDisplayMetrics().density*.5f):factor;float left=400-nativeImage.getWidth()*spriteScale/2,top=400-nativeImage.getHeight()*spriteScale;
    Paint expectedPaint=new Paint(Paint.ANTI_ALIAS_FLAG);expectedPaint.setFilterBitmap(false);new Canvas(expected).drawBitmap(nativeImage,null,new RectF(left,top,left+nativeImage.getWidth()*spriteScale,top+nativeImage.getHeight()*spriteScale),expectedPaint);
    if(!actual.sameAs(expected)) {
     try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-pixels-actual.png")){actual.compress(Bitmap.CompressFormat.PNG,100,out);}
     try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-pixels-expected.png")){expected.compress(Bitmap.CompressFormat.PNG,100,out);}
     for(int y=0;y<900;y++)for(int x=0;x<900;x++)if(actual.getPixel(x,y)!=expected.getPixel(x,y))throw new AssertionError("Native facing pixels differ frame="+Long.toHexString(frame)+", zoom="+zoom+", x="+x+", y="+y+", actual="+Integer.toHexString(actual.getPixel(x,y))+", expected="+Integer.toHexString(expected.getPixel(x,y)));
    }
    actual.recycle();expected.recycle();
   }
   // Uploaded graphics deliberately remain old: display must use the selected native frame.
   int at=0x3bb5c+0x3c;for(int n=0;n<4;n++)replay.ram[at+n]=(byte)(frame>>(8*n));
   check(replayReader.read().player.frame==frame,"Direction update waited for uploaded graphics");
  }
  Bitmap right=image(context,frames.getJSONObject("08380250").getString("file")),left=image(context,frames.getJSONObject("08380268").getString("file"));
  for(int y=0;y<right.getHeight();y++)for(int x=0;x<right.getWidth();x++)check(right.getPixel(x,y)==left.getPixel(right.getWidth()-1-x,y),"Native horizontal facing is incorrect");
  System.out.println("All four native facing poses match original pixels and map scale at 1x and 8x zoom, right/left native flip verified, selected frame updates immediately");
  set(view,"zoom",1f);view.setBackgroundColor(Color.rgb(2,15,23));
  set(view,"map",map);
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"dragon_ball_z_legacy_of_goku_ii");
  check(profile.getClass().getMethod("getTracking").invoke(profile).toString().equals("LIVE"),"Library is still launch only");
  Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
  JSONObject bookMap=null;for(int i=0;i<maps.length();i++)if(Long.parseLong(maps.getJSONObject(i).getString("descriptor"),16)==book.map)bookMap=maps.getJSONObject(i);
  check(bookMap!=null,"Book room artwork missing");Object bookArea=areaCtor.newInstance(bookMap);Bitmap bookBackground=image(context,bookMap.getString("file"));
  List<Object> bookActors=new ArrayList<>();for(Legacy2State.Actor actor:book.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);if(!frames.has(key))continue;Object art=artCtor.newInstance(frames.getJSONObject(key));bookActors.add(drawCtor.newInstance(actor,art,image(context,(String)get(art,"file"))));}
  JSONObject doorMap=null;for(int i=0;i<maps.length();i++)if(Long.parseLong(maps.getJSONObject(i).getString("descriptor"),16)==doors.map)doorMap=maps.getJSONObject(i);
  check(doorMap!=null,"Door room artwork missing");Object doorArea=areaCtor.newInstance(doorMap);Bitmap doorBackground=image(context,doorMap.getString("file"));List<Object> doorActors=new ArrayList<>();
  for(Legacy2State.Actor actor:doors.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);if(actor.graphics!=null)doorActors.add(drawCtor.newInstance(actor,doorArt.newInstance(),doorBitmap.invoke(null,actor.graphics,doorPalette)));else if(frames.has(key)){Object art=artCtor.newInstance(frames.getJSONObject(key));doorActors.add(drawCtor.newInstance(actor,art,image(context,(String)get(art,"file"))));}}
  Collections.sort(doorActors,Comparator.comparingDouble(a->{try{Legacy2State.Actor actor=(Legacy2State.Actor)get(a,"actor");Object art=get(a,"art");return Float.isNaN(actor.depth)?actor.y+(Integer)get(art,"y")+(Integer)get(art,"height"):actor.depth;}catch(Exception e){throw new RuntimeException(e);}}));
  for(int width:new int[]{1240,1920}) {
   set(view,"zoom",1f);apply.invoke(view,snapshot,area,map,actors);
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   apply.invoke(view,snapshot,area,map,actors);
   Bitmap result=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(result));
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-"+width+".png")){result.compress(Bitmap.CompressFormat.PNG,100,out);}
   set(view,"zoom",4f);apply.invoke(view,snapshot,area,map,actors);
   Method center=view.getClass().getDeclaredMethod("center");center.setAccessible(true);center.invoke(view);
   float originalX=(Float)get(view,"panX"),originalY=(Float)get(view,"panY");
   CastlevaniaPanProbe.drag(view,view.getWidth()/2f,view.getHeight()/2f);
   check(!(Boolean)get(view,"following"),"Drag did not disable follow");float x=(Float)get(view,"panX"),y=(Float)get(view,"panY");
   check(Math.abs(x-originalX)>70 && Math.abs(y-originalY)>40,"Zoomed map cannot pan");
   for(int n=0;n<20;n++){apply.invoke(view,snapshot,area,map,actors);near((Float)get(view,"panX"),x,"Stationary update recenters X");near((Float)get(view,"panY"),y,"Stationary update recenters Y");}
   CastlevaniaPanProbe.pinch(view,view.getWidth()/2f,view.getHeight()/2f);float zoom=(Float)get(view,"zoom");check(zoom>4.1f,"Pinch failed");
   Legacy2State.Snapshot moved=moved(snapshot,4,6);List<Object> movedActors=new ArrayList<>();
   for(Object candidate:actors){Legacy2State.Actor actor=(Legacy2State.Actor)get(candidate,"actor");movedActors.add(actor.player?drawCtor.newInstance(moved.player,get(candidate,"art"),get(candidate,"image")):candidate);}
   apply.invoke(view,moved,area,map,movedActors);check((Boolean)get(view,"following"),"Movement did not restore follow");near((Float)get(view,"zoom"),zoom,"Movement lost zoom");
   Method scale=view.getClass().getDeclaredMethod("scale");scale.setAccessible(true);float factor=(Float)scale.invoke(view);
   Object heroArt=null;for(Object candidate:actors)if(((Legacy2State.Actor)get(candidate,"actor")).player)heroArt=get(candidate,"art");
   near((Float)get(view,"panX")+(moved.player.x+(Integer)get(heroArt,"x")+(Integer)get(heroArt,"width")/2f-(Integer)get(area,"x"))*factor,view.getWidth()/2f,"Player is not centered horizontally");
   near((Float)get(view,"panY")+(moved.player.y+(Integer)get(heroArt,"y")+(Integer)get(heroArt,"height")-(Integer)get(area,"y"))*factor,view.getHeight()/2f,"Player is not centered vertically");
   result.eraseColor(Color.TRANSPARENT);hud.draw(new Canvas(result));try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-zoom-"+width+".png")){result.compress(Bitmap.CompressFormat.PNG,100,out);}
   result.recycle();
   System.out.println(width+"x1080: full map, original native actors, pulse, zoomed drag/pinch, 20 stationary updates, movement follow and retained zoom passed");
   set(view,"zoom",1f);apply.invoke(view,book,bookArea,bookBackground,bookActors);
   Bitmap bookRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(bookRender));
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-book-"+width+".png")){bookRender.compress(Bitmap.CompressFormat.PNG,100,out);}
   bookRender.recycle();
   set(view,"zoom",1f);apply.invoke(view,doors,doorArea,doorBackground,doorActors);
   Bitmap doorRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(doorRender));
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-doors-"+width+".png")){doorRender.compress(Bitmap.CompressFormat.PNG,100,out);}
   doorRender.recycle();
   JSONObject enemyMap=null;for(int i=0;i<maps.length();i++)if(Long.parseLong(maps.getJSONObject(i).getString("descriptor"),16)==enemyState.map)enemyMap=maps.getJSONObject(i);
   check(enemyMap!=null,"Enemy room missing");Object enemyArea=areaCtor.newInstance(enemyMap);Bitmap enemyBackground=image(context,enemyMap.getString("file"));
   List<Object> enemyActors=new ArrayList<>();Object enemyDraw=null;
   for(Legacy2State.Actor actor:enemyState.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);if(frames.has(key)){Object art=artCtor.newInstance(frames.getJSONObject(key));Object draw=drawCtor.newInstance(actor,art,image(context,(String)get(art,"file")));enemyActors.add(draw);if(actor.hp>0)enemyDraw=draw;}}
   check(enemyDraw!=null,"Enemy artwork missing");Method healthBounds=view.getClass().getDeclaredMethod("healthBounds",drawClass);healthBounds.setAccessible(true);
   float barWidth=0;
   for(float healthZoom:new float[]{1f,4f}) {
    set(view,"map",enemyBackground);set(view,"zoom",healthZoom);apply.invoke(view,enemyState,enemyArea,enemyBackground,enemyActors);
    RectF bar=(RectF)healthBounds.invoke(view,enemyDraw);
    Legacy2State.Actor barActor=(Legacy2State.Actor)get(enemyDraw,"actor");Object barArt=get(enemyDraw,"art");Bitmap barImage=(Bitmap)get(enemyDraw,"image");int opaqueTop=0;
    topPixel:for(int py=0;py<barImage.getHeight();py++)for(int px=0;px<barImage.getWidth();px++)if((barImage.getPixel(px,py)>>>24)!=0){opaqueTop=py;break topPixel;}
    float healthFactor=(Float)mapScale.invoke(view),density=context.getResources().getDisplayMetrics().density;
    near(bar.bottom,(Float)get(view,"panY")+(barActor.y+(Integer)get(barArt,"y")+opaqueTop-(Integer)get(enemyArea,"y"))*healthFactor-3*density,"Health bar is not above visible sprite pixels");
    set(view,"panX",(Float)get(view,"panX")+view.getWidth()/2f-bar.centerX());set(view,"panY",(Float)get(view,"panY")+view.getHeight()/2f-bar.centerY());
    bar=(RectF)healthBounds.invoke(view,enemyDraw);if(barWidth==0)barWidth=bar.width();else near(bar.width(),barWidth,"Health bar changed screen size with zoom");
    Bitmap healthRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(healthRender));
    Bitmap content=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(content));
    check(content.getPixel((int)(bar.left+bar.width()*.25f),(int)bar.centerY())==Color.rgb(245,74,53),"Live HP fill absent");
    check(content.getPixel((int)(bar.left+bar.width()*.75f),(int)bar.centerY())==Color.rgb(79,31,30),"HP fill ratio incorrect");
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-enemy-"+(int)healthZoom+"x-"+width+".png")){healthRender.compress(Bitmap.CompressFormat.PNG,100,out);}
    content.recycle();healthRender.recycle();
    Bitmap empty=Bitmap.createBitmap(enemyBackground.getWidth(),enemyBackground.getHeight(),Bitmap.Config.ARGB_8888);Object art=get(enemyDraw,"art");Bitmap nativeEnemy=(Bitmap)get(enemyDraw,"image");
    view.setBackgroundColor(Color.TRANSPARENT);set(view,"map",empty);
    for(Legacy2State.Snapshot hidden:new Legacy2State.Snapshot[]{friendly,deadEnemy}) {
     // Friendly replay has an enemy-shaped sprite, but must never have a bar.
     Legacy2State.Actor actor=enemy(hidden);set(view,"actors",Collections.singletonList(drawCtor.newInstance(actor,art,nativeEnemy)));
     Bitmap noBar=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(noBar));
     check(noBar.getPixel((int)bar.centerX(),(int)bar.centerY())==Color.TRANSPARENT,"Friendly/dead sprite received a health bar");noBar.recycle();
    }
    empty.recycle();view.setBackgroundColor(Color.rgb(2,15,23));
   }
   System.out.println(width+"x1080: native enemy HP fill, fixed bar size at 1x/4x, sprite anchor and friendly exclusion rendered successfully");
   for(String pulseCapture:new String[]{"chestitem","book"}) {
    Legacy2State.Snapshot loot=new Legacy2State(new ReplayClient(pulseCapture)).read();JSONObject lootMap=null;
    for(int i=0;i<maps.length();i++)if(Long.parseLong(maps.getJSONObject(i).getString("descriptor"),16)==loot.map)lootMap=maps.getJSONObject(i);
    Object lootArea=areaCtor.newInstance(lootMap),lootDraw=null;
    for(Legacy2State.Actor actor:loot.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);if(frames.has(key) && frames.getJSONObject(key).optString("kind").equals("item")){Object art=artCtor.newInstance(frames.getJSONObject(key));lootDraw=drawCtor.newInstance(actor,art,image(context,(String)get(art,"file")));}}
    check(lootDraw!=null,"Pulse fixture item missing");Legacy2State.Actor lootActor=(Legacy2State.Actor)get(lootDraw,"actor");Object lootArt=get(lootDraw,"art");
    Bitmap empty=Bitmap.createBitmap(lootMap.getInt("width"),lootMap.getInt("height"),Bitmap.Config.ARGB_8888);set(view,"zoom",1f);apply.invoke(view,loot,lootArea,empty,Collections.singletonList(lootDraw));view.setBackgroundColor(Color.TRANSPARENT);
    float pulseFactor=(Float)mapScale.invoke(view);float cx=view.getWidth()/2f,cy=view.getHeight()/2f;
    set(view,"panX",cx-(lootActor.x+(Integer)get(lootArt,"width")/2f-(Integer)get(lootArea,"x"))*pulseFactor);
    set(view,"panY",cy-(lootActor.y+(Integer)get(lootArt,"height")/2f-(Integer)get(lootArea,"y"))*pulseFactor);
    Bitmap firstPulse=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(firstPulse));
    int golden=0;float halfW=(Integer)get(lootArt,"width")*pulseFactor/2,halfH=(Integer)get(lootArt,"height")*pulseFactor/2;
    for(int py=0;py<firstPulse.getHeight();py++)for(int px=0;px<firstPulse.getWidth();px++)if(Math.abs(px-cx)>halfW+1 || Math.abs(py-cy)>halfH+1){int color=firstPulse.getPixel(px,py);if(Color.alpha(color)>0 && Color.red(color)>240 && Color.green(color)>195 && Color.green(color)<225 && Color.blue(color)<85)golden++;}
    check(golden>30,"Available item has no gold locator pulse: "+pulseCapture);
    android.os.SystemClock.sleep(100);Bitmap laterPulse=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(laterPulse));
    check(!firstPulse.sameAs(laterPulse),"Item pulse does not animate without a new snapshot");set(view,"actors",Collections.emptyList());laterPulse.eraseColor(Color.TRANSPARENT);view.draw(new Canvas(laterPulse));
    int remaining=0;for(int py=0;py<laterPulse.getHeight();py++)for(int px=0;px<laterPulse.getWidth();px++)if(Color.alpha(laterPulse.getPixel(px,py))!=0)remaining++;
    check(remaining==0,"Collected/opened item left a pulse");firstPulse.recycle();laterPulse.recycle();empty.recycle();view.setBackgroundColor(Color.rgb(2,15,23));
   }
   System.out.println(width+"x1080: closed chest/book golden pulses animate without snapshot changes and vanish with item removal");
   JSONObject worldMap=null;for(int i=0;i<maps.length();i++)if(Long.parseLong(maps.getJSONObject(i).getString("descriptor"),16)==world.map)worldMap=maps.getJSONObject(i);
   check(worldMap!=null && worldMap.getInt("width")==4096 && worldMap.getInt("height")==3328,"World terrain still uses the sky-only crop");
   Object worldArea=areaCtor.newInstance(worldMap);Bitmap worldBackground=image(context,worldMap.getString("file"));List<Object> worldActors=new ArrayList<>();
   for(Legacy2State.Actor actor:world.actors){String key=String.format(java.util.Locale.US,"%08x",actor.frame);check(frames.has(key),"Original world sprite absent");Object art=artCtor.newInstance(frames.getJSONObject(key));worldActors.add(drawCtor.newInstance(actor,art,image(context,(String)get(art,"file"))));}
   set(view,"zoom",1f);apply.invoke(view,world,worldArea,worldBackground,worldActors);
   check(view.hasDetectedGame() && view.hudTelemetry().getClass().getMethod("getLocation").invoke(view.hudTelemetry()).equals("World map"),"World mode still waits for a walkable area");
   Bitmap worldRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(worldRender));try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy2-world-"+width+".png")){worldRender.compress(Bitmap.CompressFormat.PNG,100,out);}worldRender.recycle();
   set(view,"zoom",3f);apply.invoke(view,world,worldArea,worldBackground,worldActors);CastlevaniaPanProbe.drag(view,view.getWidth()/2f,view.getHeight()/2f);float worldPan=(Float)get(view,"panX");
   for(int n=0;n<20;n++){apply.invoke(view,world,worldArea,worldBackground,worldActors);near((Float)get(view,"panX"),worldPan,"Stationary world flyer stole free pan");}
   apply.invoke(view,flying,worldArea,worldBackground,worldActors);check((Boolean)get(view,"following"),"Flying did not restore world following");near((Float)get(view,"zoom"),3f,"World movement lost zoom");
   System.out.println(width+"x1080: complete original world terrain, available destination/flyer, world telemetry, stationary free pan and movement following passed");
   Object heldState=get(view,"state"),heldActors=get(view,"actors");float heldX=(Float)get(view,"panX"),heldY=(Float)get(view,"panY");
   Object pauseSession=sessionCtor.newInstance();set(pauseSession,"reader",new Legacy2State(new ReplayClient("pause")));set(pauseSession,"lastValid",android.os.SystemClock.uptimeMillis()-2000);set(view,"active",pauseSession);
   Method poll=view.getClass().getDeclaredMethod("poll",sessionClass);poll.setAccessible(true);poll.invoke(view,pauseSession);
   Object actions=queue.get(view);check(actions!=null,"Pause presentation not posted");int pending=((Number)actions.getClass().getMethod("size").invoke(actions)).intValue();Runnable pausedPresentation=(Runnable)actions.getClass().getMethod("getRunnable",int.class).invoke(actions,pending-1);pausedPresentation.run();actions.getClass().getMethod("removeCallbacks",Runnable.class).invoke(actions,pausedPresentation);
   check(get(view,"state")==heldState && get(view,"actors")==heldActors && view.hasDetectedGame() && get(view,"message").equals("Paused"),"Start menu discarded the latest map/actors after the brief-read grace");near((Float)get(view,"panX"),heldX,"Start menu changed pan X");near((Float)get(view,"panY"),heldY,"Start menu changed pan Y");
   ((java.util.concurrent.ScheduledExecutorService)get(pauseSession,"worker")).shutdownNow();set(view,"active",null);
   System.out.println(width+"x1080: Start menu retains last map, actors, pan and zoom beyond disconnect grace; confirmed menu is distinct from disconnected memory");
  }
  Method show=Class.forName("com.chimeragaming.pixelnavigator.MainActivity").getDeclaredMethod("showLegacy2Tracker",profile.getClass());check(show!=null,"Activity route missing");
  Object detected=Class.forName("com.chimeragaming.pixelnavigator.MainActivity$showLegacy2Tracker$1").getDeclaredConstructors()[0];Constructor<?> callbackCtor=(Constructor<?>)detected;callbackCtor.setAccessible(true);Object detector=callbackCtor.newInstance(view);Method invoke=detector.getClass().getDeclaredMethod("invoke");invoke.setAccessible(true);check(Boolean.TRUE.equals(invoke.invoke(detector)),"Shared waiting detector failed");
 }
}
