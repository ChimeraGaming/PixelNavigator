import android.content.*;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import android.widget.*;
import java.lang.reflect.*;
import java.io.*;
import java.util.*;
import com.chimeragaming.pixelnavigator.games.breathoffiregba.Bof1GbaTrackingView;

/** Draw settings offscreen with memory-only preferences. Does not change app data. */
public class Bof1GbaSettingsProbe {
 static Object get(Object o,String n)throws Exception {Field f=o.getClass().getDeclaredField(n);f.setAccessible(true);return f.get(o);}
 static void check(boolean v,String n){if(!v)throw new AssertionError(n);}
 static final Map<String,Object> values=new HashMap<>();
 static SharedPreferences preferences() {
  SharedPreferences.Editor editor=(SharedPreferences.Editor)Proxy.newProxyInstance(Bof1GbaSettingsProbe.class.getClassLoader(),new Class[]{SharedPreferences.Editor.class},(o,m,a)->{
   if(m.getName().startsWith("put")){values.put((String)a[0],a[1]);return o;}
   if(m.getName().equals("commit"))return true;
   if(m.getName().equals("apply"))return null;
   return o;
  });
  return (SharedPreferences)Proxy.newProxyInstance(Bof1GbaSettingsProbe.class.getClassLoader(),new Class[]{SharedPreferences.class},(o,m,a)->{
   String n=m.getName();if(n.equals("edit"))return editor;
   if(n.equals("getAll"))return values;
   if(n.equals("contains"))return values.containsKey(a[0]);
   if(n.startsWith("get"))return values.containsKey(a[0])?values.get(a[0]):a[1];
   return null;
  });
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  Context base=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",3);
  Field op=base.getClass().getDeclaredField("mOpPackageName");op.setAccessible(true);op.set(base,"com.android.shell");
  android.app.Application application=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,base);
  Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,application);
  Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);base.setTheme(base.getApplicationInfo().theme);
  final SharedPreferences memory=preferences();
  Context context=new ContextThemeWrapper(base,base.getApplicationInfo().theme){
   public SharedPreferences getSharedPreferences(String name,int mode){return memory;}
   public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}
  };
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
  Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"breath_of_fire_gba");
  for(int width:new int[]{1240,1920}) {
   Bof1GbaTrackingView map=new Bof1GbaTrackingView(context);
   View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,map,callback);
   ScrollView page=(ScrollView)get(hud,"settingsPage");LinearLayout column=(LinearLayout)page.getChildAt(0);
   Switch toggle=null;int matches=0;
   for(int i=0;i<column.getChildCount();i++)if(column.getChildAt(i) instanceof Switch){
    Switch candidate=(Switch)column.getChildAt(i);
    if("Entrance / exit labels (E)".contentEquals(candidate.getText())){toggle=candidate;matches++;}
   }
   check(matches==1,"Expected one native entrance setting");check(toggle.isChecked(),"Entrance setting defaults on");
   ((View)get(hud,"settingsHit")).performClick();
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   page.scrollTo(0,Math.max(0,toggle.getBottom()-page.getHeight()));
   check(toggle.getWidth()>300&&toggle.getHeight()>=48,"Entrance setting touch size");
   Rect visible=new Rect();check(toggle.getGlobalVisibleRect(visible)&&visible.height()==toggle.getHeight(),"Setting clips after scrolling");
   Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof1-settings-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
   toggle.setChecked(false);check(Boolean.FALSE.equals(values.get("game.breath_of_fire_gba.show_entrances")),"Off selection not retained");
   check(Boolean.FALSE.equals(get(map,"showEntrances")),"Off must refresh the current map immediately");
   View reopened=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,new Bof1GbaTrackingView(context),callback);
   LinearLayout reopenedColumn=(LinearLayout)((ScrollView)get(reopened,"settingsPage")).getChildAt(0);
   boolean reopenedOff=false;
   for(int i=0;i<reopenedColumn.getChildCount();i++)if(reopenedColumn.getChildAt(i) instanceof Switch){
    Switch saved=(Switch)reopenedColumn.getChildAt(i);
    if("Entrance / exit labels (E)".contentEquals(saved.getText()))reopenedOff=!saved.isChecked();
   }
   check(reopenedOff,"Saved off selection must survive settings recreation");
   toggle.setChecked(true);check(Boolean.TRUE.equals(values.get("game.breath_of_fire_gba.show_entrances")),"On selection not retained");
   check(Boolean.TRUE.equals(get(map,"showEntrances")),"On must refresh the current map immediately");
   ImageView logo=new ImageView(context);logo.setImageResource(0x7f0700c6);logo.setScaleType(ImageView.ScaleType.FIT_CENTER);logo.setPadding(12,8,12,8);
   check(logo.getDrawable().getIntrinsicWidth()==438&&logo.getDrawable().getIntrinsicHeight()==228,"Original supplied logo dimensions");
   int cardWidth=width/2-24,cardHeight=160;
   logo.measure(View.MeasureSpec.makeMeasureSpec(cardWidth,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(cardHeight,View.MeasureSpec.EXACTLY));logo.layout(0,0,cardWidth,cardHeight);
   Bitmap art=Bitmap.createBitmap(cardWidth,cardHeight,Bitmap.Config.ARGB_8888);Canvas artCanvas=new Canvas(art);artCanvas.drawColor(Color.rgb(2,7,17));logo.draw(artCanvas);
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof1-library-logo-"+width+".png")){art.compress(Bitmap.CompressFormat.PNG,100,out);}art.recycle();
   System.out.println(width+"x1080: native entrance setting, default on, scroll access, touch size and both selections passed");

  }
 }
}
