import android.content.*;
import android.os.Looper;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiii.Bof3Items;

/** Check the reported Area 008 treasure using real packaged entries and flags. */
public class Bof3ItemProbe {
 static Object get(Object value,String name)throws Exception{return value.getClass().getMethod("get"+name).invoke(value);}
 public static void main(String[] args)throws Exception {
  Looper.prepare();Class<?> thread=Class.forName("android.app.ActivityThread");
  Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  Context base=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",3);
  SharedPreferences memory=Bof3SettingsProbe.preferences();
  Context context=new ContextWrapper(base){
   public Context getApplicationContext(){return this;}
   public SharedPreferences getSharedPreferences(String name,int mode){return memory;}
  };
  Map<Integer,List<Object>> catalog=Bof3Items.load(context);
  byte[] ram=Files.readAllBytes(Paths.get(args[0]));
  byte[] flags=Arrays.copyOfRange(ram,0x144fc4,0x144fc4+Bof3Items.STATE_SIZE);
  List<Object> visible=Bof3Items.unclaimed(catalog.get(8),flags);
  if(visible.size()!=1||!"Beef Jerky".equals(get(visible.get(0),"Name")))throw new AssertionError("Area 008 must keep only its one-time treasure: "+visible);
  Object item=visible.get(0);int flag=((Number)get(item,"StateIndex")).intValue();
  if(((Number)get(item,"X")).intValue()!=79||((Number)get(item,"Y")).intValue()!=49)throw new AssertionError("Correct treasure moved");
  flags[flag/8]|=1<<(flag&7);
  if(!Bof3Items.unclaimed(catalog.get(8),flags).isEmpty())throw new AssertionError("Collected treasure still pings");
  flags[flag/8]&=~(1<<(flag&7));memory.edit().putBoolean("game.breath_of_fire_iii.show_hidden_items",false).apply();
  if(!Bof3Items.unclaimed(catalog.get(8),flags).isEmpty())throw new AssertionError("Hidden-item setting ignored");
  System.out.println("PASS: Beef Jerky at 79,49 preserved; repeatable Croc Tear does not count or ping; collected and hidden states clear the marker.");
 }
}
