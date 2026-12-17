import android.content.Context;
import android.graphics.Bitmap;
import android.view.*;
import android.widget.GridView;
import java.lang.reflect.*;
import java.io.*;
import java.util.*;
import org.json.*;

/** Asset and UI audit only. No cartridge inputs, writes or state loads. */
public final class PokemonAuditProbe {
 public static void run(Context context,String destination)throws Exception {
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
  Object instance=registry.getField("INSTANCE").get(null);
  Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  JSONArray games=new JSONArray();
  for(Object profile:(List<?>)registry.getMethod("getGames").invoke(instance)){
   if(!"pokemon".equals(profile.getClass().getMethod("getCategoryId").invoke(profile)))continue;
   String id=(String)profile.getClass().getMethod("getId").invoke(profile);
   JSONObject result=new JSONObject();result.put("id",id);result.put("name",profile.getClass().getMethod("getDisplayName").invoke(profile));result.put("version",profile.getClass().getMethod("getVersion").invoke(profile));
   Object catalog=Class.forName("com.chimeragaming.pixelnavigator.dex.NationalDexCatalog").getConstructor(Context.class,profile.getClass()).newInstance(context,profile);
   List<?> entries=(List<?>)catalog.getClass().getMethod("getEntries").invoke(catalog);result.put("entries",entries.size());
   JSONArray missing=new JSONArray();int checked=0;Set<Integer> species=new HashSet<>();
   for(Object entry:entries){
    int number=(Integer)entry.getClass().getMethod("getSpeciesId").invoke(entry);
    if(!species.add(number))continue;
    for(boolean shiny:new boolean[]{false,true}){
     Bitmap bitmap=(Bitmap)catalog.getClass().getMethod("sprite",entry.getClass(),boolean.class).invoke(catalog,entry,shiny);
     checked++;if(bitmap==null||bitmap.getWidth()==0||bitmap.getHeight()==0)missing.put(number+(shiny?":shiny":":normal"));
    }
   }
   result.put("picturesChecked",checked);result.put("missingPictures",missing);
   View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,new View(context),callback);
   Object pages=CrystalRenderProbe.get(hud,"gamePages");
   CrystalRenderProbe.check(Arrays.equals((String[])CrystalRenderProbe.get(pages,"labels"),new String[]{"Bag","Party","Map","Dex","Settings"}),"Navigation for "+id);
   for(String name:new String[]{"questsHit","mapHit","settingsHit","dexHit","hubHit"})CrystalRenderProbe.check(!((View)CrystalRenderProbe.get(hud,name)).isFocusable(),"Touch-only HUD for "+id);
   ((View)CrystalRenderProbe.get(hud,"dexHit")).performClick();
   for(int width:new int[]{1240,1920}){
    hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
    GridView grid=(GridView)CrystalRenderProbe.find((View)CrystalRenderProbe.get(hud,"dexPage"),GridView.class);
    if(grid!=null){
     hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
     grid.forceLayout();grid.measure(View.MeasureSpec.makeMeasureSpec(grid.getWidth(),View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(grid.getHeight(),View.MeasureSpec.EXACTLY));grid.layout(grid.getLeft(),grid.getTop(),grid.getRight(),grid.getBottom());
     if(!entries.isEmpty())CrystalRenderProbe.check(grid.getChildCount()>0,"Dex cards are laid out for "+id);
     CrystalRenderProbe.check(grid.getHeight()>0,"Scrollable Dex for "+id);
     CrystalRenderProbe.controllerKey(hud,KeyEvent.KEYCODE_DPAD_RIGHT);CrystalRenderProbe.controllerKey(hud,KeyEvent.KEYCODE_BUTTON_B);
     CrystalRenderProbe.save(hud,destination+"-"+id+"-"+width+".png",width);
    }
   }
   result.put("nativeMenus",CrystalRenderProbe.get(pages,"crystalMenu")!=null);
   games.put(result);System.out.println(id+": "+entries.size()+" Dex entries, "+checked+" pictures checked, "+missing.length()+" missing, UI passed both sizes");
   try(FileOutputStream file=new FileOutputStream(destination+".json")){file.write(games.toString(2).getBytes("UTF-8"));}
   catalog=null;hud=null;System.gc();
  }
 }
}
