package com.chimeragaming.pixelnavigator.games.dragonwarrior;
import android.app.Application;
import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.zip.*;

/** Production native readers/renderers and installer, with private local transport only. */
public final class DragonWarriorProbe {
    static final String ROOT="/data/local/tmp/pn-dragon-warrior";
    static Context context;static int checks;static boolean offline;
    static void check(boolean yes,String message){checks++;if(!yes)throw new AssertionError(message);}
    static Object call(Object target,String name,Class<?>[] types,Object... args)throws Exception{return target.getClass().getMethod(name,types).invoke(target,args);}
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

    static void install()throws Exception{
        Object registry=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry").getField("INSTANCE").get(null);
        Object pack=call(registry,"find",new Class[]{Context.class,String.class},context,"dragon_warrior_i_ii");check(pack!=null,"New download registered");
        Class<?> packType=pack.getClass(),listenerType=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager$Listener");
        Object store=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore").getField("INSTANCE").get(null);
        boolean installed=(Boolean)call(store,"isInstalled",new Class[]{Context.class,packType},context,pack);
        if(!installed){
            CountDownLatch done=new CountDownLatch(1);String[] failure={null};
            Object listener=java.lang.reflect.Proxy.newProxyInstance(listenerType.getClassLoader(),new Class[]{listenerType},(proxy,method,args)->{
                if(method.getName().equals("onComplete"))done.countDown();
                if(method.getName().equals("onStage"))System.out.println("stage "+args[0]);
                if(method.getName().equals("onError")){failure[0]=String.valueOf(args[0]);done.countDown();}return null;
            });
            Object manager=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager").getConstructor(Context.class).newInstance(context);
            call(manager,"install",new Class[]{packType,listenerType},pack,listener);
            check(done.await(60,TimeUnit.SECONDS),"Production installer completed");check(failure[0]==null,"Production installer: "+failure[0]);
            check((Boolean)call(store,"isInstalled",new Class[]{Context.class,packType},context,pack),"Verified download active");
        }
        offline=true;int files=0;
        try(ZipFile zip=new ZipFile(ROOT+"/pack.zip")){
            Enumeration<? extends ZipEntry> entries=zip.entries();while(entries.hasMoreElements()){
                ZipEntry entry=entries.nextElement();if(entry.isDirectory())continue;
                try(InputStream input=GameAssetOpener.open(context.getAssets(),DragonWarriorAtlas.ROOT+entry.getName());InputStream original=zip.getInputStream(entry)){
                    check(Arrays.equals(read(input),read(original)),"Installed asset differs: "+entry.getName());files++;
                }
            }
        }
        System.out.println("PASS production SHA256 install and "+files+" exact asset reads with transport disabled");
    }
    static byte[] read(InputStream input)throws Exception{ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] block=new byte[16384];for(int n;(n=input.read(block))!=-1;)out.write(block,0,n);return out.toByteArray();}
    static byte[] file(String stem,String suffix)throws Exception{return Files.readAllBytes(Paths.get(ROOT,stem+suffix));}
    static DragonWarriorState.Snapshot state(String stem)throws Exception{
        byte[] r=file(stem,"-wram.bin"),h=file(stem,"-high.bin"),v=file(stem,"-vram.bin");
        return DragonWarriorState.decode(Arrays.copyOfRange(r,0x700,0x1100),Arrays.copyOfRange(h,0x80,0xc0),Arrays.copyOfRange(r,0x1230,0x1280),file(stem,"-oam.bin"),Arrays.copyOf(v,2048),Arrays.copyOfRange(v,0x10a0,0x10b0),Arrays.copyOfRange(v,0x17f0,0x1800));
    }
    static void png(Bitmap image,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(ROOT+"/"+name)){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();}
    static void render(DragonWarriorAtlas atlas,String stem)throws Exception{
        DragonWarriorState.Snapshot state=state(stem);check(state!=null,"Native fixture accepted");DragonWarriorAtlas.MapImage map=atlas.map(state);check(map!=null,"Native map header verified");
        ArrayList<DragonWarriorTrackingView.Drawing> actors=new ArrayList<>();for(DragonWarriorState.Actor actor:state.actors){Bitmap sprite=atlas.actor(state,actor);if(sprite!=null)actors.add(new DragonWarriorTrackingView.Drawing(actor.x-8,actor.y-8,sprite));}
        Collections.sort(actors,(a,b)->Integer.compare(a.y,b.y));
        DragonWarriorTrackingView.Update update=new DragonWarriorTrackingView.Update(state,map,actors);
        DragonWarriorTrackingView view=new DragonWarriorTrackingView(context);view.setHudEmbedded(true);
        for(int[] size:new int[][]{{1920,1080},{1240,1080}}){view.layout(0,0,size[0],size[1]);view.apply(update);check(view.hasDetectedGame(),"HUD detector sees native field");
            check(view.bounds.contains(state.x,state.y),"Room frames actual player");Bitmap image=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));png(image,stem+"-"+size[0]+".png");}
        Bitmap nativeView=Bitmap.createBitmap(160,144,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(nativeView);Paint clamp=new Paint();if(state.brightness!=0)clamp.setColorFilter(DragonWarriorAtlas.brightnessClamp());canvas.saveLayer(0,0,160,144,clamp);canvas.translate(-state.cameraX,-state.cameraY);Paint paint=new Paint();paint.setFilterBitmap(false);paint.setColorFilter(DragonWarriorAtlas.brightness(state.brightness));canvas.drawBitmap(map.image,0,0,paint);
        for(DragonWarriorState.Terrain terrain:state.terrain){int x=(terrain.tile&15)*16,y=(terrain.tile>>4)*16;canvas.drawBitmap(map.sheet,new Rect(x,y,x+16,y+16),new Rect(terrain.x*16,terrain.y*16,terrain.x*16+16,terrain.y*16+16),paint);}
        for(DragonWarriorTrackingView.Drawing actor:actors)canvas.drawBitmap(actor.image,actor.x,actor.y,paint);
        canvas.restore();Bitmap original=BitmapFactory.decodeFile(ROOT+"/"+stem+".png");int height=stem.contains("chest")?104:144;
        int[] a=new int[160*height],b=new int[a.length];nativeView.getPixels(a,0,160,0,0,160,height);original.getPixels(b,0,160,0,0,160,height);check(Arrays.equals(a,b),"Android renderer differs from original cartridge pixels: "+stem);
        png(nativeView,stem+"-android-native.png");original.recycle();System.out.println("PASS Android native pixels and both Thor layouts: "+stem);
    }
    static void run()throws Exception{
        Looper.prepare();GameAssetOpener.initialize(context);install();DragonWarriorAtlas atlas=new DragonWarriorAtlas(context);
        for(String stem:new String[]{"dw1-walk-07-none","dw1-chest-03-none","dw2-ready-01-none","dw1-around-07-none","dw2-chest-open"})render(atlas,stem);
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        Constructor<?> pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);Method read=client.getClass().getMethod("readBatch",List.class,long.class);
        for(int[] range:new int[][]{{0x100,80},{0xc700,512},{0xff80,64},{0xd230,80},{0xfe00,160},{0x8000,512},{0x90a0,16},{0x97f0,16}}){
            java.util.List<Object> request=new ArrayList<>();request.add(pair.newInstance((long)range[0],range[1]));Object row=read.invoke(client,request,250L);System.out.println("range "+Integer.toHexString(range[0])+" "+row);
        }
        DragonWarriorState reader=new DragonWarriorState(client,atlas.header);long[] elapsed=new long[24];int good=0;
        for(int i=0;i<elapsed.length;i++){long before=System.nanoTime();DragonWarriorState.Snapshot state=reader.readNative();elapsed[i]=(System.nanoTime()-before)/1000000;System.out.println("live "+reader.status+" "+elapsed[i]+"ms");if(state!=null)good++;}
        call(client,"close",new Class[0]);check(good>=20,"Native live cartridge reader: "+reader.status);Arrays.sort(elapsed);System.out.println("PASS live reader "+good+"/24, median "+elapsed[12]+"ms, p95 "+elapsed[22]+"ms");
        System.out.println("PASS "+checks+" Android production checks");
    }
    public static void main(String[] args)throws Exception{
        Looper.prepareMainLooper();context=context(args[0]);
        URL.setURLStreamHandlerFactory(protocol->protocol.equals("https")?new URLStreamHandler(){
            protected URLConnection openConnection(URL url)throws IOException{
                if(offline)throw new IOException("Transport disabled");if(!url.getPath().endsWith("/dragon_warrior_i_ii_maps_usa.zip"))throw new IOException("Unexpected test URL");
                return new HttpURLConnection(url){
                    public void connect(){}public void disconnect(){}public boolean usingProxy(){return false;}
                    public int getResponseCode(){return 200;}public int getContentLength(){return (int)new File(ROOT+"/pack.zip").length();}public long getContentLengthLong(){return getContentLength();}
                    public String getHeaderField(String name){return "Content-Length".equalsIgnoreCase(name)?String.valueOf(getContentLength()):null;}
                    public InputStream getInputStream()throws IOException{return new FileInputStream(ROOT+"/pack.zip");}
                };
            }
        }:null);
        new Thread(()->{try{run();System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}},"dragon-warrior-audit").start();Looper.loop();
    }
}
