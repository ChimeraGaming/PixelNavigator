package com.chimeragaming.pixelnavigator.themeaudit;

import android.app.*;
import android.content.*;
import android.graphics.*;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Check NES registry, library search, supplied art and translation notices on both displays. */
public final class NesIntegrationAudit extends Instrumentation {
    static final String GAME="final_fantasy_iii_nes",ACK=GAME+".chaos_rush_1_3.acknowledged";
    int checks;ClassLoader loader;File folder;Activity activity;Bundle args;
    void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    void main(Runnable action){Throwable[] error={null};runOnMainSync(()->{try{action.run();}catch(Throwable t){error[0]=t;}});if(error[0]!=null)throw new RuntimeException(error[0]);waitForIdleSync();}
    Object instance(String name)throws Exception{return loader.loadClass("com.chimeragaming.pixelnavigator."+name).getField("INSTANCE").get(null);}
    String value(Object item,String getter)throws Exception{return (String)item.getClass().getMethod(getter).invoke(item);}
    Object game()throws Exception{Object registry=instance("GameRegistry");return registry.getClass().getMethod("find",String.class).invoke(registry,GAME);}
    View root(){return activity.getWindow().getDecorView();}
    View text(View view,String value){if(view instanceof TextView&&value.equals(((TextView)view).getText().toString()))return view;if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++){View found=text(((ViewGroup)view).getChildAt(i),value);if(found!=null)return found;}return null;}
    View menu(String title)throws Exception{for(int i=0;i<60;i++){View[] found={null};main(()->{for(View window:android.view.inspector.WindowInspector.getGlobalWindowViews())if(window!=root()&&window.isAttachedToWindow()&&text(window,title)!=null)found[0]=window;});if(found[0]!=null)return found[0];Thread.sleep(16);}return null;}
    void close(View window)throws Exception{main(()->{window.dispatchKeyEvent(new KeyEvent(KeyEvent.ACTION_DOWN,KeyEvent.KEYCODE_BACK));window.dispatchKeyEvent(new KeyEvent(KeyEvent.ACTION_UP,KeyEvent.KEYCODE_BACK));});check(!window.isAttachedToWindow(),"Dialog closes without leaving library");}
    void screenshot(String name,View view)throws Exception{Bitmap[] bitmap={null};main(()->{bitmap[0]=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(bitmap[0]));});try(FileOutputStream out=new FileOutputStream(new File(folder,name+".png"))){bitmap[0].compress(Bitmap.CompressFormat.PNG,100,out);}bitmap[0].recycle();}
    void shell()throws Exception{Class<?> page=loader.loadClass("com.chimeragaming.pixelnavigator.MainActivity$Page");Object systems=Enum.valueOf((Class)page,"SYSTEMS");Method method=activity.getClass().getDeclaredMethod("showShell",page);method.setAccessible(true);main(()->{try{method.invoke(activity,systems);}catch(Exception error){throw new RuntimeException(error);}});}
    void restore(SharedPreferences prefs,String key,Object old){SharedPreferences.Editor edit=prefs.edit();if(old==null)edit.remove(key);else if(old instanceof Boolean)edit.putBoolean(key,(Boolean)old);else edit.putString(key,(String)old);edit.commit();}
    @Override public void onCreate(Bundle args){this.args=args;super.onCreate(args);start();}
    @Override public void onStart(){
        Context context=getTargetContext();loader=context.getClassLoader();SharedPreferences prefs=context.getSharedPreferences("pixelnavigator_settings",0),notices=context.getSharedPreferences("pixelnavigator_mod_notices",0);Object oldTheme=prefs.getAll().get("library_theme"),oldAuto=prefs.getAll().get("quick_launch"),oldAck=notices.getAll().get(ACK);Bundle result=new Bundle();int status=Activity.RESULT_CANCELED;
        try{
            folder=new File(context.getExternalFilesDir(null),"nes-integration-audit");check(folder.isDirectory()||folder.mkdirs(),"Proof folder");Object game=game();check(game!=null,"NES FFIII profile exists");check("nes".equals(value(game,"getSystemId")),"NES platform");check("final_fantasy".equals(value(game,"getCategoryId")),"Final Fantasy family");check("Final Fantasy III".equals(value(game,"getDisplayName")),"Original FFIII title");
            Object downloads=instance("GameRomDownloadCatalog"),entry=downloads.getClass().getMethod("entry",String.class).invoke(downloads,GAME);check(entry!=null,"FFIII download exists");
            Object installer=instance("emulation.RetroArchCoreInstaller"),core=installer.getClass().getMethod("coreForSystem",String.class).invoke(installer,"nes");check("mesen_libretro_android.so".equals(value(core,"getFileName")),"Mesen installation mapping");
            Object systems=instance("SystemRegistry");List<?> profiles=(List<?>)systems.getClass().getMethod("getSystems").invoke(systems);Object nes=null;for(Object profile:profiles)if("nes".equals(value(profile,"getId")))nes=profile;check(nes!=null,"NES system registered");
            Class<?> mods=loader.loadClass("com.chimeragaming.pixelnavigator.ui.FinalFantasyIIIMods");Method needed=mods.getDeclaredMethod("needsNotice",Activity.class,Object.class);needed.setAccessible(true);
            for(int display:new int[]{0,4})for(String theme:new String[]{"list","list_clean"}){
                prefs.edit().putString("library_theme",theme).putBoolean("quick_launch",false).commit();Intent intent=new Intent().setClassName(context.getPackageName(),"com.chimeragaming.pixelnavigator.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());shell();check(activity.getDisplay().getDisplayId()==display,"Correct display");
                EditText search=(EditText)root().findViewWithTag("game_list_search");ListView list=(ListView)root().findViewWithTag("game_list_rows");check(search!=null&&list!=null,"Searchable list");
                for(String query:new String[]{"nes","NES","famicom","fc","final fantasy nes"}){main(()->search.setText(query));check(list.getCount()==1,"NES alias selects one game: "+query);Object item=list.getAdapter().getItem(0);Field id=item.getClass().getDeclaredField("id");id.setAccessible(true);check(GAME.equals(id.get(item)),"Alias maps to original FFIII");}
                Thread.sleep(100);screenshot(theme+"-"+display,root());
                View[] row={null};main(()->row[0]=list.getChildAt(0));check(row[0]!=null,"NES row is visible");Object rowData=row[0].getTag();Field cover=rowData.getClass().getDeclaredField("cover");cover.setAccessible(true);ViewGroup artwork=(ViewGroup)cover.get(rowData);View nativeCover=artwork.getChildAt(0);Field supplied=nativeCover.getClass().getDeclaredField("suppliedArtwork");supplied.setAccessible(true);Bitmap bitmap=(Bitmap)supplied.get(nativeCover);check(bitmap!=null&&bitmap.getWidth()==205&&bitmap.getHeight()==281,"Original supplied NES cover preserved");
                main(()->list.performItemClick(row[0],0,list.getAdapter().getItemId(0)));View window=menu("Final Fantasy III");check(window!=null,"Auto-off opens FFIII menu");check(text(window,"Game Settings - View mods")!=null,"Translation settings exposed");close(window);
                notices.edit().remove(ACK).commit();prefs.edit().putBoolean("quick_launch",true).commit();check((Boolean)needed.invoke(null,activity,game),"First launch requires translation notice");main(()->{try{mods.getMethod("showBeforeLaunch",Activity.class,Object.class).invoke(null,activity,game);}catch(Exception error){throw new RuntimeException(error);}});window=menu("Final Fantasy III");check(window!=null,"Themed translation notice opens");screenshot("translation-"+theme+"-"+display,window);close(window);notices.edit().putBoolean(ACK,true).commit();check(!(Boolean)needed.invoke(null,activity,game),"Auto skips acknowledged translation notice");prefs.edit().putBoolean("quick_launch",false).commit();check((Boolean)needed.invoke(null,activity,game),"Manual launch can revisit translation details");
                Method show=activity.getClass().getDeclaredMethod("showCompanion",game.getClass());show.setAccessible(true);main(()->{try{show.invoke(activity,game);}catch(Exception error){throw new RuntimeException(error);}});
                for(int attempt=0;attempt<90;attempt++){boolean[] visible={false};main(()->{View action=text(root(),"SELECT / FIX ROM");visible[0]=action!=null&&action.isShown()&&action.getGlobalVisibleRect(new Rect());});if(visible[0])break;Thread.sleep(30);}
                screenshot("waiting-"+theme+"-"+display,root());main(()->{for(String title:new String[]{"SELECT / FIX ROM","LAUNCH GAME / MOVE SCREEN"}){View action=text(root(),title);Rect bounds=new Rect();check(action!=null&&action.isShown()&&action.getGlobalVisibleRect(bounds),"Shared waiting action visible: "+title);check(bounds.width()>=action.getWidth()-3&&bounds.height()>=action.getHeight()-3,"Whole waiting action fits: "+title);}});main(activity::finish);
            }
            JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("gameId",GAME).put("core","Mesen").put("screens",new JSONArray(new int[]{0,4})).put("emulatorLaunches",0);try(FileOutputStream out=new FileOutputStream(new File(folder,"report.json"))){out.write(report.toString(2).getBytes("UTF-8"));}result.putString("stream","PASS "+checks+" NES integration checks\n");status=Activity.RESULT_OK;
        }catch(Throwable error){result.putString("stream","FAIL after "+checks+" NES checks: "+android.util.Log.getStackTraceString(error));}
        finally{restore(prefs,"library_theme",oldTheme);restore(prefs,"quick_launch",oldAuto);restore(notices,ACK,oldAck);if(activity!=null)main(activity::finish);}finish(status,result);
    }
}
