import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.View;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;

/** Replays a frozen Mariomon party record without emulator reads or inputs. */
public final class GbaPartyFooterProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static Object allocate(Class<?> type)throws Exception{
        Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field field=unsafe.getDeclaredField("theUnsafe");field.setAccessible(true);
        return unsafe.getMethod("allocateInstance",Class.class).invoke(field.get(null),type);
    }
    public static void main(String[] args)throws Exception{
        Context context=DexLayoutProbe.context();
        Class<?> readerType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader");
        Class<?> formatType=Class.forName(readerType.getName()+"$Format");
        Object reader=allocate(readerType);
        DexLayoutProbe.set(reader,"format",formatType.getField("STANDARD_ENCRYPTED").get(null));
        DexLayoutProbe.set(reader,"requireValidChecksum",true);
        DexLayoutProbe.set(reader,"gameId","mariomon");
        Method inspect=DexLayoutProbe.method(readerType,"inspect",byte[].class);
        byte[] ordinary=Files.readAllBytes(Paths.get(args[0]+"/chuckya.bin")),egg=Files.readAllBytes(Paths.get(args[0]+"/egg.bin"));
        Object first=inspect.invoke(reader,(Object)ordinary),second=inspect.invoke(reader,(Object)egg);
        check(first!=null&&second!=null,"Frozen party records must decode");
        check(!second.getClass().getField("egg").getBoolean(first),"Chuckya must remain a hatched party member");
        check(second.getClass().getField("egg").getBoolean(second),"Verified Mariomon Egg flag must reach the tracker snapshot");
        int species=(Integer)second.getClass().getMethod("getSpeciesId").invoke(second);
        boolean shiny=(Boolean)second.getClass().getMethod("isShiny").invoke(second);
        Object copy=second.getClass().getMethod("copy",int.class,boolean.class).invoke(second,species,shiny);
        check(copy.equals(second),"Copy must preserve Egg metadata");
        copy.getClass().getField("egg").setBoolean(copy,false);
        check(!copy.equals(second),"Hatching must change snapshot equality");
        check(copy.hashCode()!=second.hashCode(),"Hatching must change snapshot hash");
        Class<?> footer=Class.forName("com.chimeragaming.pixelnavigator.ui.GbaPartyFooter");
        Method flag=footer.getMethod("egg",byte[].class,String.class,String.class,int.class);
        byte[] damaged=egg.clone();damaged[36]^=1;
        check(!(Boolean)flag.invoke(null,damaged,"STANDARD_ENCRYPTED","mariomon",species),"Checksum failure cannot certify an Egg");
        check(!(Boolean)flag.invoke(null,Arrays.copyOf(egg,96),"STANDARD_ENCRYPTED","mariomon",species),"Custom record sizes remain unsupported");
        check(!(Boolean)flag.invoke(null,egg,"ROGUE_ENCRYPTED","pokemon_emerald_rogue",species),"Unverified Rogue fields remain unsupported");
        Class<?> member=Class.forName("com.chimeragaming.pixelnavigator.ui.HudPartyMember");
        Object concealed=member.getMethod("forEgg").invoke(null);
        check((Integer)member.getMethod("getSpeciesId").invoke(concealed)==0,"Egg footer cannot expose its future species");
        check("Egg".equals(member.getMethod("getName").invoke(concealed)),"Egg footer label");
        check(member.getMethod("getSprite").invoke(concealed)==null,"Egg footer cannot expose hatched artwork");
        check(!(Boolean)member.getMethod("isShiny").invoke(concealed),"Egg footer cannot expose shiny identity");
        Class<?> assets=Class.forName("com.chimeragaming.pixelnavigator.games.generic.FireRedAssetCatalog");
        Object catalog=assets.getConstructor(Context.class,Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack"),String.class).newInstance(context,null,"mariomon");
        Bitmap original=(Bitmap)assets.getMethod("sprite",int.class,boolean.class).invoke(catalog,913,true);
        check(original!=null,"Original Chuckya artwork remains available");
        Object unchanged=member.getConstructor(int.class,String.class,Bitmap.class,boolean.class).newInstance(913,"CHUCKYA",original,true);
        Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
        Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"mariomon");
        Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(object,call,params)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
        View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,new View(context),callback);
        Method draw=DexLayoutProbe.method(hud.getClass(),"drawParty",Canvas.class,RectF.class,java.util.List.class);
        for(int width:new int[]{1920,1240}){
            hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));
            hud.layout(0,0,width,1080);
            Object geometry=DexLayoutProbe.get(hud,"layout");
            RectF art=(RectF)geometry.getClass().getMethod("getParty").invoke(geometry);
            RectF bounds=(RectF)DexLayoutProbe.method(hud.getClass(),"artRect",RectF.class).invoke(hud,art);
            check(bounds.width()>0&&bounds.height()>0,"Measured footer bounds at "+width);
            Bitmap bitmap=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);
            draw.invoke(hud,new Canvas(bitmap),bounds,Arrays.asList(unchanged,concealed));
            try(FileOutputStream output=new FileOutputStream(args[0]+"/footer-"+width+".png")){bitmap.compress(Bitmap.CompressFormat.PNG,100,output);}
        }
        System.out.println("PASS: frozen Mariomon Egg metadata, checksum/custom guards, hatching equality and shared footer concealment at 1920/1240.");
        System.exit(0);
    }
}
