package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Build;
import org.json.JSONObject;

/** Snapshot only the public installed package code before starting an update check. */
public final class UpdateBuildIdentity {
    private static volatile long installedCode=-1;
    private UpdateBuildIdentity(){}
    public static void configure(Context context){
        long code=-1;
        if(context!=null)try{PackageInfo info=context.getPackageManager().getPackageInfo(context.getPackageName(),0);code=Build.VERSION.SDK_INT>=28?info.getLongVersionCode():info.versionCode;}catch(Exception unavailable){}
        installedCode=code;
    }
    public static long installedCode(){return installedCode;}
    public static int compare(JSONObject release,int legacyComparison){return ReleaseBuildPolicy.compare(release==null?null:release.optString("body",""),installedCode,legacyComparison);}
    public static boolean usesBuildCode(JSONObject release){return installedCode>0&&release!=null&&ReleaseBuildPolicy.parse(release.optString("body",""))!=null;}
    public static String versionName(JSONObject release,String fallback){return ReleaseBuildPolicy.versionName(release==null?null:release.optString("body",""),fallback);}
}
