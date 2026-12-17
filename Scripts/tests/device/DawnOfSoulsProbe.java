package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Typeface;
import android.os.Looper;
import android.view.ContextThemeWrapper;
import android.view.View;
import java.io.FileOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/** Device rendering and read-only live timing audit. */
public final class DawnOfSoulsProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static Context context()throws Exception{
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
        Context base=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
        Field opPackage=base.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(base,"com.android.shell");
        android.app.Application app=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(app,base);
        Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,app);Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
        base.setTheme(base.getApplicationInfo().theme);
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();
        check(((Number)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,"/data/local/tmp/dawn-atlas-assets.apk")).intValue()!=0,"Test atlas assets unavailable");
        return new ContextThemeWrapper(base,base.getApplicationInfo().theme){
            @Override public AssetManager getAssets(){return assets;}
            @Override public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}
        };
    }
    static DawnOfSoulsTrackingView.Update update(DawnOfSoulsAtlas atlas,DawnOfSoulsItems items,DawnOfSoulsDoors doors,DawnOfSoulsState.Snapshot state)throws Exception{
        List<DawnOfSoulsTrackingView.Drawing> drawings=new ArrayList<>();List<DawnOfSoulsState.Actor> actors=new ArrayList<>(state.actors);if(state.player!=null)actors.add(state.player);
        for(DawnOfSoulsState.Actor actor:actors){DawnOfSoulsAtlas.Frame frame=atlas.actor(actor);check(frame!=null,"Native frame missing: "+Long.toHexString(actor.frameAddress));
            drawings.add(DawnOfSoulsTrackingView.drawing(state,actor,frame));}
        for(DawnOfSoulsDoors.Door door:doors.drawings(state))drawings.add(DawnOfSoulsTrackingView.objectDrawing(state,door.x,door.y,door.frame));
        List<DawnOfSoulsTrackingView.MarkedItem> marked=new ArrayList<>();
        for(DawnOfSoulsItems.Item item:items.items(state)){
            DawnOfSoulsAtlas.Frame frame=items.chest(item,state);
            drawings.add(DawnOfSoulsTrackingView.objectDrawing(state,item.x,item.y,frame));
            marked.add(new DawnOfSoulsTrackingView.MarkedItem(item,items.collected(item,state)));
        }
        drawings.sort((a,b)->{int order=Integer.compare(a.layer,b.layer);return order!=0?order:Integer.compare(a.depth,b.depth);});
        return new DawnOfSoulsTrackingView.Update(state,atlas.map(state),drawings,marked);
    }
    public static void main(String[] args)throws Exception{
        Context context=context();
        byte[] rom=Files.readAllBytes(Paths.get("/storage/emulated/0/ROMs/gba/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        byte[] ram=Files.readAllBytes(Paths.get("/data/local/tmp/dawn-cornelia-ewram.bin"));
        DawnOfSoulsState.Snapshot captured=DawnOfSoulsState.decodeCaptured(rom,ram);check(captured!=null,"Captured map rejected");
        DawnOfSoulsAtlas atlas=new DawnOfSoulsAtlas(context);
        DawnOfSoulsItems items=new DawnOfSoulsItems(context);DawnOfSoulsDoors doors=new DawnOfSoulsDoors(context);
        DawnOfSoulsTrackingView.Update update=update(atlas,items,doors,captured);
        check(update.actors.size()==19,"Offscreen NPC/player/door sprites omitted");
        check(doors.drawings(captured).size()==7,"Authored town door overlays omitted");
        byte[] opened=ram.clone();int field=(int)(captured.rootAddress-0x02000000L);
        opened[field+0x90c4]=14;opened[field+0x90c5]=0;opened[field+0x90c6]=16;opened[field+0x90c7]=0;
        check(doors.drawings(DawnOfSoulsState.decodeCaptured(rom,opened)).size()==6,"Entering door retained closed overlay");
        opened[field+0x90c8]=19;opened[field+0x90c9]=0;opened[field+0x90ca]=16;opened[field+0x90cb]=0;
        check(doors.drawings(DawnOfSoulsState.decodeCaptured(rom,opened)).size()==5,"Previous door retained closed overlay");
        check("Cornelia".equals(update.map.name),"Native location label missing");
        for(int width:new int[]{1240,1920}){
            DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.apply(update);
            Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),DawnOfSoulsAtlas.GAME);
            Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
            View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
            hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);
            check(view.getWidth()>0&&view.getHeight()>0,"Tracker clipped by shared HUD");
            float scale=view.scale();check(scale>0,"Invalid initial fit");
            float oldX=view.panX;view.panX+=73;view.following=false;view.overview=false;view.apply(update);check(view.panX==oldX+73,"Stationary animation reset manual pan");
            view.fit();Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(image));
            try(FileOutputStream output=new FileOutputStream("/data/local/tmp/dawn-cornelia-"+width+".png")){image.compress(Bitmap.CompressFormat.PNG,100,output);}image.recycle();
            System.out.println("PASS: "+width+"x1080 shared HUD, full terrain, 11 NPCs, native player and seven doors, live opening suppression, stationary pan");
        }
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        DawnOfSoulsState reader=new DawnOfSoulsState(client);long[] times=new long[100];int valid=0;
        for(int i=0;i<times.length;i++){long start=android.os.SystemClock.uptimeMillis();DawnOfSoulsState.Snapshot state=reader.readNative();times[i]=android.os.SystemClock.uptimeMillis()-start;
            if(state!=null){valid++;check(state.mapId==58,"Live game unexpectedly left Cornelia");check(state.player!=null,"Native player not rendered");update(atlas,items,doors,state);}}
        client.getClass().getMethod("close").invoke(client);Arrays.sort(times);check(valid>=98,"Live state read failures: "+valid+"/100");
        System.out.println("PASS: live "+valid+"/100, median="+times[50]+"ms, p95="+times[94]+"ms, max="+times[99]+"ms");
    }
}
