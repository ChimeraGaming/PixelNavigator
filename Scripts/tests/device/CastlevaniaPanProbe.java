import android.content.Context;
import android.graphics.*;
import android.os.Looper;
import android.view.View;
import android.view.MotionEvent;
import java.lang.reflect.*;
import java.util.*;
import java.io.*;
import java.nio.file.*;
import com.chimeragaming.pixelnavigator.games.castlevaniadsv.*;
public class CastlevaniaPanProbe {
 static void set(Object object,String name,Object value)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);f.set(object,value);}
 static Object get(Object object,String name)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);}
 static Bitmap bitmap(Context context,String game,String file)throws Exception {try(InputStream in=context.getAssets().open("games/"+game+"/"+file)){return BitmapFactory.decodeStream(in);}}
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


  for(String game:new String[]{"castlevania_circle_of_the_moon","castlevania_aria_of_sorrow","castlevania_harmony_of_dissonance"}) {
   boolean cotm=game.contains("circle"), harmony=game.contains("harmony");
   View view=cotm?(View)Class.forName("com.chimeragaming.pixelnavigator.games.castlevaniacotm.CastlevaniaCotmTrackingView").getConstructor(Context.class).newInstance(context):new DsvTrackingView(context,game);
   Class<?> sessionClass=Class.forName(view.getClass().getName()+"$Session");Constructor<?> ctor=sessionClass.getDeclaredConstructor();ctor.setAccessible(true);Object session=ctor.newInstance();
   Method load=view.getClass().getDeclaredMethod("loadCatalog",sessionClass);load.setAccessible(true);load.invoke(view,session);
   long roomKey=0;float px=1816.875f,py=1189.25f;Object position;
   if(cotm){set(view,"castle",get(session,"castle"));position=new float[]{3,18,px,py,0,0};}
   else {
    Object room=null;int extent=0;
    for(Object candidate:((Map<?,?>)get(session,"rooms")).values()) {
     int w=(Integer)get(candidate,"width"),h=(Integer)get(candidate,"height");
     if(w>extent){extent=w;room=candidate;}
    }
    roomKey=(Long)get(room,"pointer");px=(Integer)get(room,"width")/2f;py=(Integer)get(room,"height")/2f;
    set(view,"current",room);set(view,"bitmap",bitmap(context,game,(String)get(room,"file")));
    position=dsvFrame(roomKey,px,py,harmony);
   }
   set(view,"position",position);set(view,"detected",true);
   Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),game);
   Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
   View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
   Method accept=view.getClass().getDeclaredMethod("acceptPosition",cotm?float[].class:DsvCoordinates.Frame.class);accept.setAccessible(true);
   Method center=view.getClass().getDeclaredMethod("centerPlayer");center.setAccessible(true);
   for(int width:new int[]{1240,1920}) {
    set(view,"following",true);hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
    if(cotm)set(view,"zoom",12f);
    else {Method zoom=view.getClass().getDeclaredMethod("zoomTo",float.class);zoom.setAccessible(true);zoom.invoke(view,Math.min(4f,scale(view,false)*3));}
    accept.invoke(view,position);center.invoke(view);
    float originalX=(Float)get(view,"panX"),originalY=(Float)get(view,"panY");
    drag(view,view.getWidth()/2f,view.getHeight()/2f);
    float manualX=(Float)get(view,"panX"),manualY=(Float)get(view,"panY");
    check(!(Boolean)get(view,"following") && Math.abs(manualX-originalX)>70 && Math.abs(manualY-originalY)>40,"Zoomed drag must move both axes");
    Bitmap image=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);
    for(int repeat=0;repeat<20;repeat++) {
     Object same=cotm?((float[])position).clone():dsvFrame(roomKey,px,py,harmony);
     accept.invoke(view,same);image.eraseColor(Color.TRANSPARENT);view.draw(canvas);
     near((Float)get(view,"panX"),manualX,"Stationary redraw resets horizontal pan");near((Float)get(view,"panY"),manualY,"Stationary redraw resets vertical pan");
    }
    float focusX=view.getWidth()/2f,focusY=view.getHeight()*.6f,oldScale=scale(view,cotm);
    float worldX=(focusX-manualX)/oldScale,worldY=(focusY-manualY)/oldScale;
    pinch(view,focusX,focusY);
    float newScale=scale(view,cotm);
    check(newScale>oldScale*1.05f && !(Boolean)get(view,"following"),"Pinch while browsing must zoom without following");
    near((focusX-(Float)get(view,"panX"))/newScale,worldX,"Pinch loses horizontal browsing focus");near((focusY-(Float)get(view,"panY"))/newScale,worldY,"Pinch loses vertical browsing focus");
    float browseX=(Float)get(view,"panX"),browseY=(Float)get(view,"panY");
    accept.invoke(view,cotm?new float[]{3,18,px+5,py+7,0,0}:dsvFrame(roomKey,px+5,py+7,harmony));
    check((Boolean)get(view,"following"),"Player movement must resume following");
    check(Math.abs((Float)get(view,"panX")-browseX)>30 || Math.abs((Float)get(view,"panY")-browseY)>30,"Movement must snap back from browsing");
    near(scale(view,cotm),newScale,"Movement changes zoom level");
    image.eraseColor(Color.TRANSPARENT);view.draw(canvas);
    try(FileOutputStream out=new FileOutputStream("/data/local/tmp/pan-"+game+"-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}
    image.recycle();accept.invoke(view,position);
    System.out.println(game+" "+width+"x1080: real zoomed drag, 20 stationary update/pulse redraws, browsing pinch focus, movement resumes follow with zoom retained");
   }
   ((java.util.concurrent.ScheduledExecutorService)get(session,"worker")).shutdownNow();
  }
 }
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static void near(float actual,float expected,String message){check(Math.abs(actual-expected)<.02f,message+": "+actual+" != "+expected);}
 static Object dsvFrame(long room,float x,float y,boolean harmony)throws Exception {
  Constructor<?> ctor=DsvCoordinates.Frame.class.getDeclaredConstructors()[0];ctor.setAccessible(true);
  return ctor.newInstance(room,x,y,0f,0f,new byte[harmony?64:68],0,0,0,new float[6]);
 }
 static float scale(View view,boolean cotm)throws Exception {
  if(!cotm)return (Float)get(view,"scale");Method method=view.getClass().getDeclaredMethod("scale");method.setAccessible(true);return (Float)method.invoke(view);
 }
 static void event(View view,long down,long time,int action,float x,float y){
  MotionEvent event=MotionEvent.obtain(down,time,action,x,y,0);view.onTouchEvent(event);event.recycle();
 }
 static long gestureTime;
 static long nextGesture(){gestureTime=Math.max(android.os.SystemClock.uptimeMillis(),gestureTime+600);return gestureTime;}
 static void drag(View view,float x,float y){long now=nextGesture();event(view,now,now,MotionEvent.ACTION_DOWN,x,y);event(view,now,now+32,MotionEvent.ACTION_MOVE,x-120,y+80);event(view,now,now+64,MotionEvent.ACTION_UP,x-120,y+80);}
 static void two(View view,long down,long time,int action,float x,float y,float span){
  MotionEvent.PointerProperties[] properties=new MotionEvent.PointerProperties[2];MotionEvent.PointerCoords[] coords=new MotionEvent.PointerCoords[2];
  for(int i=0;i<2;i++){properties[i]=new MotionEvent.PointerProperties();properties[i].id=i;properties[i].toolType=MotionEvent.TOOL_TYPE_FINGER;coords[i]=new MotionEvent.PointerCoords();coords[i].x=x+(i==0?-span/2:span/2);coords[i].y=y;coords[i].pressure=1;coords[i].size=1;}
  MotionEvent event=MotionEvent.obtain(down,time,action,2,properties,coords,0,0,1,1,0,0,android.view.InputDevice.SOURCE_TOUCHSCREEN,0);view.onTouchEvent(event);event.recycle();
 }
 static void pinch(View view,float x,float y){long now=nextGesture();
  event(view,now,now,MotionEvent.ACTION_DOWN,x-200,y);
  two(view,now,now+16,MotionEvent.ACTION_POINTER_DOWN | (1<<MotionEvent.ACTION_POINTER_INDEX_SHIFT),x,y,400);
  two(view,now,now+32,MotionEvent.ACTION_MOVE,x,y,520);
  two(view,now,now+48,MotionEvent.ACTION_MOVE,x,y,700);
  two(view,now,now+64,MotionEvent.ACTION_POINTER_UP | (1<<MotionEvent.ACTION_POINTER_INDEX_SHIFT),x,y,700);
  event(view,now,now+80,MotionEvent.ACTION_UP,x-350,y);
 }
}
