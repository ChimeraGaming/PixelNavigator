package com.chimeragaming.pixelnavigator.games.finalfantasyiv;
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
public final class FinalFantasyIVProbe {
    static final String ROOT="/data/local/tmp/pn-ff4-audit";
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
        Object pack=call(registry,"find",new Class[]{Context.class,String.class},context,"final_fantasy_iv_advance");check(pack!=null,"New download registered");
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
                try(InputStream input=GameAssetOpener.open(context.getAssets(),"games/final_fantasy_iv_advance/"+entry.getName());InputStream original=zip.getInputStream(entry)){
                    check(Arrays.equals(read(input),read(original)),"Installed asset differs: "+entry.getName());files++;
                }
            }
        }
        System.out.println("PASS production SHA256 install and "+files+" exact asset reads with transport disabled");
    }
    static byte[] read(InputStream input)throws Exception{ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] block=new byte[16384];for(int n;(n=input.read(block))!=-1;)out.write(block,0,n);return out.toByteArray();}
    static byte[] file(String stem,String suffix)throws Exception{return Files.readAllBytes(Paths.get(ROOT,stem+suffix));}
    static void png(Bitmap image,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(ROOT+"/"+name)){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();}
    static FinalFantasyIVState.Snapshot state(String stem,byte[] rom)throws Exception{
        return FinalFantasyIVState.decodeCaptured(rom,file(stem,"-ewram.bin"),file(stem,"-vram.bin"),file(stem,"-palette.bin"),file(stem,"-oam.bin"),file(stem,"-io.bin"));
    }
    static void render(String stem,byte[] rom,FinalFantasyIVAtlas atlas)throws Exception{
        FinalFantasyIVState.Snapshot state=state(stem,rom);check(state!=null,"Native fixture accepted");FinalFantasyIVAtlas.MapImage map=atlas.map(state);check(map!=null,"Native map available");
        ArrayList<FinalFantasyIVTrackingView.ActorFrame> frames=new ArrayList<>();for(FinalFantasyIVState.Actor actor:state.actors){FinalFantasyIVAtlas.Frame frame=atlas.actor(state,actor);if(frame!=null)frames.add(new FinalFantasyIVTrackingView.ActorFrame((int)Math.floor(actor.worldX)+actor.drawOffsetX,(int)Math.floor(actor.worldY)+actor.drawOffsetY,frame,actor.drawBucket,actor.index));}
        FinalFantasyIVTrackingView.Update update=new FinalFantasyIVTrackingView.Update(state,map,FinalFantasyIVTrackingView.composeActors(frames,state.world));
        FinalFantasyIVTrackingView view=new FinalFantasyIVTrackingView(context);view.setHudEmbedded(true);
        for(int[] size:new int[][]{{1920,1080},{1240,1080}}){view.layout(0,0,size[0],size[1]);view.apply(update);check(view.hasDetectedGame(),"Native field detected");
            Bitmap image=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));png(image,stem.replace('/','-')+"-"+size[0]+".png");
            check(view.scale()>0,"View uses current display dimensions");
            if(!map.chests.isEmpty()){FinalFantasyIVAtlas.Chest chest=map.chests.get(0);view.select(view.panX+chest.x*view.scale(),view.panY+chest.y*view.scale(),false);check(view.selectedTreasure.startsWith(chest.label),"Treasure hit target follows map scale");view.showPickups=false;view.selectedTreasure="";view.select(view.panX+chest.x*view.scale(),view.panY+chest.y*view.scale(),false);check(view.selectedTreasure.isEmpty(),"Hidden pickup overlays must not keep tap targets");view.showPickups=true;}
        }
        System.out.println("PASS both Thor layouts and treasure selection: "+stem);
    }
    static FinalFantasyIVTrackingView.ActorFrame square(int color,int priority,int index,int bucket,int x){
        Bitmap image=Bitmap.createBitmap(8,8,Bitmap.Config.ARGB_8888);image.eraseColor(color);
        FinalFantasyIVAtlas.Part part=new FinalFantasyIVAtlas.Part(image,0,0,priority);
        return new FinalFantasyIVTrackingView.ActorFrame(x,0,new FinalFantasyIVAtlas.Frame(image,0,0,Collections.singletonList(part)),bucket,index);
    }
    static Bitmap layers(List<FinalFantasyIVTrackingView.Drawing> drawings,boolean foreground){
        Bitmap image=Bitmap.createBitmap(24,8,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);canvas.drawColor(Color.BLACK);
        for(FinalFantasyIVTrackingView.Drawing part:drawings)if(part.priority>2)canvas.drawBitmap(part.image,part.x,part.y,null);
        if(foreground){Paint paint=new Paint();paint.setColor(Color.GREEN);canvas.drawRect(0,0,24,8,paint);}
        for(FinalFantasyIVTrackingView.Drawing part:drawings)if(part.priority<=2)canvas.drawBitmap(part.image,part.x,part.y,null);return image;
    }
    static void occlusion(){
        ArrayList<FinalFantasyIVTrackingView.ActorFrame> actors=new ArrayList<>();
        actors.add(square(Color.BLUE,2,1,4,0));actors.add(square(Color.RED,3,0,4,4));
        List<FinalFantasyIVTrackingView.Drawing> drawings=FinalFantasyIVTrackingView.composeActors(actors,false);
        Bitmap bare=layers(drawings,false),with=layers(drawings,true);
        check(bare.getPixel(5,1)==Color.RED,"Lower OAM index wins even with lower BG priority");
        check(with.getPixel(5,1)==Color.GREEN,"Hidden lower OAM object must not leak through foreground");
        check(with.getPixel(1,1)==Color.BLUE,"Uncovered high-priority object remains above foreground");
        actors.clear();actors.add(square(Color.BLUE,2,0,3,0));actors.add(square(Color.RED,3,5,4,4));
        check(layers(FinalFantasyIVTrackingView.composeActors(actors,false),false).getPixel(5,1)==Color.RED,"Native bucket takes precedence over pool index");
        actors.clear();actors.add(square(Color.BLUE,3,1,4,0));actors.add(square(Color.RED,2,0,4,4));
        check(layers(FinalFantasyIVTrackingView.composeActors(actors,false),true).getPixel(5,1)==Color.RED,"Front high-priority actor remains above foreground");
        System.out.println("PASS cross-actor native OAM and foreground occlusion");
    }
    static void live()throws Exception{
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        FinalFantasyIVState reader=new FinalFantasyIVState(client);long[] elapsed=new long[24];int good=0;
        for(int i=0;i<elapsed.length;i++){long before=System.nanoTime();FinalFantasyIVState.Snapshot state=reader.readNative();elapsed[i]=(System.nanoTime()-before)/1000000;System.out.println("live "+reader.status+" "+elapsed[i]+"ms"+(state==null?"":" mode="+state.mode+" map="+state.mapId));if(state!=null)good++;}
        call(client,"close",new Class[0]);check(good>=20,"Live reader recognized FFIV: "+reader.status);Arrays.sort(elapsed);System.out.println("PASS live reader "+good+"/24, median "+elapsed[12]+"ms, p95 "+elapsed[22]+"ms");
    }
    static void run()throws Exception{
        Looper.prepare();GameAssetOpener.initialize(context);install();byte[] rom=Files.readAllBytes(Paths.get(ROOT,"rom.gba"));
        System.out.println(FinalFantasyIVAtlasProbe.verify(context,new File(ROOT),rom));occlusion();FinalFantasyIVAtlas atlas=new FinalFantasyIVAtlas(context);
        for(String stem:new String[]{"story2/pulse-080","chest-switch-east/09-none-338","night/pulse-100"})render(stem,rom,atlas);
        if(liveRequested)live();System.out.println("PASS "+checks+" Android production checks");
    }
    static boolean liveRequested;
    public static void main(String[] args)throws Exception{
        Looper.prepareMainLooper();context=context(args[0]);liveRequested=args.length>1&&args[1].equals("live");
        URL.setURLStreamHandlerFactory(protocol->protocol.equals("https")?new URLStreamHandler(){
            protected URLConnection openConnection(URL url)throws IOException{
                if(offline)throw new IOException("Transport disabled");if(!url.getPath().endsWith("/final_fantasy_iv_advance_maps_usa_ra.zip"))throw new IOException("Unexpected test URL");
                return new HttpURLConnection(url){
                    public void connect(){}public void disconnect(){}public boolean usingProxy(){return false;}
                    public int getResponseCode(){return 200;}public int getContentLength(){return (int)new File(ROOT+"/pack.zip").length();}public long getContentLengthLong(){return getContentLength();}
                    public String getHeaderField(String name){return "Content-Length".equalsIgnoreCase(name)?String.valueOf(getContentLength()):null;}
                    public InputStream getInputStream()throws IOException{return new FileInputStream(ROOT+"/pack.zip");}
                };
            }
        }:null);
        new Thread(()->{try{run();System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}},"ffiv-audit").start();Looper.loop();
    }
}
