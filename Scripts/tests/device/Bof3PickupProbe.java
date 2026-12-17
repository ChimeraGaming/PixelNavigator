import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiii.*;

/** Captured sack state plus collection, visit, normal-area and NPC regressions. */
public class Bof3PickupProbe {
 public static class Asset {
  final int area;Asset(){this(29);}Asset(int area){this.area=area;}public int getAreaId(){return area;}public float getOriginX(){return 0;}public float getOriginY(){return 0;}public float getPixelsPerCell(){return 8;}
 }
 public static class Transform {public float getScale(){return 4;}public float getLeft(){return 0;}public float getTop(){return 0;}}
 public static class MapView extends View {private float zoom=2;MapView(Context c){super(c);}}
 public static class Player {public float getX(){return 25;}public float getY(){return 25;}}
 static final long[] starts={0x143b90,0x143f00,0x146888,0x144e88,0x146870,0x15933b,0x145e90,0x1492e8,0x143e6c};
 static final int[] lengths={2,4,5168,288,1,2,960,18,4};
 static Map<Long,byte[]> batch(byte[] ram){Map<Long,byte[]> result=new HashMap<>();for(int i=0;i<starts.length;i++)result.put(starts[i],Arrays.copyOfRange(ram,(int)starts[i],(int)starts[i]+lengths[i]));return result;}
 static void put(byte[] bytes,int at,int n){for(int i=0;i<4;i++)bytes[at+i]=(byte)(n>>i*8);}
 static Map<Long,byte[]> visit(Map<Long,byte[]> source,int area,int entry,String pose,float x,float y) {
  Map<Long,byte[]> result=new HashMap<>(source);byte[] id={(byte)area,0,0,(byte)entry};result.put(0x143f00L,id);result.put(0x143b90L,new byte[]{2,0});
  byte[] objects=new byte[5168];int at=7*152;System.arraycopy(source.get(0x146888L),at,objects,at,152);objects[at]=1;
  String[] key=pose.split(":");int index=Integer.parseInt(key[0]),frame=Integer.parseInt(key[1]);objects[at+44]=(byte)index;objects[at+45]=(byte)(index>>8);
  put(objects,at+84,0x800d3800+frame);objects[at+90]=objects[at+91]=0;put(objects,at+52,(int)(x*65536));put(objects,at+56,(int)(y*65536));result.put(0x146888L,objects);return result;
 }
 static Object get(Object value,String name)throws Exception{return value.getClass().getMethod("get"+name).invoke(value);}
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static class RecordingCanvas extends Canvas {
  int bags,pulses,bitmaps;Bitmap lastSprite;RecordingCanvas(Bitmap image){super(image);}
  public void drawBitmap(Bitmap bitmap,Rect source,RectF destination,Paint paint){bitmaps++;lastSprite=bitmap;if(bitmap.getWidth()==18&&bitmap.getHeight()==21)bags++;super.drawBitmap(bitmap,source,destination,paint);}
  public void drawCircle(float x,float y,float radius,Paint paint){int color=paint.getColor();if(Color.red(color)==255&&Color.green(color)==196&&Color.blue(color)==38)pulses++;super.drawCircle(x,y,radius,paint);}
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> constructor=thread.getDeclaredConstructor();constructor.setAccessible(true);Object system=constructor.newInstance();Context base=(Context)thread.getMethod("getSystemContext").invoke(system);
  AssetManager assets=AssetManager.class.getConstructor().newInstance();Method add=AssetManager.class.getMethod("addAssetPath",String.class);
  check((Integer)add.invoke(assets,args[1])!=0,"APK assets unavailable");if(args.length>2)check((Integer)add.invoke(assets,args[2])!=0,"Pickup metadata unavailable");
  SharedPreferences prefs=Bof3SettingsProbe.preferences();Context context=new ContextWrapper(base){public Context getApplicationContext(){return this;}public AssetManager getAssets(){return assets;}public SharedPreferences getSharedPreferences(String n,int m){return prefs;}};
  Map<Integer,List<Object>> catalog=Bof3Items.load(context);byte[] ram=Files.readAllBytes(Paths.get(args[0]));Map<Long,byte[]> captured=batch(ram);byte[] flags=Arrays.copyOfRange(ram,0x144fc4,0x144fc4+Bof3Items.STATE_SIZE);
  Bof3FieldState.update(captured);List<Object> bags=Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags);
  check(bags.size()==1,"Captured encounter must contain one active bag, excluding seven inactive pool slots");
  Bof3Pickups.Pickup live=Bof3Pickups.locate(bags.get(0),Bof3FieldState.frame);check(live!=null&&live.slot==7&&live.x==21&&live.y==22&&live.height==12,"Captured native coordinates/height changed");
  Map<Long,byte[]> collected=new HashMap<>(captured);byte[] objects=captured.get(0x146888L).clone();objects[7*152]=0;collected.put(0x146888L,objects);Bof3FieldState.update(collected);
  check(Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags).isEmpty(),"Collected temporary sack still counts");check(Bof3Pickups.locate(bags.get(0),Bof3FieldState.frame)==null,"Old marker survived collection");
  objects[7*152]=0x41;Bof3FieldState.update(collected);check(Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags).isEmpty(),"Hidden sack still pings");objects[7*152]=0;
  Bof3FieldState.update(captured);check(Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags).size()==1,"Respawn incorrectly marked permanently collected");
  Map<Long,byte[]> next=new HashMap<>(captured);byte[] entry=captured.get(0x143f00L).clone();entry[3]++;next.put(0x143f00L,entry);Bof3FieldState.update(next);
  check(Bof3Pickups.locate(bags.get(0),Bof3FieldState.frame)==null,"Marker leaked across visits");check(Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags).size()==1,"New visit sack missing");
  byte[] bytes;try(InputStream in=assets.open("games/breath_of_fire_iii/items/live_pickups.json");ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] buffer=new byte[4096];int n;while((n=in.read(buffer))!=-1)out.write(buffer,0,n);bytes=out.toByteArray();}
  JSONObject banks=new JSONObject(new String(bytes,"UTF-8")).getJSONObject("areas");int present=0;
  for(int area=0;area<200;area++) {
   JSONArray poses=banks.getJSONArray(String.valueOf(area));Map<Long,byte[]> sample;
   if(poses.length()>0){present++;sample=visit(captured,area,0,poses.getString(0),21.5f,22.25f);}
   else {sample=new HashMap<>(captured);sample.put(0x143f00L,new byte[]{(byte)area,0,0,0});}
   Bof3FieldState.update(sample);List<Object> found=Bof3Items.unclaimedForArea(area,Collections.emptyList(),flags);
   check(found.size()==(poses.length()>0?1:0),"Pickup bank resolution failed in area "+area);
   if(!found.isEmpty()){live=Bof3Pickups.locate(found.get(0),Bof3FieldState.frame);check(live.x==21.5f&&live.y==22.25f,"Fractional coordinates rounded in renderer");}
   check(Bof3Items.unclaimedForArea((area+1)%200,Collections.emptyList(),flags).isEmpty(),"Previous area bag leaked");
  }
  check(present==42,"Bank coverage changed; review original descriptors");
  Map<Long,byte[]> normal=visit(captured,0,0,banks.getJSONArray("0").getString(0),26,36);Bof3FieldState.update(normal);
  Object normalBag=null;for(Object item:catalog.get(0))if("sack".equals(get(item,"Container"))){normalBag=item;break;}
  check(normalBag!=null,"Normal-area sack fixture missing");List<Object> normalItems=Collections.singletonList(normalBag);byte[] fresh=new byte[Bof3Items.STATE_SIZE];check(Bof3Items.unclaimedForArea(0,normalItems,fresh).size()==1,"Cataloged bag counted twice");
  int flag=((Number)get(normalItems.get(0),"StateIndex")).intValue();fresh[flag/8]|=1<<(flag&7);check(Bof3Items.unclaimedForArea(0,normalItems,fresh).isEmpty(),"Collected permanent bag counted as temporary");
  Map<Long,byte[]> npcs=batch(Files.readAllBytes(Paths.get("/data/local/tmp/bof3-current-check/0-ram.bin")));Bof3FieldState.update(npcs);
  check(Bof3Pickups.active(8).isEmpty(),"NPC or party sprite misclassified as bag");check(Bof3Items.unclaimedForArea(8,catalog.get(8),new byte[Bof3Items.STATE_SIZE]).size()==1,"Correct hidden item lost or NPC falsely marked");
  Bof3FieldState.update(captured);prefs.edit().putString("game.breath_of_fire_iii.map_style","rendering").apply();
  Field workerField=Bof3NativeMap.class.getDeclaredField("worker");workerField.setAccessible(true);ExecutorService worker=(ExecutorService)workerField.get(null);MapView view=new MapView(context);
  for(int width:new int[]{1240,1920}) {
   Bitmap picture=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);RecordingCanvas canvas=new RecordingCanvas(picture);
   Bof3NativeMap.draw(view,canvas,new RectF(40,60,width-40,1020),new Asset(),new Player(),bags);worker.submit(()->{}).get(15,TimeUnit.SECONDS);canvas.pulses=canvas.bags=0;
   Field completedField=Bof3NativeMap.class.getDeclaredField("prepared");completedField.setAccessible(true);Object complete=completedField.get(null);Field figuresField=complete.getClass().getDeclaredField("figures");figuresField.setAccessible(true);
   check(((List<?>)figuresField.get(complete)).size()==2,"Hidden Teepo/Rei records cover the visible Ryu sprite");
   picture.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,new RectF(40,60,width-40,1020),new Asset(),new Player(),bags);check(canvas.pulses==1&&canvas.bags==1,"3D bag sprite/pulse missing or duplicated");
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof3-bag-rendering-"+width+".png")){picture.compress(Bitmap.CompressFormat.PNG,100,out);}
   Bof3FieldState.update(collected);canvas.pulses=0;Bof3NativeMap.draw(view,canvas,new RectF(40,60,width-40,1020),new Asset(),new Player(),bags);check(canvas.pulses==0,"3D pulse persisted while renderer was preparing collection");worker.submit(()->{}).get(15,TimeUnit.SECONDS);
   Bof3FieldState.update(captured);picture.eraseColor(Color.rgb(2,7,17));canvas.pulses=canvas.bags=0;Bof3Pickups.drawCollision(view,canvas,new Asset(),new Transform(),bags);check(canvas.pulses==1&&canvas.bags==1,"Collision bag sprite/pulse missing");Bitmap sack=canvas.lastSprite;
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof3-bag-collision-"+width+".png")){picture.compress(Bitmap.CompressFormat.PNG,100,out);}
   Bof3FieldState.update(collected);canvas.pulses=0;Bof3Pickups.drawCollision(view,canvas,new Asset(),new Transform(),bags);check(canvas.pulses==0,"Collision pulse persisted after pickup");
   Bof3FieldState.update(captured);prefs.edit().putBoolean("show_pickup_items",false).apply();canvas.pulses=0;Bof3Pickups.drawCollision(view,canvas,new Asset(),new Transform(),bags);check(canvas.pulses==0,"Pickup toggle ignored");prefs.edit().putBoolean("show_pickup_items",true).apply();picture.recycle();
   Bitmap ground=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);RecordingCanvas groundCanvas=new RecordingCanvas(ground);int special=0;
   for(int area:new int[]{28,125})for(Object item:catalog.get(area))if(Arrays.asList("Broad Sword","Royal Sword","Life Armor").contains(get(item,"Name"))) {
    special++;groundCanvas.bitmaps=groundCanvas.pulses=0;check(!Bof3Pickups.isSack(item),"Weapon/armor classified as bag");
    Bof3Pickups.drawCollision(view,groundCanvas,new Asset(area),new Transform(),Collections.singletonList(item));check(groundCanvas.bitmaps==1&&groundCanvas.pulses==1&&groundCanvas.lastSprite!=sack,"Ground equipment replaced with sack sprite");
   }
   check(special==3,"Special ground equipment coverage changed");ground.recycle();
  }
  Bof3FieldState.update(captured);long start=System.nanoTime();for(int i=0;i<1000;i++)check(Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags).size()==1,"Repeated pickup read changed count");
  System.out.println("Live bag merge average "+((System.nanoTime()-start)/1000000f/1000)+" ms; no extra RAM reads or polling delays");
  if(args.length==2) {
   Class<?> tracking=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiii.BreathOfFireIIITrackingView");Object tracker=tracking.getConstructor(Context.class).newInstance(context);
   Field polling=tracking.getDeclaredField("worker");polling.setAccessible(true);ExecutorService poller=(ExecutorService)polling.get(tracker);poller.shutdownNow();poller.awaitTermination(5,TimeUnit.SECONDS);Bof3FieldState.update(captured);
   Class<?> asset=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiii.BreathOfFireIIIMapAsset"),transform=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiii.BreathOfFireIIITrackingView$MapTransform");
   Object map=asset.getConstructor(int.class,String.class,String.class,int.class,int.class,int.class,int.class,float.class,float.class,float.class).newInstance(29,"Area 029","",240,240,30,30,0f,0f,8f);
   Constructor<?> t=transform.getDeclaredConstructor(float.class,float.class,float.class);t.setAccessible(true);Object placement=t.newInstance(0f,0f,4f);
   Method draw=tracking.getDeclaredMethod("drawMapChests",Canvas.class,asset,transform,List.class);draw.setAccessible(true);
   for(int width:new int[]{1240,1920}){Bitmap picture=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);RecordingCanvas canvas=new RecordingCanvas(picture);draw.invoke(tracker,canvas,map,placement,bags);check(canvas.bitmaps==1&&canvas.pulses==1,"Signed APK collision hook missing or double draws bag");picture.recycle();}
   System.out.println("Signed APK native collision hook passed at both screen sizes");
  }
  Map<Long,byte[]> battle=new HashMap<>(captured);battle.put(0x143b90L,new byte[]{5,0});Bof3FieldState.update(battle);check(Bof3Items.unclaimedForArea(29,Collections.emptyList(),flags).isEmpty(),"Bags survived battle field gate");
  check(Bof3Pickups.withoutBags(bags).isEmpty(),"Legacy chest glyph still overlays original bag");
  System.out.println("PASS: all 200 bank mappings, 42 original sack banks, live capture, inactive slots, collection, respawn, visits, permanent deduplication, fractional coordinates, NPC exclusions, battle gate and both map styles at both Thor sizes.");System.exit(0);
 }
}
