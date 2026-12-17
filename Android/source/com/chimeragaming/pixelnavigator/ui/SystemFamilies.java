package com.chimeragaming.pixelnavigator.ui;
import android.app.Activity;
import android.view.View;
import android.widget.ImageView;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/** Derive the system's family folders from its registered games. */
public final class SystemFamilies {
    private SystemFamilies() {}
    private static String value(Object item,String method)throws Exception{return (String)item.getClass().getMethod(method).invoke(item);}
    public static List<?> folders(Activity activity,Object system){
        try{
            String systemId=value(system,"getId");
            Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
            List<?> games=(List<?>)registry.getMethod("getGames").invoke(registry.getField("INSTANCE").get(null));
            Set<String> categories=new LinkedHashSet<>();
            for(Object game:games)if(systemId.equals(value(game,"getSystemId")))categories.add(value(game,"getCategoryId"));
            Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.MainActivity$GameFolder");
            Constructor<?> create=type.getDeclaredConstructor(String.class,String.class,String.class,int.class);create.setAccessible(true);
            List<Object> result=new ArrayList<>();
            for(String id:categories){String name=GameFamiliesHome.familyName(id);result.add(create.newInstance(id,name,name+" games",GameFamiliesHome.familyLogo(activity,id)));}
            return LibraryOrder.sorted(result,"getName");
        }catch(Exception error){throw new IllegalStateException("Could not load system families",error);}
    }
    public static void bindArtwork(Activity activity,ImageView image,Object folder){try{GameFamiliesHome.bindFamilyLogo(activity,image,value(folder,"getId"));}catch(Exception error){throw new IllegalStateException("Could not load family artwork",error);}}
    public static void tagFolder(View view,Object folder){tag(view,folder,"game_family:");}
    public static void tagGame(View view,Object game){tag(view,game,"game_card:");}
    private static void tag(View view,Object item,String prefix){try{view.setTag(prefix+value(item,"getId"));}catch(Exception error){throw new IllegalStateException("Could not identify library entry",error);}}
}
