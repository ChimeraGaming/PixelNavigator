package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.hardware.display.DisplayManager;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import org.json.*;

/** Offscreen replay only. No Activity, task, live display or live emulator is changed. */
public final class Dq4OffscreenAudit {
    static int checks;
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    static byte[] bytes(InputStream source)throws Exception{try(InputStream in=source;ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] buffer=new byte[16384];int n;while((n=in.read(buffer))!=-1)out.write(buffer,0,n);return out.toByteArray();}}
    static final class Memory implements AutoCloseable{
        final DatagramSocket socket;final Thread thread;volatile byte[] ram;volatile boolean running=true;int reads,writes;Throwable failure;
        Memory()throws Exception{socket=new DatagramSocket(0,InetAddress.getByName("127.0.0.1"));socket.setSoTimeout(300);thread=new Thread(this::serve,"DQ4 offscreen RAM replay");thread.start();}
        void serve(){byte[] buffer=new byte[65507];char[] hex="0123456789ABCDEF".toCharArray();while(running)try{
            DatagramPacket packet=new DatagramPacket(buffer,buffer.length);socket.receive(packet);String text=new String(packet.getData(),packet.getOffset(),packet.getLength(),StandardCharsets.US_ASCII).trim();
            for(String line:text.split("\\r?\\n")){String[] fields=line.trim().split("\\s+");if(fields.length!=3||!fields[0].equals("READ_CORE_RAM")){writes++;continue;}
                long address=Long.parseLong(fields[1].replace("0x",""),16);int size=Integer.parseInt(fields[2]);byte[] data=ram;reads++;
                StringBuilder answer=new StringBuilder(size*3+40).append("READ_CORE_RAM ").append(Long.toHexString(address));
                if(data==null||address<0||size<=0||size>16384||address+size>data.length)answer.append(" -1");
                else for(int i=0;i<size;i++){int n=data[(int)address+i]&255;answer.append(' ').append(hex[n>>>4]).append(hex[n&15]);}
                answer.append('\n');byte[] response=answer.toString().getBytes(StandardCharsets.US_ASCII);socket.send(new DatagramPacket(response,response.length,packet.getSocketAddress()));
            }
        }catch(SocketTimeoutException idle){}catch(Throwable error){if(running)failure=error;}}
        @Override public void close(){running=false;socket.close();try{thread.join(1000);}catch(InterruptedException interrupted){Thread.currentThread().interrupt();}}
    }
    static Context shell()throws Exception{
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
        Context base=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.android.shell",0);
        Field op=base.getClass().getDeclaredField("mOpPackageName");op.setAccessible(true);op.set(base,"com.android.shell");
        android.app.Application application=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,new ContextWrapper(base){@Override public Context getApplicationContext(){return this;}});
        Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,application);Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
        Context shell=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.android.shell",0);
        for(Context test:new Context[]{base,shell}){Field attr=test.getClass().getDeclaredField("mAttributionSource");attr.setAccessible(true);attr.set(test,new AttributionSource.Builder(2000).setPackageName("com.android.shell").build());}
        Field systemContext=thread.getDeclaredField("mSystemContext");systemContext.setAccessible(true);systemContext.set(system,shell);
        Method getService=android.app.ActivityManager.class.getDeclaredMethod("getService");getService.setAccessible(true);Object manager=getService.invoke(null);
        Method external=manager.getClass().getMethod("getContentProviderExternal",String.class,int.class,IBinder.class,String.class);external.setAccessible(true);Object provider=external.invoke(manager,"settings",0,new Binder(),"dq4-offscreen-audit");Field providerField=provider.getClass().getField("provider");
        for(Class<?> settings:new Class<?>[]{android.provider.Settings.Global.class,android.provider.Settings.System.class,android.provider.Settings.Secure.class,Class.forName("android.provider.Settings$Config")}){
            Field cacheField=settings.getDeclaredField("sNameValueCache");cacheField.setAccessible(true);Object cache=cacheField.get(null);Field holderField=cache.getClass().getDeclaredField("mProviderHolder");holderField.setAccessible(true);Object holder=holderField.get(cache);Field content=holder.getClass().getDeclaredField("mContentProvider");content.setAccessible(true);content.set(holder,providerField.get(provider));}
        return shell;
    }
    static void png(Bitmap image,File output)throws Exception{try(FileOutputStream out=new FileOutputStream(output)){check(image.compress(Bitmap.CompressFormat.PNG,100,out),"PNG output");}}
    public static void main(String[] args)throws Exception{
        Context system=shell();File root=new File(args[0]);AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,new File(root,"fixtures.apk").getAbsolutePath());
        Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");Class<?> clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");
        JSONObject proof=new JSONObject();JSONArray displays=new JSONArray();
        try(Memory server=new Memory()){
            Object client=clientType.getConstructor(int.class,space).newInstance(server.socket.getLocalPort(),space.getField("ACHIEVEMENT_RAM").get(null));
            try{
                for(int displayId:new int[]{0,4}){
                    Display display=((DisplayManager)system.getSystemService(Context.DISPLAY_SERVICE)).getDisplay(displayId);check(display!=null,"Physical display context "+displayId);android.util.DisplayMetrics metrics=new android.util.DisplayMetrics();display.getRealMetrics(metrics);
                    Context displayContext=system.createDisplayContext(display);Context wrapped=new ContextWrapper(displayContext){@Override public AssetManager getAssets(){return assets;}@Override public Object getSystemService(String name){return "autofill".equals(name)?null:super.getSystemService(name);}};
                    DragonQuestIVAtlas atlas=new DragonQuestIVAtlas(wrapped);DragonQuestIVState reader=new DragonQuestIVState(client);DragonQuestIVTrackingView view=new DragonQuestIVTrackingView(wrapped);
                    FrameLayout layout=new FrameLayout(wrapped);layout.addView(view,new FrameLayout.LayoutParams(-1,-1));TextView readiness=new TextView(wrapped);readiness.setText("Waiting for a walkable area...");layout.addView(readiness);DragonQuestIVTrackingView.configureReadiness(view,readiness);
                    int width=metrics.widthPixels,height=metrics.heightPixels;layout.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));layout.layout(0,0,width,height);
                    check(readiness.getText().toString().contains("AYN Dashboard")== (displayId==0),"Correct waiting warning before attachment");
                    Bitmap waiting=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);layout.draw(new Canvas(waiting));png(waiting,new File(root,"waiting-"+displayId+".png"));check(waiting.getPixel(0,height/2)==Color.BLACK,"Black title-art side fill");waiting.recycle();
                    JSONArray cases=new JSONArray();
                    for(String name:new String[]{"before-move","move-left","move-right","move-up","new-room","camera-right","after-south","village-free"}){
                        server.ram=bytes(new FileInputStream(new File(root,"ram/"+name+".bin")));DragonQuestIVState.Snapshot state=reader.readNative();check(state!=null,"Production UDP reader "+name+" / "+reader.status);
                        DragonQuestIVAtlas.MapImage map=atlas.map(state);check(map!=null,"Original field art "+name);float scale=Math.min(width/(float)map.width,height/(float)map.height);atlas.prepareViewport(map,new RectF(0,0,map.width,map.height),scale);
                        List<DragonQuestIVAtlas.Drawing> actors=atlas.drawings(state,map);check(!actors.isEmpty(),"Original player frame "+name);for(DragonQuestIVState.Actor actor:state.actors)check(atlas.sprite(actor,state.fieldKey)!=null,"Exact active actor sprite "+actor.slot);
                        view.apply(new DragonQuestIVTrackingView.Update(state,map,actors));readiness.setVisibility(View.GONE);Bitmap image=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);layout.draw(new Canvas(image));png(image,new File(root,name+"-"+displayId+".png"));image.recycle();
                        check(view.hasDetectedGame(),"Native detection remains active");cases.put(new JSONObject().put("fixture",name).put("fieldKey",state.fieldKey).put("x",state.player.x).put("z",state.player.z).put("actors",state.actors.size()).put("drawings",actors.size()).put("readNanos",state.readNanos));
                    }
                    DragonQuestIVTrackingView.Update retained=view.current;server.ram=null;check(reader.readNative()==null,"Unavailable frame rejected");check(view.current==retained,"Existing View retains its last native frame");
                    check(view.active==null,"Unattached View never started a live-emulator reader");displays.put(new JSONObject().put("displayContext",displayId).put("width",width).put("height",height).put("cases",cases));
                }
                check(server.writes==0&&server.failure==null,"Private responder only accepted read commands");proof.put("passed",true).put("checks",checks).put("displayContexts",displays).put("udpReads",server.reads).put("writeCommands",server.writes).put("offscreenOnly",true).put("activityLaunches",0).put("liveEmulatorCommands",0);
            }finally{clientType.getMethod("close").invoke(client);}
        }
        try(FileOutputStream out=new FileOutputStream(new File(root,"report.json"))){out.write(proof.toString(2).getBytes(StandardCharsets.UTF_8));}
        System.out.println("PASS DQ4 offscreen native replay: "+checks+" checks; no live UI or emulator changes");
    }
}
