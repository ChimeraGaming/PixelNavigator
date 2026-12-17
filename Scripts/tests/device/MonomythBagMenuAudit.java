package com.chimeragaming.pixelnavigator.themeaudit;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.*;
import java.util.zip.*;
import org.json.*;

/** Read-only production Bag rendering and callback verification with original UI references. */
public final class MonomythBagMenuAudit {
    private static final String BASE="com.chimeragaming.pixelnavigator.ui.";
    private final Context context;private final ClassLoader loader;private final File output;
    private final List<Object[]> calls=new ArrayList<>();private final JSONObject report=new JSONObject();private final JSONArray cases=new JSONArray(),failures=new JSONArray();
    private Object menu;private Class<?> pocketType,itemType,monType;private JSONObject items;private int checks;private long pixels;
    private MonomythBagMenuAudit(Context context,ClassLoader loader,File output){this.context=context;this.loader=loader;this.output=output;}
    private void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    private Object field(Object object,String name)throws Exception{Field value=object.getClass().getDeclaredField(name);value.setAccessible(true);return value.get(object);}
    private void set(String name,Object value)throws Exception{Field f=menu.getClass().getDeclaredField(name);f.setAccessible(true);f.set(menu,value);}
    private Object call(String name,Object... values)throws Exception{for(Method method:menu.getClass().getDeclaredMethods())if(method.getName().equals(name)&&method.getParameterTypes().length==values.length){method.setAccessible(true);return method.invoke(menu,values);}throw new NoSuchMethodException(name);}
    private byte[] bytes(InputStream input)throws Exception{try(InputStream in=input;ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1)out.write(b,0,n);return out.toByteArray();}}
    private String hash(byte[] raw)throws Exception{StringBuilder result=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(raw))result.append(String.format(Locale.ROOT,"%02x",b&255));return result.toString();}
    @SuppressWarnings("unchecked") private List<Object> pockets(JSONArray rows)throws Exception{
        List<Object> result=new ArrayList<>();Constructor<?> pc=pocketType.getDeclaredConstructor(String.class),ic=itemType.getDeclaredConstructor(int.class,int.class,String.class,String.class);pc.setAccessible(true);ic.setAccessible(true);
        for(int p=0;p<8;p++){Object pocket=pc.newInstance("Native pouch "+p);List<Object> values=(List<Object>)field(pocket,"items");JSONArray ids=rows.getJSONArray(p);for(int n=0;n<ids.length();n++){JSONObject row=ids.getJSONObject(n),data=items.getJSONObject(Integer.toString(row.getInt("id")));values.add(ic.newInstance(row.getInt("id"),row.getInt("quantity"),data.getString("name"),data.getString("description")));}result.add(pocket);}return result;
    }
    private JSONArray inventory(int pocket,int... pairs)throws Exception{JSONArray result=new JSONArray();for(int p=0;p<8;p++){JSONArray values=new JSONArray();if(p==pocket)for(int n=0;n<pairs.length;n+=2)values.put(new JSONObject().put("id",pairs[n]).put("quantity",pairs[n+1]));result.put(values);}return result;}
    private void prepare(JSONArray inventory,int pocket)throws Exception{call("show");call("cancelGive");call("registeredItems",new int[8]);set("arrowOffset",0);set("pocket",pocket);set("cursor",0);set("scroll",0);call("bag",pockets(inventory));calls.clear();}
    private Bitmap frame()throws Exception{Bitmap bitmap=Bitmap.createBitmap(240,160,Bitmap.Config.ARGB_8888);call("render",new Canvas(bitmap));return bitmap;}
    private void write(Bitmap bitmap,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(new File(output,name+".png"))){bitmap.compress(Bitmap.CompressFormat.PNG,100,out);}}
    private JSONObject compare(Bitmap actual,Bitmap reference,String name)throws Exception{int different=0;int[] a=new int[240*160],b=new int[240*160],d=new int[240*160];actual.getPixels(a,0,240,0,0,240,160);reference.getPixels(b,0,240,0,0,240,160);for(int n=0;n<a.length;n++)if(a[n]!=b[n]){different++;d[n]=0xffff0000;}pixels+=a.length;JSONObject row=new JSONObject().put("id",name).put("differentPixels",different);if(different>0){failures.put(row);if(failures.length()<=16){write(actual,name+"-actual");write(reference,name+"-reference");write(Bitmap.createBitmap(d,240,160,Bitmap.Config.ARGB_8888),name+"-difference");}}return row;}
    private void input(int... buttons)throws Exception{for(int b:buttons)call("button",b);}
    private void callback(String name,int item,int first,int second,Object mon)throws Exception{check(calls.size()==1,"Exactly one callback for "+name);Object[] args=calls.get(0);check(name.equals(args[0])&&args[1]==mon&&((Number)args[2]).intValue()==item&&((Number)args[3]).intValue()==first&&((Number)args[4]).intValue()==second,"Exact callback tuple for "+name);}
    private void flows()throws Exception{
        prepare(inventory(1,32,2),1);input(1,1);callback("use",32,0,0,null);
        prepare(inventory(1,32,2),1);input(1,16,1);callback("register",32,0,0,null);
        prepare(inventory(1,32,2),1);input(1,128,16,1);callback("give",32,0,0,null);
        prepare(inventory(1,32,2),1);input(1,128,128,1);callback("move_free",32,0,0,null);
        prepare(inventory(7,32,2),7);input(1,128,128,1);callback("move_back",32,0,0,null);
        prepare(inventory(1,32,2),1);input(1,128,1,1,1);callback("toss",32,1,(1<<16)|2,null);
        prepare(inventory(1,32,99,32,99),1);input(128,1,128,1,1,1);callback("toss",32,1,(2<<16)|99,null);
        prepare(inventory(1,32,2,33,1,34,3),1);input(4,128,128,128,1);callback("bag_move",32,2<<16,3,null);
        prepare(inventory(1,32,2),1);input(1,2);check(calls.isEmpty()&&((Number)field(menu,"context")).intValue()==-1,"Context cancel is read-only");
        prepare(inventory(1,32,2),1);input(1,128,1,2);check(calls.isEmpty(),"Quantity cancel is read-only");
        prepare(inventory(1,32,2),1);input(1,128,1,1,128,1);check(calls.isEmpty(),"Toss No is read-only");
        prepare(inventory(1,32,2),1);input(4,2);check(calls.isEmpty()&&((Number)field(menu,"moveFrom")).intValue()==-1,"Move cancel is read-only");
        prepare(inventory(1,32,2),1);input(1);call("bag",pockets(inventory(1,33,2)));input(1);check(calls.isEmpty(),"Stale context cannot target a replacement item");
        prepare(inventory(1,32,2),1);input(1,128,1);call("bag",pockets(inventory(1,32,1)));input(1,1);check(calls.isEmpty(),"Stale quantity cannot consume a changed stack");
        prepare(inventory(1,32,2,33,1),1);input(4);call("bag",pockets(inventory(1,33,1,32,2)));input(1);check(calls.isEmpty(),"Stale reorder cannot target a different row");
        prepare(inventory(1,32,2),1);long before=((Number)field(menu,"bagSignature")).longValue();call("bag",pockets(inventory(7,32,2)));long after=((Number)field(menu,"bagSignature")).longValue();check(before!=after,"Pouch transfer changes Bag invalidation signature");
        prepare(inventory(5,133,1,134,2),5);input(1);check(((Number)field(menu,"context")).intValue()==2,"Native Berry context defaults to Use");input(64,1);check(((Number)field(menu,"berry")).intValue()==133&&calls.isEmpty(),"Check Tag is local read-only");input(128);check(((Number)field(menu,"berry")).intValue()==134,"Check Tag browses owned berries");input(2);check(((Number)field(menu,"berry")).intValue()==-1,"Check Tag cancel returns Bag");
        prepare(inventory(1,32,2),1);Constructor<?> mc=monType.getDeclaredConstructor();mc.setAccessible(true);Object mon=mc.newInstance();call("giveTo",mon);check(Boolean.TRUE.equals(call("isGiving")),"Party bridge target retained");input(1);callback("give",32,0,0,mon);call("cancelGive");check(Boolean.FALSE.equals(call("isGiving")),"Party bridge target cleared on cancel");
        prepare(inventory(1,32,2),1);int[] back={0};call("onBack",(Runnable)()->back[0]++);input(2);check(back[0]==1&&calls.isEmpty(),"Bag back delegates without game writes");
        prepare(inventory(6,320,1),6);int[] actions=(int[])call("options");check(java.util.Arrays.equals(actions,new int[]{0,2,15,4}),"Native Key action list has no Toss or Give");
        prepare(inventory(1,32,2),1);call("registeredItems",new int[]{32,4,33,34,35,36,37,38});input(1);check("Deselect".equals(call("option",2)),"All eight native registration slots affect labels");
    }
    private void displays()throws Exception{
        prepare(inventory(1,32,2),1);Bitmap nativeFrame=frame();int[] dimensions={1920,1080,1240,1080};JSONArray values=new JSONArray();View view=(View)menu;
        for(int at=0;at<dimensions.length;at+=2){int width=dimensions[at],height=dimensions[at+1];view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);Bitmap actual=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.draw(new Canvas(actual));float scale=Math.min(width/240f,height/160f);float left=(width-240*scale)/2,top=(height-160*scale)/2;int changed=0;for(int y=0;y<160;y++)for(int x=0;x<240;x++){int sx=Math.max(0,Math.min(width-1,(int)(left+(x+.5f)*scale))),sy=Math.max(0,Math.min(height-1,(int)(top+(y+.5f)*scale)));if(actual.getPixel(sx,sy)!=nativeFrame.getPixel(x,y))changed++;}check(changed==0,"Nearest native pixels on "+width+"x"+height);check(actual.getPixel(0,0)==0xff000000,"Native aspect ratio black fill on "+width+"x"+height);write(actual,"viewport-"+width+"x"+height);values.put(new JSONObject().put("width",width).put("height",height).put("nativePixelDifferences",changed));actual.recycle();}
        report.put("displays",values);
    }
    private JSONObject run(File references)throws Exception{
        output.mkdirs();Class<?> type=loader.loadClass(BASE+"MonomythBagMenu");pocketType=loader.loadClass(BASE+"PokemonRamReader$Pocket");itemType=loader.loadClass(BASE+"PokemonRamReader$Item");monType=loader.loadClass(BASE+"PokemonRamReader$Mon");
        menu=type.getConstructor(Context.class,Runnable.class).newInstance(context,null);items=(JSONObject)field(menu,"itemData");Class<?> operations=loader.loadClass(BASE+"MonomythBagMenu$Operations");Object callback=Proxy.newProxyInstance(loader,new Class<?>[]{operations},(proxy,method,args)->{if(method.getName().equals("perform"))calls.add(args.clone());return null;});call("operations",callback);
        try(ZipFile zip=new ZipFile(references)){
            JSONObject manifest=new JSONObject(new String(bytes(zip.getInputStream(zip.getEntry("manifest.json"))),StandardCharsets.UTF_8));check(manifest.getInt("schema")==1&&"pokemon_monomyth".equals(manifest.getString("gameId")),"Original Bag fixture schema");check("9793a0142f5bbc778c9767c258f1e2f70df49efadbeba613eeb797c3fbf072db".equals(manifest.getString("sourceRomSha256")),"Exact Monomyth ROM identity");JSONArray rows=manifest.getJSONArray("cases");
            for(int n=0;n<rows.length();n++){
                JSONObject row=rows.getJSONObject(n);prepare(row.getJSONArray("pockets"),row.getInt("pocket"));JSONArray registered=row.getJSONArray("registered");int[] ids=new int[8];for(int i=0;i<8;i++)ids[i]=registered.getInt(i);call("registeredItems",ids);
                for(String key:new String[]{"cursor","context","moveFrom","tossStage","tossQuantity","tossMaximum","berry","arrowOffset"})if(row.has(key))set(key,row.getInt(key));
                byte[] raw=bytes(zip.getInputStream(zip.getEntry(row.getString("image"))));check(hash(raw).equals(row.getString("sha256")),"Original reference hash "+row.getString("id"));Bitmap reference=BitmapFactory.decodeByteArray(raw,0,raw.length),actual=frame();JSONObject result=compare(actual,reference,row.getString("id"));result.put("source",row.getString("source")).put("provenance",row.getString("provenance"));cases.put(result);reference.recycle();actual.recycle();
            }
        }
        flows();displays();report.put("status",failures.length()==0?"PASS":"FAIL").put("nativeCases",cases.length()).put("nativePixels",pixels).put("checks",checks).put("failures",failures).put("cases",cases).put("gameWrites",0);return report;
    }
    /** Execute on the main thread, with the target application's Context and class loader. */
    public static JSONObject run(Context targetContext,ClassLoader appLoader,File referenceZip,File outputDirectory)throws Exception{return new MonomythBagMenuAudit(targetContext,appLoader,outputDirectory).run(referenceZip);}
}
