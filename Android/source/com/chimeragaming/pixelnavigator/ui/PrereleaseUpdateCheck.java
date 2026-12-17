package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Manual hold check for the newest stable release and prerelease. */
public final class PrereleaseUpdateCheck {
    private static final String API="https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases?per_page=100";
    private static final String RELEASES="https://github.com/ChimeraGaming/PixelNavigator/releases";
    private PrereleaseUpdateCheck(){}

    public static void start(Activity activity,String installedVersion){
        UpdateBuildIdentity.configure(activity);
        final long installedCode=UpdateBuildIdentity.installedCode();
        AlertDialog loading=new AlertDialog.Builder(activity)
            .setTitle("Checking updates")
            .setMessage("Checking latest releases and prereleases...")
            .setNegativeButton("Cancel",null).create();
        PopupTheme.show(loading);
        new Thread(()->{
            List<ReleaseChannelCatalog.Choice> choices=null;
            String error=null;
            try{choices=ReleaseChannelCatalog.newer(fetch(),installedVersion,installedCode);}
            catch(Exception unavailable){error=String.valueOf(unavailable);}
            final List<ReleaseChannelCatalog.Choice> found=choices;
            final String failure=error;
            activity.runOnUiThread(()->{
                if(activity.isFinishing()||activity.isDestroyed()||!loading.isShowing())return;
                loading.dismiss();
                if(failure!=null){ErrorExplainer.show(activity,"Could not check updates",failure);return;}
                if(found.isEmpty()){
                    message(activity,"Up to date","No new updates or prereleases available.");
                }else if(found.size()==1){showRelease(activity,found.get(0));}
                else{
                    String[] labels={found.get(0).label(),found.get(1).label()};
                    AlertDialog picker=new AlertDialog.Builder(activity)
                        .setTitle("Choose an update")
                        .setItems(labels,(dialog,index)->showRelease(activity,found.get(index)))
                        .setNegativeButton("Cancel",null).create();
                    PopupTheme.show(picker);
                }
            });
        },"PrereleaseUpdateCheck").start();
    }
    private static JSONArray fetch()throws Exception{
        HttpURLConnection connection=(HttpURLConnection)new URL(API).openConnection();
        connection.setConnectTimeout(10000);connection.setReadTimeout(10000);
        connection.setRequestProperty("Accept","application/vnd.github+json");
        connection.setRequestProperty("X-GitHub-Api-Version","2022-11-28");
        connection.setRequestProperty("User-Agent","PixelNavigator-Android");
        try{
            if(connection.getResponseCode()!=200)throw new IllegalStateException("GitHub releases unavailable");
            try(InputStream input=connection.getInputStream();ByteArrayOutputStream output=new ByteArrayOutputStream()){
                byte[] buffer=new byte[8192];int count;
                while((count=input.read(buffer))!=-1)output.write(buffer,0,count);
                return new JSONArray(output.toString("UTF-8"));
            }
        }finally{connection.disconnect();}
    }
    private static void showRelease(Activity activity,ReleaseChannelCatalog.Choice choice){
        try{
            JSONObject release=choice.release;
            String version=choice.versionName(),name=release.optString("name","").trim();
            if(name.isEmpty())name="PixelNavigator "+version;
            String url=release.optString("html_url",RELEASES);
            if(!url.startsWith(RELEASES))url=RELEASES;
            Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$Result$UpdateAvailable");
            Class<?> apkType=Class.forName("com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$ApkAsset");
            Object update=type.getConstructor(String.class,String.class,String.class,String.class,apkType)
                .newInstance(version,name,ReleaseBuildPolicy.bodyText(release.optString("body","")),url,null);
            ReleaseApkBridge.record(update,release);
            Class<?> function=Class.forName("kotlin.jvm.functions.Function0");
            Object download=callback(function,()->{
                try{
                    Method prepare=activity.getClass().getDeclaredMethod("prepareUpdate",type);
                    prepare.setAccessible(true);prepare.invoke(activity,update);
                }catch(Exception unavailable){ErrorExplainer.show(activity,"Could not start update",String.valueOf(unavailable));}
            });
            final String releaseUrl=url;
            Object open=callback(function,()->activity.startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse(releaseUrl))));
            Class<?> dialogType=Class.forName("com.chimeragaming.pixelnavigator.updates.ReleaseChangelogDialog");
            Dialog dialog=(Dialog)dialogType.getConstructor(Context.class,type,function,function)
                .newInstance(activity,update,download,open);
            dialog.show();
        }catch(Exception unavailable){ErrorExplainer.show(activity,"Could not open update",String.valueOf(unavailable));}
    }
    private static Object callback(Class<?> type,Runnable action){
        return Proxy.newProxyInstance(type.getClassLoader(),new Class<?>[]{type},(proxy,method,args)->{
            if(method.getName().equals("invoke")){
                action.run();return Class.forName("kotlin.Unit").getField("INSTANCE").get(null);
            }
            if(method.getName().equals("hashCode"))return System.identityHashCode(proxy);
            if(method.getName().equals("equals"))return proxy==args[0];
            return "UpdateAction";
        });
    }
    private static void message(Activity activity,String title,String body){
        AlertDialog dialog=new AlertDialog.Builder(activity).setTitle(title).setMessage(body)
            .setPositiveButton("OK",null).create();
        PopupTheme.show(dialog);
    }
}
