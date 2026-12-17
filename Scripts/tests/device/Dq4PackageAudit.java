package com.chimeragaming.pixelnavigator.audit;

import android.content.*;
import android.content.res.AssetManager;
import android.os.Looper;
import java.io.*;
import java.lang.reflect.*;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;

/** Runs the real pack installer against verified cached shards in a private shell-owned context. */
public final class Dq4PackageAudit {
    static int checks;
    static void check(boolean value,String label){checks++;if(!value)throw new AssertionError(label);}
    static String hash(InputStream source)throws Exception{
        MessageDigest digest=MessageDigest.getInstance("SHA-256");
        try(InputStream in=source){byte[] b=new byte[262144];int n;while((n=in.read(b))!=-1)digest.update(b,0,n);}
        StringBuilder out=new StringBuilder();for(byte b:digest.digest())out.append(String.format("%02x",b&255));return out.toString();
    }
    static String text(File file)throws Exception{try(InputStream in=new FileInputStream(file);ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[16384];int n;while((n=in.read(b))!=-1)out.write(b,0,n);return out.toString("UTF-8");}}
    public static void main(String[] args){try{audit(args);}catch(Throwable error){error.printStackTrace(System.out);System.exit(1);}}
    static void audit(String[] args)throws Exception{
        Looper.prepareMainLooper();
        File root=new File(args[0]).getCanonicalFile();check(root.getPath().equals("/data/local/tmp/dq4-package-audit")||root.getPath().equals("/data/local/tmp/dq4-camera-package-audit"),"Private folder");
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();
        AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,new File(root,"registry.apk").getPath());
        Context context=new ContextWrapper(null){
            @Override public Context getApplicationContext(){return this;}
            @Override public AssetManager getAssets(){return assets;}
            @Override public File getCacheDir(){return new File(root,"cache");}
            @Override public File getFilesDir(){return new File(root,"files");}
            @Override public File getExternalFilesDir(String type){return new File(root,"external");}
        };
        String base="com.chimeragaming.pixelnavigator.assets.";
        Class<?> registry=Class.forName(base+"GameAssetPackRegistry");
        Object pack=registry.getMethod("find",Context.class,String.class).invoke(registry.getField("INSTANCE").get(null),context,"dragon_quest_iv");
        check(pack!=null,"Production registry resolves DQ4");Class<?> packType=pack.getClass();
        String revision=(String)packType.getMethod("getInstallVersion").invoke(pack);boolean camera=root.getName().equals("dq4-camera-package-audit");
        check((camera?"english-v1.3-r2":"english-v1.3-r1").equals(revision),"Exact pack revision");
        List<?> shards=(List<?>)packType.getMethod("getShards").invoke(pack);check(shards.size()==(camera?10:13),"All DQ4 shards present");
        Class<?> storeType=Class.forName(base+"GameAssetPackStore");Object store=storeType.getField("INSTANCE").get(null);
        boolean already=(Boolean)storeType.getMethod("isInstalled",Context.class,packType).invoke(store,context,pack);
        if(!already)for(Object shard:shards){Class<?> type=shard.getClass();String name=(String)type.getMethod("getName").invoke(shard);
            File file=new File(context.getCacheDir(),"game_asset_packs/dragon_quest_iv/"+revision+"/"+name);
            check(file.length()==((Number)type.getMethod("getBytes").invoke(shard)).longValue(),"Cached shard size");
            check(hash(new FileInputStream(file)).equals(type.getMethod("getSha256").invoke(shard)),"Cached shard hash");
        }
        Class<?> managerType=Class.forName(base+"GameAssetPackManager"),listenerType=Class.forName(base+"GameAssetPackManager$Listener"),taskType=Class.forName(base+"GameAssetPackManager$InstallTask");
        Object manager=managerType.getConstructor(Context.class).newInstance(context),task=taskType.getConstructor().newInstance();
        Object listener=Proxy.newProxyInstance(listenerType.getClassLoader(),new Class<?>[]{listenerType},(proxy,method,values)->null);
        Method install=managerType.getDeclaredMethod("installLocked",packType,listenerType,taskType);install.setAccessible(true);
        long start=System.nanoTime();
        if(!already)try{install.invoke(manager,pack,listener,task);}catch(InvocationTargetException failed){throw new RuntimeException("Production installer failed",failed.getCause());}
        check((Boolean)storeType.getMethod("isInstalled",Context.class,packType).invoke(store,context,pack),"Production completion marker valid");
        File installed=(File)storeType.getMethod("installDirectory",Context.class,packType).invoke(store,context,pack);
        check(installed.getCanonicalPath().startsWith(root.getCanonicalPath()+"/files/"),"Install isolated from app data");
        Method open=storeType.getMethod("open",Context.class,packType,String.class,String.class);
        Class<?> opener=Class.forName("com.chimeragaming.pixelnavigator.ui.GameAssetOpener");opener.getMethod("initialize",Context.class).invoke(null,context);
        Method sharedOpen=opener.getMethod("open",AssetManager.class,String.class);
        JSONObject manifest=new JSONObject(text(new File(root,"manifest.json")));Iterator<String> names=manifest.keys();int files=0;
        while(names.hasNext()){
            String name=names.next();JSONObject expected=manifest.getJSONObject(name);File file=new File(installed,name);
            check(file.length()==expected.getLong("bytes"),"Installed native file size");
            check(hash(new FileInputStream(file)).equals(expected.getString("sha256")),"Installed native file hash");
            InputStream stream=(InputStream)open.invoke(store,context,pack,name,null);
            check(hash(stream).equals(expected.getString("sha256")),"Production store reads original bytes");
            InputStream fallback=(InputStream)sharedOpen.invoke(null,assets,"games/dragon_quest_iv/"+name);
            check(hash(fallback).equals(expected.getString("sha256")),"Shared asset opener reaches downloaded native files");files++;
        }
        check(files==(camera?739:917),"Complete native package file census");
        JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("files",files).put("shards",shards.size())
            .put("productionInstallerInvoked",!already).put("existingVerifiedInstallation",already).put("productionStore",true).put("sharedAssetFallback",true).put("remoteMapDownloadExercised",false)
            .put("seconds",(System.nanoTime()-start)/1e9).put("activitiesStarted",0).put("emulatorCommands",0).put("mainAppDataTouched",false);
        try(Writer writer=new OutputStreamWriter(new FileOutputStream(new File(root,"report.json")),"UTF-8")){writer.write(report.toString(2));}
        System.out.println(report.toString());System.exit(0);
    }
}
