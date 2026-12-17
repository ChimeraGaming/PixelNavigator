package com.chimeragaming.pixelnavigator.accountslibraryaudit;
import android.app.*;import android.content.*;import android.graphics.Rect;import android.os.*;import android.view.*;import android.view.accessibility.AccessibilityNodeInfo;import android.widget.*;
import java.io.*;import java.lang.reflect.*;import java.util.*;import org.json.*;
public final class LibraryAccountsAudit extends Instrumentation{
 Context context;ClassLoader loader;Activity activity;int checks;Bundle args;File dir;JSONObject proof=new JSONObject();
 void check(boolean ok,String text){checks++;if(!ok)throw new AssertionError(text);}
 Method method(Object o,String name,int n)throws Exception{for(Class<?> c=o.getClass();c!=null;c=c.getSuperclass())for(Method m:c.getDeclaredMethods())if(name.equals(m.getName())&&m.getParameterCount()==n){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
 Object call(Object o,String n,Object...a)throws Exception{return method(o,n,a.length).invoke(o,a);}
 void main(Runnable r){runOnMainSync(r);waitForIdleSync();}
 void fits(View v,String message){Rect b=new Rect();check(v!=null&&v.isShown()&&v.getGlobalVisibleRect(b)&&b.width()>=v.getWidth()-2&&b.height()>=v.getHeight()-2,message);}
 View tag(String n){return activity.getWindow().getDecorView().findViewWithTag(n);}
 void open(int d)throws Exception{Intent i=new Intent().setClassName(context.getPackageName(),"com.chimeragaming.pixelnavigator.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);activity=startActivitySync(i,ActivityOptions.makeBasic().setLaunchDisplayId(d).toBundle());check(activity.getDisplay().getDisplayId()==d,"Physical display");}
 void page(String name)throws Exception{Class<?> p=loader.loadClass("com.chimeragaming.pixelnavigator.MainActivity$Page");Object value=Enum.valueOf((Class)p,name);main(()->{try{call(activity,"showShell",value);}catch(Exception e){throw new RuntimeException(e);}});}
 void click(String n){View v=tag(n);fits(v,n);main(()->v.performClick());}
 void image(String name,int d)throws Exception{Thread.sleep(200);String physical=d==0?"4630946441858561667":"4630946482288158084";try(ParcelFileDescriptor fd=getUiAutomation().executeShellCommand("screencap -d "+physical+" -p");InputStream in=new ParcelFileDescriptor.AutoCloseInputStream(fd);FileOutputStream out=new FileOutputStream(new File(dir,name+".png"))){byte[] b=new byte[16384];int n;while((n=in.read(b))!=-1)out.write(b,0,n);}}
 AccessibilityNodeInfo text(String value){AccessibilityNodeInfo root=getUiAutomation().getRootInActiveWindow();if(root==null)return null;for(AccessibilityNodeInfo n:root.findAccessibilityNodeInfosByText(value))if(value.contentEquals(n.getText()))return n;return null;}
 public void onCreate(Bundle b){super.onCreate(b);args=b;start();}
 public void onStart(){Bundle result=new Bundle();int code=Activity.RESULT_CANCELED;android.content.SharedPreferences settings=null;Map<String,?> old=null;try{
  context=getTargetContext();loader=context.getClassLoader();dir=new File(context.getExternalFilesDir(null),"accounts-library-audit-487");dir.mkdirs();settings=context.getSharedPreferences("pixelnavigator_settings",0);old=settings.getAll();int display=Integer.parseInt(args.getString("display","0"));JSONArray themes=new JSONArray();
  for(String theme:new String[]{"systems","families","clean","list","list_clean"}){
   settings.edit().putString("library_theme",theme).putBoolean("quick_launch",false).commit();open(display);page("SYSTEMS");fits(tag("retroachievements_status"),"Account badge visible and unclipped in "+theme);
   java.lang.reflect.Field compact=tag("retroachievements_status").getClass().getDeclaredField("compact");compact.setAccessible(true);check(compact.getBoolean(tag("retroachievements_status")),"Header uses compact RA artwork in "+theme);
   if(theme.equals("families")||theme.equals("clean")){
    fits(tag("game_family:dungeon_crawlers"),"Crawler group visible");check(tag("game_family:wizardry")==null&&tag("game_family:bards_tale")==null&&tag("game_family:might_magic")==null,"Series nested out of hub");image(theme+"-hub-"+display,display);click("game_family:dungeon_crawlers");
    for(String family:new String[]{"bards_tale","might_magic","wizardry"})fits(tag("game_family:"+family),"All crawler series visible");image(theme+"-series-"+display,display);
    click("game_family:wizardry");fits(tag("game_card:wizardry_proving_grounds_nes"),"Native game card visible after series");check("Back to Dungeon Crawlers".contentEquals(((TextView)tag("family_back")).getText()),"Correct series breadcrumb");click("family_back");fits(tag("game_family:wizardry"),"Breadcrumb returns to series");
    click("game_family:bards_tale");main(()->activity.onBackPressed());fits(tag("game_family:bards_tale"),"Android Back returns to series");click("family_back");fits(tag("game_family:dungeon_crawlers"),"Group Back returns to hub");
   }else if(theme.startsWith("list")){
    check(tag("game_family:dungeon_crawlers")==null,"No extra group in lists");EditText search=(EditText)tag("game_list_search");ListView rows=(ListView)tag("game_list_rows");main(()->search.setText("Classic"));check(rows.getCount()==2,"Only Metroid and Zelda II remain in Classic NES search");main(()->search.setText("wizardry"));check(rows.getCount()==3,"All Wizardry scenarios directly searchable");image(theme+"-"+display,display);
   }else{check(tag("game_family:dungeon_crawlers")==null,"Systems ungrouped");image(theme+"-"+display,display);}
   if(theme.equals("families")||theme.equals("clean")){click("game_family:zelda");check(tag("game_card:zelda_classic_nes")==null,"Removed Zelda absent from "+theme);check(tag("game_card:zelda_ii_classic_nes")!=null,"Other Zelda entry retained in "+theme);image("zelda-family-"+theme+"-"+display,display);}
   if(theme.equals("systems")){Class<?> systemType=loader.loadClass("com.chimeragaming.pixelnavigator.SystemRegistry");Object systemRegistry=systemType.getField("INSTANCE").get(null);Object gba=null;for(Object item:(List<?>)call(systemRegistry,"getSystems"))if("game_boy_advance".equals(call(item,"getId")))gba=item;check(gba!=null,"GBA system retained");final Object targetSystem=gba;main(()->{try{call(activity,"showGames",targetSystem,"zelda");}catch(Exception e){throw new RuntimeException(e);}});check(tag("game_card:zelda_classic_nes")==null,"Removed Zelda absent from Systems");check(tag("game_card:zelda_ii_classic_nes")!=null,"Other Zelda retained in Systems");image("zelda-system-"+display,display);}
   themes.put(theme);main(()->activity.finish());activity=null;
  }
  open(display);page("SETTINGS");fits(tag("retroachievements_settings"),"Settings sign-in row fits");fits(tag("retroachievements_sign_out"),"Sign out belongs in Settings");image("settings-"+display,display);
  // Fullscreen account fields and exit paths are covered by SetupScreensAudit.
  proof.put("display",display).put("themes",themes).put("packageVersionCode",context.getPackageManager().getPackageInfo(context.getPackageName(),0).getLongVersionCode()).put("passed",true).put("checks",checks).put("realCredentialsUsed",false).put("apiAuthenticationClaimed",false).put("gameInputs",0).put("gameLaunches",0).put("ramWrites",0);
  try(FileOutputStream out=new FileOutputStream(new File(dir,"accounts-library-"+display+".json"))){out.write(proof.toString(2).getBytes("UTF-8"));}result.putString("stream","PASS "+checks+" account and nested-family UI checks\n");code=Activity.RESULT_OK;
 }catch(Throwable error){result.putString("stream",android.util.Log.getStackTraceString(error));}finally{if(activity!=null)main(()->activity.finish());if(settings!=null&&old!=null){android.content.SharedPreferences.Editor e=settings.edit();for(String key:new String[]{"library_theme","quick_launch"}){Object v=old.get(key);if(v==null)e.remove(key);else if(v instanceof Boolean)e.putBoolean(key,(Boolean)v);else e.putString(key,(String)v);}e.commit();}}finish(code,result);}
}
