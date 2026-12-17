import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import java.io.*;
import java.util.concurrent.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiii.*;

/** Render original assets offscreen from a temporary test ZIP and captured RAM. */
public class Bof3RenderProbe {
 public static class MapAsset {final int id;MapAsset(){this(8);}MapAsset(int id){this.id=id;}public int getAreaId(){return id;}}
 public static class Player {final float x,y;Player(float x,float y){this.x=x;this.y=y;}public float getX(){return x;}public float getY(){return y;}}
 public static class MapView extends View {private float zoom=1;MapView(Context c){super(c);}}
 static int word(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8)|((b[at+2]&255)<<16)|(b[at+3]<<24);}
 static void rotation(MapView view,Player player,List<Object> items,Map<Long,byte[]> captured,int width)throws Exception {
  Field workerField=Bof3NativeMap.class.getDeclaredField("worker");workerField.setAccessible(true);ExecutorService worker=(ExecutorService)workerField.get(null);
  Field completed=Bof3NativeMap.class.getDeclaredField("prepared");completed.setAccessible(true);
  byte[] nativeR1=Files.readAllBytes(Paths.get("/data/local/tmp/bof3-r1-reference.bin"));Map<Long,byte[]> rotated=new HashMap<>(captured);
  rotated.put(0x143b90L,Arrays.copyOfRange(nativeR1,0x143b90,0x143b90+2));rotated.put(0x1492e8L,Arrays.copyOfRange(nativeR1,0x1492e8,0x1492e8+18));
  Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);RectF bounds=new RectF(40,60,width-40,1020);
  Bof3FieldState.update(captured);Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  Object before=completed.get(null);Field picture=before.getClass().getDeclaredField("picture"),figures=before.getClass().getDeclaredField("figures");picture.setAccessible(true);figures.setAccessible(true);
  Object originalPicture=picture.get(before);int spriteCount=((List<?>)figures.get(before)).size();
  Bof3FieldState.update(rotated);if(Bof3FieldState.frame==null)throw new AssertionError("Captured mode 6 cleared field during R1 rotation");
  Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  image.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);Object after=completed.get(null);
  if(picture.get(after)==originalPicture||((List<?>)figures.get(after)).size()!=spriteCount)throw new AssertionError("Mode 6 must rotate original geometry and retain all field sprites");
  try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof3-r1-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}
  Bof3FieldState.update(captured);Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  image.recycle();System.out.println(width+"x1080 captured R1 mode 6: native rotated view prepared with all "+spriteCount+" field sprites retained");
 }
 static void continuity(MapView view,Player player,List<Object> items,Map<Long,byte[]> captured,int width)throws Exception {
  Field workerField=Bof3NativeMap.class.getDeclaredField("worker");workerField.setAccessible(true);
  ExecutorService worker=(ExecutorService)workerField.get(null);
  view.zoom=2;RectF bounds=new RectF(40,60,width-40,1020);
  Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);
  // The locator animates independently of memory sampling. Compare sprite
  // continuity without its changing ring pixels.
  Canvas canvas=new Canvas(image){@Override public void drawCircle(float x,float y,float radius,Paint paint){
   int color=paint.getColor();if(Color.red(color)==255&&Color.green(color)==70&&Color.blue(color)==70)return;
   super.drawCircle(x,y,radius,paint);
  }};
  Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  image.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);
  int[] original=new int[width*1080];image.getPixels(original,0,width,0,0,width,1080);
  Field preparedField;
  try{preparedField=Bof3NativeMap.class.getDeclaredField("prepared");}
  catch(NoSuchFieldException old){preparedField=Bof3NativeMap.class.getDeclaredField("figures");}
  preparedField.setAccessible(true);Object complete=preparedField.get(null);
  List<?> figures;
  if(complete instanceof List)figures=(List<?>)complete;
  else {Field list=complete.getClass().getDeclaredField("figures");list.setAccessible(true);figures=(List<?>)list.get(complete);}
  if(figures.size()<4)throw new AssertionError("Fixture must include party and NPC sprites");
  CountDownLatch blocked=new CountDownLatch(1),release=new CountDownLatch(1);
  worker.execute(()->{blocked.countDown();try{release.await();}catch(InterruptedException e){Thread.currentThread().interrupt();}});
  if(!blocked.await(10,TimeUnit.SECONDS))throw new AssertionError("Worker did not block");
  int[] pixels=new int[original.length];
  try {
   for(int sample=0;sample<32;sample++) {
    Bof3FieldState.update(captured);
    image.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);
    image.getPixels(pixels,0,width,0,0,width,1080);
    if(!Arrays.equals(original,pixels))throw new AssertionError("Sprites disappeared while sample "+sample+" awaited preparation");
   }
  } finally {release.countDown();}
  worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  Map<Long,byte[]> hidden=new HashMap<>(captured);
  byte[] objects=captured.get(0x146888L).clone(),actors=captured.get(0x145e90L).clone();
  for(int at=0;at<objects.length;at+=152)objects[at]&=~1;
  for(int at=0;at<actors.length;at+=320)actors[at]&=~1;
  hidden.put(0x146888L,objects);hidden.put(0x145e90L,actors);Bof3FieldState.update(hidden);
  Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  image.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);
  image.getPixels(pixels,0,width,0,0,width,1080);
  if(Arrays.equals(original,pixels))throw new AssertionError("Disabled sprites were retained after preparation");
  Map<Long,byte[]> nextEntry=new HashMap<>(captured),emptyEntry=new HashMap<>(hidden);
  byte[] entry=captured.get(0x143f00L).clone();entry[3]++;
  nextEntry.put(0x143f00L,entry);emptyEntry.put(0x143f00L,entry);
  Bof3FieldState.update(emptyEntry);Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  image.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);
  int[] entryWithoutSprites=new int[original.length];image.getPixels(entryWithoutSprites,0,width,0,0,width,1080);
  Bof3FieldState.update(captured);Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  CountDownLatch transitionBlocked=new CountDownLatch(1),transitionRelease=new CountDownLatch(1);
  worker.execute(()->{transitionBlocked.countDown();try{transitionRelease.await();}catch(InterruptedException e){Thread.currentThread().interrupt();}});
  if(!transitionBlocked.await(10,TimeUnit.SECONDS))throw new AssertionError("Transition worker did not block");
  try {
   Bof3FieldState.update(nextEntry);image.eraseColor(Color.rgb(2,7,17));Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);
   image.getPixels(pixels,0,width,0,0,width,1080);
   if(!Arrays.equals(entryWithoutSprites,pixels))throw new AssertionError("Previous entry sprites carried into the next entry");
  } finally {transitionRelease.countDown();}
  worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  Bof3FieldState.update(captured);Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items);worker.submit(()->{}).get(10,TimeUnit.SECONDS);
  image.recycle();System.out.println(width+"x1080 sprite continuity: 32 samples retain party and NPC pixels during worker delay; disabled sprites clear; entry transition hides old sprites");
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  Context base=(Context)thread.getMethod("getSystemContext").invoke(system);
  AssetManager assets=AssetManager.class.getConstructor().newInstance();int cookie=(Integer)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,args.length>2?args[2]:"/data/local/tmp/bof3-render-assets.zip");if(cookie==0)throw new IOException("Test assets not opened");
  final SharedPreferences preferences=Bof3SettingsProbe.preferences();preferences.edit().putString("game.breath_of_fire_iii.map_style","rendering").apply();
  Context context=new ContextWrapper(base){public Context getApplicationContext(){return this;}public AssetManager getAssets(){return assets;}public SharedPreferences getSharedPreferences(String n,int m){return preferences;}};
  byte[] ram=Files.readAllBytes(Paths.get("/data/local/tmp/bof3-current-check/0-ram.bin"));Map<Long,byte[]> captured=new HashMap<>();
  long[] starts={0x143b90,0x143f00,0x146888,0x144e88,0x146870,0x15933b,0x145e90,0x1492e8,0x143e6c};int[] lengths={2,4,5168,288,1,2,960,18,4};
  for(int i=0;i<starts.length;i++)captured.put(starts[i],Arrays.copyOfRange(ram,(int)starts[i],(int)starts[i]+lengths[i]));Bof3FieldState.update(captured);
  Player player=new Player(word(ram,0x145e90+52)/65536f,word(ram,0x145e90+56)/65536f);
  Bof3GeometryProbe.run(context,Bof3FieldState.frame);
  List<Object> items=Collections.emptyList();
  if(args.length>0&&"items".equals(args[0])){
   byte[] flags=Arrays.copyOfRange(ram,0x144fc4,0x144fc4+Bof3Items.STATE_SIZE);
   items=Bof3Items.unclaimed(Bof3Items.load(context).get(8),flags);
   if(items.size()!=1)throw new AssertionError("Reported room must have one unclaimed treasure");
  }
  Field picture=Bof3NativeMap.class.getDeclaredField("picture");picture.setAccessible(true);
  MapView view=new MapView(context);
  for(int width:new int[]{1240,1920})for(float zoom:new float[]{1,2}) {
   view.zoom=zoom;Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);RectF bounds=new RectF(40,60,width-40,1020);
   long begin=System.nanoTime();
   for(int i=0;i<250;i++) {
    image.eraseColor(Color.rgb(2,7,17));if(!Bof3NativeMap.draw(view,canvas,bounds,new MapAsset(),player,items))throw new AssertionError("Renderer declined");
    if(picture.get(null)!=null)break;Thread.sleep(20);
   }
   if(picture.get(null)==null)throw new AssertionError("Renderer did not load");
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof3-render-"+width+"-"+(int)zoom+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
   System.out.println(width+"x1080 zoom="+zoom+" original map, captured objects and party rendered in "+(System.nanoTime()-begin)/1000000+" ms");
  }
  if(args.length>1&&"continuity".equals(args[1]))for(int width:new int[]{1240,1920}){rotation(view,player,items,captured,width);continuity(view,player,items,captured,width);}
  byte[] grid;try(InputStream in=assets.open("games/breath_of_fire_iii/maps/rendering/074.bin");ByteArrayOutputStream out=new ByteArrayOutputStream()){
   byte[] buffer=new byte[4096];int n;while((n=in.read(buffer))>=0)out.write(buffer,0,n);grid=out.toByteArray();
  }
  int cols=grid[4]&255,rows=grid[5]&255,count=cols*rows;Player unsupported=null;
  for(int i=0;i<count;i++)if((grid[8+count*4+i*2]&255)==1&&(grid[8+count*6+i]&255)!=16){unsupported=new Player(i%cols+.25f,i/cols+.25f);break;}
  if(unsupported==null)throw new AssertionError("Unsupported navigation fixture missing");
  Bitmap fallback=Bitmap.createBitmap(1240,1080,Bitmap.Config.ARGB_8888);Canvas checkCanvas=new Canvas(fallback);RectF checkBounds=new RectF(40,60,1200,1020);
  boolean declined=false;
  for(int i=0;i<250;i++){
   if(!Bof3NativeMap.draw(view,checkCanvas,checkBounds,new MapAsset(74),unsupported,Collections.emptyList())){declined=true;break;}
   Thread.sleep(20);
  }
  if(!declined)throw new AssertionError("Missing geometry did not return to Collision Map");
  for(int i=0;i<250;i++){
   Bof3NativeMap.draw(view,checkCanvas,checkBounds,new MapAsset(),player,Collections.emptyList());
   Object current=picture.get(null);Field areaField=current.getClass().getDeclaredField("area");areaField.setAccessible(true);Object currentArea=areaField.get(current);
   Field idField=currentArea.getClass().getDeclaredField("id");idField.setAccessible(true);if(idField.getInt(currentArea)==8)break;
   if(i==249)throw new AssertionError("Original map did not recover after fallback");Thread.sleep(20);
  }
  fallback.recycle();System.out.println("Missing geometry returns to Collision Map; recovered area renders again");
  if(args.length>3&&"audit".equals(args[3]))Bof3GeometryProbe.audit(context,args.length>4?Integer.parseInt(args[4]):0,args.length>5?Integer.parseInt(args[5]):200);
  System.exit(0);
 }
}
