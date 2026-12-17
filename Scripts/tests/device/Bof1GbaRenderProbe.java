import android.content.*;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import java.util.zip.*;
import org.json.*;
import com.chimeragaming.pixelnavigator.games.breathoffiregba.*;

/** Draw captured native BOF1 resources on both Thor layouts without changing app data. */
public final class Bof1GbaRenderProbe {
 public static final class Client {
  final byte[] header,ram,iram,palette,vram,io;
  Client(java.nio.file.Path folder)throws Exception {
   header=Files.readAllBytes(folder.resolve("0-header.bin"));ram=Files.readAllBytes(folder.resolve("0-ram.bin"));
   iram=Files.readAllBytes(folder.resolve("0-iram.bin"));palette=Files.readAllBytes(folder.resolve("0-pal.bin"));
   vram=Files.readAllBytes(folder.resolve("0-vram.bin"));io=Files.readAllBytes(folder.resolve("0-io.bin"));
  }
  public Map<Long,byte[]> readBatch(List<?> ranges,long timeout)throws Exception {
   Map<Long,byte[]> result=new HashMap<>();
   for(Object pair:ranges){
    long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();
    int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();byte[] source;long base;
    if(address>=0x08000000L){source=header;base=0x080000a0L;}
    else if(address>=0x06000000L){source=vram;base=0x06000000L;}
    else if(address>=0x05000000L){source=palette;base=0x05000000L;}
    else if(address>=0x04000000L){source=io;base=0x04000000L;}
    else if(address>=0x03000000L){source=iram;base=0x03000000L;}
    else{source=ram;base=0x02000000L;}
    result.put(address,Arrays.copyOfRange(source,(int)(address-base),(int)(address-base)+length));
   }
   return result;
  }
 }
 static final Map<String,Object> values=new HashMap<>();
 static SharedPreferences preferences(){return (SharedPreferences)Proxy.newProxyInstance(Bof1GbaRenderProbe.class.getClassLoader(),new Class[]{SharedPreferences.class},(o,m,a)->{
  if(m.getName().equals("getAll"))return values;
  if(m.getName().equals("contains"))return values.containsKey(a[0]);
  if(m.getName().equals("edit"))return Proxy.newProxyInstance(Bof1GbaRenderProbe.class.getClassLoader(),new Class[]{SharedPreferences.Editor.class},(editor,method,args)->{
   if(method.getName().startsWith("put")){values.put((String)args[0],args[1]);return editor;}
   if(method.getName().equals("remove")){values.remove(args[0]);return editor;}
   if(method.getName().equals("clear")){values.clear();return editor;}
   return method.getName().equals("commit")?true:null;
  });
  if(m.getName().startsWith("get"))return values.containsKey(a[0])?values.get(a[0]):a[1];return null;
 });}
 static Field field(Class<?> c,String name)throws Exception{Field f=c.getDeclaredField(name);f.setAccessible(true);return f;}
 static final class TextCanvas extends Canvas {
  final List<String> lines=new ArrayList<>();TextCanvas(Bitmap image){super(image);}
  final List<Float> hpWidths=new ArrayList<>();
  @Override public void drawText(String text,float x,float y,Paint paint){lines.add(text);super.drawText(text,x,y,paint);}
  @Override public void drawRect(float l,float t,float r,float b,Paint paint){if(paint.getColor()==Color.rgb(227,45,49))hpWidths.add(r-l);super.drawRect(l,t,r,b,paint);}
 }
 static List<String> lines(View hud,int width)throws Exception{
  Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);TextCanvas canvas=new TextCanvas(image);hud.draw(canvas);image.recycle();return canvas.lines;
 }
 static void next(Bof1GbaTrackingView map){MotionEvent tap=MotionEvent.obtain(0,1,MotionEvent.ACTION_UP,map.getWidth()-30,map.getHeight()-30,0);map.onTouchEvent(tap);tap.recycle();}
 static List<Float> bars(View hud,int width){Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);TextCanvas c=new TextCanvas(image);hud.draw(c);image.recycle();return c.hpWidths;}
 static Object construct(Class<?> c,Object... args)throws Exception{Constructor<?> ctor=c.getDeclaredConstructors()[0];ctor.setAccessible(true);return ctor.newInstance(args);}
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Object system=construct(thread);
  Context base=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",3);
  field(base.getClass(),"mOpPackageName").set(base,"com.android.shell");
  android.app.Application application=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,base);
  field(thread,"mInitialApplication").set(system,application);field(thread,"sCurrentActivityThread").set(null,system);base.setTheme(base.getApplicationInfo().theme);
  final SharedPreferences memory=preferences();Context context=new ContextThemeWrapper(base,base.getApplicationInfo().theme){
   public SharedPreferences getSharedPreferences(String name,int mode){return memory;}
   public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}
  };
  if(!Bof1GbaAssets.hasBundled(context))throw new AssertionError("Installed APK must contain complete BOF1 resources");
  Bof1GbaMap[] maps=new Bof1GbaMap[9];int[] counts=new int[9];byte[] templates;JSONObject catalog;JSONObject[] dex=new JSONObject[128];
  try(ZipFile zip=new ZipFile(args[0])){
   catalog=new JSONObject(new String(read(zip,"maps/catalog.json"),"UTF-8"));
   for(int i=0;i<9;i++){maps[i]=new Bof1GbaMap(read(zip,String.format("maps/bank_%02d.bin",i)));counts[i]=maps[i].layout.length;}
   templates=read(zip,"sprites/templates.bin");
   JSONArray enemies=new JSONObject(new String(read(zip,"battle/enemies.json"),"UTF-8")).getJSONArray("enemies");for(int i=0;i<128;i++)dex[i]=enemies.getJSONObject(i);
  }
  Bof1GbaState.Snapshot state=new Bof1GbaState(new Client(Paths.get(args[1]))).readScene(counts);if(state==null)throw new AssertionError("Walkable or battle capture required");
  Bof1GbaMap.Raster raster=state.battle?Bof1GbaBattle.arena(state):maps[state.bank].render(state,maps[state.bank].bounds(state));
  Class<?> type=Bof1GbaTrackingView.class,sceneType=Class.forName(type.getName()+"$Scene"),actorType=Class.forName(type.getName()+"$DrawActor"),updateType=Class.forName(type.getName()+"$Update");
  Object scene=construct(sceneType,raster,state.battle?new int[0]:maps[state.bank].animatedTiles(state));List<Object> actors=new ArrayList<>();
  for(Bof1GbaState.Actor actor:state.actors)if(state.battle||raster.bounds.contains(actor.x,actor.y)){Bof1GbaMap.Sprite sprite=Bof1GbaMap.sprite(state,actor,templates);if(sprite!=null)actors.add(construct(actorType,actor,sprite));}
  Constructor<?> update=updateType.getDeclaredConstructor(Bof1GbaState.Snapshot.class,sceneType,List.class,state.battle?JSONObject[].class:List.class);update.setAccessible(true);
  Constructor<?> notice=updateType.getDeclaredConstructor(String.class);notice.setAccessible(true);
  Method apply=type.getDeclaredMethod("apply",updateType);apply.setAccessible(true);
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
  Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"breath_of_fire_gba");
  Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  for(int width:new int[]{1240,1920}){
   Bof1GbaTrackingView map=new Bof1GbaTrackingView(context);map.setHudEmbedded(true);
   Object ready=update.newInstance(state,scene,actors,state.battle?dex:Collections.emptyList());apply.invoke(map,ready);
   View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,map,callback);
   ((View)field(hud.getClass(),"mapHit").get(hud)).performClick();
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   if(map.getWidth()<400||map.getHeight()<400)throw new AssertionError("Map must retain usable area");
   for(int zoom:new int[]{1,3}){
    field(type,"zoom").setFloat(map,zoom);Method center=type.getDeclaredMethod("center");center.setAccessible(true);center.invoke(map);
    Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof1-layout-"+width+"-"+zoom+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
   }
   if(args.length>2){
    Bof1GbaState.Snapshot fieldState=new Bof1GbaState(new Client(Paths.get(args[2]))).read(counts);
    Object fieldScene=construct(sceneType,maps[fieldState.bank].render(fieldState,maps[fieldState.bank].bounds(fieldState)),maps[fieldState.bank].animatedTiles(fieldState));
    Constructor<?> fieldUpdate=updateType.getDeclaredConstructor(Bof1GbaState.Snapshot.class,sceneType,List.class,List.class);fieldUpdate.setAccessible(true);
    Object fieldReady=fieldUpdate.newInstance(fieldState,fieldScene,Collections.emptyList(),Collections.emptyList());
    if(args.length>3){
     String key="game.breath_of_fire_gba.world_map_zoom";
     Bof1GbaState.Snapshot world=new Bof1GbaState(new Client(Paths.get(args[3]))).read(counts);
     if(world==null||world.map!=0)throw new AssertionError("World fixture required");
     Object worldScene=construct(sceneType,maps[world.bank].render(world,maps[world.bank].bounds(world)),maps[world.bank].animatedTiles(world));
     Object worldReady=fieldUpdate.newInstance(world,worldScene,Collections.emptyList(),Collections.emptyList());
     apply.invoke(map,worldReady);field(type,"zoom").setFloat(map,4.25f);
     MotionEvent release=MotionEvent.obtain(1000,1020,MotionEvent.ACTION_UP,100,100,0);map.onTouchEvent(release);release.recycle();
     if(!Float.valueOf(4.25f).equals(values.get(key)))throw new AssertionError("World gesture did not persist zoom");
     apply.invoke(map,fieldReady);field(type,"zoom").setFloat(map,2);
     apply.invoke(map,worldReady);if(field(type,"zoom").getFloat(map)!=4.25f)throw new AssertionError("Local map overwrote world zoom");
     apply.invoke(map,ready);apply.invoke(map,notice.newInstance("Loading map"));
     if(field(type,"current").get(map)!=worldReady||field(type,"zoom").getFloat(map)!=4.25f)throw new AssertionError("Battle loading lost world zoom");
     apply.invoke(map,worldReady);apply.invoke(map,notice.newInstance("Connection interrupted"));
     if(field(type,"zoom").getFloat(map)!=4.25f)throw new AssertionError("Interrupted update changed world zoom");
     Bof1GbaTrackingView reopened=new Bof1GbaTrackingView(context);apply.invoke(reopened,worldReady);
     if(field(type,"zoom").getFloat(reopened)!=4.25f)throw new AssertionError("Recreated tracker lost world zoom");
     GestureDetector detector=(GestureDetector)field(type,"gestures").get(reopened);
     for(int i=0;i<4;i++){
      int action=(i&1)==0?MotionEvent.ACTION_DOWN:MotionEvent.ACTION_UP;long down=2000+(i/2)*100,time=down+(i&1)*20;
      MotionEvent tap=MotionEvent.obtain(down,time,action,100,100,0);detector.onTouchEvent(tap);tap.recycle();
     }
     if(field(type,"zoom").getFloat(reopened)!=1||!Float.valueOf(1).equals(values.get(key)))throw new AssertionError("Double-tap fit did not replace remembered zoom");
     Bof1GbaTrackingView fitted=new Bof1GbaTrackingView(context);apply.invoke(fitted,worldReady);
     if(field(type,"zoom").getFloat(fitted)!=1)throw new AssertionError("Fit zoom was not restored");
     values.put(key,Float.NaN);Bof1GbaTrackingView invalid=new Bof1GbaTrackingView(context);apply.invoke(invalid,worldReady);
     if(field(type,"zoom").getFloat(invalid)!=1)throw new AssertionError("Invalid saved zoom accepted");
     values.remove(key);System.out.println(width+"x1080: world zoom survives local maps, battles, loading, interruptions and tracker recreation; double-tap fit persists");
    }
    apply.invoke(map,fieldReady);apply.invoke(map,notice.newInstance("Loading map"));
    if(field(type,"current").get(map)!=fieldReady||!map.hasDetectedGame())throw new AssertionError("Map disappeared during transition");
    apply.invoke(map,ready);apply.invoke(map,notice.newInstance("Loading map"));
    if(field(type,"current").get(map)!=fieldReady)throw new AssertionError("Battle exit did not restore last map during loading");
    apply.invoke(map,notice.newInstance("Connection interrupted"));
    if(field(type,"current").get(map)!=fieldReady)throw new AssertionError("Transient read failure blanked map");
    field(type,"zoom").setFloat(map,2.5f);field(type,"panX").setFloat(map,17);field(type,"panY").setFloat(map,29);
    apply.invoke(map,notice.newInstance("Game menu"));
    if(field(type,"current").get(map)!=fieldReady||!map.hasDetectedGame()||field(type,"zoom").getFloat(map)!=2.5f||field(type,"panX").getFloat(map)!=17||field(type,"panY").getFloat(map)!=29)throw new AssertionError("Menu changed last map, zoom or pan");
    apply.invoke(map,notice.newInstance("Waiting for gameplay"));if(map.hasDetectedGame())throw new AssertionError("Title/wrong ROM retained Live map");
    apply.invoke(map,ready);
   }
   if(state.battle&&state.enemies.get(0).id==21){
    Client identical=new Client(Paths.get(args[1]));System.arraycopy(identical.iram,0x3420,identical.iram,0x3544,0x124);
    identical.iram[0x3544+0xf6]=4;identical.iram[0x3544+0xf7]=0;
    Bof1GbaState.Snapshot pair=new Bof1GbaState(identical).readScene(counts);apply.invoke(map,update.newInstance(pair,scene,actors,dex));
    List<String> first=lines(hud,width);
    if(!first.contains("Slime  x2")||!first.contains("HP   12 / 12")||!first.contains("EXP EACH   1")||!first.contains("Zenny EACH   3")||!first.contains("NEXT ENEMY"))throw new AssertionError("Individual stats were aggregated or selector hidden for identical enemies: "+first);
    next(map);List<String> second=lines(hud,width);
    if(field(type,"selectedEnemy").getInt(map)!=1||!second.contains("HP   4 / 12")||!second.contains("LVL 1    ENEMY 2 / 2"))throw new AssertionError("Identical enemy HP selection: "+second);
    List<Float> full=bars(hud,width);if(full.size()!=2)throw new AssertionError("Each native enemy needs an HP bar");
    identical.iram[0x3420+0xf6]=6;Bof1GbaState.Snapshot damaged=new Bof1GbaState(identical).readScene(counts);apply.invoke(map,update.newInstance(damaged,scene,actors,dex));
    List<Float> depleted=bars(hud,width);if(depleted.size()!=2||Math.abs(depleted.get(0)*2-full.get(0))>1||Math.abs(depleted.get(1)-full.get(1))>1)throw new AssertionError("HP bars must deplete independently by native slot");
    identical.iram[0x3420+0xf6]=12;apply.invoke(map,update.newInstance(pair,scene,actors,dex));
    Bitmap individual=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(individual));
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof1-layout-"+width+"-individual.png")){individual.compress(Bitmap.CompressFormat.PNG,100,out);}individual.recycle();
    identical.iram[0x3420+0x3a]=0;Bof1GbaState.Snapshot remaining=new Bof1GbaState(identical).readScene(counts);apply.invoke(map,update.newInstance(remaining,scene,actors,dex));
    List<String> survivor=lines(hud,width);
    if(field(type,"selectedEnemy").getInt(map)!=0||!survivor.contains("HP   4 / 12")||survivor.contains("NEXT ENEMY"))throw new AssertionError("Earlier enemy death changed selected native slot: "+survivor);
    identical.iram[0x3420+0x3a]=3;identical.iram[0x3544+0x3a]=0;apply.invoke(map,update.newInstance(new Bof1GbaState(identical).readScene(counts),scene,actors,dex));
    if(!lines(hud,width).contains("HP   12 / 12"))throw new AssertionError("Selected enemy death did not choose remaining enemy safely");
    apply.invoke(map,ready);
    Client mixed=new Client(Paths.get(args[1]));System.arraycopy(mixed.iram,0x3420,mixed.iram,0x3544,0x124);
    mixed.iram[0x3544+0x3c]=5;mixed.iram[0x3544+0xe8]=0x2f;mixed.iram[0x3544+0xe9]=0x53;
    mixed.iram[0x3544+0xea]=0x4c;mixed.iram[0x3544+0xeb]=0x48;mixed.iram[0x3544+0xec]=0;
    Bof1GbaState.Snapshot selection=new Bof1GbaState(mixed).readScene(counts);
    apply.invoke(map,update.newInstance(selection,scene,actors,dex));
    MotionEvent tap=MotionEvent.obtain(0,1,MotionEvent.ACTION_UP,map.getWidth()-30,map.getHeight()-30,0);map.onTouchEvent(tap);tap.recycle();
    if(field(type,"selectedEnemy").getInt(map)!=1)throw new AssertionError("Next Enemy did not select second enemy");
    Bitmap selected=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(selected));
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof1-layout-"+width+"-selection.png")){selected.compress(Bitmap.CompressFormat.PNG,100,out);}selected.recycle();
    if(field(type,"textScale").getFloat(map)*344*context.getResources().getDisplayMetrics().density>map.getHeight()-112*context.getResources().getDisplayMetrics().density+1)throw new AssertionError("BattleDex rows do not fit above controls");
    System.out.println(width+"x1080: individual live HP, per-enemy rewards, identical/mixed enemy selection, stable native slot after deaths and menu map retention passed");
   }
   if(args.length>3){
    Class<?> sessionType=Class.forName(type.getName()+"$Session");Object worker=construct(sessionType);field(type,"session").set(map,worker);
    System.arraycopy(maps,0,(Bof1GbaMap[])field(sessionType,"banks").get(worker),0,9);System.arraycopy(counts,0,(int[])field(sessionType,"counts").get(worker),0,9);
    JSONArray banks=catalog.getJSONArray("banks");long[][] pointers=(long[][])field(sessionType,"pointers").get(worker);
    for(int i=0;i<9;i++)for(int j=0;j<4;j++)pointers[i][j]=banks.getJSONObject(i).getJSONArray("pointers").getLong(j)+(j<2?2:0);
    JSONObject area=catalog.getJSONArray("maps").getJSONObject(0);((JSONObject[])field(sessionType,"areas").get(worker))[0]=area;
    JSONArray treasure=area.getJSONArray("treasures");Bof1GbaMap.Treasure[] items=new Bof1GbaMap.Treasure[treasure.length()];
    for(int i=0;i<items.length;i++){JSONObject item=treasure.getJSONObject(i);items[i]=new Bof1GbaMap.Treasure(item.getInt("x"),item.getInt("y"),item.getInt("flagByte"),item.getInt("flagBit"),item.getBoolean("wide"),item.getBoolean("openedTiles"));}
    ((Bof1GbaMap.Treasure[][])field(sessionType,"treasures").get(worker))[0]=items;
    int[] opened=(int[])field(sessionType,"opened").get(worker);for(int i=0;i<4;i++)opened[i]=catalog.getJSONArray("openedChestTiles").getInt(i);
    field(sessionType,"templates").set(worker,templates);field(sessionType,"reader").set(worker,new Bof1GbaState(new Client(Paths.get(args[3]))));
    Method poll=type.getDeclaredMethod("poll",sessionType);poll.setAccessible(true);poll.invoke(map,worker);apply.invoke(map,field(sessionType,"pending").get(worker));
    Method center=type.getDeclaredMethod("center");center.setAccessible(true);
    for(int detailZoom:new int[]{4,8,16}){
     field(type,"zoom").setFloat(map,detailZoom);center.invoke(map);lines(hud,width);
     Bof1GbaMap.Bounds window=(Bof1GbaMap.Bounds)field(type,"requestedDetail").get(map);if(window==null)throw new AssertionError("Visible world detail not requested at zoom "+detailZoom);
     long started=System.nanoTime();poll.invoke(map,worker);long renderMillis=(System.nanoTime()-started)/1000000;
     Object pending=field(sessionType,"pending").get(worker),detail=field(updateType,"detail").get(pending);if(detail==null)throw new AssertionError("World detail not published");
     Bitmap pixels=(Bitmap)field(sceneType,"back").get(detail);Bof1GbaMap.Bounds rendered=(Bof1GbaMap.Bounds)field(sceneType,"bounds").get(detail);
     if(pixels.getWidth()>2048||pixels.getHeight()>2048||pixels.getWidth()<=rendered.width/4)throw new AssertionError("Detail did not improve overview resolution with bounded memory");
     if(detailZoom>=8&&pixels.getWidth()!=rendered.width)throw new AssertionError("Native world pixels lost at close zoom");
     apply.invoke(map,pending);poll.invoke(map,worker);
     if(field(updateType,"detail").get(field(sessionType,"pending").get(worker))!=detail)throw new AssertionError("Unchanged world detail was rendered again");
     if(detailZoom==8){Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof1-world-detail-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();}
     System.out.println(width+"x1080: world zoom "+detailZoom+", "+rendered.width+"x"+rendered.height+" visible world pixels rendered into "+pixels.getWidth()+"x"+pixels.getHeight()+" in "+renderMillis+" ms; unchanged detail reused");
    }
    if(!field(type,"showEntrances").getBoolean(map)||!lines(hud,width).contains("E"))throw new AssertionError("Native entrance labels must be on by default");
    values.put("game.breath_of_fire_gba.show_entrances",false);map.onCompanionSettingsChanged();if(lines(hud,width).contains("E"))throw new AssertionError("Entrance preference did not hide labels");
    values.remove("game.breath_of_fire_gba.show_entrances");map.onCompanionSettingsChanged();
    Method close=sessionType.getDeclaredMethod("close");close.setAccessible(true);close.invoke(worker);field(type,"session").set(map,null);
    apply.invoke(map,ready);
   }
   values.put("game.breath_of_fire_gba.show_hidden_items",false);values.put("game.breath_of_fire_gba.show_pickup_items",false);map.onCompanionSettingsChanged();
   if(field(type,"showHidden").getBoolean(map)||field(type,"showPickups").getBoolean(map))throw new AssertionError("Pickup preferences not applied");values.clear();map.onCompanionSettingsChanged();
   System.out.println(width+"x1080: "+(state.battle?"BattleDex arena":"native map")+", "+actors.size()+" actors, pulse, zoom and pickup preferences checked; map area "+map.getWidth()+"x"+map.getHeight());
  }
 }
 static byte[] read(ZipFile zip,String name)throws Exception{try(InputStream input=zip.getInputStream(zip.getEntry(name));ByteArrayOutputStream output=new ByteArrayOutputStream()){byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)output.write(buffer,0,n);return output.toByteArray();}}
}
