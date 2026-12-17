package com.chimeragaming.pixelnavigator.ui;
import android.app.Activity;
import android.content.*;
import android.content.res.*;
import android.graphics.*;
import android.hardware.display.DisplayManager;
import android.util.DisplayMetrics;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Candidate-only catalog and cover replay. No activity, emulator input or app preferences. */
public final class Dq5LaunchCatalogAudit {
 static int checks;
 static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
 static class Host extends Activity {
  final Context context;final Resources resources;final Map<String,Object> settings=new HashMap<>();
  Host(Context c,Resources r){context=c;resources=r;attachBaseContext(c);}
  @Override public Resources getResources(){return resources==null?super.getResources():resources;}
  Resources.Theme auditTheme;
  @Override public Resources.Theme getTheme(){if(auditTheme==null){auditTheme=getResources().newTheme();auditTheme.applyStyle(android.R.style.Theme_Material_NoActionBar,true);}return auditTheme;}
  @Override public AssetManager getAssets(){return getResources().getAssets();}
  @Override public Context getApplicationContext(){return this;}
  @Override public SharedPreferences getSharedPreferences(String name,int mode){
   final Object[] editor=new Object[1];editor[0]=Proxy.newProxyInstance(SharedPreferences.Editor.class.getClassLoader(),new Class<?>[]{SharedPreferences.Editor.class},(p,m,a)->{String key=m.getName();if(key.startsWith("put")){settings.put((String)a[0],a[1]);return editor[0];}if(key.equals("apply"))return null;if(key.equals("commit"))return true;return editor[0];});
   return (SharedPreferences)Proxy.newProxyInstance(SharedPreferences.class.getClassLoader(),new Class<?>[]{SharedPreferences.class},(p,m,a)->{switch(m.getName()){case "getAll":return new HashMap<>(settings);case "contains":return settings.containsKey(a[0]);case "edit":return editor[0];case "registerOnSharedPreferenceChangeListener":case "unregisterOnSharedPreferenceChangeListener":return null;default:return a!=null&&a.length>1?(settings.containsKey(a[0])?settings.get(a[0]):a[1]):null;}});
  }
 }
 static void layout(View view,int w,int h){view.measure(View.MeasureSpec.makeMeasureSpec(w,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(h,View.MeasureSpec.EXACTLY));view.layout(0,0,w,h);}
 static String id(Object profile)throws Exception{return (String)profile.getClass().getMethod("getId").invoke(profile);}
 static Set<String> ids(ListAdapter adapter)throws Exception {Set<String> found=new HashSet<>();for(int i=0;i<adapter.getCount();i++){Object row=adapter.getItem(i);Field f=row.getClass().getDeclaredField("id");f.setAccessible(true);found.add((String)f.get(row));}return found;}
 public static void main(String[] args){try{runAudit(args);}catch(Throwable error){error.printStackTrace(System.out);System.exit(1);}}
 static void runAudit(String[] args)throws Exception {
  File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq5-launch-audit"),"Private audit folder");
  Class<?> shellType=Class.forName("com.chimeragaming.pixelnavigator.games.dragonquestiv.Dq4OffscreenAudit");Method shell=shellType.getDeclaredMethod("shell");shell.setAccessible(true);Context context=(Context)shell.invoke(null);
  AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();int cookie=(Integer)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,new File(root,"candidate.apk").getPath());check(cookie>0,"Candidate resources load");
  Class<?> registryType=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object registry=registryType.getField("INSTANCE").get(null);List<?> profiles=(List<?>)registryType.getMethod("getGames").invoke(registry);check(profiles.size()==70,"All seventy game profiles load");Set<String> all=new HashSet<>(),ps2=new HashSet<>();Object dq5=null;
  for(Object profile:profiles){String game=id(profile);check(all.add(game),"Unique game ID "+game);if(profile.getClass().getMethod("getSystemId").invoke(profile).equals("playstation_2"))ps2.add(game);if(game.equals("dragon_quest_v_ps2"))dq5=profile;}
  check(dq5!=null,"DQ5 profile exists");check(ps2.contains("breath_of_fire_dragon_quarter")&&ps2.contains("dragon_quest_v_ps2"),"Both PS2 games retained");check(dq5.getClass().getMethod("getTracking").invoke(dq5).toString().equals("LAUNCH_ONLY"),"Tracking status is honest");check(dq5.getClass().getMethod("getRomPath").invoke(dq5).toString().equals("/storage/emulated/0/ROMs/ps2/Dragon Quest V (English v1.2 - DQ Naming).chd"),"Prepared CHD path");
  Class<?> installerType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchCoreInstaller");Object installer=installerType.getField("INSTANCE").get(null);Method select=installerType.getMethod("coreForGame",dq5.getClass());Method systemCore=installerType.getMethod("coreForSystem",String.class);
  Class<?> coreType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchCoreInstaller$Core");check(coreType.getEnumConstants().length==6,"Six stable core enum entries");
  for(Object profile:profiles){Object core=select.invoke(installer,profile);String game=id(profile);if(game.equals("dragon_quest_v_ps2")){check(core==coreType.getField("PCEE2").get(null),"DQ5 selects verified PCEE2");check(coreType.getMethod("getFileName").invoke(core).equals("pcee2_libretro_android.so"),"Automatic installer filename");check(coreType.getMethod("getId").invoke(core).equals("pcee2"),"Installer ID and launch core agree");}else{String system=(String)profile.getClass().getMethod("getSystemId").invoke(profile);check(core==systemCore.invoke(installer,system),"Existing game core preserved: "+game);}}
  check(systemCore.invoke(installer,"playstation_2")==coreType.getField("LRPS2").get(null),"Dragon Quarter system default retained");
  JSONArray displays=new JSONArray();DisplayManager manager=(DisplayManager)context.getSystemService(Context.DISPLAY_SERVICE);
  for(int displayId:new int[]{0,4}){
   Display display=manager.getDisplay(displayId);check(display!=null,"Actual display "+displayId);DisplayMetrics metrics=new DisplayMetrics();display.getRealMetrics(metrics);Context dc=context.createDisplayContext(display);Resources res=new Resources(assets,metrics,new Configuration(dc.getResources().getConfiguration()));Host activity=new Host(dc,res);
   int cover=(Integer)dq5.getClass().getMethod("getArtworkRes").invoke(dq5);check(res.getResourceEntryName(cover).equals("game_dragon_quest_v_ps2"),"Correct cover resource");Bitmap art=BitmapFactory.decodeResource(res,cover);check(art!=null&&Math.abs((float)art.getWidth()/art.getHeight()-512f/725)<.01f,"Original PS2 cover aspect");
   ImageView image=new ImageView(activity);image.setImageResource(cover);image.setScaleType(ImageView.ScaleType.FIT_CENTER);View wrapped=GameCoverView.wrap(activity,image,"dragon_quest_v_ps2","Dragon Quest V");check(wrapped==image,"PS2 uses original cover without GBA sleeve");
   for(int[] size:new int[][]{{320,240},{180,280},{90,80}}){layout(image,size[0],size[1]);Bitmap shot=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(shot);image.draw(canvas);float[] matrix=new float[9];image.getImageMatrix().getValues(matrix);check(Math.abs(matrix[Matrix.MSCALE_X]-matrix[Matrix.MSCALE_Y])<.001f,"Cover is never distorted");shot.recycle();}
   Method games=GameFamiliesHome.class.getDeclaredMethod("games",Activity.class);games.setAccessible(true);List<?> rows=(List<?>)games.invoke(null,activity);check(rows.size()==70,"Families and list receive all games");Class<?> adapterType=Class.forName("com.chimeragaming.pixelnavigator.ui.GameListHome$Games");Constructor<?> ctor=adapterType.getDeclaredConstructor(Activity.class,List.class);ctor.setAccessible(true);Method filter=adapterType.getDeclaredMethod("filter",String.class);filter.setAccessible(true);
   for(String theme:new String[]{"list","list_clean"}){
    activity.settings.put("library_theme",theme);ListAdapter adapter=(ListAdapter)ctor.newInstance(activity,rows);check(ids(adapter).equals(all),"Exact "+theme+" membership");FrameLayout parent=new FrameLayout(activity);
    for(int i=0;i<adapter.getCount();i++){View row=adapter.getView(i,null,parent);layout(row,Math.round(metrics.widthPixels*(theme.equals("list")?.70f:.95f)),Math.round(85*metrics.density));check(row.getWidth()>0&&row.getHeight()>0,"List row lays out");}
    for(String query:new String[]{"ps2","playstation 2"}){filter.invoke(adapter,query);check(ids(adapter).equals(ps2),"PS2 search membership "+query);}
    filter.invoke(adapter,"dragon quest v");check(ids(adapter).contains("dragon_quest_v_ps2"),"DQ5 is searchable");
   }
   activity.settings.clear();check(DragonQuestVMods.needsNotice(activity,dq5),"First launch shows translation notice");activity.settings.put("dragon_quest_v_ps2.dqtranslations_1_2_dq.acknowledged",true);check(!DragonQuestVMods.needsNotice(activity,dq5),"Auto skips an acknowledged notice");activity.settings.put("quick_launch",false);check(DragonQuestVMods.needsNotice(activity,dq5),"Manual mode retains notice");activity.settings.clear();
   check(DragonQuestVMods.isTarget(dq5),"Translation notice targets DQ5");check(DragonQuestVMods.modList().contains("English v1.2")&&DragonQuestVMods.modList().contains("DQ naming"),"Correct translation notice");displays.put(new JSONObject().put("id",displayId).put("width",metrics.widthPixels).put("height",metrics.heightPixels).put("listRows",70));art.recycle();
  }
  JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("displays",displays).put("profiles",70).put("emulatorInputs",0).put("gameMemoryWrites",0).put("activitiesStarted",0).put("mainPreferencesTouched",false).put("scope","Offscreen candidate resource/catalog/list layout replay on both actual display contexts. Full theme navigation and gameplay remain pending.");try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report);System.exit(0);
 }
}
