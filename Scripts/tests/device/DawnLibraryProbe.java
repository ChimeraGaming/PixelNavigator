package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.ImageView;
import com.chimeragaming.pixelnavigator.ui.DawnOfSoulsMods;
import com.chimeragaming.pixelnavigator.ui.ErrorExplainer;
import com.chimeragaming.pixelnavigator.ui.GameCoverView;
import com.chimeragaming.pixelnavigator.ui.PopupTheme;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

/** Production dialog/cover rendering and isolated Auto-notice decisions. No emulator or real preference writes. */
public final class DawnLibraryProbe {
    static int checks;
    static void check(boolean yes,String message){checks++;if(!yes)throw new AssertionError(message);}
    public static final class Game {public String getId(){return "final_fantasy_i_ii_dawn_of_souls_mob22";}}
    public static final class Host extends Activity {
        final Context base;final android.content.ContentResolver resolver;final Map<String,Map<String,Object>> stores;int launches;
        Host(Context base,Map<String,Map<String,Object>> stores){this.base=base;this.stores=stores;try{resolver=base.createPackageContext("com.android.shell",0).getContentResolver();}catch(Exception e){throw new RuntimeException(e);}attachBaseContext(base);}
        @Override public android.content.ContentResolver getContentResolver(){return resolver;}
        @Override public String getOpPackageName(){return "com.android.shell";}
        @Override public android.content.res.Resources.Theme getTheme(){return base.getTheme();}
        @Override public Object getSystemService(String name){return base.getSystemService(name);}
        @Override public SharedPreferences getSharedPreferences(String name,int mode){
            Map<String,Object> data=stores.computeIfAbsent(name,key->new HashMap<>());
            return (SharedPreferences)Proxy.newProxyInstance(getClass().getClassLoader(),new Class<?>[]{SharedPreferences.class},(proxy,method,args)->{
                if(method.getName().equals("edit"))return Proxy.newProxyInstance(getClass().getClassLoader(),new Class<?>[]{SharedPreferences.Editor.class},(editor,edit,values)->{
                    if(edit.getName().startsWith("put")){data.put((String)values[0],values[1]);return editor;}
                    return edit.getName().equals("commit")?true:null;
                });
                if(method.getName().startsWith("get"))return data.getOrDefault(args[0],args[1]);
                return null;
            });
        }
        private void launchGame(Game game){check(!DawnOfSoulsMods.showBeforeLaunch(this,game),"Confirmation recursively reopened notice");launches++;}
    }
    static void save(Bitmap image,String file)throws Exception{try(FileOutputStream out=new FileOutputStream("/data/local/tmp/"+file)){image.compress(Bitmap.CompressFormat.PNG,100,out);}}
    static void dialog(AlertDialog dialog,int width,String name)throws Exception{
        dialog.create();PopupTheme.apply(dialog);check(dialog.getWindow().getDecorView().getBackground() instanceof GradientDrawable,"Default dialog background retained");
        View decor=dialog.getWindow().getDecorView();int target=Math.min(Math.round(520*decor.getResources().getDisplayMetrics().density),Math.round(width*.86f));
        decor.measure(View.MeasureSpec.makeMeasureSpec(target,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(950,View.MeasureSpec.AT_MOST));decor.layout(0,0,target,decor.getMeasuredHeight());
        check(decor.getHeight()>0&&decor.getHeight()<=950,"Dialog escaped screen height");
        Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);canvas.drawColor(Color.rgb(2,7,17));canvas.translate((width-target)/2f,(1080-decor.getHeight())/2f);decor.draw(canvas);int white=0;for(int y=0;y<image.getHeight();y++)for(int x=0;x<image.getWidth();x++){int c=image.getPixel(x,y);if(Color.red(c)>180&&Color.green(c)>180&&Color.blue(c)>180)white++;}check(white>2000,"Dialog text lost contrast on dark theme");save(image,name+"-"+width+".png");image.recycle();
    }
    static void localSettings()throws Exception{
        Class<?> api=Class.forName("android.content.IContentProvider");
        Object provider=Proxy.newProxyInstance(api.getClassLoader(),new Class<?>[]{api},(p,m,a)->{
            if(m.getName().equals("call")){android.os.Bundle result=new android.os.Bundle();if(java.util.Arrays.toString(a).contains("LIST_"))result.putSerializable("value",new HashMap<String,String>());else result.putString("value","0");return result;}
            if(m.getName().equals("asBinder"))return new android.os.Binder();
            return null;
        });
        for(String name:new String[]{"Global","System","Secure","Config"}){
            java.lang.reflect.Field cacheField=Class.forName("android.provider.Settings$"+name).getDeclaredField("sNameValueCache");cacheField.setAccessible(true);Object cache=cacheField.get(null);
            java.lang.reflect.Field holderField=cache.getClass().getDeclaredField("mProviderHolder");holderField.setAccessible(true);Object holder=holderField.get(cache);
            java.lang.reflect.Field content=holder.getClass().getDeclaredField("mContentProvider");content.setAccessible(true);content.set(holder,provider);
        }
    }
    public static void main(String[] args)throws Exception{
        Thread.setDefaultUncaughtExceptionHandler((t,e)->{e.printStackTrace();System.exit(1);});
        Context context=DawnOfSoulsProbe.context();java.lang.reflect.Field mainLooper=android.os.Looper.class.getDeclaredField("sMainLooper");mainLooper.setAccessible(true);mainLooper.set(null,android.os.Looper.myLooper());localSettings();Map<String,Map<String,Object>> stores=new HashMap<>();Host host=new Host(context,stores);Game game=new Game();
        Method needs=DawnOfSoulsMods.class.getDeclaredMethod("needsNotice",Activity.class,Object.class);needs.setAccessible(true);
        Method notice=DawnOfSoulsMods.class.getDeclaredMethod("noticeDialog",Activity.class,Object.class);notice.setAccessible(true);
        Method launch=DawnOfSoulsMods.class.getDeclaredMethod("continueLaunch",Activity.class,Object.class);launch.setAccessible(true);
        Method error=ErrorExplainer.class.getDeclaredMethod("createDialog",Activity.class,String.class,String.class);error.setAccessible(true);
        check((Boolean)needs.invoke(null,host,game),"First launch skipped notice");
        AlertDialog cancelled=(AlertDialog)notice.invoke(null,host,game);cancelled.cancel();check((Boolean)needs.invoke(null,host,game),"Cancel acknowledged notice");
        launch.invoke(null,host,game);check(host.launches==1,"Confirmed launch was lost");check(!(Boolean)needs.invoke(null,host,game),"Auto repeated acknowledged notice");
        Host reopened=new Host(context,stores);check(!(Boolean)needs.invoke(null,reopened,game),"Activity recreation forgot acknowledgment");
        reopened.getSharedPreferences("pixelnavigator_settings",0).edit().putBoolean("quick_launch",false).apply();check((Boolean)needs.invoke(null,reopened,game),"Manual mode lost mod notice");
        String folder=ErrorExplainer.explain("RetroArch setup needs a folder\nChoose RetroArch on the left side of the picker");
        check(folder.contains("USE THIS FOLDER")&&folder.contains("Stable and Nightly both use com.retroarch")&&folder.contains("one replaces the other")&&folder.toLowerCase(java.util.Locale.ROOT).contains("back up"),"Folder recovery or package distinction missing");
        check(ErrorExplainer.explain("RetroArch INSTALL_FAILED_UPDATE_INCOMPATIBLE").contains("Nightly must replace Stable"),"Install conflict explanation missing");
        check(ErrorExplainer.explain("UnknownHostException").contains("server's address"),"Unrelated network explanation regressed");
        for(int width:new int[]{1240,1920}){
            dialog((AlertDialog)notice.invoke(null,host,game),width,"dawn-mods-themed");
            dialog((AlertDialog)error.invoke(null,host,"RetroArch setup needs a folder","Choose RetroArch on the left side of the picker.\nUsing: RetroArch (com.retroarch)"),width,"dawn-setup-error");
            View cover=GameCoverView.wrap(context,new ImageView(context),game.getId(),"Final Fantasy I & II: Dawn of Souls");check(!(cover instanceof ImageView),"Cover wrapper rejected Dawn of Souls");
            cover.layout(0,0,240,240);Bitmap image=Bitmap.createBitmap(240,240,Bitmap.Config.ARGB_8888);cover.draw(new Canvas(image));int light=0;for(int y=10;y<230;y++)for(int x=10;x<230;x++){int pixel=image.getPixel(x,y);if(Color.red(pixel)>100&&Color.green(pixel)>100&&Color.blue(pixel)>100)light++;}check(light>20000,"Supplied cover remained blank");save(image,"dawn-library-cover-"+width+".png");image.recycle();
        }
        System.out.println("PASS: "+checks+" cover, first confirmation, cancel, Auto bypass, recreation, manual mode, recovery text and both-screen production dialog checks");
    }
}
