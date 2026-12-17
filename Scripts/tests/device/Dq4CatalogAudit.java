package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.app.Activity;
import android.content.*;
import android.content.res.*;
import android.graphics.*;
import android.hardware.display.DisplayManager;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Unattached library rows and catalog checks. Does not launch activities or change user preferences. */
public final class Dq4CatalogAudit {
    static int checks;
    static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
    static Object value(Object item,String getter)throws Exception{return item.getClass().getMethod(getter).invoke(item);}
    static final class Preferences implements SharedPreferences,SharedPreferences.Editor {
        final Map<String,Object> data=new HashMap<>();
        public Map<String,?> getAll(){return new HashMap<>(data);}public boolean contains(String key){return data.containsKey(key);}
        public String getString(String key,String fallback){return data.containsKey(key)?(String)data.get(key):fallback;}
        public Set<String> getStringSet(String key,Set<String> fallback){return data.containsKey(key)?(Set<String>)data.get(key):fallback;}
        public int getInt(String key,int fallback){return data.containsKey(key)?(Integer)data.get(key):fallback;}
        public long getLong(String key,long fallback){return data.containsKey(key)?(Long)data.get(key):fallback;}
        public float getFloat(String key,float fallback){return data.containsKey(key)?(Float)data.get(key):fallback;}
        public boolean getBoolean(String key,boolean fallback){return data.containsKey(key)?(Boolean)data.get(key):fallback;}
        public Editor edit(){return this;}public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener){}public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener){}
        public Editor putString(String key,String value){data.put(key,value);return this;}public Editor putStringSet(String key,Set<String> value){data.put(key,value);return this;}
        public Editor putInt(String key,int value){data.put(key,value);return this;}public Editor putLong(String key,long value){data.put(key,value);return this;}
        public Editor putFloat(String key,float value){data.put(key,value);return this;}public Editor putBoolean(String key,boolean value){data.put(key,value);return this;}
        public Editor remove(String key){data.remove(key);return this;}public Editor clear(){data.clear();return this;}public boolean commit(){return true;}public void apply(){}
    }
    static final class PreviewActivity extends Activity {
        final Context base;final Resources.Theme theme;
        PreviewActivity(Context base){this.base=base;attachBaseContext(base);theme=base.getResources().newTheme();theme.applyStyle(android.R.style.Theme_Material_NoActionBar,true);}
        @Override public Resources.Theme getTheme(){return theme;}
        @Override public WindowManager getWindowManager(){return (WindowManager)base.getSystemService(Context.WINDOW_SERVICE);}
        @Override public Object getSystemService(String name){if(Context.LAYOUT_INFLATER_SERVICE.equals(name))return LayoutInflater.from(base).cloneInContext(this);return base.getSystemService(name);}
    }
    static Set<String> ids(ListAdapter adapter)throws Exception{
        Set<String> ids=new LinkedHashSet<>();for(int i=0;i<adapter.getCount();i++){Object row=adapter.getItem(i);Field id=row.getClass().getDeclaredField("id");id.setAccessible(true);check(ids.add((String)id.get(row)),"Unique row identity");}return ids;
    }
    static void layout(View view,int width,int height){view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);}
    public static void main(String[] args){try{audit(args);}catch(Throwable error){error.printStackTrace(System.out);System.exit(1);}}
    static void audit(String[] args)throws Exception{
        Context shell=Dq4OffscreenAudit.shell();File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq4-catalog-audit"),"Private audit folder");
        Field mainLooper=android.os.Looper.class.getDeclaredField("sMainLooper");mainLooper.setAccessible(true);mainLooper.set(null,android.os.Looper.myLooper());
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,new File(root,"candidate.apk").getPath());
        Class<?> registryType=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object registry=registryType.getField("INSTANCE").get(null);
        List<?> profiles=(List<?>)registryType.getMethod("getGames").invoke(registry);check(profiles.size()==69,"Complete 69-game catalog");
        Set<String> all=new LinkedHashSet<>(),ps1=new LinkedHashSet<>();Object dq4=null;
        for(Object profile:profiles){String id=(String)value(profile,"getId");check(all.add(id),"Unique game "+id);if("playstation".equals(value(profile,"getSystemId")))ps1.add(id);if(id.equals("dragon_quest_iv"))dq4=profile;}
        check(dq4!=null,"DQ4 profile exists");check("PREVIEW".equals(value(dq4,"getTracking").toString()),"DQ4 tracking accurately marked preview");check("dragon_quest".equals(value(dq4,"getCategoryId")),"DQ4 family");
        Class<?> downloads=Class.forName("com.chimeragaming.pixelnavigator.GameRomDownloadCatalog");Object catalog=downloads.getField("INSTANCE").get(null);
        Object entry=downloads.getMethod("entry",String.class).invoke(catalog,"dragon_quest_iv");check(entry!=null,"DQ4 download entry exists");
        check("https://mega.nz/file/A5wHUZKR#p1WH-utXIXsvL_v-O9NLIrYDSttmBb3VLL3GRsw2vZk".equals(value(entry,"getUrl")),"Exact user cloud download link");
        check("Dragon Quest IV (English v1.3).chd".equals(value(entry,"getFileName")),"Only the supported translated CHD is offered");
        Class<?> cores=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchCoreInstaller");Object core=cores.getMethod("coreForSystem",String.class).invoke(cores.getField("INSTANCE").get(null),"playstation");
        check("SWANSTATION".equals(core.toString()),"PlayStation auto-install selects SwanStation");
        Class<?> main=Class.forName("com.chimeragaming.pixelnavigator.MainActivity");check(main.getDeclaredMethods().length>0,"MainActivity bytecode verifies without creating an Activity");
        Class<?> callback=Class.forName("com.chimeragaming.pixelnavigator.MainActivity$showDragonQuestIVTracker$1");check(callback.getDeclaredConstructors().length>0,"Tracker callback bytecode verifies");
        check(Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchLauncher").getDeclaredMethods().length>0,"Launcher and automatic renderer hook bytecode verify");
        Class<?> camera=Class.forName("com.chimeragaming.pixelnavigator.games.dragonquestiv.DragonQuestIVCameraView");
        check(camera.getDeclaredConstructors().length>0 && camera.getDeclaredMethods().length>0,"Native camera route bytecode verifies");
        check(camera.getMethod("configureReadiness",View.class,TextView.class)!=null,"Shared waiting controls remain compatible");
        check(Class.forName("com.chimeragaming.pixelnavigator.games.dragonquestiv.DragonQuestIVPickupList").getDeclaredMethods().length>0,"Remaining-item list bytecode verifies");
        String text=(String)Class.forName("com.chimeragaming.pixelnavigator.ui.DragonQuestIVMods").getMethod("modList").invoke(null);
        check(text.contains("English translation v1.3")&&text.contains("RadMageIRL")&&text.contains("preview"),"Accurate translation and preview notice");
        JSONArray layouts=new JSONArray();
        for(int displayId:new int[]{0,4}){
            Display display=((DisplayManager)shell.getSystemService(Context.DISPLAY_SERVICE)).getDisplay(displayId);Context displayContext=shell.createDisplayContext(display);
            android.util.DisplayMetrics metrics=new android.util.DisplayMetrics();display.getRealMetrics(metrics);Resources resources=new Resources(assets,metrics,displayContext.getResources().getConfiguration());Map<String,Preferences> prefs=new HashMap<>();
            Context isolated=new ContextWrapper(displayContext){
                @Override public Resources getResources(){return resources;}@Override public AssetManager getAssets(){return assets;}
                @Override public Context getApplicationContext(){return this;}@Override public String getPackageName(){return "com.chimeragaming.pixelnavigator";}
                @Override public SharedPreferences getSharedPreferences(String name,int mode){return prefs.computeIfAbsent(name,key->new Preferences());}
                @Override public Object getSystemService(String name){return "autofill".equals(name)?null:super.getSystemService(name);}
            };
            PreviewActivity activity=new PreviewActivity(isolated);
            Class<?> families=Class.forName("com.chimeragaming.pixelnavigator.ui.GameFamiliesHome");Method games=families.getDeclaredMethod("games",Activity.class);games.setAccessible(true);List<?> rows=(List<?>)games.invoke(null,activity);check(rows.size()==69,"Family/list helpers load every game");
            for(String style:new String[]{"list","list_clean"}){
                activity.getSharedPreferences("pixelnavigator_settings",0).edit().putString("library_theme",style).apply();
                Class<?> adapterType=Class.forName("com.chimeragaming.pixelnavigator.ui.GameListHome$Games");Constructor<?> constructor=adapterType.getDeclaredConstructor(Activity.class,List.class);constructor.setAccessible(true);
                ListAdapter adapter=(ListAdapter)constructor.newInstance(activity,rows);Method filter=adapterType.getDeclaredMethod("filter",String.class);filter.setAccessible(true);
                int width=style.equals("list")?Math.round(metrics.widthPixels*.70f):metrics.widthPixels;FrameLayout parent=new FrameLayout(activity);check(ids(adapter).equals(all),"Exact full list membership");
                for(int index=0;index<adapter.getCount();index++){View item=adapter.getView(index,null,parent);layout(item,width-20,Math.round(85*metrics.density));check(item.getWidth()>0&&item.getHeight()>0,"Native list row lays out");}
                for(String query:new String[]{"ps1","psx","psone"}){filter.invoke(adapter,query);check(ids(adapter).equals(ps1),"PS1 alias membership "+query);}
                filter.invoke(adapter,"dragon quest iv");check(ids(adapter).equals(Collections.singleton("dragon_quest_iv")),"DQ4 searchable by title");
                check(adapter.getCount()==1,"Single DQ4 row");View row=adapter.getView(0,null,parent);layout(row,width-20,Math.round(85*metrics.density));
                Bitmap image=Bitmap.createBitmap(row.getWidth(),row.getHeight(),Bitmap.Config.ARGB_8888);row.draw(new Canvas(image));
                try(FileOutputStream out=new FileOutputStream(new File(root,"dq4-"+style+"-"+displayId+".png"))){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
                filter.invoke(adapter,"");check(ids(adapter).equals(all),"Search restores all games");layouts.put(new JSONObject().put("displayContext",displayId).put("theme",style).put("rowWidth",width).put("gameRows",rows.size()));
            }
            int resource=((Number)value(dq4,"getArtworkRes")).intValue();android.graphics.drawable.Drawable art=resources.getDrawable(resource,null);check(art.getIntrinsicWidth()==512&&art.getIntrinsicHeight()==512,"Original square PS1 cover");
            ImageView image=new ImageView(activity);image.setImageDrawable(art);View wrapped=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.GameCoverView").getMethod("wrap",Context.class,View.class,String.class,String.class).invoke(null,activity,image,"dragon_quest_iv","Dragon Quest IV");check(wrapped==image,"PS1 cover uses original artwork without handheld spine");
        }
        JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("games",69).put("rowLayouts",layouts).put("activitiesStarted",0).put("actualScreenNavigationTested",false).put("searchBarAndScrollingTested",false).put("userPreferencesChanged",false);
        try(Writer out=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){out.write(report.toString(2));}System.out.println(report.toString());System.exit(0);
    }
}
