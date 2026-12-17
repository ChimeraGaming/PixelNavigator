package com.chimeragaming.pixelnavigator.themeaudit;
import android.app.*;import android.content.*;import android.graphics.*;import android.os.*;import android.view.*;import android.widget.*;import java.io.*;import org.json.*;

/** Exercise the real welcome-to-library path in a freshly started app process. */
public final class ColdStartupAudit extends Instrumentation {
 Bundle args;Activity activity;long peak;int checks;JSONArray samples=new JSONArray();
 void main(Runnable task){final Throwable[] error={null};runOnMainSync(()->{try{task.run();}catch(Throwable e){error[0]=e;}});if(error[0]!=null)throw new RuntimeException(error[0]);waitForIdleSync();}
 void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
 View text(View view,String value){if(value.equals(String.valueOf(view.getContentDescription()))||(view instanceof TextView&&value.equals(((TextView)view).getText().toString())))return view;if(view instanceof ViewGroup){ViewGroup g=(ViewGroup)view;for(int i=0;i<g.getChildCount();i++){View v=text(g.getChildAt(i),value);if(v!=null)return v;}}return null;}
 View tagged(String value){return activity.getWindow().getDecorView().findViewWithTag(value);}
 void sample(String stage)throws Exception{Debug.MemoryInfo info=new Debug.MemoryInfo();Debug.getMemoryInfo(info);peak=Math.max(peak,info.getTotalPss());samples.put(new JSONObject().put("stage",stage).put("pssKiB",info.getTotalPss()).put("nativeAllocatedKiB",Debug.getNativeHeapAllocatedSize()/1024));}
 @Override public void onCreate(Bundle args){this.args=args;super.onCreate(args);start();}
 @Override public void onStart(){android.content.SharedPreferences prefs=getTargetContext().getSharedPreferences("pixelnavigator_settings",0);String original=prefs.getString("library_theme","systems");String theme=args.getString("theme","list");int display=Integer.parseInt(args.getString("display","0"));try{
  prefs.edit().putString("library_theme",theme).commit();long start=SystemClock.elapsedRealtime();Intent intent=new Intent().setClassName("com.chimeragaming.pixelnavigator","com.chimeragaming.pixelnavigator.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());check(activity.getDisplay().getDisplayId()==display,"Launch display");sample("welcome");
  main(()->{View go=text(activity.getWindow().getDecorView(),"CONTINUE TO HUB");check(go!=null,"Real welcome screen loaded");go.performClick();});
  boolean ready=false;for(int i=0;i<100;i++){final boolean[] present={false};main(()->{View list=tagged("game_list_rows");present[0]=list!=null&&list.getHeight()>100;});if(present[0]){ready=true;break;}Thread.sleep(30);}check(ready,"Library loaded from welcome");long loadMs=SystemClock.elapsedRealtime()-start;main(()->check(((ListView)tagged("game_list_rows")).getCount()==66,"All profiles loaded"));sample("first rows");
  for(int row=0;row<66;row+=4){final int position=row;main(()->((ListView)tagged("game_list_rows")).setSelection(position));Thread.sleep(100);sample("row "+row);}
  main(()->((ListView)tagged("game_list_rows")).setSelection(0));Thread.sleep(3000);main(()->check(!activity.isFinishing()&&!activity.isDestroyed(),"Library remains alive"));sample("settled");
  File dir=new File(getTargetContext().getExternalFilesDir(null),"cold-start-audit");if(!dir.isDirectory())dir.mkdirs();JSONObject result=new JSONObject().put("passed",true).put("theme",theme).put("display",display).put("loadMs",loadMs).put("pid",android.os.Process.myPid()).put("checks",checks).put("peakPssKiB",peak).put("samples",samples);try(FileOutputStream out=new FileOutputStream(new File(dir,theme+"-"+display+".json"))){out.write(result.toString(2).getBytes("UTF-8"));}
  prefs.edit().putString("library_theme",original).commit();main(activity::finish);Bundle done=new Bundle();done.putString("stream","PASS cold start "+theme+" display "+display+", "+loadMs+" ms, peak PSS "+peak+" KiB\n");finish(Activity.RESULT_OK,done);
 }catch(Throwable e){prefs.edit().putString("library_theme",original).commit();Bundle done=new Bundle();done.putString("stream","FAIL cold start "+theme+" display "+display+": "+android.util.Log.getStackTraceString(e));finish(Activity.RESULT_CANCELED,done);}}
}
