package com.chimeragaming.pixelnavigator.themeaudit;

import android.app.Activity;
import android.app.ActivityOptions;
import android.app.Instrumentation;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.widget.FrameLayout;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ScheduledExecutorService;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.json.JSONArray;
import org.json.JSONObject;

/** Compare shipped native helpers with isolated emulator captures, without game memory writes. */
public final class FF3NativeRenderAudit extends Instrumentation {
    static final String BASE="com.chimeragaming.pixelnavigator.";
    Context context;ClassLoader loader;Bundle args;Activity activity;File folder;
    Class<?> stateClass,snapshotClass,atlasClass,mapClass,graphicsClass,viewClass,sessionClass,updateClass;
    Object atlas,graphics;int checks,pixels;JSONObject proof=new JSONObject();JSONArray comparisons=new JSONArray(),displays=new JSONArray();
    final Map<String,Fixture> fixtures=new LinkedHashMap<>();
    final List<String> pixelFailures=new ArrayList<>();
    void check(boolean pass,String message){checks++;if(!pass)throw new AssertionError(message);}
    void main(Runnable action){Throwable[] failed={null};runOnMainSync(()->{try{action.run();}catch(Throwable error){failed[0]=error;}});if(failed[0]!=null)throw new RuntimeException(failed[0]);waitForIdleSync();}
    Object field(Object owner,String name)throws Exception{Field f=owner.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(owner);}
    void set(Object owner,String name,Object value)throws Exception{Field f=owner.getClass().getDeclaredField(name);f.setAccessible(true);f.set(owner,value);}
    int number(Object owner,String name)throws Exception{return ((Number)field(owner,name)).intValue();}
    boolean flag(Object owner,String name)throws Exception{return (Boolean)field(owner,name);}
    Object singleton(String name)throws Exception{return loader.loadClass(BASE+name).getField("INSTANCE").get(null);}
    Method method(Object target,String name,int count)throws Exception{for(Method m:target.getClass().getDeclaredMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count){m.setAccessible(true);return m;}throw new NoSuchMethodException(name);}
    byte[] bytes(InputStream stream)throws Exception{try(InputStream in=stream;ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] block=new byte[8192];int n;while((n=in.read(block))!=-1)out.write(block,0,n);return out.toByteArray();}}
    String hash(byte[] data)throws Exception{byte[] value=MessageDigest.getInstance("SHA-256").digest(data);StringBuilder out=new StringBuilder();for(byte b:value)out.append(String.format(Locale.ROOT,"%02x",b&255));return out.toString();}
    void write(Bitmap image,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(new File(folder,name+".png"))){check(image.compress(Bitmap.CompressFormat.PNG,100,out),"Write "+name);}}
    byte[] checked(ZipFile zip,JSONObject file)throws Exception{String name=file.getString("path");ZipEntry entry=zip.getEntry(name);check(entry!=null,"Fixture exists "+name);byte[] data=bytes(zip.getInputStream(entry));check(data.length==file.getInt("bytes")&&hash(data).equals(file.getString("sha256")),"Exact source fixture "+name);return data;}
    void load(File path)throws Exception{
        try(ZipFile zip=new ZipFile(path)){JSONObject manifest=new JSONObject(new String(bytes(zip.getInputStream(zip.getEntry("manifest.json"))),"UTF-8"));
            check(manifest.getInt("schema")==1&&"final_fantasy_iii_nes".equals(manifest.getString("gameId")),"Native fixture identity");
            check("2eb010382d1e6a0bceb57bae15f54f99658ed998cd1ba6026d575b968dc2c630".equals(manifest.getString("sourceRomSha256")),"Fixtures from verified English cartridge");
            check("14c569e7d65c8f8a2a967f6bbaa5a52c".equals(manifest.getString("retroAchievementsMd5")),"Accepted English RetroAchievements identity");
            proof.put("fixtureZipSha256",hash(bytes(new FileInputStream(path)))).put("sourceRomSha256",manifest.getString("sourceRomSha256")).put("retroAchievementsMd5",manifest.getString("retroAchievementsMd5"));
            JSONArray cases=manifest.getJSONArray("cases");for(int n=0;n<cases.length();n++){JSONObject row=cases.getJSONObject(n);Fixture f=new Fixture(row.getString("id"),checked(zip,row.getJSONObject("ram.bin")),checked(zip,row.getJSONObject("sram.bin")),checked(zip,row.getJSONObject("png")),row.getBoolean("nativeCompare"),row.getString("role"));fixtures.put(f.id,f);}
            factory(manifest.getJSONObject("factory"));
        }
    }
    void walk(File root,File current,List<String> names)throws Exception{File[] list=current.listFiles();check(list!=null,"Readable installed map directory");for(File child:list){if(child.isDirectory())walk(root,child,names);else{String name=child.getCanonicalPath().substring(root.getCanonicalPath().length()+1).replace(File.separatorChar,'/');if(!name.equals(".complete"))names.add(name);}}}
    void factory(JSONObject expected)throws Exception{
        byte[] zipped=bytes(context.getAssets().open("shared/final_fantasy_iii_nes/native.zip"));
        check(zipped.length==expected.getLong("bytes")&&hash(zipped).equals(expected.getString("sha256")),"Bundled map ZIP equals uploadable ZIP");
        Object registry=singleton("assets.GameAssetPackRegistry"),pack=method(registry,"find",2).invoke(registry,context,"final_fantasy_iii_nes"),store=singleton("assets.GameAssetPackStore");
        File freshFiles=new File(context.getCacheDir(),"ff3-factory-audit-"+SystemClock.uptimeMillis());
        check(freshFiles.mkdirs(),"Create isolated first-launch factory directory");
        Context freshContext=new android.content.ContextWrapper(context){@Override public File getFilesDir(){return freshFiles;}};
        long firstStart=SystemClock.elapsedRealtime();
        check((Boolean)method(store,"isInstalled",2).invoke(store,freshContext,pack),"Fresh first-launch fallback installs with no existing game data");
        File freshRoot=(File)method(store,"installDirectory",2).invoke(store,freshContext,pack);
        JSONArray freshEntries=expected.getJSONArray("files");
        for(int n=0;n<freshEntries.length();n++){JSONObject row=freshEntries.getJSONObject(n);byte[] content=bytes(new FileInputStream(new File(freshRoot,row.getString("path"))));check(content.length==row.getLong("bytes")&&hash(content).equals(row.getString("sha256")),"Fresh factory file equals source "+row.getString("path"));}
        proof.put("freshFactoryFiles",freshEntries.length()).put("freshFactoryInstallMs",SystemClock.elapsedRealtime()-firstStart);
        check(pack!=null,"FFIII asset pack profile");check((Boolean)method(store,"isInstalled",2).invoke(store,context,pack),"First-launch fallback installed without public upload");
        File root=(File)method(store,"installDirectory",2).invoke(store,context,pack);JSONArray files=expected.getJSONArray("files");List<String> names=new ArrayList<>();long total=0;
        for(int n=0;n<files.length();n++){JSONObject row=files.getJSONObject(n);String name=row.getString("path");File entry=new File(root,name).getCanonicalFile();check(entry.getPath().startsWith(root.getCanonicalPath()+File.separator),"Installed path within game pack");check(entry.isFile(),"Installed native file "+name);byte[] content=bytes(new FileInputStream(entry));check(content.length==row.getLong("bytes")&&hash(content).equals(row.getString("sha256")),"Installed file matches source ZIP "+name);total+=content.length;names.add(name);}
        List<String> actual=new ArrayList<>();walk(root,root,actual);java.util.Collections.sort(actual);java.util.Collections.sort(names);check(actual.equals(names),"Every installed file belongs to the supplied ZIP");
        check(files.length()==expected.getInt("entryCount")&&total==expected.getLong("installedBytes"),"Complete native pack size and file count");
        check(expected.getString("installVersion").equals(new String(bytes(new FileInputStream(new File(root,".complete"))),"UTF-8").trim()),"Completed factory-install marker");
        proof.put("factoryFiles",files.length()).put("factoryInstalledBytes",total).put("factoryZipSha256",expected.getString("sha256"));
    }
    Object decode(Fixture f)throws Exception{Object state=stateClass.getMethod("decode",byte[].class,byte[].class).invoke(null,f.ram,f.sram);check(state!=null,"Decode "+f.id);return state;}
    Object projected(Fixture fixture)throws Exception {
        FakeMemory memory=new FakeMemory();memory.use(fixture);Object reader=stateClass.getConstructor(Object.class).newInstance(memory);
        Object state=stateClass.getMethod("readNative").invoke(reader);check(state!=null,"Projected live native snapshot "+fixture.id);
        check(memory.reads==18&&memory.bytes==3589,"14 consumed pages plus4 identity stamps "+fixture.id);
        Object full=decode(fixture);
        for(String name:new String[]{"mapId","worldId","cameraX","cameraY","tileX","tileY","x","y","direction","frame","vehicle"})check(number(state,name)==number(full,name),"Projected native field unchanged "+name+" "+fixture.id);
        for(String name:new String[]{"world","field","battle","playerVisible"})check(flag(state,name)==flag(full,name),"Projected native phase unchanged "+name+" "+fixture.id);
        return state;
    }
    JSONObject timing(List<Long> values)throws Exception {java.util.Collections.sort(values);return new JSONObject().put("samples",values.size()).put("p50Ms",values.get(values.size()/2)/1000000.0).put("p95Ms",values.get((values.size()-1)*95/100)/1000000.0).put("maxMs",values.get(values.size()-1)/1000000.0);}
    void benchmark()throws Exception {
        Object bench=atlasClass.getConstructor(Context.class).newInstance(context);List<Object> phases=new ArrayList<>();for(Fixture f:fixtures.values())if(f.role.equals("phase"))phases.add(decode(f));
        check(phases.size()==64,"All original captured animation phases benchmarked");List<Long> maps=new ArrayList<>(),draws=new ArrayList<>();long tileReused=0,tileSamples=0;Object previous=null;
        Bitmap output=Bitmap.createBitmap(256,240,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(output);
        for(int cycle=0;cycle<5;cycle++)for(Object state:phases){long start=System.nanoTime();Object next=atlasClass.getMethod("map",snapshotClass).invoke(bench,state);long ended=System.nanoTime();if(cycle>0)maps.add(ended-start);
            if(previous!=null){Bitmap[] before=(Bitmap[])field(previous,"tiles"),after=(Bitmap[])field(next,"tiles");for(int tile=0;tile<256;tile++){if(before[tile]==after[tile])tileReused++;tileSamples++;}check(field(previous,"components")==field(next,"components"),"Water phase preserves native component cache");}
            start=System.nanoTime();mapClass.getMethod("draw",Canvas.class,float.class,float.class,float.class,int.class,int.class).invoke(next,canvas,(float)-number(state,"cameraX"),(float)-number(state,"cameraY"),1f,256,240);if(cycle>0)draws.add(System.nanoTime()-start);previous=next;
        }
        check(tileReused>tileSamples*3/4,"Unchanged native tile bitmaps reused across water phases");output.recycle();
        Fixture cave=fixtures.get("cave-idle");Object state=decode(cave),map=atlasClass.getMethod("map",snapshotClass).invoke(bench,state);Bitmap placeholder=(Bitmap)field(map,"image");check(placeholder.getWidth()==1&&placeholder.getHeight()==1,"Runtime avoids full local bitmap allocation");
        Bitmap exported=(Bitmap)mapClass.getMethod("previewImage").invoke(map),tiled=Bitmap.createBitmap(number(map,"width"),number(map,"height"),Bitmap.Config.ARGB_8888);mapClass.getMethod("draw",Canvas.class,float.class,float.class,float.class,int.class,int.class).invoke(map,new Canvas(tiled),0f,0f,1f,tiled.getWidth(),tiled.getHeight());check(exported.sameAs(tiled),"Explicit full export equals exact native tiled rendering");exported.recycle();tiled.recycle();
        proof.put("performance",new JSONObject().put("snapshotRequests",18).put("snapshotBytes",3589).put("previousSnapshotRequests",44).put("previousSnapshotBytes",10245).put("serializedDelayMs",1).put("nativeAnimatedMap",timing(maps)).put("nativeViewportDraw",timing(draws)).put("nativeTileReuse",tileReused).put("nativeTileSamples",tileSamples).put("fullLocalBitmapAllocatedDuringTracking",false));
    }
    Object map(Object state)throws Exception{return atlasClass.getMethod("map",snapshotClass).invoke(atlas,state);}
    List<?> drawings(Object map,Object state)throws Exception{return (List<?>)graphicsClass.getMethod("compose",mapClass,snapshotClass).invoke(graphics,map,state);}
    void pixelCompare(Fixture f,Object state,Object map,List<?> drawings)throws Exception{
        Bitmap nativeVideo=BitmapFactory.decodeByteArray(f.video,0,f.video.length);check(nativeVideo!=null&&nativeVideo.getWidth()==256&&nativeVideo.getHeight()==240,"Native video geometry "+f.id);
        Bitmap rendered=Bitmap.createBitmap(256,240,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(rendered);Paint p=new Paint();p.setFilterBitmap(false);
        int cameraX=number(state,"cameraX"),cameraY=number(state,"cameraY");boolean world=flag(state,"world");
        if(world)mapClass.getMethod("drawWorld",Canvas.class,float.class,float.class,float.class,int.class,int.class).invoke(map,canvas,(float)-cameraX,(float)-cameraY,1f,256,240);
        else{
            Bitmap[] tiles=(Bitmap[])field(map,"tiles");Bitmap fill=tiles[f.ram[0x4c]&255];
            for(int y=Math.floorDiv(cameraY,16)*16;y<cameraY+240;y+=16)for(int x=Math.floorDiv(cameraX,16)*16;x<cameraX+256;x+=16)canvas.drawBitmap(fill,x-cameraX,y-cameraY,p);
            mapClass.getMethod("draw",Canvas.class,float.class,float.class,float.class,int.class,int.class).invoke(map,canvas,(float)-cameraX,(float)-cameraY,1f,256,240);
        }
        JSONArray culled=new JSONArray();
        for(Object drawing:drawings){
            boolean emitted=true;
            // The expanded map intentionally includes all native objects. The
            // 256x240 hardware viewport only emits actors that pass the native
            // producer's culling test, including complete culling at its top edge.
            if(!world)for(Object actor:(List<?>)field(state,"actors")){
                if(Math.abs(number(drawing,"x")-number(actor,"x"))>1||Math.abs(number(drawing,"y")-(number(actor,"y")-3))>1)continue;
                int index=number(actor,"index"),record=0x1000+index*16;
                // B1F1 begins with CLC/SBC, so vertical subtraction includes
                // one extra pixel. B1FF/B209 and B222/B22C then reject whole
                // objects outside the original fixed-point screen limits.
                int relativeX=Math.floorMod(((f.sram[record+4]&255)*16+(f.sram[record+6]&255))-((f.ram[0x29]&255)*16+(f.ram[0x35]&255)),1024);
                int relativeY=Math.floorMod(((f.sram[record+5]&255)*16+(f.sram[record+7]&255))-((f.ram[0x2a]&255)*16+(f.ram[0x36]&255))-1,1024);
                emitted=relativeX<0xf8&&relativeY<0xe8;boolean observed=false;
                for(int n=0;n<64;n++){int at=0x200+n*4,tile=f.ram[at+1]&255;if((f.ram[at]&255)<240&&tile>=0x20&&tile<0xe0&&(tile-0x20)/16==index){observed=true;break;}}
                check(emitted==observed,"Original whole-actor screen/carry test matches native OAM "+f.id+" actor "+index);
                if(!emitted)culled.put(index);break;
            }
            if(!emitted)continue;
            Bitmap image=(Bitmap)field(drawing,"image");int x=number(drawing,"x")-cameraX,y=number(drawing,"y")-cameraY;canvas.drawBitmap(image,x,y,p);
        }
        int[] actual=new int[256*240],expected=new int[256*240];rendered.getPixels(actual,0,256,0,0,256,240);nativeVideo.getPixels(expected,0,256,0,0,256,240);int mismatch=0,left=256,top=240,right=-1,bottom=-1;int[] delta=new int[actual.length];
        for(int i=0;i<actual.length;i++){pixels++;if(actual[i]!=expected[i]){mismatch++;left=Math.min(left,i%256);top=Math.min(top,i/256);right=Math.max(right,i%256);bottom=Math.max(bottom,i/256);delta[i]=Color.RED;}else delta[i]=Color.rgb(Color.red(actual[i])/3,Color.green(actual[i])/3,Color.blue(actual[i])/3);}
        JSONObject row=new JSONObject().put("fixture",f.id).put("map",field(map,"key")).put("pixels",actual.length).put("mismatches",mismatch).put("drawings",drawings.size()).put("cameraX",cameraX).put("cameraY",cameraY).put("nativeOamCulledObjectIds",culled).put("mismatchBounds",new JSONArray(Arrays.asList(left,top,right,bottom)));comparisons.put(row);
        if(!f.role.equals("phase")||mismatch!=0){write(rendered,"native-"+f.id);write(nativeVideo,"reference-"+f.id);Bitmap difference=Bitmap.createBitmap(delta,256,240,Bitmap.Config.ARGB_8888);write(difference,"difference-"+f.id);difference.recycle();}
        nativeVideo.recycle();rendered.recycle();
        checks++;if(mismatch!=0)pixelFailures.add(f.id+" mismatches="+mismatch);
    }
    void offscreen(Object state,Object map,List<?> drawings)throws Exception{
        List<?> actors=(List<?>)field(state,"actors");int count=0,transparent=0,visible=0;JSONArray records=new JSONArray();
        byte[] nativeIds=(byte[])field(graphics,"npcGraphics");
        for(Object actor:actors){
            int x=number(actor,"x"),y=number(actor,"y")-3,sx=x-number(state,"cameraX"),sy=y-number(state,"cameraY");
            if(sx>=0&&sy>=0&&sx+16<=256&&sy+16<=240)continue;
            int id=nativeIds[(number(state,"worldId")>=2?256:0)+number(actor,"graphicsId")]&255;
            byte[] glyph=(byte[])method(graphics,"npc",1).invoke(graphics,id);boolean empty=true;
            check(glyph!=null,"Native offscreen object graphics exist");for(byte value:glyph)if(value!=0){empty=false;break;}
            boolean found=false;int opaque=0;
            for(Object drawing:drawings)if(Math.abs(number(drawing,"x")-x)<=1&&Math.abs(number(drawing,"y")-y)<=1){
                found=true;Bitmap bitmap=(Bitmap)field(drawing,"image");for(int yy=0;yy<bitmap.getHeight();yy++)for(int xx=0;xx<bitmap.getWidth();xx++)if(Color.alpha(bitmap.getPixel(xx,yy))>0)opaque++;
            }
            check(found,"Native offscreen object position retained "+number(actor,"index"));
            // The cave's boulder interaction objects deliberately use blank
            // cartridge graphics. Retain their records without inventing art.
            if(empty){check(opaque==0,"Native transparent object remains transparent");transparent++;}
            else if(opaque>0)visible++;
            records.put(new JSONObject().put("index",number(actor,"index")).put("nativeGraphicsId",id).put("x",x).put("y",y).put("screenX",sx).put("screenY",sy).put("sourceTransparent",empty).put("opaquePixels",opaque));count++;
        }
        check(count>0,"Fixture contains native offscreen objects");
        if(number(state,"mapId")==114)check(visible>0,"Actual native human NPCs render while offscreen");
        JSONArray cases=proof.optJSONArray("offscreenCases");if(cases==null)cases=new JSONArray();cases.put(new JSONObject().put("map",field(map,"key")).put("nativeRecords",count).put("visibleActors",visible).put("transparentObjects",transparent).put("objects",records));
        proof.put("offscreenCases",cases).put("offscreenNativeRecords",count).put("offscreenVisibleActors",visible).put("offscreenTransparentObjects",transparent).put("offscreenObjects",records);
    }
    Object update(Object state,Object map,List<?> drawings)throws Exception{Constructor<?> ctor=updateClass.getDeclaredConstructors()[0];ctor.setAccessible(true);return ctor.newInstance(state,map,drawings);}
    void apply(Object view,Object update)throws Exception{Method m=viewClass.getDeclaredMethod("apply",updateClass);m.setAccessible(true);main(()->{try{m.invoke(view,update);}catch(Exception error){throw new RuntimeException(error);}});}
    Bitmap draw(View view,int width,int height){Bitmap[] image={null};main(()->{view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);image[0]=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image[0]));});return image[0];}
    void closeSession(Object session)throws Exception{if(session!=null){Method close=sessionClass.getDeclaredMethod("close");close.setAccessible(true);close.invoke(session);}}
    void poll(Object view,Object session)throws Exception{Method poll=viewClass.getDeclaredMethod("poll",sessionClass);poll.setAccessible(true);poll.invoke(view,session);waitForIdleSync();}
    void screen(int display,int width,int height)throws Exception{
        Intent intent=new Intent().setClassName(context.getPackageName(),BASE+"MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_MULTIPLE_TASK);ActivityOptions options=ActivityOptions.makeBasic();options.setLaunchDisplayId(display);activity=startActivitySync(intent,options.toBundle());check(activity.getDisplay().getDisplayId()==display,"Actual tracker display "+display);
        Object[] owned={null};View[] view={null};main(()->{try{view[0]=(View)viewClass.getConstructor(Context.class).newInstance(activity);view[0].setVisibility(View.INVISIBLE);activity.setContentView(view[0]);}catch(Exception error){throw new RuntimeException(error);}});
        for(int n=0;n<250;n++){Object candidate=field(view[0],"active");if(candidate!=null&&field(candidate,"reader")!=null){owned[0]=candidate;break;}Thread.sleep(10);}
        check(owned[0]!=null,"Hidden tracker initializes without polling live game");closeSession(owned[0]);
        Constructor<?> ctor=sessionClass.getDeclaredConstructor();ctor.setAccessible(true);Object controlled=ctor.newInstance();FakeMemory memory=new FakeMemory();Object reader=stateClass.getConstructor(Object.class).newInstance(memory);set(controlled,"client",memory);set(controlled,"reader",reader);set(controlled,"atlas",atlas);set(controlled,"graphics",graphics);
        main(()->{try{set(view[0],"active",controlled);set(view[0],"showPickups",false);view[0].setVisibility(View.VISIBLE);}catch(Exception error){throw new RuntimeException(error);}});
        try{
            check(!(Boolean)viewClass.getMethod("hasDetectedGame").invoke(view[0]),"Initial splash waits for actual gameplay");Bitmap splash=draw(view[0],width,height);write(splash,"waiting-"+display);splash.recycle();
            Fixture cave=fixtures.get("cave-idle");Object caveState=decode(cave),caveMap=map(caveState);RectF bounds=(RectF)mapClass.getMethod("bounds",int.class,int.class).invoke(caveMap,number(caveState,"x"),number(caveState,"y"));
            check(bounds.width()>0&&bounds.height()>0&&bounds.left>=0&&bounds.top>=0&&bounds.right<=number(caveMap,"width")&&bounds.bottom<=number(caveMap,"height"),"Active passable component within native map");
            check(bounds.contains(number(caveState,"x"),number(caveState,"y")),"Active bounds contain player");apply(view[0],update(caveState,caveMap,drawings(caveMap,caveState)));Bitmap before=draw(view[0],width,height);write(before,"active-cave-"+display);check((Boolean)viewClass.getMethod("hasDetectedGame").invoke(view[0]),"Actual field detected");
            Object previous=field(view[0],"current");memory.use(fixtures.get("battle"));poll(view[0],controlled);check(previous==field(view[0],"current"),"Battle retains last map instead of splash");check("Battle".equals(field(view[0],"message")),"Native battle mode recognized");
            Bitmap battle=draw(view[0],width,height);check(before.sameAs(battle),"Battle keeps exact previous native map and actors");battle.recycle();
            memory.use(cave);memory.unstableMapStamp=true;poll(view[0],controlled);check(previous==field(view[0],"current"),"Changing identity stamp retains last map");check((Boolean)viewClass.getMethod("hasDetectedGame").invoke(view[0]),"Transition never returns to splash");memory.unstableMapStamp=false;
            memory.use(fixtures.get("next-map"));poll(view[0],controlled);Object next=field(view[0],"current");check(next!=previous&&"m115".equals(field(field(next,"map"),"key")),"Coherent next map replaces old map");Bitmap changed=draw(view[0],width,height);write(changed,"next-map-"+display);check(!before.sameAs(changed),"Next native map appears on display "+display);before.recycle();changed.recycle();
            int oldY=-1;for(String id:new String[]{"held-1","held-2","held-3"}){Fixture held=fixtures.get(id);check((held.ram[0x20]&15)!=0&&(held.ram[0x34]&255)!=0,"Captured native controls remain held "+id);memory.use(held);poll(view[0],controlled);Object live=field(field(view[0],"current"),"state");int y=number(live,"y");check(oldY<0||y==oldY+2,"Tracker updates while movement held "+id);oldY=y;}
            Fixture world=fixtures.get("world");if(world!=null){Object worldState=decode(world),worldMap=map(worldState);check(flag(worldState,"world")&&"w0".equals(field(worldMap,"key")),"Natural floating continent field");apply(view[0],update(worldState,worldMap,drawings(worldMap,worldState)));Bitmap worldView=draw(view[0],width,height);write(worldView,"world-"+display);worldView.recycle();check(!flag(view[0],"overview"),"World view follows the player on display "+display);}
            displays.put(new JSONObject().put("display",display).put("width",width).put("height",height).put("bounds",bounds.toString()).put("heldSamples",3).put("world",world!=null).put("passed",true));
        }finally{closeSession(controlled);main(activity::finish);activity=null;}
    }
    @Override public void onCreate(Bundle args){this.args=args;super.onCreate(args);start();}
    @Override public void onStart(){int outcome=Activity.RESULT_CANCELED;Bundle result=new Bundle();try{
        context=getTargetContext();loader=context.getClassLoader();folder=new File(context.getExternalFilesDir(null),"ff3-native-render-audit");check(folder.isDirectory()||folder.mkdirs(),"Private proof folder");
        loader.loadClass(BASE+"ui.GameAssetOpener").getMethod("initialize",Context.class).invoke(null,context);
        stateClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIIState");snapshotClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIIState$Snapshot");atlasClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIIAtlas");mapClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIIAtlas$MapImage");graphicsClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIIActorGraphics");viewClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIITrackingView");sessionClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIITrackingView$Session");updateClass=loader.loadClass(BASE+"games.finalfantasyiii.FinalFantasyIIITrackingView$Update");
        load(new File(args.getString("fixtureZip",new File(context.getExternalCacheDir(),"native-render-fixtures.zip").getAbsolutePath())));
        atlas=atlasClass.getConstructor(Context.class).newInstance(context);graphics=graphicsClass.getConstructor(Context.class).newInstance(context);
        for(Fixture f:fixtures.values()){Object state=projected(f);check(flag(state,"field")==!f.role.equals("battle"),"Correct native field phase "+f.id);if(!flag(state,"field")){check(flag(state,"battle"),"Native battle phase");continue;}Object map=map(state);check(map!=null,"Coherent native map "+f.id);List<?> drawings=drawings(map,state);if(f.compare)pixelCompare(f,state,map,drawings);if(f.id.equals("cave-idle")||f.role.equals("human"))offscreen(state,map,drawings);}
        proof.put("pixelFailures",new JSONArray(pixelFailures));check(pixelFailures.isEmpty(),"All packaged Android native renders match emulator pixels: "+pixelFailures);
        Object before=decode(fixtures.get("chest-before")),after=decode(fixtures.get("chest-after"));check(!(Boolean)snapshotClass.getMethod("treasureCollected",int.class).invoke(before,22),"Chest 22 starts unopened");check((Boolean)snapshotClass.getMethod("treasureCollected",int.class).invoke(after,22),"Chest 22 native collection bit clears after reward");Object opened=map(after);boolean found=false;for(Object chest:(List<?>)field(opened,"chests"))if(number(chest,"id")==22){found=true;check(flag(chest,"collected"),"Atlas chest immediately reflects collection");}check(found,"Actual chest 22 located from native table");
        benchmark();screen(0,1920,1080);screen(4,1240,1080);proof.put("passed",true);outcome=Activity.RESULT_OK;result.putString("stream","PASS "+checks+" FFIII native render checks, "+pixels+" native pixels, both displays\n");
    }catch(Throwable error){try{proof.put("passed",false).put("error",android.util.Log.getStackTraceString(error));}catch(Exception ignored){}result.putString("stream","FAIL after "+checks+" FFIII native render checks: "+android.util.Log.getStackTraceString(error));}
    finally{try{proof.put("viewportActorCulling","Original 3B/B1EE-B22E fixed-point screen/carry limits, checked against native OAM; expanded-map offscreen actors tested separately").put("pixelFailures",new JSONArray(pixelFailures)).put("checks",checks).put("nativePixels",pixels).put("comparisons",comparisons).put("displays",displays).put("gameMemoryWrites",0).put("emulatorLaunches",0);if(folder!=null)try(FileOutputStream out=new FileOutputStream(new File(folder,"report.json"))){out.write(proof.toString(2).getBytes("UTF-8"));}}catch(Exception ignored){}if(activity!=null)main(activity::finish);}finish(outcome,result);}
    static final class Fixture{final String id,role;final byte[] ram,sram,video;final boolean compare;Fixture(String id,byte[] ram,byte[] sram,byte[] video,boolean compare,String role){this.id=id;this.ram=ram;this.sram=sram;this.video=video;this.compare=compare;this.role=role;}}
    public static final class FakeMemory{
        byte[] ram,sram;boolean unstableMapStamp;int reads,bytes;
        void use(Fixture fixture){ram=fixture.ram;sram=fixture.sram;unstableMapStamp=false;}
        public Map<Long,byte[]> readBatch(List<?> ranges,long timeout)throws Exception{Map<Long,byte[]> out=new LinkedHashMap<>();for(Object pair:ranges){long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();int size=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();reads++;bytes+=size;if((address&255)+size>256)throw new IllegalArgumentException("Read crosses a Mesen descriptor page");byte[] source;int offset;if(address>=0&&address+size<=0x800){source=ram;offset=(int)address;}else if(address>=0x6000&&address+size<=0x8000){source=sram;offset=(int)(address-0x6000);}else throw new IllegalArgumentException("Only read-only native RAM fixtures");byte[] part=Arrays.copyOfRange(source,offset,offset+size);if(unstableMapStamp&&address==0x48&&size==1)part[0]++;out.put(address,part);}return out;}
        public void close(){}
    }
}
