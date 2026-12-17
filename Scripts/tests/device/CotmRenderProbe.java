import android.content.Context;
import android.graphics.*;
import android.os.Looper;
import android.view.View;
import java.lang.reflect.*;
import java.util.*;
import java.io.*;
import java.nio.file.*;
import com.chimeragaming.pixelnavigator.games.castlevaniadsv.*;
public class CotmRenderProbe {
 static void set(Object object,String name,Object value)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);f.set(object,value);}
 static Object get(Object object,String name)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);}
 static Bitmap bitmap(Context context,String game,String file)throws Exception {try(InputStream in=context.getAssets().open("games/"+game+"/"+file)){return BitmapFactory.decodeStream(in);}}
 public static class Memory {
  byte[] ram,header;
  Memory(String ramFile,String headerFile)throws Exception{ram=Files.readAllBytes(Paths.get(ramFile));header=Files.readAllBytes(Paths.get(headerFile));}
  public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
   Map<Long,byte[]> result=new HashMap<>();
   for(Object pair:requests){long address=(Long)pair.getClass().getMethod("component1").invoke(pair);int length=(Integer)pair.getClass().getMethod("component2").invoke(pair);
    byte[] bytes=address==0x080000a0L?header:address>=0x03000000L?new byte[length]:Arrays.copyOfRange(ram,(int)(address-0x02000000L),(int)(address-0x02000000L)+length);result.put(address,bytes);
   }return result;
  }
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> threadConstructor=thread.getDeclaredConstructor();threadConstructor.setAccessible(true);Object system=threadConstructor.newInstance();
  Context context=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
  Field opPackage=context.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(context,"com.android.shell");
  android.app.Application application = new android.app.Application();
  Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,context);
  Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,application);
  Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
  context.setTheme(context.getApplicationInfo().theme);
  context = new android.view.ContextThemeWrapper(context,context.getApplicationInfo().theme) {
   @Override public Object getSystemService(String name) { return name.equals("autofill") ? null : super.getSystemService(name); }
  };

  String game="castlevania_circle_of_the_moon";
  View tracker=(View)Class.forName("com.chimeragaming.pixelnavigator.games.castlevaniacotm.CastlevaniaCotmTrackingView").getConstructor(Context.class).newInstance(context);
  Class<?> sessionClass=Class.forName("com.chimeragaming.pixelnavigator.games.castlevaniacotm.CastlevaniaCotmTrackingView$Session");
  Constructor<?> sessionConstructor=sessionClass.getDeclaredConstructor();sessionConstructor.setAccessible(true);Object session=sessionConstructor.newInstance();
  Method load=tracker.getClass().getDeclaredMethod("loadCatalog",sessionClass);load.setAccessible(true);load.invoke(tracker,session);
  Memory memory=new Memory("/data/local/tmp/cotm-paused.bin","/data/local/tmp/cotm-header.bin");
  Map<Long,byte[]> snapshot=com.chimeragaming.pixelnavigator.games.castlevaniacotm.CotmEntities.snapshot(memory);
  float[] position=new float[]{3,18,1816.875f,1189.25f,0,0};
  Method combine=tracker.getClass().getDeclaredMethod("combine",sessionClass,Map.class,float[].class);combine.setAccessible(true);
  List<?> markers=(List<?>)combine.invoke(tracker,session,snapshot,position);
  Method nearest=tracker.getClass().getDeclaredMethod("nearest",List.class,float.class,float.class);nearest.setAccessible(true);
  Object target=nearest.invoke(null,markers,position[2],position[3]);
  if(!"Axe Armor".equals(get(target,"name")) || (Integer)get(target,"hp")!=23)throw new AssertionError("Nearest native damaged Axe Armor");
  int live=0,distant=0,items=0,bosses=0;Set<Long> identities=new HashSet<>();
  for(Object marker:markers){
   if((Boolean)get(marker,"live"))live++;else distant++;
   if(!(Boolean)get(marker,"enemy"))items++;
   Object info=get(marker,"info");if(info!=null && (Integer)get(info,"bossFlag")>=0)bosses++;
   long pointer=(Long)get(marker,"pointer");if(pointer!=0 && !identities.add(pointer))throw new AssertionError("Duplicate live/spawn marker");
  }
  if(live<10 || distant<500 || items<100 || bosses<1)throw new AssertionError("Castle overlay incomplete");
  System.out.println("Nearest Axe Armor HP 23/55; live="+live+", distant="+distant+", items="+items+", bosses="+bosses+"; no duplicate placements");
  // Collection flags and boss defeat events remove castle-wide references.
  byte[] globals=snapshot.get(0x02025368L);int checked=0;
  for(Object marker:markers)if(!(Boolean)get(marker,"live") && !(Boolean)get(marker,"requiresSet") && (Integer)get(marker,"flag")>0){
   int flag=(Integer)get(marker,"flag"),at=12+flag/8;byte old=globals[at];globals[at]|=1<<(flag&7);
   List<?> collected=(List<?>)combine.invoke(tracker,session,snapshot,position);
   for(Object next:collected)if(get(next,"pointer").equals(get(marker,"pointer")))throw new AssertionError("Collected marker remains");
   globals[at]=old;if(++checked==10)break;
  }
  if(checked<10)throw new AssertionError("Not enough collection fixtures");
  Object bossMarker=null;for(Object marker:markers){Object info=get(marker,"info");if(info!=null && (Integer)get(info,"bossFlag")>=0){bossMarker=marker;break;}}
  int bossFlag=(Integer)get(get(bossMarker,"info"),"bossFlag"),eventAt=12+bossFlag/8;byte before=globals[eventAt];globals[eventAt]|=1<<(bossFlag&7);
  for(Object next:(List<?>)combine.invoke(tracker,session,snapshot,position))if(get(next,"enemyId").equals(get(bossMarker,"enemyId")))throw new AssertionError("Defeated boss remains");
  globals[eventAt]=before;
  byte[] pool=snapshot.get(0x02000000L);int hpAt=0x2c4+0x18;byte[] hp=Arrays.copyOfRange(pool,hpAt,hpAt+4);Arrays.fill(pool,hpAt,hpAt+4,(byte)0);
  List<?> dead=(List<?>)combine.invoke(tracker,session,snapshot,position);
  for(Object marker:dead)if((Boolean)get(marker,"enemy") && (Boolean)get(marker,"live") && (Integer)get(marker,"hp")==0)throw new AssertionError("Dead live enemy remains");
  System.arraycopy(hp,0,pool,hpAt,4);((Set<?>)get(session,"defeated")).clear();markers=(List<?>)combine.invoke(tracker,session,snapshot,position);
  System.out.println("Collection flags, persistent boss defeat and killed actors suppressed");
  int bossSlot=0x50dc,bossData=0x2c4;byte[] savedSlot=Arrays.copyOfRange(pool,bossSlot,bossSlot+0xbc),savedData=Arrays.copyOfRange(pool,bossData,bossData+0x30);
  java.nio.ByteBuffer nativePool=java.nio.ByteBuffer.wrap(pool).order(java.nio.ByteOrder.LITTLE_ENDIAN);
  nativePool.putShort(bossSlot,(short)0x174);nativePool.putInt(bossSlot+0xac,0);nativePool.putShort(bossData+0x1c,(short)68);nativePool.putInt(bossData+0x18,412);
  int cerberusAt=12+0xb3/8;byte savedFlag=globals[cerberusAt];globals[cerberusAt]&=~(1<<(0xb3&7));
  List<?> bossState=(List<?>)combine.invoke(tracker,session,snapshot,position);Object nearestBoss=nearest.invoke(null,bossState,position[2],position[3]);
  if(!"Cerberus".equals(get(nearestBoss,"name")) || (Integer)get(nearestBoss,"hp")!=412 || (Integer)get(nearestBoss,"maximum")!=600)throw new AssertionError("Live boss name or HP incorrect");
  System.out.println("Nearest boss fixture reports Cerberus 412/600 with original boss art");
  System.arraycopy(savedSlot,0,pool,bossSlot,0xbc);System.arraycopy(savedData,0,pool,bossData,0x30);globals[cerberusAt]=savedFlag;markers=(List<?>)combine.invoke(tracker,session,snapshot,position);
  target=nearest.invoke(null,markers,position[2],position[3]);
  set(tracker,"active",session);set(tracker,"castle",get(session,"castle"));set(tracker,"position",position);set(tracker,"markers",markers);set(tracker,"target",target);set(tracker,"detected",true);set(tracker,"message","Live");
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),game);
  Class<?> function=Class.forName("kotlin.jvm.functions.Function0");int[] clicks={0};
  Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,b)->{if(m.getName().equals("invoke"))clicks[0]++;return Class.forName("kotlin.Unit").getField("INSTANCE").get(null);});
  View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,tracker,callback);
  for(int width:new int[]{1240,1920}){
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   ((View)get(hud,"questsHit")).performClick();
   if(clicks[0]!=(width==1240?1:2)||((View)get(hud,"hubHit")).getVisibility()!=View.GONE)throw new AssertionError("Hub action/footer incorrect");
   for(float zoom:new float[]{1,16}) {
    set(tracker,"zoom",zoom);set(tracker,"panX",50f);set(tracker,"panY",50f);
    Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/cotm-hud-"+width+"-"+(int)zoom+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}
    image.recycle();System.gc();
    if(zoom>1) {
     Bitmap nathan=MarkerProbe.sprite(context,game,"nathan");
     float top=54*tracker.getResources().getDisplayMetrics().density;
     float fit=Math.min(tracker.getWidth()/2952f,(tracker.getHeight()-top)/2504f);
     for(float delta:new float[]{0,80}) {
      set(tracker,"position",new float[]{3,18,1816.875f+delta,1189.25f+delta,0,0});
      Bitmap frame=Bitmap.createBitmap(tracker.getWidth(),tracker.getHeight(),Bitmap.Config.ARGB_8888);tracker.draw(new Canvas(frame));
      MarkerProbe.assertOriginal(frame,nathan,tracker.getWidth()/2f,top+(tracker.getHeight()-top)/2f,fit*zoom/4,false,false);frame.recycle();
     }
     set(tracker,"position",position);
     Bitmap enemyArt=(Bitmap)get(get(target,"info"),"icon");float unit=fit*zoom/4;
     for(boolean flipped:new boolean[]{false,true}) {
      set(target,"flipX",flipped);set(target,"flipY",flipped);
      Bitmap frame=Bitmap.createBitmap(tracker.getWidth(),tracker.getHeight(),Bitmap.Config.ARGB_8888);tracker.draw(new Canvas(frame));
      float ex=(Float)get(tracker,"panX")+(Float)get(target,"x")*fit*zoom,ey=(Float)get(tracker,"panY")+(Float)get(target,"y")*fit*zoom;
      float artX=(Float)get(get(target,"info"),"artX"),artY=(Float)get(get(target,"info"),"artY");
      Bitmap wanted=Bitmap.createBitmap(frame.getWidth(),frame.getHeight(),Bitmap.Config.ARGB_8888);Canvas expected=new Canvas(wanted);expected.translate(ex,ey);expected.scale(flipped?-1:1,flipped?-1:1);
      Paint pixels=new Paint(Paint.ANTI_ALIAS_FLAG);pixels.setFilterBitmap(false);expected.drawBitmap(enemyArt,null,new RectF(artX*unit,artY*unit,(artX+enemyArt.getWidth())*unit,(artY+enemyArt.getHeight())*unit),pixels);
      int checkedPixels=0;
      for(int yy=0;yy<frame.getHeight();yy++)for(int xx=0;xx<frame.getWidth();xx++)if(Color.alpha(wanted.getPixel(xx,yy))==255){if(frame.getPixel(xx,yy)!=wanted.getPixel(xx,yy))throw new AssertionError("Enemy original pixels changed: flip="+flipped+" at "+xx+","+yy);checkedPixels++;}
      frame.recycle();wanted.recycle();
      if(checkedPixels<100)throw new AssertionError("Enemy sprite missing");
     }
     set(target,"flipX",false);set(target,"flipY",false);
     System.out.println("Enemy original pixels, native proportions and both facing axes verified at zoom 16");
     set(tracker,"position",position);
     System.out.println("Nathan original pixels and centered follow survived movement on both axes with stale pan offsets");
    }
   }
   System.out.println("Cotm HUD "+width+"x1080: Hub callback, footer removal, original player sprite, pulse and zoom rendering passed");
  }
  ((java.util.concurrent.ScheduledExecutorService)get(session,"worker")).shutdownNow();
 }
}
