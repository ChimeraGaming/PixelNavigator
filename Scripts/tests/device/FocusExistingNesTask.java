import java.lang.reflect.*;
public final class FocusExistingNesTask {
 public static void main(String[] args)throws Exception{
  if(args.length!=1||!args[0].equals("1336"))throw new IllegalArgumentException("Only observed normal Mesen task1336");
  Method get=Class.forName("android.app.ActivityTaskManager").getDeclaredMethod("getService");get.setAccessible(true);Object svc=get.invoke(null);Method focus=svc.getClass().getMethod("setFocusedTask",int.class);focus.setAccessible(true);focus.invoke(svc,1336);System.out.println("Focused existing task1336; no ROM intent.");
 }
}