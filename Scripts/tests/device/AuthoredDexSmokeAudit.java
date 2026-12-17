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

/** Exercise the installed production catalog and real Dex index/detail widgets. */
public final class AuthoredDexSmokeAudit extends Instrumentation {
    static final String BASE="com.chimeragaming.pixelnavigator.";
    Bundle args;Context context;ClassLoader loader;Activity activity;File folder;int checks;
    JSONObject proof=new JSONObject();JSONArray cases=new JSONArray();
    void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    Method method(Object owner,String name,int count)throws Exception{for(Class<?> type=owner.getClass();type!=null;type=type.getSuperclass())for(Method m:type.getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
    Object call(Object owner,String name,Object... values)throws Exception{return method(owner,name,values.length).invoke(owner,values);}
    Object field(Object owner,String name)throws Exception{for(Class<?> type=owner.getClass();type!=null;type=type.getSuperclass())try{Field f=type.getDeclaredField(name);f.setAccessible(true);return f.get(owner);}catch(NoSuchFieldException absent){}throw new NoSuchFieldException(name);}
    Object singleton(String name)throws Exception{return loader.loadClass(BASE+name).getField("INSTANCE").get(null);}
    int value(Object owner,String getter)throws Exception{return ((Number)call(owner,getter)).intValue();}
    void main(Runnable work){Throwable[] failure={null};runOnMainSync(()->{try{work.run();}catch(Throwable error){failure[0]=error;}});if(failure[0]!=null)throw new RuntimeException(failure[0]);waitForIdleSync();}
    GridView grid(View view){if(view instanceof GridView)return (GridView)view;if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int n=0;n<group.getChildCount();n++){GridView found=grid(group.getChildAt(n));if(found!=null)return found;}}return null;}
    String text(View view){StringBuilder result=new StringBuilder();if(view instanceof TextView)result.append(((TextView)view).getText()).append('\n');if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int n=0;n<group.getChildCount();n++)result.append(text(group.getChildAt(n)));}return result.toString();}
    void image(View view,String name)throws Exception{Bitmap[] image={null};main(()->{check(view.getWidth()>0&&view.getHeight()>0,"Actual Dex widget laid out");image[0]=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(image[0]));});try(FileOutputStream out=new FileOutputStream(new File(folder,name+".png"))){check(image[0].compress(Bitmap.CompressFormat.PNG,100,out),"Dex screenshot written");}finally{image[0].recycle();}}
    void smoke(String id,int display)throws Exception{
        Object game=call(singleton("GameRegistry"),"find",id);check(game!=null,"Authored game profile "+id);
        Object pack=call(singleton("assets.GameAssetPackRegistry"),"find",context,id);boolean installed=pack!=null&&(Boolean)call(singleton("assets.GameAssetPackStore"),"isInstalled",context,pack);
        if(!installed&&!id.equals("pokemon_monomyth")){cases.put(new JSONObject().put("game",id).put("display",display).put("skipped","Optional authored asset pack is not installed"));return;}
        check(installed,"Monomyth original asset pack installed");
        Intent intent=new Intent().setClassName(context.getPackageName(),BASE+"MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());check(activity.getDisplay().getDisplayId()==display,"Actual target screen "+display);
        View[] made={null};main(()->{try{made[0]=(View)loader.loadClass(BASE+"dex.NationalDexView").getConstructor(Context.class,loader.loadClass(BASE+"GameProfile")).newInstance(activity,game);activity.setContentView(made[0]);}catch(Exception error){throw new RuntimeException(error);}});View view=made[0];
        try{
            Object catalog=field(view,"catalog");check((Boolean)call(catalog,"hasOriginalAuthoredMetadata"),"Actual authored metadata path "+id);List<?> entries=(List<?>)call(catalog,"getEntries"),authored=(List<?>)call(catalog,"getAuthoredEntries");check(!entries.isEmpty()&&entries.size()==authored.size(),"Authored catalog membership preserved "+id);
            JSONArray first=new JSONArray();Set<Integer> species=new HashSet<>();int previous=-1;boolean starter=false;
            for(int n=0;n<entries.size();n++){Object entry=entries.get(n);int number=value(entry,"getNumber"),internal=value(entry,"getSpeciesId");check(species.add(internal),"Unique own species/form "+id+":"+internal);if(n<6)first.put(new JSONObject().put("number",number).put("species",internal).put("name",String.valueOf(call(entry,"getName"))));if(id.equals("pokemon_monomyth")){check(number>=previous,"Monomyth actual catalog native Dex number order");previous=number;if(internal==173){check(number==4&&"Crackliss".equals(call(entry,"getName")),"Native starter number and name");starter=true;}}else check(entry==authored.get(n),"Other authored catalog order unchanged "+id);}
            if(id.equals("pokemon_monomyth")){check(entries.size()==399&&starter,"All399 own species/forms and starter retained");check(value(entries.get(0),"getNumber")==1&&"Marmroot".equals(call(entries.get(0),"getName")),"Actual Dex begins001 Marmroot");}
            Thread.sleep(120);main(()->{try{GridView list=grid(view);check(list!=null&&list.getAdapter()!=null,"Production Dex index widget");check(list.getAdapter().getCount()==entries.size(),"Production Dex index row count");check(value(list.getAdapter().getItem(0),"getSpeciesId")==value(entries.get(0),"getSpeciesId"),"Production first row follows catalog");check(list.getChildCount()>0,"Production index visible rows");}catch(Exception error){throw new RuntimeException(error);}});image(view,id+"-index-"+display);
            final int target=id.equals("pokemon_monomyth")?173:value(entries.get(0),"getSpeciesId");main(()->{try{check((Boolean)call(view,"showSpecies",target),"Actual production Dex detail opens");}catch(Exception error){throw new RuntimeException(error);}});Thread.sleep(70);main(()->check(!id.equals("pokemon_monomyth")||text(view).contains("Crackliss"),"Actual Monomyth starter detail visible"));image(view,id+"-detail-"+display);
            android.util.DisplayMetrics metrics=new android.util.DisplayMetrics();activity.getDisplay().getRealMetrics(metrics);cases.put(new JSONObject().put("game",id).put("display",display).put("width",metrics.widthPixels).put("height",metrics.heightPixels).put("entries",entries.size()).put("firstRows",first).put("catalogAndIndexAndDetail",true).put("passed",true));
        }finally{main(activity::finish);activity=null;}
    }
    @Override public void onCreate(Bundle input){args=input;super.onCreate(input);start();}
    @Override public void onStart(){Bundle result=new Bundle();int status=Activity.RESULT_CANCELED;try{context=getTargetContext();loader=context.getClassLoader();folder=new File(context.getExternalFilesDir(null),"authored-dex-audit");check(folder.isDirectory()||folder.mkdirs(),"Private proof folder");loader.loadClass(BASE+"ui.GameAssetOpener").getMethod("initialize",Context.class).invoke(null,context);int[] displays=args.containsKey("display")?new int[]{Integer.parseInt(args.getString("display"))}:new int[]{0,4};for(String game:args.containsKey("game")?new String[]{args.getString("game")}:new String[]{"pokemon_monomyth","pokemon_glazed","pokemon_hyper_emerald"})for(int display:displays)smoke(game,display);proof.put("passed",true).put("checks",checks).put("cases",cases).put("romLaunches",0).put("gameWrites",0);result.putString("stream","PASS actual authored Dex catalog/index/detail: "+checks+" checks\n");status=Activity.RESULT_OK;}catch(Throwable error){try{proof.put("passed",false).put("checks",checks).put("cases",cases).put("error",android.util.Log.getStackTraceString(error));}catch(Exception ignored){}result.putString("stream","FAIL actual authored Dex after "+checks+" checks: "+android.util.Log.getStackTraceString(error));}finally{if(activity!=null)try{main(activity::finish);}catch(Exception ignored){}try(FileOutputStream out=new FileOutputStream(new File(folder,"report.json"))){out.write(proof.toString(2).getBytes("UTF-8"));}catch(Exception ignored){}finish(status,result);}}
}
