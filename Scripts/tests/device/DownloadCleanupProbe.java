import android.app.Application;
import android.content.*;
import android.content.res.AssetManager;
import android.os.Looper;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.chimeragaming.pixelnavigator.ui.GameAssetArchive;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
import java.util.zip.ZipEntry;
import org.json.*;

/** Production download/install/read audit in isolated shell-owned directories. */
public final class DownloadCleanupProbe {
    static final String ROOT="/data/local/tmp/pn-download-cleanup";
    static Context context;
    static Object registry,store;
    static Class<?> packClass,listenerClass,managerClass;
    static JSONArray manifest;
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static Object call(Object target,String name,Class<?>[] types,Object... args)throws Exception{
        try{return target.getClass().getMethod(name,types).invoke(target,args);}
        catch(InvocationTargetException e){Throwable cause=e.getCause();if(cause instanceof Exception)throw (Exception)cause;throw e;}
    }
    static Object pack(String game)throws Exception{return call(registry,"find",new Class[]{Context.class,String.class},context,game);}
    static boolean installed(Object pack)throws Exception{return (Boolean)call(store,"isInstalled",new Class[]{Context.class,packClass},context,pack);}
    static byte[] bytes(InputStream input)throws Exception{
        try(InputStream stream=input;ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] block=new byte[65536];for(int n;(n=stream.read(block))!=-1;)out.write(block,0,n);return out.toByteArray();
        }
    }
    static String hash(byte[] data)throws Exception{
        StringBuilder value=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(data))value.append(String.format("%02x",b&255));return value.toString();
    }
    static Context context(String apk)throws Exception{
        Class<?> activity=Class.forName("android.app.ActivityThread");Constructor<?> ctor=activity.getDeclaredConstructor();ctor.setAccessible(true);Object thread=ctor.newInstance();
        Context base=((Context)activity.getMethod("getSystemContext").invoke(thread)).createPackageContext("com.chimeragaming.pixelnavigator",3);
        Field op=base.getClass().getDeclaredField("mOpPackageName");op.setAccessible(true);op.set(base,"com.android.shell");
        Application application=new Application();Method attach=Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,base);
        Field initial=activity.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(thread,application);
        Field current=activity.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,thread);
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();
        check(((Number)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,apk)).intValue()!=0,"Candidate assets unavailable");
        return new ContextWrapper(base){
            public AssetManager getAssets(){return assets;}
            public Context getApplicationContext(){return this;}
            File dir(String name){File file=new File(ROOT,name);if(!file.isDirectory()&&!file.mkdirs())throw new IllegalStateException("Cannot create fixture directory");return file;}
            public File getFilesDir(){return dir("files");}
            public File getCacheDir(){return dir("cache");}
            public File getExternalFilesDir(String name){return dir("external");}
        };
    }
    static void install(Object pack,boolean cancel)throws Exception{
        Object manager=managerClass.getConstructor(Context.class).newInstance(context);
        CountDownLatch done=new CountDownLatch(1);AtomicReference<String> error=new AtomicReference<>();AtomicReference<Object> task=new AtomicReference<>();AtomicBoolean cancelled=new AtomicBoolean();
        Object listener=java.lang.reflect.Proxy.newProxyInstance(listenerClass.getClassLoader(),new Class[]{listenerClass},(proxy,method,args)->{
            String name=method.getName();
            if(name.equals("onStage"))System.out.println("  stage "+args[0]);
            if(name.equals("onError")){error.set((String)args[0]);done.countDown();}
            if(name.equals("onComplete"))done.countDown();
            if(name.equals("onProgress")&&cancel&&((Long)args[0])>1048576&&task.get()!=null&&cancelled.compareAndSet(false,true)){
                call(task.get(),"cancel",new Class[0]);done.countDown();System.out.println("  requested cancellation after partial network download");
            }
            if(name.equals("toString"))return "DownloadCleanupProbeListener";
            if(name.equals("hashCode"))return System.identityHashCode(proxy);
            if(name.equals("equals"))return proxy==args[0];
            return null;
        });
        task.set(call(manager,"install",new Class[]{packClass,listenerClass},pack,listener));
        check(done.await(240,TimeUnit.SECONDS),"Production installer timed out");
        if(cancel){Thread worker=(Thread)call(task.get(),"getWorker$app_debug",new Class[0]);if(worker!=null){worker.join(10000);check(!worker.isAlive(),"Cancelled installer did not stop");}check(cancelled.get(),"Cancellation was not exercised");check(!installed(pack),"Cancelled install was marked complete");System.out.println("PASS cancellation leaves pack unavailable; retry will resume normally");}
        else{check(error.get()==null,"Installer error: "+error.get());check(installed(pack),"Pack not installed after completion");}
    }
    static void verify(JSONObject row)throws Exception{
        String game=row.getString("gameId");Object pack=pack(game);check(pack!=null&&installed(pack),"Missing installed pack "+game);
        JSONArray files=row.getJSONArray("files");Map<String,JSONObject> expected=new HashMap<>();
        int bitmaps=0;
        for(int i=0;i<files.length();i++){
            JSONObject entry=files.getJSONObject(i);String name=entry.getString("name");expected.put(name,entry);
            byte[] data=bytes(GameAssetOpener.open(context.getAssets(),"games/"+game+"/"+name));
            check(data.length==entry.getLong("bytes")&&hash(data).equals(entry.getString("sha256")),"Downloaded bytes differ: "+game+"/"+name);
            if(bitmaps==0&&name.endsWith(".png")){Bitmap bitmap=BitmapFactory.decodeByteArray(data,0,data.length);check(bitmap!=null,"Downloaded image cannot decode");bitmap.recycle();bitmaps++;}
        }
        if(!row.isNull("archive")){
            Set<String> seen=new HashSet<>();
            try(GameAssetArchive archive=new GameAssetArchive(context,row.getString("archive"))){
                for(ZipEntry entry;(entry=archive.getNextEntry())!=null;){
                    String name=entry.getName();JSONObject expectedEntry=expected.get(name);check(expectedEntry!=null&&seen.add(name),"Unexpected/repeated archive entry "+name);
                    ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] block=new byte[8192];for(int n;(n=archive.read(block))!=-1;)out.write(block,0,n);
                    check(hash(out.toByteArray()).equals(expectedEntry.getString("sha256")),"Archive directory read differs "+name);
                }
            }
            check(seen.equals(expected.keySet()),"Archive directory omits assets for "+game);
        }
        System.out.println("PASS "+game+": "+files.length()+" exact assets via production readers"+(row.isNull("archive")?"":" and migrated archive reader"));
    }
    static void run(String[] args)throws Exception{
        GameAssetOpener.initialize(context);
        Class<?> registryClass=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry");registry=registryClass.getField("INSTANCE").get(null);
        Class<?> storeClass=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore");store=storeClass.getField("INSTANCE").get(null);
        packClass=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPack");listenerClass=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager$Listener");managerClass=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager");
        manifest=new JSONArray(new String(Files.readAllBytes(new File(ROOT,"expected-assets.json").toPath()),"UTF-8"));
        boolean offline=args.length>1&&args[1].equals("offline");
        if(!offline){
            for(int i=0;i<manifest.length();i++)check(!installed(pack(manifest.getJSONObject(i).getString("gameId"))),"Fixture must start without installed packs");
            install(pack("final_fantasy_i_ii_dawn_of_souls_mob22"),true);
            for(int i=0;i<manifest.length();i++){
                JSONObject row=manifest.getJSONObject(i);System.out.println("INSTALL "+row.getString("gameId"));install(pack(row.getString("gameId")),false);verify(row);
            }
        }
        URL.setURLStreamHandlerFactory(protocol->new URLStreamHandler(){protected URLConnection openConnection(URL url)throws IOException{throw new IOException("Network disabled for offline asset audit");}});
        for(int i=0;i<manifest.length();i++)verify(manifest.getJSONObject(i));
        System.out.println("PASS all 13 game packs after process "+(offline?"restart":"install")+" with network disabled");
    }
    public static void main(String[] args)throws Exception{
        Looper.prepareMainLooper();context=context(args[0]);new Thread(()->{try{run(args);System.exit(0);}catch(Throwable failure){failure.printStackTrace();System.exit(1);}},"asset-download-audit").start();Looper.loop();
    }
}
