import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.Executor;

/** Isolated original-map previews. This process has no emulator client or RAM writes. */
public class UnboundMapBrowserProbe {
    static final class Scene {
        final Object location;final Bitmap bitmap,player;final List remaining;
        public Scene(Object location,Bitmap bitmap,Bitmap player,List items,List remaining,List objects,List sprites,Set suppressed,Object flags,List encounters,Object surface)throws Exception{
            this.location=location;this.bitmap=bitmap;this.player=player;this.remaining=remaining;
            Class<?> nativeScene=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonunbound.UnboundTrackingView$DisplayedMap");
            Constructor<?> ctor=nativeScene.getDeclaredConstructors()[0];ctor.setAccessible(true);
            ctor.newInstance(location,bitmap,player,items,remaining,objects,sprites,suppressed,flags,encounters,surface);
        }
        public Object getLocation(){return location;}public Bitmap getBitmap(){return bitmap;}
        public Object getFlagSnapshot(){return null;}public Object getEncounterSurface(){return null;}
        public Bitmap getPlayerBitmap(){return player;}
        public List getUnclaimedMapItems(){return remaining;}
    }
    public static final class PreviewView extends View {
        public PossibleCatchesPanel possibleCatchesPanel=new PossibleCatchesPanel(2.3f,2.3f);
        public Object mapItemCatalog,mapObjectCatalog;
        public List<Runnable> queue=new ArrayList<>();public Executor worker=queue::add;
        final String directory;
        PreviewView(Context context,String directory)throws Exception{super(context);this.directory=directory;
            mapItemCatalog=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonunbound.UnboundMapItemCatalog").getConstructor(Context.class).newInstance(context);
            mapObjectCatalog=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonunbound.UnboundMapObjectCatalog").getConstructor(Context.class).newInstance(context);}
        public Bitmap loadMapBitmap(String name){return BitmapFactory.decodeFile(directory+"/"+name.substring(name.lastIndexOf('/')+1));}
        public void drawAuthoredObjects(Canvas canvas,Scene scene,float left,float top,float scale){}
        public void drawHiddenItems(Canvas canvas,Scene scene,float left,float top,float scale){}
        public void drawItemPulses(Canvas canvas,Scene scene,float left,float top,float scale){}
        @Override public boolean post(Runnable runnable){runnable.run();return true;}
        void finish(){while(!queue.isEmpty())queue.remove(0).run();}
    }
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static Object field(Object object,String name)throws Exception{Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);}
    static Object state(View view)throws Exception{Field f=UnboundMapBrowser.class.getDeclaredField("states");f.setAccessible(true);return ((Map)f.get(null)).get(view);}
    static Scene live(int x)throws Exception{
        Class<?> location=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonunbound.UnboundLocation");
        return new Scene(location.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(x,15,43,1,0x74e170,0xb6b220),Bitmap.createBitmap(960,640,Bitmap.Config.ARGB_8888),Bitmap.createBitmap(32,32,Bitmap.Config.ARGB_8888),Collections.emptyList(),Collections.emptyList(),Collections.emptyList(),Collections.emptyList(),Collections.emptySet(),null,Collections.emptyList(),null);
    }
    static void event(View view,int action,float x,float y){MotionEvent e=MotionEvent.obtain(0,10,action,x,y,0);check(UnboundMapBrowser.touch(view,e),"Preview touch escaped");e.recycle();}
    static void tap(View view,float x,float y){event(view,0,x,y);event(view,1,x,y);}
    static RectF target(View view,String destination)throws Exception{
        for(Object t:(List)field(state(view),"targets"))if(field(t,"destination").equals(destination))return (RectF)field(t,"bounds");throw new AssertionError("Missing exit to "+destination);
    }
    public static void main(String[] args)throws Exception{
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);
        Context base=((Context)thread.getMethod("getSystemContext").invoke(ctor.newInstance())).createPackageContext("com.android.shell",0);
        AssetManager assets=AssetManager.class.getConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,args[0]);
        if(args.length>3)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,args[3]);Context context=new RomVersionsProbe.MemoryContext(base,assets);
        for(int width:new int[]{1920,1240}){
            PreviewView view=new PreviewView(context,args[1]);view.layout(0,0,width,1080);Scene live=live(40);
            Bitmap output=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(output);
            check(!UnboundMapBrowser.draw(view,canvas,live),"Live map incorrectly intercepted");
            UnboundMapBrowser.update(view,canvas,live,0,0,1);RectF first=target(view,"43:0");
            event(view,0,first.centerX(),first.centerY());event(view,2,first.centerX()+60,first.centerY());event(view,1,first.centerX()+60,first.centerY());
            check(field(state(view),"current")==null,"Exit drag navigated");
            tap(view,first.centerX(),first.centerY());check(field(state(view),"current").equals("43:0"),"Wrong native ladder destination");view.finish();
            check(UnboundMapBrowser.draw(view,canvas,live)&&field(state(view),"preview")!=null,"Destination map missing");
            check(UnboundMapBrowser.draw(view,canvas,null)&&field(state(view),"current").equals("43:0"),"Temporary missing RAM snapshot cancelled preview");
            Field progress=state(view).getClass().getDeclaredField("caveProgress");progress.setAccessible(true);
            progress.setInt(state(view),4);UnboundMapBrowser.draw(view,canvas,live);
            check(field(state(view),"passage")!=null,"Original story-opened entrance missing");
            RectF passage=target(view,"43:5");float fit=1080f/480f,left=(width-480*fit)/2;
            check(passage.contains(left+40*fit,120*fit),"Visible passage artwork is outside its exit touch target");
            progress.setInt(state(view),0);
            Field labelStates=MapItemTapLabels.class.getDeclaredField("states");labelStates.setAccessible(true);Object labels=((Map)labelStates.get(null)).get(view);
            List itemTargets=(List)field(labels,"targets");check(!itemTargets.isEmpty(),"Preview map item targets missing");Object item=itemTargets.get(0);
            tap(view,((Number)field(item,"x")).floatValue(),((Number)field(item,"y")).floatValue());
            check(field(state(view),"current").equals("43:0")&&field(labels,"label")!=null,"Item tap reset browsing or failed to show picture/name");
            Bitmap label=(Bitmap)field(labels,"label");check(Color.alpha(label.getPixel(0,0))==0,"Preview item label background is opaque");
            UnboundMapBrowser.draw(view,canvas,live);
            RectF next=target(view,"43:1");tap(view,next.centerX(),next.centerY());view.finish();check(UnboundMapBrowser.draw(view,canvas,live),"Chained map missing");
            check(field(state(view),"current").equals("43:1"),"Chained exit did not follow native link");
            RectF third=target(view,"43:2");tap(view,third.centerX(),third.centerY());view.finish();check(UnboundMapBrowser.draw(view,canvas,live),"Third map missing");
            for(int hop=0;hop<30;hop++){
                String destination=hop%2==0?"43:1":"43:2";RectF exit=target(view,destination);
                tap(view,exit.centerX(),exit.centerY());view.finish();
                check(UnboundMapBrowser.draw(view,canvas,null),"RAM gap interrupted a long browsing chain");
                check(field(state(view),"current").equals(destination),"Browsing chain reset at hop "+hop);
                check(UnboundMapBrowser.draw(view,canvas,live),"Stationary live snapshot reset a long browsing chain");
            }
            try(FileOutputStream file=new FileOutputStream(args[2]+"-"+width+".png")){output.compress(Bitmap.CompressFormat.PNG,100,file);}
            event(view,0,10,800);event(view,2,200,800);event(view,1,200,800);check(field(state(view),"current")!=null,"Panning reset browsing");
            tap(view,10,800);check(UnboundMapBrowser.draw(view,canvas,live),"Empty-map tap cancelled browsing");
            android.widget.FrameLayout hudMap=new android.widget.FrameLayout(context);hudMap.addView(view);
            UnboundMapBrowser.returnToLive(hudMap);check(!UnboundMapBrowser.draw(view,canvas,live),"HUD Map tap failed to return live");
            UnboundMapBrowser.update(view,canvas,live,0,0,1);tap(view,first.centerX(),first.centerY());view.finish();
            check(!UnboundMapBrowser.draw(view,canvas,live(41)),"Character movement did not reset browsing");
            UnboundMapBrowser.update(view,canvas,live,0,0,1);tap(view,first.centerX(),first.centerY());
            tap(view,10,800);check(field(state(view),"current")!=null,"Empty-map tap cancelled a pending map load");
            UnboundMapBrowser.returnToLive(hudMap);view.finish();check(field(state(view),"preview")==null&&field(state(view),"current")==null,"Late map load resurrected cancelled preview");
            UnboundMapBrowser.update(view,canvas,live,0,0,1);tap(view,first.centerX(),first.centerY());UnboundMapBrowser.cancel(view);view.finish();
            check(!UnboundMapBrowser.draw(view,canvas,live),"Battle cancellation retained preview");
        }
        System.out.println("PASS: native destinations, 30 chained exits with missing RAM snapshots, original story passage, preview item picture/name and transparency, both screen sizes, drag rejection, empty-map tap persistence, HUD Map reset, movement reset, delayed-load cancellation and battle reset. No emulator writes.");
    }
}
