import android.content.*;
import java.lang.reflect.*;
import java.util.*;

public class ShinyDefaultsProbe {
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 public static void main(String[] args)throws Exception {
  RomVersionsProbe.MemoryContext context=new RomVersionsProbe.MemoryContext(null,null);
  Class<?> settingsType=Class.forName("com.chimeragaming.pixelnavigator.PixelNavigatorSettings");
  Object settings=settingsType.getField("INSTANCE").get(null);
  Method read=settingsType.getMethod("gameBoolean",Context.class,String.class,String.class,boolean.class);
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
  List<?> games=(List<?>)registry.getMethod("getGames").invoke(registry.getField("INSTANCE").get(null));
  int supported=0;
  for(Object game:games) {
   Object support=game.getClass().getMethod("getShinyStarter").invoke(game);
   if(support.getClass().getMethod("getSettingLabel").invoke(support)==null)continue;
   String id=(String)game.getClass().getMethod("getId").invoke(game);
   check((Boolean)read.invoke(settings,context,id,"force_shiny_starter",false),"Default off for "+id);
   supported++;
  }
  SharedPreferences prefs=context.getSharedPreferences("pixelnavigator_settings",0);
  prefs.edit().putBoolean("game.pokemon_unbound.force_shiny_starter",false).apply();
  check(!(Boolean)read.invoke(settings,context,"pokemon_unbound","force_shiny_starter",true),"Explicit game off lost");
  prefs.edit().putBoolean("game.pokemon_unbound.force_shiny_starter",true).apply();
  check((Boolean)read.invoke(settings,context,"pokemon_unbound","force_shiny_starter",false),"Explicit game on lost");
  prefs.edit().remove("game.pokemon_unbound.force_shiny_starter").putBoolean("force_shiny_starter",false).apply();
  check(!(Boolean)read.invoke(settings,context,"pokemon_unbound","force_shiny_starter",true),"Legacy off lost");
  prefs.edit().putBoolean("force_shiny_starter",true).apply();
  check((Boolean)read.invoke(settings,context,"pokemon_unbound","force_shiny_starter",false),"Legacy on lost");
  check(!(Boolean)read.invoke(settings,context,"pokemon_unbound","hide_npcs",false),"Unrelated false default changed");
  check((Boolean)read.invoke(settings,context,"pokemon_unbound","hide_npcs",true),"Unrelated true default changed");
  System.out.println("PASS: shiny starter defaults on for all "+supported+" supported games; explicit game and legacy choices preserved; unrelated defaults unchanged");
 }
}
