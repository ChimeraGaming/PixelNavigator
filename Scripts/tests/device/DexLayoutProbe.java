import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Typeface;
import android.os.Looper;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.GridView;
import java.io.FileOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Map;
import java.util.concurrent.ExecutorService;

/** Exercise the production Dex layout without an activity, RAM reads or forced child layout. */
public final class DexLayoutProbe {
    static Field field(Class<?> type,String name)throws Exception{Field value=type.getDeclaredField(name);value.setAccessible(true);return value;}
    static Object get(Object object,String name)throws Exception{return field(object.getClass(),name).get(object);}
    static void set(Object object,String name,Object value)throws Exception{field(object.getClass(),name).set(object,value);}
    static Method method(Class<?> type,String name,Class<?>... parameters)throws Exception{Method value=type.getDeclaredMethod(name,parameters);value.setAccessible(true);return value;}
    static View find(View view,Class<?> kind){if(kind.isInstance(view))return view;if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++){View found=find(((ViewGroup)view).getChildAt(i),kind);if(found!=null)return found;}return null;}
    static void check(boolean condition,String description){if(!condition)throw new AssertionError(description);}
    static void layout(View hud,GridView grid,int width)throws Exception{
        dispatch(grid);
        hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));
        hud.layout(0,0,width,1080);
    }
    static SharedPreferences preferences(){return (SharedPreferences)Proxy.newProxyInstance(DexLayoutProbe.class.getClassLoader(),new Class[]{SharedPreferences.class},(object,call,args)->{
        if(call.getName().equals("getAll"))return java.util.Collections.emptyMap();
        if(call.getName().equals("contains"))return false;
        if(call.getName().startsWith("get"))return args[1];
        return null;
    });}
    static void dispatch(GridView grid)throws Exception{
        Object listeners=field(View.class,"mListenerInfo").get(grid);
        if(listeners==null)return;
        @SuppressWarnings("unchecked") java.util.List<Object> changes=(java.util.List<Object>)field(listeners.getClass(),"mOnLayoutChangeListeners").get(listeners);
        if(changes!=null)for(Object change:changes)if(change instanceof Runnable)((Runnable)change).run();
    }
    static void settings()throws Exception{
        Object manager=Class.forName("android.app.ActivityManager").getMethod("getService").invoke(null);
        Method acquire=null;for(Method call:manager.getClass().getMethods())if(call.getName().equals("getContentProviderExternal"))acquire=call;
        Object[] params=new Object[acquire.getParameterCount()];Class<?>[] types=acquire.getParameterTypes();int strings=0;
        for(int i=0;i<params.length;i++)params[i]=types[i]==String.class?(strings++==0?"settings":"DexLayoutProbe"):types[i]==int.class?0:types[i]==android.os.IBinder.class?new android.os.Binder():null;
        Object provider=get(acquire.invoke(manager,params),"provider");
        for(String namespace:new String[]{"Config","System","Secure","Global"}){
            Object cache=field(Class.forName("android.provider.Settings$"+namespace),"sNameValueCache").get(null);
            set(get(cache,"mProviderHolder"),"mContentProvider",provider);
        }
    }
    static Context context()throws Exception{
        Looper.prepareMainLooper();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> activity=Class.forName("android.app.ActivityThread");Constructor<?> constructor=activity.getDeclaredConstructor();constructor.setAccessible(true);Object thread=constructor.newInstance();
        Context system=(Context)activity.getMethod("getSystemContext").invoke(thread);set(system,"mOpPackageName","com.android.shell");
        Context base=system.createPackageContext("com.chimeragaming.pixelnavigator",3);set(base,"mOpPackageName","com.android.shell");
        android.app.Application application=new android.app.Application();method(android.app.Application.class,"attach",Context.class).invoke(application,base);
        field(activity,"mInitialApplication").set(thread,application);field(activity,"sCurrentActivityThread").set(null,thread);base.setTheme(base.getApplicationInfo().theme);
        set(get(base,"mPackageInfo"),"mApplication",application);settings();
        @SuppressWarnings("unchecked") Map<String,Object> namespaces=(Map<String,Object>)field(Class.forName("android.provider.DeviceConfig"),"sNamespaces").get(null);
        namespaces.put("widget",new android.util.Pair<Object,Integer>(null,1));
        for(Field item:Class.forName("android.provider.DeviceConfig").getDeclaredFields())if(item.getName().startsWith("NAMESPACE_")&&item.getType()==String.class){item.setAccessible(true);namespaces.put((String)item.get(null),new android.util.Pair<Object,Integer>(null,1));}
        return new ContextThemeWrapper(base,base.getApplicationInfo().theme){
            @Override public SharedPreferences getSharedPreferences(String name,int mode){return preferences();}
            @Override public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}
        };
    }
    public static void main(String[] args)throws Exception{
        Context context=context();
        if("empty-fixture".equals(args[0])){
            android.widget.LinearLayout body=new android.widget.LinearLayout(context);body.setOrientation(android.widget.LinearLayout.VERTICAL);
            GridView grid=new GridView(context);grid.setAdapter(new android.widget.ArrayAdapter<String>(context,android.R.layout.simple_list_item_1,new String[0]));
            body.addView(grid,new android.widget.LinearLayout.LayoutParams(-1,0,1));
            Class.forName("com.chimeragaming.pixelnavigator.ui.PokemonDexLayout").getMethod("install",GridView.class).invoke(null,grid);
            for(int width:new int[]{1920,1240}){
                for(int pass=0;pass<3;pass++)layout(body,grid,width);
                View empty=grid.getEmptyView();
                check(empty instanceof android.widget.TextView&&empty.getVisibility()==View.VISIBLE,"Unavailable catalog explanation visible");
                check(((android.widget.TextView)empty).getText().toString().contains("unavailable"),"Precise unavailable catalog message");
                check(empty.getWidth()>0&&empty.getHeight()>0,"Unavailable catalog message has room at "+width);
            }
            System.out.println("Empty adapter fixture passed unavailable catalog message at both widths; no game catalog or native parity is certified.");
            System.exit(0);
        }
        try {System.out.println("Installed MainActivity override: "+Class.forName("com.chimeragaming.pixelnavigator.MainActivity").getDeclaredMethod("onNewIntent",android.content.Intent.class));}
        catch(NoSuchMethodException missing){System.out.println("Installed MainActivity has no onNewIntent override.");}
        Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
        Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(object,call,params)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
        for(String id:args[0].split(",")){
            Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),id);
            View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,new View(context),callback);
            View dex=(View)get(hud,"dexPage");
            check(dex!=null,id+" has a Dex page for the Pokemon category");
            ((View)get(hud,"dexHit")).performClick();
            check("DEX".equals(String.valueOf(get(hud,"activeTab"))),id+" Dex navigation must not fall back to Map");
            GridView grid=(GridView)find(dex,GridView.class);EditText search=(EditText)find(dex,EditText.class);
            int count=grid.getAdapter().getCount();
            if(count==0){
                for(int width:new int[]{1920,1240}){
                    layout(hud,grid,width);layout(hud,grid,width);layout(hud,grid,width);
                    View empty=grid.getEmptyView();
                    check(empty instanceof android.widget.TextView&&empty.getVisibility()==View.VISIBLE,id+" explains unavailable Dex data");
                    check(((android.widget.TextView)empty).getText().toString().contains("unavailable"),id+" precise Dex data message");
                    check(empty.getWidth()>0&&empty.getHeight()>0,id+" unavailable message has room at "+width);
                }
                ((ExecutorService)get(dex,"caughtExecutor")).shutdownNow();
                System.out.println(id+" passed Dex navigation and unavailable data message at both widths.");
                continue;
            }
            grid.addOnLayoutChangeListener((view,left,top,right,bottom,oldLeft,oldTop,oldRight,oldBottom)->System.out.println(id+" grid layout event "+(right-left)+"x"+(bottom-top)+" children="+((GridView)view).getChildCount()));
            for(int width:new int[]{1920,1240})for(int pass=0;pass<3;pass++){
                layout(hud,grid,width);
                System.out.println(id+" width="+width+" pass="+pass+" dex="+dex.getWidth()+"x"+dex.getHeight()+" grid="+grid.getWidth()+"x"+grid.getHeight()+" measured="+grid.getMeasuredWidth()+"x"+grid.getMeasuredHeight()+" columns="+grid.getNumColumns()+" entries="+grid.getAdapter().getCount()+" children="+grid.getChildCount()+" requested="+grid.isLayoutRequested());
                if(args.length>1&&pass==2){Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));try(FileOutputStream file=new FileOutputStream(args[1]+"/"+id+"-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,file);}image.recycle();}
                if(pass==2){
                    check(grid.getChildCount()>0,id+" visible rows at "+width);
                    check(grid.getAdapter().getCount()==count,id+" complete roster at "+width);
                    for(int row=0;row<grid.getChildCount();row++){
                        ViewGroup content=(ViewGroup)((ViewGroup)grid.getChildAt(row)).getChildAt(0);
                        check(content.getChildAt(2).getWidth()>0,id+" labels have room at "+width);
                    }
                }
            }
            search.setText("1");layout(hud,grid,1240);layout(hud,grid,1240);
            check(grid.getAdapter().getCount()>0&&grid.getAdapter().getCount()<count,id+" numeric filtering");
            check(grid.getChildCount()>0,id+" filtered rows visible");
            search.setText("NoPokemonMatchesThisFixture");layout(hud,grid,1240);layout(hud,grid,1240);
            check(grid.getAdapter().getCount()==0,id+" empty search result");
            check(grid.getEmptyView()!=null&&grid.getEmptyView().getVisibility()==View.VISIBLE,id+" empty search explanation visible");
            search.setText("");layout(hud,grid,1240);layout(hud,grid,1240);
            check(grid.getAdapter().getCount()==count,id+" clear search restores roster");
            check(grid.getChildAt(0).performClick(),id+" row opens detail");
            check(find(dex,GridView.class)==null,id+" detail replaces index");
            method(dex.getClass(),"showIndex").invoke(dex);
            grid=(GridView)find(dex,GridView.class);layout(hud,grid,1920);layout(hud,grid,1920);layout(hud,grid,1920);
            check(grid.getChildCount()>0&&grid.getAdapter().getCount()==count,id+" returning to index keeps rows");
            System.out.println(id+" passed both widths, search, clear search, detail and index return without forced grid layout.");
            ((ExecutorService)get(dex,"caughtExecutor")).shutdownNow();
        }
        System.exit(0);
    }
}
