package com.chimeragaming.pixelnavigator.themeaudit;
import android.app.*;
import android.content.*;
import android.graphics.*;
import android.os.*;
import android.view.*;
import android.view.accessibility.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Device checks for list theme layouts, filtering, scrolling and existing game actions. */
public final class ListThemesAudit extends Instrumentation {
 int checks;File folder;final JSONArray cases=new JSONArray();
 void check(boolean ok,String text){checks++;if(!ok)throw new AssertionError(text);}
 void main(Runnable action){runOnMainSync(action);waitForIdleSync();}
 View tagged(Activity a,String tag){return a.getWindow().getDecorView().findViewWithTag(tag);}
 void shell(Activity activity)throws Exception{Class<?> page=activity.getClassLoader().loadClass("com.chimeragaming.pixelnavigator.MainActivity$Page");Object systems=Enum.valueOf((Class)page,"SYSTEMS");Method show=activity.getClass().getDeclaredMethod("showShell",page);show.setAccessible(true);main(()->{try{show.invoke(activity,systems);}catch(Exception e){throw new RuntimeException(e);}});}
 void ready(Activity activity)throws Exception{for(int i=0;i<80;i++){waitForIdleSync();final boolean[] result={false};main(()->{View v=tagged(activity,"game_list_rows");result[0]=v!=null&&v.getHeight()>100;});if(result[0])return;Thread.sleep(50);}throw new AssertionError("List did not lay out");}
 void save(Activity activity,String name)throws Exception{final Bitmap[] image={null};main(()->{View view=activity.getWindow().getDecorView();image[0]=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(image[0]));});try(FileOutputStream stream=new FileOutputStream(new File(folder,name+".png"))){image[0].compress(Bitmap.CompressFormat.PNG,100,stream);}image[0].recycle();}
 void query(Activity activity,String value){main(()->((EditText)tagged(activity,"game_list_search")).setText(value));}
 int count(Activity activity){final int[] n={0};main(()->n[0]=((ListView)tagged(activity,"game_list_rows")).getAdapter().getCount());return n[0];}
 View description(View view,String text){if(text.equals(String.valueOf(view.getContentDescription())))return view;if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int i=0;i<group.getChildCount();i++){View result=description(group.getChildAt(i),text);if(result!=null)return result;}}return null;}
 View textView(View view,String text){if(view instanceof TextView&&text.equals(((TextView)view).getText().toString()))return view;if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int i=0;i<group.getChildCount();i++){View match=textView(group.getChildAt(i),text);if(match!=null)return match;}}return null;}
 boolean visibleText(String text){final boolean[] result={false};main(()->{for(View root:android.view.inspector.WindowInspector.getGlobalWindowViews())if(textView(root,text)!=null)result[0]=true;});return result[0];}
 boolean clickText(String text){final boolean[] result={false};main(()->{for(View root:android.view.inspector.WindowInspector.getGlobalWindowViews()){View view=textView(root,text);if(view!=null&&view.isClickable()){result[0]=view.performClick();break;}}});return result[0];}
 @Override public void onCreate(Bundle args){super.onCreate(args);start();}
 @Override public void onStart(){
  android.content.SharedPreferences prefs=getTargetContext().getSharedPreferences("pixelnavigator_settings",0);boolean auto=prefs.getBoolean("quick_launch",true);String original=prefs.getString("library_theme","systems");
  try{
   folder=new File(getTargetContext().getExternalFilesDir(null),"list-theme-audit");check(folder.isDirectory()||folder.mkdirs(),"Proof folder ready");prefs.edit().putBoolean("quick_launch",false).commit();
   for(String theme:new String[]{"list","list_clean"})for(int display:new int[]{0,4}){
    prefs.edit().putString("library_theme",theme).commit();Intent intent=new Intent().setClassName("com.chimeragaming.pixelnavigator","com.chimeragaming.pixelnavigator.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);
    ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);Activity activity=startActivitySync(intent,options.toBundle());shell(activity);ready(activity);
    check(activity.getDisplay().getDisplayId()==display,"Requested display");check(count(activity)==66,"All 66 unique profiles visible");
    final int[] bounds=new int[4];main(()->{View search=tagged(activity,"game_list_search"),list=tagged(activity,"game_list_rows");int[] a=new int[2],b=new int[2];search.getLocationInWindow(a);list.getLocationInWindow(b);bounds[0]=a[1];bounds[1]=b[1];bounds[2]=list.getWidth();bounds[3]=list.getHeight();check(a[1]<b[1],"Search pinned above the list");check(list.getHeight()>300,"List has a useful viewport");check(((ListView)list).getChildCount()<66,"Rows recycled rather than all inflated");});
    main(()->{View picker=description(activity.getWindow().getDecorView(),"Choose library theme"),toggle=description(activity.getWindow().getDecorView(),"Auto launch games");check(picker!=null&&toggle!=null&&toggle.isShown(),"List Auto toggle visible");android.graphics.Rect visible=new android.graphics.Rect();check(toggle.getGlobalVisibleRect(visible)&&visible.width()==toggle.getWidth(),"Auto toggle fits on screen");int[] a=new int[2],b=new int[2];picker.getLocationInWindow(a);toggle.getLocationInWindow(b);check(b[0]>=a[0]+picker.getWidth(),"Auto placed after theme picker");check(Math.abs(a[1]-b[1])<5,"Theme and Auto share a row");toggle.performClick();check(prefs.getBoolean("quick_launch",false),"Auto turns on and saves");toggle.performClick();check(!prefs.getBoolean("quick_launch",true),"Auto turns off and saves");});
    save(activity,theme+"-"+display);
    query(activity,"final fantasy");check(count(activity)==4,"Family/title search finds four Final Fantasy games");
    query(activity,"pokemon eclat");check(count(activity)==1,"Accent-insensitive search");
    query(activity,"playstation 2");check(count(activity)==1,"System search");
    query(activity,"game boy advance");int gba=count(activity);check(gba>40,"GBA platform contains the full library");query(activity,"GBA");check(count(activity)==gba,"GBA abbreviation matches the full platform");query(activity,"gba final fantasy");check(count(activity)==4,"System abbreviation combines with game search");
    query(activity,"game boy color");int gb=count(activity);query(activity,"GB");check(count(activity)==gb&&gb>1,"GB abbreviation excludes GBA");query(activity,"gbc");check(count(activity)==gb,"GBC abbreviation matches the combined GB/GBC platform");
    query(activity,"PS1");int ps1=count(activity);check(ps1==2,"PS1 games found");query(activity,"psx");check(count(activity)==ps1,"PSX alias matches PS1");query(activity,"PS2");check(count(activity)==1,"PS2 abbreviation excludes PS1");

    query(activity,"no-such-game-zzq");check(count(activity)==0,"No-match query");main(()->check(tagged(activity,"game_list_empty").getVisibility()==View.VISIBLE,"Empty result message shown"));save(activity,theme+"-"+display+"-empty");
    query(activity,"");main(()->((ListView)tagged(activity,"game_list_rows")).setSelection(35));waitForIdleSync();main(()->{ListView list=(ListView)tagged(activity,"game_list_rows");check(list.getFirstVisiblePosition()>=35,"List scrolls through later games");int[] p=new int[2];tagged(activity,"game_list_search").getLocationInWindow(p);check(p[1]==bounds[0],"Search stays fixed while rows scroll");});save(activity,theme+"-"+display+"-scrolled");
    if(display==0){
     query(activity,"final fantasy");main(()->{ListView list=(ListView)tagged(activity,"game_list_rows");list.performItemClick(list.getChildAt(0),0,list.getAdapter().getItemId(0));});Thread.sleep(250);check(visibleText("Select / change ROM"),"Auto-off row tap opens the existing game menu");sendKeyDownUpSync(KeyEvent.KEYCODE_BACK);waitForIdleSync();check(count(activity)==4,"Game menu dismissal preserves the filter");
     if(theme.equals("list")){main(()->description(activity.getWindow().getDecorView(),"Choose library theme").performClick());Thread.sleep(150);check(visibleText("List")&&visibleText("List Clean"),"Both theme choices appear");check(clickText("List Clean"),"List Clean selectable from picker");waitForIdleSync();ready(activity);check(prefs.getString("library_theme","").equals("list_clean"),"Theme selection persists");check(count(activity)==4,"Switching list themes preserves search");}
    }
    cases.put(new JSONObject().put("theme",theme).put("display",display).put("listWidth",bounds[2]).put("listHeight",bounds[3]).put("passed",true));main(activity::finish);
   }
   for(String theme:new String[]{"families","clean"})for(int display:new int[]{0,4}){
    prefs.edit().putString("library_theme",theme).commit();Intent intent=new Intent().setClassName("com.chimeragaming.pixelnavigator","com.chimeragaming.pixelnavigator.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);Activity activity=startActivitySync(intent,options.toBundle());shell(activity);Thread.sleep(200);check(visibleText("Choose library theme")||description(activity.getWindow().getDecorView(),"Choose library theme")!=null,"Existing theme header still renders");check(!visibleText("ERROR"),"Existing family loader works");save(activity,theme+"-"+display);main(activity::finish);
   }
   prefs.edit().putBoolean("quick_launch",auto).putString("library_theme","list_clean").commit();JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("cases",cases).put("originalTheme",original).put("autoRestored",true);try(FileOutputStream stream=new FileOutputStream(new File(folder,"report.json"))){stream.write(report.toString(2).getBytes("UTF-8"));}Bundle result=new Bundle();result.putString("stream","PASS "+checks+" list-theme checks across both themes and displays\n");finish(Activity.RESULT_OK,result);
  }catch(Throwable error){prefs.edit().putBoolean("quick_launch",auto).putString("library_theme",original).commit();Bundle result=new Bundle();result.putString("stream","FAIL after "+checks+" checks: "+android.util.Log.getStackTraceString(error));finish(Activity.RESULT_CANCELED,result);}
 }
}
