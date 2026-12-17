package com.chimeragaming.pixelnavigator.dq5normal;
import android.app.*;import android.content.*;import android.os.*;import java.lang.reflect.*;
/** Use the installed normal launch flow after preserving the current emulator session. */
public final class Dq5NormalLaunch extends Instrumentation {
 public void onCreate(Bundle args){super.onCreate(args);start();}
 public void onStart(){Bundle result=new Bundle();int status=Activity.RESULT_CANCELED;try{
  Context context=getTargetContext();ClassLoader loader=context.getClassLoader();Class<?> registry=loader.loadClass("com.chimeragaming.pixelnavigator.GameRegistry"),profile=loader.loadClass("com.chimeragaming.pixelnavigator.GameProfile");Object game=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"dragon_quest_v_ps2");if(game==null)throw new AssertionError("DQ5 profile");
  Intent intent=new Intent().setClassName(context.getPackageName(),"com.chimeragaming.pixelnavigator.MainActivity").putExtra("companion_game","dragon_quest_v_ps2").putExtra("companion_only",true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(0);Activity activity=startActivitySync(intent,options.toBundle());Method launch=activity.getClass().getDeclaredMethod("launchGameOnDisplay",profile,int.class);launch.setAccessible(true);runOnMainSync(()->{try{launch.invoke(activity,game,4);}catch(Exception e){throw new RuntimeException(e);}});Thread.sleep(1500);result.putString("stream","PASS normal DQ5 launch requested through installed MainActivity, game4/companion0. No game inputs or state restore.\n");status=Activity.RESULT_OK;
 }catch(Throwable error){result.putString("stream",android.util.Log.getStackTraceString(error));}finish(status,result);}
}
