import android.app.ActivityOptions;
import java.lang.reflect.*;
/** Resume one observed existing game task without creating a new game intent. */
public final class ResumeExistingNesTask {
 public static void main(String[] args)throws Exception{
  if(args.length!=2)throw new IllegalArgumentException("task and display required");int task=Integer.parseInt(args[0]),display=Integer.parseInt(args[1]);if(task<=0||(display!=0&&display!=4))throw new IllegalArgumentException("Observed Thor task/display required");
  Class<?> type=Class.forName("android.app.ActivityTaskManager");Method get=type.getDeclaredMethod("getService");get.setAccessible(true);Object service=get.invoke(null);Method resume=service.getClass().getMethod("startActivityFromRecents",int.class,android.os.Bundle.class);resume.setAccessible(true);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);Object result=resume.invoke(service,task,options.toBundle());System.out.println("Resumed existing task "+task+" on display "+display+", result="+result+"; no new ROM intent.");
 }
}
