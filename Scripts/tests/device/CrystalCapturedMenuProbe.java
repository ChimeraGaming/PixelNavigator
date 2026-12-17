import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorSpace;
import android.graphics.Typeface;
import android.os.Looper;
import android.view.View;
import com.chimeragaming.pixelnavigator.ui.CrystalNativeMenus;
import com.chimeragaming.pixelnavigator.ui.PokemonRamReader;
import java.io.FileOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Collections;
import java.util.List;

/** Offline visual replay of a captured Crystal snapshot. No emulator client is created. */
public final class CrystalCapturedMenuProbe {
    public static final class Telemetry {public List<Object> getParty(){return Collections.emptyList();}}
    public static final class Tracker extends View {
        byte[] ram;
        int link;
        private Tracker(){super(null);}
        public byte[] pokemonRam(){return ram;}
        public int pokemonLinkMode(){return link;}
        public Telemetry hudTelemetry(){return new Telemetry();}
    }
    static Object allocate(Class<?> type)throws Exception{Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field f=unsafe.getDeclaredField("theUnsafe");f.setAccessible(true);return unsafe.getMethod("allocateInstance",Class.class).invoke(f.get(null),type);}
    static Object get(Object target,String name)throws Exception{Field f=target.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(target);}
    static void save(Bitmap image,String path)throws Exception{try(FileOutputStream out=new FileOutputStream(path)){image.compress(Bitmap.CompressFormat.PNG,100,out);}}
    public static void main(String[] args)throws Exception{
        Looper.prepareMainLooper();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> activity=Class.forName("android.app.ActivityThread");Constructor<?> ctor=activity.getDeclaredConstructor();ctor.setAccessible(true);Object thread=ctor.newInstance();
        Context system=(Context)activity.getMethod("getSystemContext").invoke(thread);
        Context context=system.createPackageContext("com.chimeragaming.pixelnavigator",3);
        context.getAssets().getClass().getMethod("addAssetPath",String.class).invoke(context.getAssets(),args[2]);
        Tracker tracker=(Tracker)allocate(Tracker.class);tracker.ram=Files.readAllBytes(Paths.get(args[0]));java.nio.file.Path fixed=Paths.get(args[0]).getParent().resolve("c000.bin");if(Files.exists(fixed))tracker.link=Files.readAllBytes(fixed)[0x2dc]&255;
        PokemonRamReader reader=new PokemonRamReader(context,tracker,"pokemon_crystal_awakening");
        CrystalNativeMenus menu=new CrystalNativeMenus(context,()->{});menu.party(reader.party());menu.bag(reader.bag());
        menu.gender((tracker.ram[0x472]&1)!=0);
        Files.createDirectories(Paths.get(args[1]));
        for(String page:new String[]{"Bag","Party","Info"}){
            menu.show(page.equals("Info")?"Party":page,page.equals("Info")?0:-1);
            for(int width:new int[]{1240,1920}){
                Field epoch=CrystalNativeMenus.class.getDeclaredField("animationStarted");epoch.setAccessible(true);epoch.setLong(menu,android.os.SystemClock.uptimeMillis()-370);
                menu.layout(0,0,width,1080);
                Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888,true,ColorSpace.get(ColorSpace.Named.DISPLAY_P3));menu.draw(new Canvas(image));save(image,args[1]+"/"+page.toLowerCase()+"-"+width+".png");image.recycle();
            }
            save((Bitmap)get(menu,"image"),args[1]+"/"+page.toLowerCase()+"-160.png");
        }
        System.out.println("Captured Crystal Party "+reader.party().size()+", held "+reader.party().get(0).held+", HP "+reader.party().get(0).hp+"/"+reader.party().get(0).maxHp);
        System.exit(0);
    }
}
