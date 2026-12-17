import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.View;
import java.io.FileOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Collections;

/** Verify the original Egg asset and concealed footer without game inputs. */
public final class PokemonEggArtworkProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception{
        Context base=DexLayoutProbe.context();
        Constructor<?> constructor=AssetManager.class.getDeclaredConstructor();constructor.setAccessible(true);
        AssetManager assets=(AssetManager)constructor.newInstance();
        Method add=AssetManager.class.getMethod("addAssetPath",String.class);
        check((Integer)add.invoke(assets,args[0])>0,"Installed assets available");
        check((Integer)add.invoke(assets,args[1])>0,"Original Egg fixture asset available");
        Context context=new ContextWrapper(base){@Override public AssetManager getAssets(){return assets;}};
        Class<?> artwork=Class.forName("com.chimeragaming.pixelnavigator.ui.PokemonEggArtwork");
        Method load=artwork.getMethod("load",Context.class,String.class);
        for(String other:new String[]{"pokemon_hearth","pokemon_clover","pokemon_crystal_awakening","Mariomon","mariomon/../pokemon_clover"})
            check(load.invoke(null,context,other)==null,"No Egg artwork substitution for "+other);
        Bitmap picture=(Bitmap)load.invoke(null,context,"mariomon");
        check(picture!=null&&picture.getWidth()==14&&picture.getHeight()==14,"Original 14x14 Egg dimensions");
        int visible=0;for(int y=0;y<14;y++)for(int x=0;x<14;x++)if((picture.getPixel(x,y)>>>24)!=0)visible++;
        check(visible==146,"Original captured Egg has 146 nontransparent pixels");
        check((picture.getPixel(0,0)>>>24)==0,"Original Egg corner remains transparent");
        check(picture.getPixel(7,7)==0xffffffff,"Original captured Egg center color");
        check(load.invoke(null,context,"mariomon")==picture,"Original Egg cache reuse");
        Class<?> member=Class.forName("com.chimeragaming.pixelnavigator.ui.HudPartyMember");
        Method factory=member.getMethod("forEgg",Context.class,String.class);
        Object egg=factory.invoke(null,context,"mariomon");
        check("Egg".equals(member.getMethod("getName").invoke(egg)),"Egg name remains concealed");
        check((Integer)member.getMethod("getSpeciesId").invoke(egg)==0,"Egg future species remains concealed");
        check(!(Boolean)member.getMethod("isShiny").invoke(egg),"Egg shiny identity remains concealed");
        check(member.getMethod("getSprite").invoke(egg)==picture,"Original Egg reaches footer member");
        Object unsupported=factory.invoke(null,context,"pokemon_hearth");
        check(member.getMethod("getSprite").invoke(unsupported)==null,"Unsupported game keeps no substituted picture");
        if(!"packed".equals(args[3])){
            Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
            Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"mariomon");
            Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(object,call,params)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
            View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(base,profile,new View(base),callback);
            Method draw=DexLayoutProbe.method(hud.getClass(),"drawParty",Canvas.class,RectF.class,java.util.List.class);
            for(int width:new int[]{1920,1240}){
                hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
                Object geometry=DexLayoutProbe.get(hud,"layout");
                RectF art=(RectF)geometry.getClass().getMethod("getParty").invoke(geometry);
                RectF bounds=(RectF)DexLayoutProbe.method(hud.getClass(),"artRect",RectF.class).invoke(hud,art);
                Bitmap frame=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);draw.invoke(hud,new Canvas(frame),bounds,Collections.singletonList(egg));
                try(FileOutputStream output=new FileOutputStream(args[2]+"/egg-footer-"+width+".png")){frame.compress(Bitmap.CompressFormat.PNG,100,output);}
            }
        }
        System.out.println("PASS: "+args[3]+" original Mariomon Egg load, alpha, cache, unsupported-game guards and future identity concealment"+("packed".equals(args[3])?".":"; measured footer drawn at 1920/1240."));
        System.exit(0);
    }
}
