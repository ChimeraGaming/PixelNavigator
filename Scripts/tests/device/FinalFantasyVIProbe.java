package com.chimeragaming.pixelnavigator.games.finalfantasyvi;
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
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.*;
import java.util.zip.*;

/** Production native readers/renderers and installer, with private local transport only. */
public final class FinalFantasyVIProbe {
    static final String ROOT="/data/local/tmp/pn-ff6-audit";
    static final String SESSION="session-"+Long.toHexString(System.nanoTime());
    static Context context;static int checks,requests;static volatile boolean offline;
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
            File dir(String name){File file=new File(new File(ROOT,SESSION),name);if(!file.isDirectory()&&!file.mkdirs())throw new IllegalStateException("Cannot create fixture directory");return file;}
            public File getFilesDir(){return dir("files");}
            public File getCacheDir(){return dir("cache");}
            public File getExternalFilesDir(String name){return dir("external");}
        };
    }

    static void install()throws Exception{
        Object registry=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry").getField("INSTANCE").get(null);
        Object pack=call(registry,"find",new Class[]{Context.class,String.class},context,"final_fantasy_vi_advance");check(pack!=null,"New download registered");
        Class<?> packType=pack.getClass(),listenerType=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackManager$Listener");
        Object store=Class.forName("com.chimeragaming.pixelnavigator.assets.GameAssetPackStore").getField("INSTANCE").get(null);
        boolean installed=(Boolean)call(store,"isInstalled",new Class[]{Context.class,packType},context,pack);
        check(!installed,"Isolated fixture storage starts empty");
        List<?> shards=(List<?>)call(pack,"getShards",new Class[0]);check(shards.size()==1,"One native atlas shard registered");
        Object shard=shards.get(0);String expectedHash=(String)call(shard,"getSha256",new Class[0]);
        check(expectedHash.equals(sha256(Files.readAllBytes(Paths.get(ROOT,"pack.zip")))),"Candidate registry SHA256 matches fixture ZIP");
        check(((Number)call(shard,"getBytes",new Class[0])).longValue()==new File(ROOT+"/pack.zip").length(),"Candidate registry size matches fixture ZIP");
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
        check(requests>0,"Production downloader opened its registered URL");offline=true;int files=0;
        try(ZipFile zip=new ZipFile(ROOT+"/pack.zip")){
            Enumeration<? extends ZipEntry> entries=zip.entries();while(entries.hasMoreElements()){
                ZipEntry entry=entries.nextElement();if(entry.isDirectory())continue;
                try(InputStream input=GameAssetOpener.open(context.getAssets(),"games/final_fantasy_vi_advance/"+entry.getName());InputStream original=zip.getInputStream(entry)){
                    check(Arrays.equals(read(input),read(original)),"Installed asset differs: "+entry.getName());files++;
                }
            }
        }
        check(files>432,"Original atlas files verified offline");
        System.out.println("PASS production SHA256 install and "+files+" exact asset reads with transport disabled; sha256="+expectedHash);
    }
    static String sha256(byte[] data)throws Exception{StringBuilder value=new StringBuilder(64);for(byte b:MessageDigest.getInstance("SHA-256").digest(data)){int n=b&255;if(n<16)value.append('0');value.append(Integer.toHexString(n));}return value.toString();}
    static byte[] read(InputStream input)throws Exception{ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] block=new byte[16384];for(int n;(n=input.read(block))!=-1;)out.write(block,0,n);return out.toByteArray();}
    static byte[] file(String stem,String suffix)throws Exception{return Files.readAllBytes(Paths.get(ROOT,stem+suffix));}
    static void png(Bitmap image,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(ROOT+"/"+name)){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();}
    static FinalFantasyVIState.Snapshot state(String stem,byte[] rom)throws Exception{
        return FinalFantasyVIState.decodeCaptured(rom,file(stem,"-ewram.bin"),file(stem,"-iwram.bin"),file(stem,"-vram.bin"),file(stem,"-palette.bin"),file(stem,"-oam.bin"),file(stem,"-io.bin"));
    }
    static int nativePixel(int argb){int r=(argb>>>19)&31,g=(argb>>>11)&31,b=(argb>>>3)&31;return 0xff000000|((r*255/31)<<16)|((g*2*255/63)<<8)|(b*255/31);}
    static void render(String stem,byte[] rom,FinalFantasyVIAtlas atlas)throws Exception{
        FinalFantasyVIState.Snapshot state=state(stem,rom);check(state!=null,"Native fixture accepted");
        long began=System.nanoTime();FinalFantasyVIAtlas.MapImage map=atlas.map(state);long renderMs=(System.nanoTime()-began)/1000000;
        check(map!=null,"Native map available");check(atlas.map(state)==map,"Unchanged native state reuses map");
        ArrayList<FinalFantasyVITrackingView.ActorFrame> frames=new ArrayList<>();List<FinalFantasyVIState.Actor> actors=atlas.actors(state);
        for(FinalFantasyVIState.Actor actor:actors){FinalFantasyVIAtlas.Frame frame=atlas.actor(state,actor);if(frame!=null)frames.add(new FinalFantasyVITrackingView.ActorFrame((int)Math.floor(actor.worldX)+actor.drawOffsetX,(int)Math.floor(actor.worldY)+actor.drawOffsetY,frame,actor.drawBucket,actor.index));}
        List<FinalFantasyVITrackingView.Drawing> drawings=FinalFantasyVICompositor.compose(map,state,frames);
        Bitmap viewport=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(viewport);canvas.drawBitmap(map.image,-state.cameraX,-state.cameraY,null);
        for(FinalFantasyVITrackingView.Drawing patch:drawings)canvas.drawBitmap(patch.image,patch.x-state.cameraX,patch.y-state.cameraY,null);
        Bitmap expected=BitmapFactory.decodeFile(ROOT+"/"+stem+".png");check(expected!=null,"Captured frame available");int matches=0;
        for(int y=0;y<160;y++)for(int x=0;x<240;x++){int pixel=nativePixel(viewport.getPixel(x,y));viewport.setPixel(x,y,pixel);if(pixel==expected.getPixel(x,y))matches++;}
        png(viewport,stem.replace('/','-')+"-viewport.png");check(matches==38400,"Cartridge pixel mismatch: "+stem+" "+matches+"/38400");expected.recycle();
        FinalFantasyVIAtlas.Chest target=map.chests.isEmpty()?null:map.chests.get(0);
        FinalFantasyVITrackingView view=new FinalFantasyVITrackingView(context);view.setHudEmbedded(true);
        for(int[] size:new int[][]{{1920,1080},{1240,1080}}){view.showPickups=true;view.selectedTreasure="";view.layout(0,0,size[0],size[1]);view.apply(new FinalFantasyVITrackingView.Update(state,map,drawings));check(view.hasDetectedGame(),"Native field detected");
            Bitmap image=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));png(image,stem.replace('/','-')+"-"+size[0]+".png");
            check(view.scale()>0,"View uses current display dimensions");
            if(target!=null){float tx=view.panX+target.x*view.scale(),ty=view.panY+target.y*view.scale();
                view.select(tx,ty,false);check(view.selectedTreasure.startsWith(target.label),"Treasure hit target follows map scale");view.showPickups=false;view.selectedTreasure="";view.select(tx,ty,false);check(view.selectedTreasure.isEmpty(),"Hidden pickups have no tap target");}
        }
        System.out.println("PASS "+stem+" map="+map.id+" pixels="+matches+"/38400 renderMs="+renderMs+" rawActors="+state.actors.size()+" fullActors="+actors.size()+" party="+(state.player!=null)+" both Thor sizes");
    }
    static FinalFantasyVIAtlas.Chest chest(FinalFantasyVIAtlas.MapImage map,int id){for(FinalFantasyVIAtlas.Chest chest:map.chests)if(chest.id==id)return chest;return null;}
    static long checksum(Bitmap image){
        CRC32 crc=new CRC32();int[] row=new int[image.getWidth()];byte[] bytes=new byte[row.length*4];
        for(int y=0;y<image.getHeight();y++){image.getPixels(row,0,row.length,0,y,row.length,1);for(int x=0;x<row.length;x++){int value=row[x],at=x*4;bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>>8);bytes[at+2]=(byte)(value>>>16);bytes[at+3]=(byte)(value>>>24);}crc.update(bytes);}
        return crc.getValue();
    }
    static void chestTransition(byte[] rom,FinalFantasyVIAtlas atlas,org.json.JSONObject fixture)throws Exception{
        String beforeStem=fixture.getString("before"),afterStem=fixture.getString("after");int id=fixture.getInt("id"),mapId=fixture.getInt("mapId");String label=fixture.getString("label");
        FinalFantasyVIState.Snapshot before=state(beforeStem,rom),after=state(afterStem,rom);
        check(before!=null&&after!=null&&before.field&&after.field&&before.mapId==mapId&&after.mapId==mapId,"Natural chest snapshots accepted");
        check(!before.chestOpened(id)&&after.chestOpened(id),"Natural treasure flag changes from uncollected to collected");
        FinalFantasyVIAtlas.MapImage original=atlas.map(before);FinalFantasyVIAtlas.Chest uncollected=chest(original,id);
        check(uncollected!=null&&!uncollected.collected&&label.equals(uncollected.label),"Native original treasure metadata and status");
        long originalChecksum=checksum(original.image);long[] planes=new long[original.layers.size()];for(int n=0;n<planes.length;n++)planes[n]=checksum(original.layers.get(n).image);
        FinalFantasyVIAtlas.MapImage opened=atlas.map(after);FinalFantasyVIAtlas.Chest collected=chest(opened,id);
        check(collected!=null&&collected.collected&&label.equals(collected.label),"Collected native treasure retains reward label");
        check(!uncollected.collected&&!before.chestOpened(id),"Previous snapshot and treasure object remain unchanged");
        check(checksum(original.image)==originalChecksum,"Previous map image remains immutable");for(int n=0;n<planes.length;n++)check(checksum(original.layers.get(n).image)==planes[n],"Previous BG plane remains immutable");
        check(atlas.map(after)==opened,"Stable collected state reuses map");
        System.out.println("PASS natural treasure "+id+" map="+mapId+" label="+label+" flag0->1 and old snapshots immutable");
    }
    static void live()throws Exception{
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        FinalFantasyVIState reader=new FinalFantasyVIState(client);long[] elapsed=new long[24];int good=0;
        for(int i=0;i<elapsed.length;i++){long before=System.nanoTime();FinalFantasyVIState.Snapshot state=reader.readNative();elapsed[i]=(System.nanoTime()-before)/1000000;System.out.println("live "+reader.status+" "+elapsed[i]+"ms"+(state==null?"":" map="+state.mapId+" field="+state.field));if(state!=null)good++;}
        call(client,"close",new Class[0]);check(good>=20,"Live reader recognized FFVI: "+reader.status);Arrays.sort(elapsed);System.out.println("PASS live reader "+good+"/24, median "+elapsed[12]+"ms, p95 "+elapsed[22]+"ms");
    }
    static void run()throws Exception{
        Looper.prepare();GameAssetOpener.initialize(context);install();byte[] rom=Files.readAllBytes(Paths.get(ROOT,"rom.gba"));FinalFantasyVIAtlas atlas=new FinalFantasyVIAtlas(context);
        org.json.JSONObject cases=new org.json.JSONObject(new String(Files.readAllBytes(Paths.get(ROOT,"cases.json")),java.nio.charset.StandardCharsets.UTF_8));
        org.json.JSONArray frames=cases.getJSONArray("frames");check(frames.length()>=3,"At least three natural field frames");
        for(int i=0;i<frames.length();i++)render(frames.getString(i),rom,atlas);
        if(cases.has("chest"))chestTransition(rom,atlas,cases.getJSONObject("chest"));
        if(liveRequested)live();System.out.println("PASS "+checks+" Android production checks");
    }
    static boolean liveRequested;
    public static void main(String[] args)throws Exception{
        try{Looper.prepareMainLooper();context=context(args[0]);liveRequested=args.length>1&&args[1].equals("live");
        URL.setURLStreamHandlerFactory(protocol->protocol.equals("https")?new URLStreamHandler(){
            protected URLConnection openConnection(URL url)throws IOException{
                if(offline)throw new IOException("Transport disabled");if(!url.getPath().endsWith("/final_fantasy_vi_advance_maps_europe_ra.zip"))throw new IOException("Unexpected test URL");
                requests++;return new HttpURLConnection(url){
                    public void connect(){}public void disconnect(){}public boolean usingProxy(){return false;}
                    public int getResponseCode(){return 200;}public int getContentLength(){return (int)new File(ROOT+"/pack.zip").length();}public long getContentLengthLong(){return getContentLength();}
                    public String getHeaderField(String name){return "Content-Length".equalsIgnoreCase(name)?String.valueOf(getContentLength()):null;}
                    public InputStream getInputStream()throws IOException{return new FileInputStream(ROOT+"/pack.zip");}
                };
            }
        }:null);
        new Thread(()->{try{run();System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}},"ffvi-audit").start();Looper.loop();
        }catch(Throwable error){error.printStackTrace();System.exit(1);}
    }
}
