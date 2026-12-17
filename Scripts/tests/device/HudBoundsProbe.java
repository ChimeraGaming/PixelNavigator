import android.content.Context;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import java.lang.reflect.*;
import java.io.*;

public class HudBoundsProbe {
 static Object get(Object object,String name)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);}
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static boolean red(int color){return Color.red(color)>90 && Color.red(color)>Color.green(color)*1.5f && Color.red(color)>Color.blue(color)*1.5f;}
 static boolean stroke(Bitmap image,int left,int top,int right,int bottom){
  for(int y=Math.max(0,top);y<Math.min(image.getHeight(),bottom);y++) for(int x=Math.max(0,left);x<Math.min(image.getWidth(),right);x++) if(red(image.getPixel(x,y)))return true;
  return false;
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  Context context=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
  Field opPackage=context.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(context,"com.android.shell");
  android.app.Application application=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,context);
  Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,application);
  Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
  context.setTheme(context.getApplicationInfo().theme);
  context=new ContextThemeWrapper(context,context.getApplicationInfo().theme){@Override public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}};
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Class<?> function=Class.forName("kotlin.jvm.functions.Function0");
  final int[] hubCalls={0};
  Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->{hubCalls[0]++;return Class.forName("kotlin.Unit").getField("INSTANCE").get(null);});
  for(String game:new String[]{"castlevania_circle_of_the_moon","castlevania_aria_of_sorrow","castlevania_harmony_of_dissonance","dragon_ball_z_legacy_of_goku_ii","dragon_ball_z_legacy_of_goku","metroid_fusion"}) {
   Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),game);
   View tracker=new View(context){@Override protected void onDraw(Canvas canvas){canvas.drawColor(Color.MAGENTA);Paint paint=new Paint();paint.setColor(Color.MAGENTA);canvas.drawRect(-500,-500,getWidth()+500,getHeight()+500,paint);}};
   View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,tracker,callback);
   for(int width:new int[]{1240,1920}) {
    hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
    Rect bounds=(Rect)get(hud,"contentRect");ViewGroup content=(ViewGroup)get(hud,"content");float scale=(Float)get(hud,"artScale");int inset=Math.round(10*scale);
    check(bounds.left>0 && bounds.top>0 && bounds.right<width && bounds.bottom<1080,"Content outside HUD");
    check(content.getLeft()==bounds.left && content.getTop()==bounds.top && content.getRight()==bounds.right && content.getBottom()==bounds.bottom,"Layout does not match measured bounds");
    check(content.getClipChildren() && content.getClipToPadding() && content.getClipToOutline(),"Panel clipping disabled");
    Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/hud-bounds-"+game+"-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}
    check(image.getPixel(bounds.centerX(),bounds.centerY())==Color.MAGENTA,"Tracker did not draw in panel");
    for(int y=0;y<1080;y++)for(int x=0;x<width;x++)if(!bounds.contains(x,y))check(image.getPixel(x,y)!=Color.MAGENTA,"Tracker leaked outside content bounds at "+x+","+y);
    check(stroke(image,bounds.centerX()-20,bounds.bottom,bounds.centerX()+20,1080),"Expanded panel missing bottom border");
    for(int y=bounds.top+(bounds.height()*3/4);y<bounds.bottom-Math.round(24*scale);y++) {
     check(stroke(image,bounds.left-inset,y,bounds.left,y+1),"Expanded panel missing left border at "+y);
     check(stroke(image,bounds.right,y,bounds.right+inset,y+1),"Expanded panel missing right border at "+y);
    }
    Rect hub=(Rect)get(hud,"questsRect"), map=(Rect)get(hud,"mapRect"), settings=(Rect)get(hud,"settingsRect");
    for(String name:new String[]{"quests","map","settings"}) {
     Rect button=(Rect)get(hud,name+"Rect");View hit=(View)get(hud,name+"Hit");
     check(hit.getLeft()==button.left && hit.getTop()==button.top && hit.getRight()==button.right && hit.getBottom()==button.bottom,"Navigation touch bounds do not match artwork");
    }
    if(width==1920) {
     check(Math.abs(hub.height()-map.height())<=1 && Math.abs(map.height()-settings.height())<=1,"Unequal sidebar button heights");
     check(Math.abs((map.top-hub.bottom)-(settings.top-map.bottom))<=1,"Unequal sidebar gaps");
     check(Math.abs(settings.bottom-bounds.bottom)<=Math.round(4*scale),"Sidebar leaves an unused bottom area");
     check(stroke(image,settings.centerX()-20,settings.bottom-3,settings.centerX()+20,settings.bottom+3),"Missing extended Settings bottom border");
    }
    ((View)get(hud,"settingsHit")).performClick();check(get(hud,"activeTab").toString().equals("SETTINGS"),"Settings action failed");
    ((View)get(hud,"mapHit")).performClick();check(get(hud,"activeTab").toString().equals("MAP"),"Map action failed");
    int previousCalls=hubCalls[0];((View)get(hud,"questsHit")).performClick();check(hubCalls[0]==previousCalls+1,"Hub callback failed");
    image.recycle();System.out.println(game+" "+width+"x1080: bounded content, overflow clipping and continuous original side/bottom artwork");
   }
  }
 }
}
