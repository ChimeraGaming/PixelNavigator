import android.content.*;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import android.widget.*;
import java.lang.reflect.*;
import java.io.*;
import java.util.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiii.Bof3MapStyle;

/** Draw settings offscreen with memory-only preferences. Does not change app data. */
public class Bof3SettingsProbe {
 static Object get(Object o,String n)throws Exception {Field f=o.getClass().getDeclaredField(n);f.setAccessible(true);return f.get(o);}
 static void check(boolean v,String n){if(!v)throw new AssertionError(n);}
 static final Map<String,Object> values=new HashMap<>();
 static SharedPreferences preferences() {
  SharedPreferences.Editor editor=(SharedPreferences.Editor)Proxy.newProxyInstance(Bof3SettingsProbe.class.getClassLoader(),new Class[]{SharedPreferences.Editor.class},(o,m,a)->{
   if(m.getName().startsWith("put")){values.put((String)a[0],a[1]);return o;}
   if(m.getName().equals("commit"))return true;
   if(m.getName().equals("apply"))return null;
   return o;
  });
  return (SharedPreferences)Proxy.newProxyInstance(Bof3SettingsProbe.class.getClassLoader(),new Class[]{SharedPreferences.class},(o,m,a)->{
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
  Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"breath_of_fire_iii");
  for(int width:new int[]{1240,1920}) {
   View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,new View(context),callback);
   ScrollView page=(ScrollView)get(hud,"settingsPage");LinearLayout column=(LinearLayout)page.getChildAt(0);
   if(args.length==0||!"native-hook".equals(args[0]))Bof3MapStyle.attach(hud,column);
   LinearLayout row=null;int styles=0;
   for(int i=0;i<column.getChildCount();i++)if(column.getChildAt(i) instanceof LinearLayout){
    LinearLayout candidate=(LinearLayout)column.getChildAt(i);
    if(candidate.getChildCount()>0&&candidate.getChildAt(0) instanceof TextView&&"Map Style".contentEquals(((TextView)candidate.getChildAt(0)).getText())){row=candidate;styles++;}
   }
   check(styles==1,"Expected one native Map Style row");
   Spinner spinner=(Spinner)row.getChildAt(1);
   check(spinner.getCount()==2,"Expected two map styles");check(spinner.getItemAtPosition(0).equals("Collision Map"),"Collision label");check(spinner.getItemAtPosition(1).equals("3D Rendering Map"),"Rendering label");
   ((View)get(hud,"settingsHit")).performClick();
   hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
   page.scrollTo(0,Math.max(0,row.getBottom()-page.getHeight()));
   System.out.println("Dropdown bounds "+spinner.getWidth()+"x"+spinner.getHeight()+" density "+context.getResources().getDisplayMetrics().density+" page "+page.getWidth()+"x"+page.getHeight());
   check(spinner.getWidth()>300&&spinner.getHeight()>=(int)(48*context.getResources().getDisplayMetrics().density),"Dropdown too small");
   Rect visible=new Rect();check(spinner.getGlobalVisibleRect(visible)&&visible.height()==spinner.getHeight(),"Dropdown clips after scrolling");
   Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/bof3-settings-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
   spinner.getOnItemSelectedListener().onItemSelected(spinner,spinner.getSelectedView(),1,1);check(Bof3MapStyle.rendering(context),"Rendering selection not retained");
   spinner.getOnItemSelectedListener().onItemSelected(spinner,spinner.getSelectedView(),0,0);check(!Bof3MapStyle.rendering(context),"Collision selection not retained");
   System.out.println(width+"x1080: map labels, scroll access, touch size and both selections passed");
  }
 }
}
