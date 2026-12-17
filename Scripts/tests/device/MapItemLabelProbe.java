import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.ui.MapItemTapLabels;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;

/** Item-label rendering and hit tests without emulator memory writes. */
public final class MapItemLabelProbe {
    public static final class Item {
        public static int id=85;public static String name="Old truncated name";
        public String getKind(){return "pickup";} public int getX(){return 2;}
        public int getY(){return 2;} public int getItemId(){return id;}
        public String getName(){return name;}
    }
    public static final class Scene {
        public List<Item> getUnclaimedMapItems(){return Collections.singletonList(new Item());}
    }
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static void touch(View view,int action,float x,float y){MotionEvent event=MotionEvent.obtain(0,10,action,x,y,0);MapItemTapLabels.touch(view,event);event.recycle();}
    static Object state(View view)throws Exception {Field f=MapItemTapLabels.class.getDeclaredField("states");f.setAccessible(true);return ((Map)f.get(null)).get(view);}
    static Object field(Object state,String name)throws Exception{Field f=state.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(state);}
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);
        Context base=((Context)thread.getMethod("getSystemContext").invoke(ctor.newInstance())).createPackageContext("com.android.shell",0);
        AssetManager assets=AssetManager.class.getConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,args[0]);
        Context context=new RomVersionsProbe.MemoryContext(base,assets);
        for(int width:new int[]{1920,1240}) {
            View view=new View(context);Bitmap output=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(output);
            MapItemTapLabels.update(view,canvas,new Scene(),0,0,2);
            touch(view,0,80,80);touch(view,2,180,80);touch(view,1,180,80);
            check(field(state(view),"label")==null,"Dragging opened an item label");
            touch(view,0,80,80);touch(view,1,80,80);Bitmap label=(Bitmap)field(state(view),"label");
            check(label!=null,"Original item artwork or font missing");
            org.json.JSONObject nativeData;
            try(InputStream input=com.chimeragaming.pixelnavigator.ui.PokemonBundleInput.open(assets,"games/pokemon_unbound/hud/native/native.json")){
                ByteArrayOutputStream data=new ByteArrayOutputStream();byte[] bytes=new byte[4096];for(int count;(count=input.read(bytes))!=-1;)data.write(bytes,0,count);
                nativeData=new org.json.JSONObject(new String(data.toByteArray(),"UTF-8"));
            }
            byte[] widths=(byte[])field(state(view),"widths");org.json.JSONObject chars=nativeData.getJSONObject("characters");
            String fullName=nativeData.getJSONObject("items").getJSONObject(Integer.toString(Item.id)).getString("name");int expectedWidth=58;
            for(int n=0;n<fullName.length();n++)expectedWidth+=widths[chars.getInt(fullName.substring(n,n+1))]&255;
            check(label.getWidth()==expectedWidth,"Legacy truncated map name replaced the native full name");
            check(Color.alpha(label.getPixel(0,0))==0&&Color.alpha(label.getPixel(label.getWidth()-1,35))==0,"Label background is opaque");
            long remaining=(Long)field(state(view),"expires")-SystemClock.uptimeMillis();check(remaining>1800&&remaining<=2000,"Wrong label duration");
            MapItemTapLabels.draw(view,canvas);
            try(FileOutputStream file=new FileOutputStream(args[1]+"-"+width+".png")){output.compress(Bitmap.CompressFormat.PNG,100,file);}
            Field expiry=state(view).getClass().getDeclaredField("expires");expiry.setAccessible(true);expiry.setLong(state(view),SystemClock.uptimeMillis()-1);
            output.eraseColor(Color.TRANSPARENT);MapItemTapLabels.draw(view,canvas);
            check(Color.alpha(output.getPixel(width/2,540))==0,"Expired label remained visible");
            MapItemTapLabels.clear(view);touch(view,0,80,80);touch(view,1,80,80);
            check((Long)field(state(view),"expires")<SystemClock.uptimeMillis(),"Cleared map item retained a hit target");
            Item.id=212;
        }
        System.out.println("PASS: original item picture and font, transparent label, both screen sizes, two-second expiry, drag and stale-hit guards.");
    }
}
