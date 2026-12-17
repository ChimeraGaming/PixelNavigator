package com.chimeragaming.pixelnavigator.games.dragonwarrioriii;
import android.app.Application;
import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import android.view.View;
import android.view.ViewParent;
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
public final class DragonWarriorIIIProbe {
    static final String ROOT="/data/local/tmp/pn-dw3-audit";
    static final String SESSION="session-"+Long.toHexString(System.nanoTime());
    static Context context;static int checks,requests,phases;static volatile boolean offline;
    static final List<org.json.JSONObject> failures=new ArrayList<>();
    static final LinkedHashSet<String> artifacts=new LinkedHashSet<>();
    static boolean auditFinished;
    interface CheckedAction {void run()throws Exception;}
    static void writeManifest()throws Exception{
        org.json.JSONObject report=new org.json.JSONObject().put("session",SESSION).put("complete",auditFinished).put("files",new org.json.JSONArray(artifacts));
        Files.write(Paths.get(ROOT,"artifact-manifest.json"),report.toString(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));
    }
    static void writeFailures()throws Exception{
        org.json.JSONObject report=new org.json.JSONObject().put("session",SESSION).put("complete",auditFinished).put("passed",auditFinished&&failures.isEmpty()).put("checks",checks).put("phases",phases).put("failureCount",failures.size()).put("failures",new org.json.JSONArray(failures));
        Files.write(Paths.get(ROOT,"audit-failures.json"),report.toString(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));artifacts.add("audit-failures.json");writeManifest();
    }
    static void failure(String phase,Throwable error){
        try{StringWriter stack=new StringWriter();error.printStackTrace(new PrintWriter(stack));failures.add(new org.json.JSONObject().put("phase",phase).put("error",error.toString()).put("stack",stack.toString()));writeFailures();}
        catch(Exception reporting){System.out.println("Failure report could not be saved: "+reporting);}
        System.out.println("FAIL phase "+phase+": "+error);error.printStackTrace(System.out);
    }
    static void audit(String phase,CheckedAction action){phases++;try{action.run();}catch(Throwable error){failure(phase,error);}}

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
        Object pack=call(registry,"find",new Class[]{Context.class,String.class},context,"dragon_warrior_iii");check(pack!=null,"New download registered");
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
                try(InputStream input=GameAssetOpener.open(context.getAssets(),"games/dragon_warrior_iii/"+entry.getName());InputStream original=zip.getInputStream(entry)){
                    check(Arrays.equals(read(input),read(original)),"Installed asset differs: "+entry.getName());files++;
                }
            }
        }
        check(files>347,"Original atlas files verified offline");
        System.out.println("PASS production SHA256 install and "+files+" exact asset reads with transport disabled; sha256="+expectedHash);
    }
    static String sha256(byte[] data)throws Exception{StringBuilder value=new StringBuilder(64);for(byte b:MessageDigest.getInstance("SHA-256").digest(data)){int n=b&255;if(n<16)value.append('0');value.append(Integer.toHexString(n));}return value.toString();}
    static byte[] read(InputStream input)throws Exception{ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] block=new byte[16384];for(int n;(n=input.read(block))!=-1;)out.write(block,0,n);return out.toByteArray();}
    static byte[] file(String stem,String suffix)throws Exception{return Files.readAllBytes(Paths.get(ROOT,stem+suffix));}
    static void png(Bitmap image,String name)throws Exception{
        try{try(FileOutputStream out=new FileOutputStream(ROOT+"/"+name)){if(!image.compress(Bitmap.CompressFormat.PNG,100,out))throw new IOException("PNG compression failed");}artifacts.add(name);writeManifest();}
        finally{image.recycle();}
    }
    static DragonWarriorIIIState.Snapshot state(String stem,boolean fallback)throws Exception{
        byte[][] banks=new byte[8][];for(int n=0;n<8;n++)banks[n]=file(stem,"-wram"+n+".bin");
        return DragonWarriorIIIState.decode(banks,file(stem,"-high.bin"),file(stem,"-oam.bin"),file(stem,"-vram0.bin"),fallback?new byte[0]:file(stem,"-vram1.bin"));
    }
    static long checksum(Bitmap image){
        CRC32 crc=new CRC32();int[] row=new int[image.getWidth()];byte[] bytes=new byte[row.length*4];
        for(int y=0;y<image.getHeight();y++){image.getPixels(row,0,row.length,0,y,row.length,1);for(int x=0;x<row.length;x++){int value=row[x],at=x*4;bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>>8);bytes[at+2]=(byte)(value>>>16);bytes[at+3]=(byte)(value>>>24);}crc.update(bytes);}
        return crc.getValue();
    }
    static void render(String stem,DragonWarriorIIIAtlas atlas,boolean fallback)throws Exception{
        render(stem,atlas,fallback,new Rect(0,0,160,144),"entire original 160x144 viewport",0);
    }
    static void render(String stem,DragonWarriorIIIAtlas atlas,boolean fallback,Rect comparison,String scope,int fxType)throws Exception{
        check(comparison.left>=0&&comparison.top>=0&&comparison.right<=160&&comparison.bottom<=144&&!comparison.isEmpty(),"Explicit valid pixel comparison bounds");
        int total=comparison.width()*comparison.height();
        String name=stem.replace('/','-')+(fallback?"-fallback":"-native");
        DragonWarriorIIIState.Snapshot state=state(stem,fallback);check(state!=null&&(state.field||state.scene),"Native field or scene fixture accepted: "+stem);
        check(state.vram1.length==(fallback?0:8192),"Live unavailable VRAM1 path is explicit");
        if(fxType!=0){
            check((state.wramBanks[5][0x6a0]&255)!=0&&(state.wramBanks[5][0x6a3]&255)==fxType,"Original native effect remains active with expected type");
            boolean visible=false;for(DragonWarriorIIIState.Actor part:state.rawActors)if(part.bank==1&&(part.tile&0xf8)==0x78)visible=true;
            check(visible,"Original hardware contains the native slot15 effect pieces");
        }
        long began=System.nanoTime();DragonWarriorIIIAtlas.MapImage map=atlas.map(state);long renderMs=(System.nanoTime()-began)/1000000;
        if(map==null){
            org.json.JSONObject diagnostic=new org.json.JSONObject().put("stem",stem).put("fallback",fallback).put("mapKey",state.mapKey()).put("field",state.field).put("mode",state.mode).put("cameraX",state.cameraX).put("cameraY",state.cameraY).put("animationProfile",state.ram[0xd7b]&255).put("nextPhase",state.ram[0xd7c]&255).put("animationTick",state.ram[0xd7d]&255).put("queuedCopies",state.ram[0x180]&255);
            String missing=name+"-unavailable.json";Files.write(Paths.get(ROOT,missing),diagnostic.toString(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));artifacts.add(missing);writeManifest();
            Bitmap expected=BitmapFactory.decodeFile(ROOT+"/"+stem+".png");if(expected!=null)png(expected,name+"-expected.png");
        }
        check(map!=null,"Native map available: "+stem);check(atlas.map(state)==map,"Unchanged native state reuses map");
        List<DragonWarriorIIIState.Actor> actors=atlas.actors(state);int playerParts=0;for(DragonWarriorIIIState.Actor actor:actors)if(actor.player)playerParts++;
        if(stem.equals("motion/00-none-2"))check(playerParts==2,"Actual leading party pose is identified independently from NPC0");
        List<DragonWarriorIIICompositor.Drawing> drawings=DragonWarriorIIICompositor.compose(atlas,map,state);
        Bitmap viewport=Bitmap.createBitmap(160,144,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(viewport);
        int viewportX=state.scene?0:state.cameraX,viewportY=state.scene?0:state.cameraY;
        if(state.scene){check(!state.field&&!map.world&&map.width==160&&map.height==144&&map.key.equals(state.sceneKey()),"Dedicated native waterfall viewport replaces the retained field map");check(playerParts==2,"Original scene-controlled OAM pair remains identified");}
        if(map.world)map.drawWorld(canvas,-viewportX,-viewportY,1f,160,144);else canvas.drawBitmap(map.image,-viewportX,-viewportY,null);
        for(DragonWarriorIIICompositor.Drawing patch:drawings){
            if(!map.world){canvas.drawBitmap(patch.image,patch.x-viewportX,patch.y-viewportY,null);continue;}
            int left=(int)Math.ceil((state.cameraX-patch.x-patch.image.getWidth())/(double)map.width),right=(int)Math.floor((state.cameraX+160-patch.x)/(double)map.width);
            int top=(int)Math.ceil((state.cameraY-patch.y-patch.image.getHeight())/(double)map.height),bottom=(int)Math.floor((state.cameraY+144-patch.y)/(double)map.height);
            for(int row=top;row<=bottom;row++)for(int col=left;col<=right;col++)canvas.drawBitmap(patch.image,patch.x+col*map.width-state.cameraX,patch.y+row*map.height-state.cameraY,null);
        }
        Bitmap expected=BitmapFactory.decodeFile(ROOT+"/"+stem+".png");check(expected!=null&&expected.getWidth()==160&&expected.getHeight()==144,"Captured frame dimensions");
        int matches=0;int[] difference=new int[23040];int left=160,top=144,right=-1,bottom=-1;
        for(int y=comparison.top;y<comparison.bottom;y++)for(int x=comparison.left;x<comparison.right;x++){
            if(viewport.getPixel(x,y)==expected.getPixel(x,y))matches++;
            else{difference[y*160+x]=Color.MAGENTA;left=Math.min(left,x);top=Math.min(top,y);right=Math.max(right,x);bottom=Math.max(bottom,y);}
        }
        png(viewport,name+"-viewport.png");checks++;
        String comparisonName=name+"-comparison.json";
        org.json.JSONObject comparisonReport=new org.json.JSONObject().put("stem",stem).put("fallback",fallback).put("scope",scope).put("bounds",new org.json.JSONArray(new int[]{comparison.left,comparison.top,comparison.right,comparison.bottom})).put("matchedPixels",matches).put("comparedPixels",total).put("fxType",fxType);
        Files.write(Paths.get(ROOT,comparisonName),comparisonReport.toString(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));artifacts.add(comparisonName);writeManifest();
        if(matches!=total){
            png(Bitmap.createBitmap(difference,160,144,Bitmap.Config.ARGB_8888),name+"-difference.png");png(expected,name+"-expected.png");
            failure("pixels "+name,new AssertionError("Cartridge pixel mismatch: "+stem+" fallback="+fallback+" "+matches+"/"+total+" scope="+scope+" bounds="+left+","+top+".."+right+","+bottom));
        }else expected.recycle();
        if(fallback){
            DragonWarriorIIITrackingView view=new DragonWarriorIIITrackingView(context);view.setHudEmbedded(true);
            DragonWarriorIIIAtlas.Chest target=null;RectF selectableBounds=map.bounds(state.x,state.y);for(DragonWarriorIIIAtlas.Chest candidate:map.chests)if(selectableBounds.contains(candidate.x,candidate.y)){target=candidate;break;}
            for(int[] size:new int[][]{{1920,1080},{1240,1080}}){
                view.showPickups=true;view.selectedTreasure="";view.layout(0,0,size[0],size[1]);view.apply(new DragonWarriorIIITrackingView.Update(state,map,drawings));check(view.hasDetectedGame(),"Native field detected");
                Bitmap image=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));png(image,stem.replace('/','-')+"-"+size[0]+".png");check(view.scale()>0,"View uses current screen dimensions");
                if(target!=null){float tx=view.panX+target.x*view.scale(),ty=view.panY+target.y*view.scale();view.select(tx,ty,false);check(view.selectedTreasure.startsWith(target.label),"Treasure hit target follows current scale");view.showPickups=false;view.selectedTreasure="";view.select(tx,ty,false);check(view.selectedTreasure.isEmpty(),"Hidden pickups have no tap target");}
            }
        }
        System.out.println((matches==total?"PASS ":"FAIL ")+stem+" map="+map.key+" fallback="+fallback+" pixels="+matches+"/"+total+" scope="+scope+" renderMs="+renderMs+" rawActors="+state.rawActors.size()+" fullActors="+actors.size()+" playerParts="+playerParts);
    }
    static DragonWarriorIIIAtlas.Chest chest(DragonWarriorIIIAtlas.MapImage map,int type,int id){for(DragonWarriorIIIAtlas.Chest chest:map.chests)if(chest.id==id&&chest.type==type)return chest;return null;}
    static void treasureTransition(DragonWarriorIIIAtlas atlas,org.json.JSONObject fixture)throws Exception{
        String beforeStem=fixture.getString("before"),afterStem=fixture.getString("after"),key=fixture.getString("mapKey"),label=fixture.getString("label");int id=fixture.getInt("id"),type=fixture.getInt("type");
        DragonWarriorIIIState.Snapshot before=state(beforeStem,true),after=state(afterStem,true);
        check(before!=null&&after!=null&&before.field&&after.field&&before.mapKey().equals(key)&&after.mapKey().equals(key),"Natural container snapshots accepted");
        check(before.treasureStatus(type,id)==0&&after.treasureStatus(type,id)==1,"Natural global collection flag changes 0 to 1");
        DragonWarriorIIIAtlas.MapImage original=atlas.map(before);DragonWarriorIIIAtlas.Chest uncollected=chest(original,type,id);
        check(uncollected!=null&&!uncollected.collected&&label.equals(uncollected.label.replace(" ","")),"Native reward label and uncollected status");long oldChecksum=checksum(original.image);byte[] oldMask=original.mask.clone();
        DragonWarriorIIIAtlas.MapImage opened=atlas.map(after);DragonWarriorIIIAtlas.Chest collected=chest(opened,type,id);
        check(collected!=null&&collected.collected&&label.equals(collected.label.replace(" ","")),"Collected native container retains reward label");
        check(!uncollected.collected&&before.treasureStatus(type,id)==0,"Previous snapshot and treasure object stay unchanged");
        check(checksum(original.image)==oldChecksum&&Arrays.equals(oldMask,original.mask),"Previous original map and priority mask remain immutable");
        check(atlas.map(after)==opened,"Stable collected state reuses map");
        for(DragonWarriorIIIAtlas.Chest candidate:opened.chests)check(candidate.pulse()==(candidate.type==0x0c),"Only visually proven true chests can pulse");
        System.out.println("PASS natural container "+type+":"+id+" map="+key+" label="+label+" flag0->1 and immutable old map");
    }
    static void dreamVisual()throws Exception{
        final String stem="motion/00-none-2";final DragonWarriorIIIState.Snapshot state=state(stem,true);final DragonWarriorIIIAtlas atlas=new DragonWarriorIIIAtlas(context);final DragonWarriorIIIAtlas.MapImage map=atlas.map(state);
        check(map!=null&&state.field&&!state.world,"Original Dream field available for visual bounds audit");
        check(map.width==256&&map.height==256,"Native padded storage remains intact for scene-bound clipping");
        final RectF nativeBounds=map.bounds(state.x,state.y);check(nativeBounds.equals(new RectF(0,0,160,144)),"Proven native Dream scene is exactly 160x144");
        final List<DragonWarriorIIICompositor.Drawing> drawings=DragonWarriorIIICompositor.compose(atlas,map,state);
        Bitmap original=BitmapFactory.decodeFile(ROOT+"/"+stem+".png");check(original!=null,"Original Dream screenshot available");final int[] source=new int[23040];original.getPixels(source,0,160,0,0,160,144);original.recycle();
        for(final int width:new int[]{1920,1240})audit("Dream visual bounds "+width,()->{
            DragonWarriorIIITrackingView view=new DragonWarriorIIITrackingView(context);view.setHudEmbedded(true);view.showPickups=false;view.layout(0,0,width,1080);view.apply(new DragonWarriorIIITrackingView.Update(state,map,drawings));
            check(view.current.bounds.equals(new RectF(0,0,160,144)),"Tracking Update caches exact native Dream bounds");
            float scale=view.scale(),left=view.panX,top=view.panY,right=left+160*scale,bottom=top+144*scale;
            check(Math.abs(scale-7.5f)<.0001f&&Math.abs(left-(width-1200)/2f)<.01f&&Math.abs(top)<.01f,"Dream fills height and centers its native aspect ratio on each display");
            Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));int[] screen=new int[width*1080];image.getPixels(screen,0,width,0,0,width,1080);png(image,"dream-native-"+width+".png");
            int marginPixels=0,marginMismatch=0;for(int y=0;y<1080;y++)for(int x=0;x<width;x++)if(x+.5f<left||x+.5f>=right||y+.5f<top||y+.5f>=bottom){marginPixels++;if(screen[y*width+x]!=Color.rgb(2,7,17))marginMismatch++;}
            check(marginPixels>0&&marginMismatch==0,"Every Dream letterbox pixel stays theme background, without cyan storage or stray actors");
            int matched=0;for(int y=0;y<144;y++)for(int x=0;x<160;x++){int sx=(int)Math.floor(left+(x+.5f)*scale),sy=(int)Math.floor(top+(y+.5f)*scale);if(screen[sy*width+sx]==source[y*160+x])matched++;}
            check(matched==23040,"All original Dream pixel centers survive fit and clipping without cropping or filtering");
            int glyphPixels=0,glyphMatched=0;for(DragonWarriorIIICompositor.Drawing drawing:drawings)for(int y=0;y<drawing.image.getHeight();y++)for(int x=0;x<drawing.image.getWidth();x++){
                int pixel=drawing.image.getPixel(x,y),wx=drawing.x+x,wy=drawing.y+y;if((pixel>>>24)==0||!nativeBounds.contains(wx+.5f,wy+.5f))continue;glyphPixels++;
                int sx=(int)Math.floor(left+(wx+.5f)*scale),sy=(int)Math.floor(top+(wy+.5f)*scale);if(screen[sy*width+sx]==pixel)glyphMatched++;
            }
            check(glyphPixels>0&&glyphMatched==glyphPixels,"Every opaque native character glyph pixel remains visible inside the intended Dream scene");
            // Explicit synthetic sentinels prove clipping also covers actors, not only BG.
            Bitmap ghost=Bitmap.createBitmap(8,16,Bitmap.Config.ARGB_8888);ghost.eraseColor(Color.MAGENTA);ArrayList<DragonWarriorIIICompositor.Drawing> injected=new ArrayList<>(drawings);injected.add(new DragonWarriorIIICompositor.Drawing(ghost,-8,32));injected.add(new DragonWarriorIIICompositor.Drawing(ghost,160,32));
            view.apply(new DragonWarriorIIITrackingView.Update(state,map,injected));Bitmap clipped=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(clipped));int[] result=new int[screen.length];clipped.getPixels(result,0,width,0,0,width,1080);png(clipped,"dream-clip-synthetic-"+width+".png");ghost.recycle();
            check(Arrays.equals(screen,result),"Entire View remains unchanged by explicit off-scene actor sentinels on both letterbox sides");
            org.json.JSONObject report=new org.json.JSONObject().put("width",width).put("height",1080).put("nativeBounds",new org.json.JSONArray(new int[]{0,0,160,144})).put("scale",scale).put("panX",left).put("panY",top).put("checkedLetterboxPixels",marginPixels).put("badLetterboxPixels",marginMismatch).put("sourcePixelCentersMatched",matched).put("sourceGlyphPixels",glyphPixels).put("matchedGlyphPixels",glyphMatched).put("syntheticSentinelScope","Two magenta glyphs wholly outside native bounds, used only to verify actor clipping; original Dream pixels checked independently");
            String name="dream-layout-"+width+".json";Files.write(Paths.get(ROOT,name),report.toString(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));artifacts.add(name);writeManifest();System.out.println("PASS Dream scene "+width+"x1080 native160x144 marginPixels="+marginPixels+" glyphPixels="+glyphPixels+" sourcePixels="+matched+"/23040; synthetic offscene actors clipped");
        });
    }
    static void waiting()throws Exception{
        DragonWarriorIIITrackingView view=new DragonWarriorIIITrackingView(context);view.setHudEmbedded(true);check(view.waitingArt.hasArtwork(),"Candidate waiting artwork loaded");
        Bitmap original;try(InputStream input=context.getAssets().open("shared/dragon_warrior_iii/waiting.png")){original=BitmapFactory.decodeStream(input);}check(original!=null,"Native candidate waiting image available");
        Method fit=Class.forName("com.chimeragaming.pixelnavigator.ui.GameWaitingArt").getDeclaredMethod("fitBounds",int.class,int.class,int.class,int.class,float.class,boolean.class,int.class);fit.setAccessible(true);
        for(int[] size:new int[][]{{1920,1080},{1240,1080}}){
            view.layout(0,0,size[0],size[1]);Bitmap image=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));check(!view.hasDetectedGame(),"Waiting artwork appears before gameplay detection");
            int colored=0;for(int y=0;y<size[1];y+=16)for(int x=0;x<size[0];x+=16)if(image.getPixel(x,y)!=Color.BLACK)colored++;
            check(colored>32&&image.getPixel(0,0)==Color.BLACK&&image.getPixel(size[0]-1,size[1]-1)==Color.BLACK,"Visible waiting art with matching black margins");png(image,"waiting-"+size[0]+".png");
            for(boolean top:new boolean[]{true,false}){float[] bounds=(float[])fit.invoke(null,size[0],size[1],original.getWidth(),original.getHeight(),context.getResources().getDisplayMetrics().density,top,0);
                check(bounds[0]>=0&&bounds[1]>=0&&bounds[2]<=size[0]&&bounds[3]<=size[1]&&bounds[2]>bounds[0]&&bounds[3]>bounds[1],"Waiting art fits both display modes");
                float ratio=(bounds[2]-bounds[0])/(bounds[3]-bounds[1]);check(Math.abs(ratio-original.getWidth()/(float)original.getHeight())<.001f,"Waiting image aspect ratio preserved");}
        }original.recycle();
    }
    static void coldAnimation(org.json.JSONObject fixture)throws Exception{
        String cold=fixture.getString("cold"),warm=fixture.getString("warmup"),immediate=fixture.getString("static");
        audit("cold native pixels",()->render(cold,new DragonWarriorIIIAtlas(context),false));
        DragonWarriorIIIAtlas coldAtlas=new DragonWarriorIIIAtlas(context);DragonWarriorIIIState.Snapshot uncertain=state(cold,true);
        audit("cold phase0 defers",()->check(uncertain.field&&coldAtlas.map(uncertain)==null,"Cold ambiguous phase0 waits instead of inventing animated VRAM1"));
        audit("cold chronological warmup",()->check(coldAtlas.map(state(warm,true))!=null,"Prior native nonzero phase is independently known"));
        audit("cold warmed fallback pixels",()->render(cold,coldAtlas,true));
        audit("static field immediate",()->check(new DragonWarriorIIIAtlas(context).map(state(immediate,true))!=null,"Unanimated native field remains immediate on cold launch"));
    }
    /** Fixture transport only; production State, Atlas, Compositor and poll() are unchanged. */
    public static final class FixtureClient {
        DragonWarriorIIIState.Snapshot snapshot;final byte[] header;boolean disconnected,moving;int batches,cameraAdvance;
        FixtureClient(byte[] header){this.header=header;}
        byte[] range(long address,int count){
            if(address==0x100&&count==80)return header.clone();
            if(address>=0xc000&&address+count<=0xd000)return Arrays.copyOfRange(snapshot.ram,(int)address-0xc000,(int)address-0xc000+count);
            if(address>=0xd000&&address+count<=0xe000)return Arrays.copyOfRange(snapshot.wramBanks[1],(int)address-0xd000,(int)address-0xd000+count);
            if(address>=0x10000&&address+count<=0x16000){byte[] expanded=new byte[24576];for(int n=2;n<8;n++)System.arraycopy(snapshot.wramBanks[n],0,expanded,(n-2)*4096,4096);return Arrays.copyOfRange(expanded,(int)address-0x10000,(int)address-0x10000+count);}
            if(address>=0xff00&&address+count<=0x10000){byte[] high=snapshot.high.clone();if(moving){int camera=((high[0xb8]&255)|((high[0xb9]&255)<<8))+cameraAdvance;high[0xb8]=(byte)camera;high[0xb9]=(byte)(camera>>8);}return Arrays.copyOfRange(high,(int)address-0xff00,(int)address-0xff00+count);}
            if(address>=0xfe00&&address+count<=0xfea0)return Arrays.copyOfRange(snapshot.oam,(int)address-0xfe00,(int)address-0xfe00+count);
            if(address>=0x8000&&address+count<=0xa000)return Arrays.copyOfRange(snapshot.vram0,(int)address-0x8000,(int)address-0x8000+count);
            return null;
        }
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception{
            batches++;if(moving&&(batches&1)==0)cameraAdvance++;
            Map<Long,byte[]> out=new LinkedHashMap<>();if(disconnected)return out;for(Object request:requests){long address=((Number)call(request,"getFirst",new Class[0])).longValue();int count=((Number)call(request,"getSecond",new Class[0])).intValue();byte[] value=range(address,count);if(value!=null)out.put(address,value);}return out;
        }
        public void close(){}
    }
    /** A fixture parent marks the real final View visible; its own queued posts are drained. */
    static void fixtureVisible(DragonWarriorIIITrackingView view)throws Exception{
        Field parent=View.class.getDeclaredField("mParent");parent.setAccessible(true);
        Object fixture=java.lang.reflect.Proxy.newProxyInstance(ViewParent.class.getClassLoader(),new Class[]{ViewParent.class},(proxy,method,args)->{
            Class<?> result=method.getReturnType();if(result==boolean.class)return false;if(result==int.class)return 0;if(result==long.class)return 0L;if(result==float.class)return 0f;return null;
        });parent.set(view,fixture);check(view.isShown(),"Fixture parent exposes the actual final View to its production poll visibility gate");
    }
    static void drainFixturePosts(View view)throws Exception{
        Method get=View.class.getDeclaredMethod("getRunQueue");get.setAccessible(true);Object queue=get.invoke(view);Class<?> type=queue.getClass();
        Method size=type.getDeclaredMethod("size"),runnable=type.getDeclaredMethod("getRunnable",int.class),remove=type.getDeclaredMethod("removeCallbacks",Runnable.class);size.setAccessible(true);runnable.setAccessible(true);remove.setAccessible(true);
        for(int count=0;((Number)size.invoke(queue)).intValue()>0;count++){if(count>100)throw new AssertionError("Fixture UI queue did not settle");Runnable action=(Runnable)runnable.invoke(queue,0);remove.invoke(queue,action);action.run();}
    }
    static long viewChecksum(DragonWarriorIIITrackingView view,int width){
        Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);try{view.draw(new Canvas(rendered));return checksum(rendered);}finally{rendered.recycle();}
    }
    static void heldFrame(DragonWarriorIIITrackingView view,int width,DragonWarriorIIITrackingView.Update previous,long pixels,String stage){
        check(view.current==previous&&view.hasDetectedGame(),stage+": retain the same displayed map and detected state");
        check(viewChecksum(view,width)==pixels,stage+": displayed map pixels remain unchanged without splash");
    }
    static void sceneTransition(org.json.JSONObject fixture)throws Exception{
        DragonWarriorIIIState.Snapshot forest=state(fixture.getString("forest"),true),scene=state(fixture.getString("scene"),true),field=state(fixture.getString("field"),true),fade=state(fixture.getString("fade"),true),transition=state(fixture.getString("transition"),true),unready=state(fixture.getString("unready"),true);
        check(forest.field&&scene.scene&&field.field&&!field.scene,"Original forest, specialized waterfall, then ordinary cave fixture progression");
        check(fade.transitioning&&(fade.high[0x40]&128)==0&&transition.transitioning&&(transition.ram[0x299]&255)==1,"Original native LCD-off fade and cave reload are incomplete maps");
        for(int width:new int[]{1920,1240}){
            DragonWarriorIIIAtlas atlas=new DragonWarriorIIIAtlas(context);FixtureClient transport=new FixtureClient(atlas.header);
            DragonWarriorIIITrackingView.Session session=new DragonWarriorIIITrackingView.Session();session.client=transport;session.atlas=atlas;session.reader=new DragonWarriorIIIState(transport,atlas.header);
            DragonWarriorIIITrackingView view=new DragonWarriorIIITrackingView(context);view.setHudEmbedded(true);view.showPickups=false;view.layout(0,0,width,1080);fixtureVisible(view);view.active=session;
            try{
                check(view.current==null&&!view.hasDetectedGame()&&view.waitingArt.hasArtwork(),"Splash exists only before the first ready map");long splash=viewChecksum(view,width);
                transport.snapshot=fade;view.poll(session);drainFixturePosts(view);check(view.current==null&&!view.hasDetectedGame()&&viewChecksum(view,width)==splash,"Initial incomplete map preserves the original splash");
                transport.snapshot=forest;view.poll(session);drainFixturePosts(view);check(view.current!=null&&view.current.state.field&&view.current.map.key.equals(forest.mapKey()),"Production poll initially displays original forest");
                DragonWarriorIIITrackingView.Update forestFrame=view.current;long forestPixels=viewChecksum(view,width);check(forestPixels!=splash,"First ready forest replaces the initial splash");
                transport.snapshot=fade;view.poll(session);drainFixturePosts(view);heldFrame(view,width,forestFrame,forestPixels,"Forest to waterfall native fade");
                transport.snapshot=scene;view.poll(session);drainFixturePosts(view);check(view.current!=null&&view.current!=forestFrame&&view.current.state.scene&&view.current.map.key.equals(scene.sceneKey())&&view.hasDetectedGame(),"Production poll replaces retained forest immediately with original waterfall scene when ready");
                check(view.current.bounds.equals(new RectF(0,0,160,144)),"Waterfall uses its own native viewport bounds");
                Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(rendered));Bitmap original=BitmapFactory.decodeFile(ROOT+"/"+fixture.getString("scene")+".png");
                int matches=0;float scale=view.scale();for(int y=0;y<144;y++)for(int x=0;x<160;x++)if(rendered.getPixel((int)Math.floor(view.panX+(x+.5f)*scale),(int)Math.floor(view.panY+(y+.5f)*scale))==original.getPixel(x,y))matches++;
                check(matches==23040,"Every original waterfall pixel survives live poll replacement on each display");original.recycle();png(rendered,"waterfall-poll-"+width+".png");
                DragonWarriorIIITrackingView.Update waterfallFrame=view.current;long waterfallPixels=viewChecksum(view,width);
                transport.snapshot=transition;view.poll(session);drainFixturePosts(view);heldFrame(view,width,waterfallFrame,waterfallPixels,"Waterfall to cave native reload");
                check(unready.field&&atlas.map(unready)==null,"Cold native animated map is not ready with unavailable VRAM1");
                transport.snapshot=unready;view.poll(session);drainFixturePosts(view);heldFrame(view,width,waterfallFrame,waterfallPixels,"New map still waiting for a proven native graphics phase");
                transport.disconnected=true;view.poll(session);drainFixturePosts(view);check(session.reader.status.equals("Connection interrupted"),"Fixture-only transport interruption reaches the production error route");heldFrame(view,width,waterfallFrame,waterfallPixels,"Temporary memory transport interruption");transport.disconnected=false;
                transport.snapshot=field;view.poll(session);drainFixturePosts(view);check(view.current!=null&&view.current!=waterfallFrame&&view.current.state.field&&!view.current.state.scene&&view.current.map.key.equals(field.mapKey()),"Same production poll session swaps to the ordinary cave when it is ready");
                check(viewChecksum(view,width)!=waterfallPixels&&view.hasDetectedGame(),"Loaded cave replaces retained waterfall pixels without another splash");
            }finally{view.active=null;session.close();}
        }
    }
    static void continuousMotion(org.json.JSONObject fixture)throws Exception{
        DragonWarriorIIIAtlas atlas=new DragonWarriorIIIAtlas(context);FixtureClient transport=new FixtureClient(atlas.header);transport.snapshot=state(fixture.getString("field"),true);transport.moving=true;
        DragonWarriorIIIState reader=new DragonWarriorIIIState(transport,atlas.header);int start=transport.snapshot.cameraX,accepted=0;
        // Adversarial fixture transport advances camera one pixel between each real
        // data/identity batch. This tests acceptance, not synthetic raster accuracy.
        for(int sample=0;sample<24;sample++){
            DragonWarriorIIIState.Snapshot state=reader.readNative();check(state!=null&&state.field&&reader.status.equals("Live"),"Continuous camera motion stays accepted without releasing movement");
            check(state.cameraX==start+sample&&state.mapKey().equals(transport.snapshot.mapKey()),"Each accepted moving read retains its own first-batch camera and stable native map");accepted++;
        }
        check(accepted==24&&transport.cameraAdvance==24,"All 24 deliberately moving two-batch reads remain live");
        System.out.println("PASS fixture-only continuous camera advancement: 24/24 accepted, first-batch native positions preserved");
    }
    static int expectedObjectColor(byte[] palette,int bank,int value){
        if(value==0)return 0;int at=64+bank*8+value*2,n=(palette[at]&255)|((palette[at+1]&255)<<8);return Color.rgb((n&31)<<3,((n>>5)&31)<<3,((n>>10)&31)<<3);
    }
    static void offscreenActors(org.json.JSONObject fixture)throws Exception{
        String stem=fixture.getString("stem");DragonWarriorIIIState.Snapshot state=state(stem,true);check(state!=null&&state.field&&!state.world&&!state.scene&&state.vram1.length==0,"Original room actor fixture accepts the actual unavailable-VRAM1 path");
        check(state.mapKey().equals(fixture.getString("mapKey")),"Original room header identity");byte[] originalOam=state.oam.clone(),originalBank5=state.wramBanks[5].clone(),originalVram=state.vram0.clone();
        DragonWarriorIIIAtlas atlas=new DragonWarriorIIIAtlas(context);
        if(fixture.has("warmup")){
            // Check cold-map deferral in a separate instance. Only the
            // chronologically prior, forced-empty native frame warms this Atlas.
            check((state.ram[0xd7c]&255)==0&&new DragonWarriorIIIAtlas(context).map(state)==null,"Unobserved native animation phase0 correctly defers a cold background");
            DragonWarriorIIIState.Snapshot warm=state(fixture.getString("warmup"),true);
            int elapsed=(DragonWarriorIIIState.word(state.ram,0x2ad)-DragonWarriorIIIState.word(warm.ram,0x2ad))&65535;
            check(warm.vram1.length==0&&warm.field&&warm.mapKey().equals(state.mapKey())&&warm.mapGroup==state.mapGroup&&warm.mapVariant==state.mapVariant&&warm.ram[0xd7b]==state.ram[0xd7b]&&(warm.ram[0xd7c]&255)==7&&elapsed==2,"Genuine prior phase7 frame precedes the byte-identically replayed target by two native frames");
            check(atlas.map(warm)!=null,"Original prior native animation phase is independently available without VRAM1");
        }
        if(fixture.has("externalCapture"))check(Arrays.equals(atlas.header,Files.readAllBytes(Paths.get(ROOT,"user-kingroom/header.bin"))),"Actual user capture cartridge header matches the original ROM actor tables");
        List<DragonWarriorIIIState.Actor> actors=atlas.actors(state);check(actors.size()>=state.rawActors.size(),"Native offscreen augmentation retains every actual hardware piece");
        for(int n=0;n<state.rawActors.size();n++){
            DragonWarriorIIIState.Actor original=state.rawActors.get(n),actual=actors.get(n);
            check(actual.index==original.index&&actual.rawY==original.rawY&&actual.rawX==original.rawX&&actual.tile==original.tile&&actual.flags==original.flags&&actual.height==original.height&&actual.screenX==original.screenX&&actual.screenY==original.screenY&&actual.worldX==original.worldX&&actual.worldY==original.worldY,"Original OAM order, coordinates, tiles and attributes remain exact");
        }
        org.json.JSONObject tables=new org.json.JSONObject(new String(atlas.bytes("maps/catalog.json"),"UTF-8")).getJSONObject("actorTables");byte[] graphics=atlas.bytes(tables.getString("graphics")),attributes=atlas.bytes(tables.getString("attributes"));
        check(graphics.length==131072&&attributes.length==256,"Independent original ROM actor tables available for pose verification");
        org.json.JSONArray expected=fixture.getJSONArray("actors"),verified=new org.json.JSONArray();int verifiedPixels=0;
        for(int n=0;n<expected.length();n++){
            org.json.JSONObject row=expected.getJSONObject(n);int index=row.getInt("record"),at=0x200+index*32,x=row.getInt("x"),y=row.getInt("y"),glyph=row.getInt("glyph"),direction=row.getInt("direction"),pose=row.getInt("pose");byte[] bank=state.wramBanks[5];
            check(index<(bank[0x632]&255)&&DragonWarriorIIIState.word(bank,at+2)==x&&DragonWarriorIIIState.word(bank,at)==y&&(bank[at+4]&255)==glyph&&(bank[at+7]&3)==direction&&(bank[at+6]&255)==pose,"Original native NPC position, graphic, direction and pose match the independently identified record");
            if(row.optBoolean("evicted",false))check((bank[at+15]&128)==0,"Actual native NPC graphics slot was evicted");
            boolean offscreen=x+16<=state.cameraX||x>=state.cameraX+160||y+16<=state.cameraY||y>=state.cameraY+144;
            if(row.optBoolean("offscreen",false))check(offscreen,"Native NPC is outside the captured game viewport");
            int flags=(attributes[glyph]&255)|8;
            for(int part=0;part<2;part++){
                DragonWarriorIIIState.Actor found=null;for(DragonWarriorIIIState.Actor actor:actors)if(actor.nativeActor&&!actor.player&&actor.height==16&&actor.worldX==x+part*8&&actor.worldY==y&&actor.flags==flags){found=actor;break;}
                check(found!=null,"Original native NPC remains present at its own full-map position");if(offscreen)check(found.index>=40,"Offscreen NPC is an added engine-data part, never substituted raw OAM");
                DragonWarriorIIIAtlas.Frame frame=atlas.actor(state,found);check(frame!=null&&frame.x==x+part*8&&frame.y==y&&frame.image.getWidth()==8&&frame.image.getHeight()==16,"Original NPC part retains exact world geometry");
                int source=glyph*512+direction*128+pose*64+part*32,matches=0;
                for(int yy=0;yy<16;yy++)for(int xx=0;xx<8;xx++){
                    int sy=(flags&64)!=0?15-yy:yy,sx=(flags&32)!=0?7-xx:xx,offset=source+(sy/8)*16+(sy&7)*2,shift=7-sx,value=((graphics[offset]>>shift)&1)|(((graphics[offset+1]>>shift)&1)<<1);
                    if(frame.image.getPixel(xx,yy)==expectedObjectColor(state.palette,flags&7,value))matches++;
                }
                check(matches==128,"Every offscreen/visible NPC glyph pixel matches its original ROM direction and pose, independently of a VRAM slot");verifiedPixels+=matches;
            }
            verified.put(new org.json.JSONObject().put("record",index).put("x",x).put("y",y).put("glyph",glyph).put("direction",direction).put("pose",pose).put("allocation",bank[at+15]&255).put("offscreen",offscreen));
        }
        check(Arrays.equals(originalOam,state.oam)&&Arrays.equals(originalBank5,state.wramBanks[5])&&Arrays.equals(originalVram,state.vram0),"NPC projection does not alter native OAM, NPC records or original VRAM");
        DragonWarriorIIIAtlas.MapImage map=atlas.map(state);check(map!=null,"Original room map is available");List<DragonWarriorIIICompositor.Drawing> drawings=DragonWarriorIIICompositor.compose(atlas,map,state);
        String name=stem.replace('/','-');
        Bitmap fullProjection=Bitmap.createBitmap(map.width,map.height,Bitmap.Config.ARGB_8888);Canvas fullCanvas=new Canvas(fullProjection);fullCanvas.drawBitmap(map.image,0,0,null);for(DragonWarriorIIICompositor.Drawing drawing:drawings)fullCanvas.drawBitmap(drawing.image,drawing.x,drawing.y,null);
        String fullName=name+"-source-derived-full-map.png";png(fullProjection,fullName);
        for(int width:new int[]{1920,1240}){
            DragonWarriorIIITrackingView view=new DragonWarriorIIITrackingView(context);view.setHudEmbedded(true);view.showPickups=false;view.layout(0,0,width,1080);view.apply(new DragonWarriorIIITrackingView.Update(state,map,drawings));view.overview=true;view.following=true;view.zoom=1;view.center();
            Bitmap overview=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);view.draw(new Canvas(overview));png(overview,name+"-offscreen-overview-"+width+".png");
        }
        org.json.JSONObject report=new org.json.JSONObject().put("stem",stem).put("scope","Native engine position/direction/pose plus original ROM glyph verification; offscreen parts were not observed in a game screenshot and no offscreen screenshot equivalence is claimed").put("originalGlyphPixelsVerified",verifiedPixels).put("rawHardwarePiecesPreserved",state.rawActors.size()).put("sourceDerivedFullMap",fullName).put("fullMapWidth",map.width).put("fullMapHeight",map.height).put("warmup",fixture.optString("warmup","")).put("actors",verified);
        String reportName=name+"-offscreen-report.json";Files.write(Paths.get(ROOT,reportName),report.toString(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));artifacts.add(reportName);writeManifest();System.out.println("PASS original NPC pose/position "+stem+" sourcePixels="+verifiedPixels+" rawPreserved="+state.rawActors.size());
    }
    static void live(DragonWarriorIIIAtlas atlas)throws Exception{
        Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();DragonWarriorIIIState reader=new DragonWarriorIIIState(client,atlas.header);long[] elapsed=new long[24];int good=0;
        try{for(int i=0;i<elapsed.length;i++){long began=System.nanoTime();DragonWarriorIIIState.Snapshot state=reader.readNative();elapsed[i]=(System.nanoTime()-began)/1000000;System.out.println("live "+reader.status+" "+elapsed[i]+"ms"+(state==null?"":" map="+state.mapKey()+" field="+state.field+" scene="+state.scene+" phase="+state.scenePhase));if(state!=null)good++;}}finally{call(client,"close",new Class[0]);}
        check(good>=20,"Live reader recognized Dragon Warrior III: "+reader.status);Arrays.sort(elapsed);System.out.println("PASS live reader "+good+"/24 median "+elapsed[12]+"ms p95 "+elapsed[22]+"ms");
    }
    static void run()throws Exception{
        Looper.prepare();writeFailures();GameAssetOpener.initialize(context);install();
        org.json.JSONObject cases=new org.json.JSONObject(new String(Files.readAllBytes(Paths.get(ROOT,"cases.json")),java.nio.charset.StandardCharsets.UTF_8));org.json.JSONArray frames=cases.getJSONArray("frames");check(frames.length()>=3,"At least three UI-free natural field frames");
        for(int i=0;i<frames.length();i++){
            final String stem=frames.getString(i);
            // Unrelated native branches stay independently cold; only coldAnimation warms.
            audit(stem+" native",()->render(stem,new DragonWarriorIIIAtlas(context),false));
            audit(stem+" fallback",()->render(stem,new DragonWarriorIIIAtlas(context),true));
        }
        org.json.JSONArray effects=cases.optJSONArray("effects");
        if(effects!=null)for(int i=0;i<effects.length();i++){
            org.json.JSONObject effect=effects.getJSONObject(i);final String stem=effect.getString("stem"),scope=effect.getString("scope");final int type=effect.getInt("fxType");org.json.JSONArray bounds=effect.getJSONArray("bounds");final Rect region=new Rect(bounds.getInt(0),bounds.getInt(1),bounds.getInt(2),bounds.getInt(3));
            audit(stem+" native FX",()->render(stem,new DragonWarriorIIIAtlas(context),false,region,scope,type));
            audit(stem+" fallback FX",()->render(stem,new DragonWarriorIIIAtlas(context),true,region,scope,type));
        }
        org.json.JSONArray scenes=cases.optJSONArray("scenes");
        if(scenes!=null)for(int i=0;i<scenes.length();i++){
            org.json.JSONObject scene=scenes.getJSONObject(i);final String stem=scene.getString("stem"),scope=scene.getString("scope");org.json.JSONArray bounds=scene.getJSONArray("bounds");final Rect region=new Rect(bounds.getInt(0),bounds.getInt(1),bounds.getInt(2),bounds.getInt(3));
            audit(stem+" native scene",()->render(stem,new DragonWarriorIIIAtlas(context),false,region,scope,0));
            audit(stem+" fallback scene",()->render(stem,new DragonWarriorIIIAtlas(context),true,region,scope,0));
        }
        org.json.JSONArray npcFixtures=cases.optJSONArray("offscreenActors");
        if(npcFixtures!=null)for(int i=0;i<npcFixtures.length();i++){final org.json.JSONObject fixture=npcFixtures.getJSONObject(i);audit(fixture.getString("stem")+" original NPC projection",()->offscreenActors(fixture));}
        audit("natural treasure transition",()->treasureTransition(new DragonWarriorIIIAtlas(context),cases.getJSONObject("treasure")));
        audit("cold animation setup",()->coldAnimation(cases.getJSONObject("coldAnimation")));
        audit("Dream native scene visual setup",()->dreamVisual());
        if(cases.has("sceneTransition")){
            audit("Production poll hold-last-map forest-waterfall-cave progression",()->sceneTransition(cases.getJSONObject("sceneTransition")));
            audit("Continuous camera motion acceptance",()->continuousMotion(cases.getJSONObject("sceneTransition")));
        }
        audit("waiting artwork both screen sizes",()->waiting());
        if(liveRequested)audit("live reader 24 samples",()->live(new DragonWarriorIIIAtlas(context)));
        auditFinished=true;writeFailures();
        if(!failures.isEmpty())throw new AssertionError(failures.size()+" failed checks after all "+phases+" audit phases; inspect audit-failures.json and difference images");
        System.out.println("PASS "+checks+" Android production checks across "+phases+" phases");
    }
    static boolean liveRequested;
    public static void main(String[] args)throws Exception{
        try{Looper.prepareMainLooper();context=context(args[0]);liveRequested=args.length>1&&args[1].equals("live");
        // app_process does not receive the ordinary ActivityThread font-map bind message.
        if(Typeface.DEFAULT==null){Method fonts=Typeface.class.getDeclaredMethod("loadPreinstalledSystemFontMap");fonts.setAccessible(true);fonts.invoke(null);}
        check(Typeface.DEFAULT!=null,"Android font map initialized before native bitmap work");
        URL.setURLStreamHandlerFactory(protocol->protocol.equals("https")?new URLStreamHandler(){
            protected URLConnection openConnection(URL url)throws IOException{
                if(offline)throw new IOException("Transport disabled");if(!url.getPath().endsWith("/dragon_warrior_iii_maps_usa.zip"))throw new IOException("Unexpected test URL");
                requests++;return new HttpURLConnection(url){public void connect(){}public void disconnect(){}public boolean usingProxy(){return false;}
                    public int getResponseCode(){return 200;}public int getContentLength(){return (int)new File(ROOT+"/pack.zip").length();}public long getContentLengthLong(){return getContentLength();}
                    public String getHeaderField(String name){return "Content-Length".equalsIgnoreCase(name)?String.valueOf(getContentLength()):null;}
                    public InputStream getInputStream()throws IOException{return new FileInputStream(ROOT+"/pack.zip");}};
            }
        }:null);
        new Thread(()->{try{run();System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}},"dw3-audit").start();Looper.loop();
        }catch(Throwable error){error.printStackTrace();System.exit(1);}
    }
}
