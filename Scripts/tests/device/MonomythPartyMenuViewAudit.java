package com.chimeragaming.pixelnavigator.themeaudit;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.view.View;
import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Read-only actual Party page rendering on both Thor viewport sizes. */
public final class MonomythPartyMenuViewAudit {
    private static final String BASE="com.chimeragaming.pixelnavigator.ui.";
    private final Context context;private final ClassLoader loader;private final File output;
    private final List<Object[]> actions=new ArrayList<>();private final JSONArray pages=new JSONArray(),displays=new JSONArray();
    private int checks;private Object menu;
    private MonomythPartyMenuViewAudit(Context context,ClassLoader loader,File output){this.context=context;this.loader=loader;this.output=output;}
    private void check(boolean okay,String message){checks++;if(!okay)throw new AssertionError(message);}
    private Object field(Object owner,String name)throws Exception{Field f=owner.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(owner);}
    private Object call(String name,Object... args)throws Exception{for(Method m:menu.getClass().getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==args.length){m.setAccessible(true);return m.invoke(menu,args);}throw new NoSuchMethodException(name);}
    private int number(Object owner,String name)throws Exception{return((Number)field(owner,name)).intValue();}
    private Bitmap draw(int width,int height){View view=(View)menu;view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);Bitmap result=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.draw(new Canvas(result));return result;}
    private void write(Bitmap bitmap,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(new File(output,name+".png"))){check(bitmap.compress(Bitmap.CompressFormat.PNG,100,out),"Write private Party proof "+name);}}
    private void barPixels(Bitmap frame,Object mon)throws Exception{
        check(frame.getPixel(174,18)==0xff414041,"Original HP label/frame border remains visible");int hp=number(mon,"hp"),maximum=number(mon,"maxHp");if(hp==0){check(frame.getPixel(188,20)==0xff9499ac,"Fainted native HP fill is empty gray");}
        else if(hp==maximum){check(frame.getPixel(188,20)==0xff00a100&&frame.getPixel(188,21)==0xff18d220,"Full native HP fill uses original green palette");}
        else if(hp==10&&maximum==24){check(frame.getPixel(188,20)==0xffeeaa08&&frame.getPixel(188,21)==0xffffda00,"Native10/24 damaged HP uses yellow palette");check(frame.getPixel(207,20)==0xff9499ac,"Native10/24 rounding leaves pixel20 empty");}
        check(frame.getPixel(172,111)==0xff414041,"Original EXP bar frame is present at native position");
    }
    private void viewport(Bitmap nativeFrame,Object mon,int slot,int page,int width,int height)throws Exception{
        Bitmap actual=draw(width,height);float scale=Math.min(width/240f,height/160f),left=(width-240*scale)/2,top=(height-160*scale)/2;int changed=0;
        for(int y=0;y<160;y++)for(int x=0;x<240;x++){int sx=Math.max(0,Math.min(width-1,(int)(left+(x+.5f)*scale))),sy=Math.max(0,Math.min(height-1,(int)(top+(y+.5f)*scale)));if(actual.getPixel(sx,sy)!=nativeFrame.getPixel(x,y))changed++;}
        check(changed==0,"Nearest native Party pixels on "+width+"x"+height+" slot"+slot+" page"+page);check(actual.getPixel(0,0)==0xff000000,"Native aspect ratio black fill");
        if(slot==0&&page==1)write(actual,"stats-"+width+"x"+height);actual.recycle();displays.put(new JSONObject().put("width",width).put("height",height).put("slot",slot).put("page",page).put("pixelDifferences",changed));
    }
    private JSONObject run(List<?> normal,List<?> eggs)throws Exception{
        check(normal!=null&&normal.size()==6,"Actual reader supplies six native members");check(eggs!=null&&eggs.size()==6&&Boolean.TRUE.equals(field(eggs.get(5),"egg")),"Actual reader supplies native Egg variant");check(output.isDirectory()||output.mkdirs(),"Private Party output folder");
        Class<?> type=loader.loadClass(BASE+"MonomythPartyMenu");menu=type.getConstructor(Context.class,Runnable.class).newInstance(context,null);Class<?> operations=loader.loadClass(BASE+"MonomythPartyMenu$Operations");call("operations",Proxy.newProxyInstance(loader,new Class<?>[]{operations},(p,m,a)->{if(m.getName().equals("perform"))actions.add(a.clone());return null;}));
        for(int slot=0;slot<6;slot++){
            call("show",slot);call("party",normal);Object expected=normal.get(slot);check(call("current")==expected,"HUD selected native member retained "+slot);
            for(int page=0;page<5;page++){
                check(number(menu,"page")==page,"Actual Summary tab "+page);check(call("current")==expected,"Summary keeps selected native record");Bitmap frame=draw(240,160);if(page==1)barPixels(frame,expected);if(slot==0||slot==5)write(frame,"slot"+slot+"-page"+page);
                viewport(frame,expected,slot,page,1920,1080);viewport(frame,expected,slot,page,1240,1080);pages.put(new JSONObject().put("slot",slot).put("page",page).put("species",number(expected,"species")).put("passed",true));frame.recycle();if(page<4)call("button",16);
            }
        }
        call("show",5);call("party",eggs);check(call("current")==eggs.get(5),"Selected Egg retains its own native record");Bitmap egg=draw(240,160);write(egg,"native-egg-summary");viewport(egg,eggs.get(5),5,0,1920,1080);viewport(egg,eggs.get(5),5,0,1240,1080);egg.recycle();call("button",16);check(number(menu,"page")==0,"Native Egg disallows extra Summary tabs");check(actions.isEmpty(),"Page browsing emits zero game actions");
        return new JSONObject().put("passed",true).put("checks",checks).put("summaryPages",pages).put("viewports",displays).put("egg",true).put("gameActions",actions.size()).put("scope","Actual six-member and Egg page rendering, native bar pixels and viewport equivalence; no full-view original screenshot equivalence claim");
    }
    /** Call on the Android main thread with actual PokemonRamReader fixture results. */
    public static JSONObject run(Context context,ClassLoader loader,List<?> normal,List<?> eggs,File output)throws Exception{return new MonomythPartyMenuViewAudit(context,loader,output).run(normal,eggs);}
}