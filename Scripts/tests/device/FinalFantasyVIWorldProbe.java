package com.chimeragaming.pixelnavigator.games.finalfantasyvi;

import android.app.Application;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Looper;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.zip.ZipFile;
import org.json.JSONArray;
import org.json.JSONObject;

/** CPU-replay OAM plus synthetic pixel patterns. These are not captured world gameplay. */
public final class FinalFantasyVIWorldProbe {
    static String root="/data/local/tmp/pn-ff6-audit";
    static Context context;
    static int checks;
    static byte[] rom,cases;
    static FinalFantasyVIAtlas atlas;
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    static void half(byte[] data,int at,int value){data[at]=(byte)value;data[at+1]=(byte)(value>>>8);}
    static int half(byte[] data,int at){return (data[at]&255)|((data[at+1]&255)<<8);}
    static byte[] read(InputStream input)throws Exception{ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[16384];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();}
    static Context context(String apk)throws Exception{
        Class<?> activity=Class.forName("android.app.ActivityThread");Constructor<?> ctor=activity.getDeclaredConstructor();ctor.setAccessible(true);Object thread=ctor.newInstance();
        Context base=((Context)activity.getMethod("getSystemContext").invoke(thread)).createPackageContext("com.chimeragaming.pixelnavigator",3);
        Field op=base.getClass().getDeclaredField("mOpPackageName");op.setAccessible(true);op.set(base,"com.android.shell");
        Application application=new Application();Method attach=Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,base);
        Field initial=activity.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(thread,application);
        Field current=activity.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,thread);
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();
        check(((Number)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,apk)).intValue()!=0,"Candidate asset path available");
        String session="cpu-world-"+Long.toHexString(System.nanoTime());
        return new ContextWrapper(base){
            public AssetManager getAssets(){return assets;}
            public Context getApplicationContext(){return this;}
            File dir(String name){File file=new File(new File(root,session),name);if(!file.isDirectory()&&!file.mkdirs())throw new IllegalStateException("Cannot create private fixture directory");return file;}
            public File getFilesDir(){return dir("files");}
            public File getCacheDir(){return dir("cache");}
            public File getExternalFilesDir(String name){return dir("external");}
        };
    }
    static int paletteWord(int bank,int value){
        if(bank==4)return value==1?7|(11<<5)|(31<<10):22|(5<<5)|(9<<10);
        return value==1?31|(1<<5)|(3<<10):2|(30<<5)|(12<<10);
    }
    static int expand(int r,int g,int b){return 0xff000000|(((r<<3)|(r>>>2))<<16)|(((g<<3)|(g>>>2))<<8)|(b<<3)|(b>>>2);}
    static int color(int bank,int value){int word=paletteWord(bank,value);return expand(word&31,(word>>>5)&31,(word>>>10)&31);}
    static int pixelIndex(int part,int x,int y){return (x+y+part)%3==0?0:x<4?1:2;}
    static byte[] patternVram(){
        byte[] bytes=new byte[0x18000];
        for(int part=0;part<6;part++)for(int y=0;y<8;y++)for(int x=0;x<8;x++)bytes[0x10000+(0x1e0+part)*32+y*4+x/2]|=(byte)(pixelIndex(part,x,y)<<((x&1)*4));
        return bytes;
    }
    static byte[] patternPalette(){byte[] bytes=new byte[1024];for(int bank:new int[]{0,4})for(int index=1;index<=2;index++)half(bytes,512+(bank*16+index)*2,paletteWord(bank,index));return bytes;}
    static FinalFantasyVIState.Snapshot state(int start,int world,int mode,int xFixed,int yFixed,boolean blend)throws Exception{
        byte[] ram=new byte[0x40000],iwram=new byte[0x8000],oam=new byte[1024],io=new byte[0x60];
        half(ram,0x1f64,world);half(ram,0x82,world);half(ram,0xdf,xFixed);half(ram,0xe1,yFixed);
        if(mode!=2){for(int b=0;b<3;b++){ram[0x33+b]=(byte)(xFixed>>>(b*8));ram[0x37+b]=(byte)(yFixed>>>(b*8));}}
        boolean europe=rom[0xaf]=='P';iwram[europe?0x27e8:0x27d4]=(byte)mode;iwram[europe?0x27ec:0x27d8]=0;
        iwram[0x7100]=15;iwram[0x7101]=3;iwram[0x7105]=7;half(io,0,0x1f00);half(io,0x50,blend?0x0400:0);half(io,0x52,0x0808);
        for(int index=0;index<128;index++)half(oam,index*8,0x200);
        if(start>=0){System.arraycopy(cases,start,ram,0xb5d0,8);System.arraycopy(cases,start+12,oam,20*8,48);ram[0xe7]=(byte)((cases[start+8]!=0?32:0)|(cases[start+9]!=0?16:0));}
        return FinalFantasyVIState.decodeCaptured(rom,ram,iwram,patternVram(),patternPalette(),oam,io);
    }
    static int firstCase(int script,boolean hidden){for(int at=0;at<cases.length;at+=60)if(half(cases,at)==script&&(cases[at+8]!=0)==hidden)return at;throw new AssertionError("Missing native replay pose");}
    static List<FinalFantasyVITrackingView.ActorFrame> frames(FinalFantasyVIState.Snapshot state)throws Exception{
        List<FinalFantasyVIState.Actor> owned=FinalFantasyVIWorldGraphics.actors(state);ArrayList<FinalFantasyVITrackingView.ActorFrame> result=new ArrayList<>();
        for(FinalFantasyVIState.Actor actor:owned){FinalFantasyVIAtlas.Frame frame=atlas.actor(state,actor);check(frame!=null,"Production decoder accepts owned current avatar");result.add(new FinalFantasyVITrackingView.ActorFrame((int)actor.worldX,(int)actor.worldY,frame,actor.drawBucket,actor.index));}
        return result;
    }
    static void originalOamPixels()throws Exception{
        int visible=0,hidden=0;
        for(int at=0;at<cases.length;at+=60){
            FinalFantasyVIState.Snapshot state=state(at,0,2,0x1234,0x5678,false);check(state.world,"CPU fixture passes native world gate");List<FinalFantasyVIState.Actor> owned=FinalFantasyVIWorldGraphics.actors(state);
            if(cases[at+8]!=0){check(owned.isEmpty(),"Native hidden avatar omitted");hidden++;continue;}visible++;check(owned.size()==6,"Original CPU replay identifies exactly six current sprites");
            for(int part=0;part<6;part++){
                FinalFantasyVIState.Actor actor=owned.get(part);int source=at+12+part*8;
                check(actor.index==20+part&&actor.attr0==half(cases,source)&&actor.attr1==half(cases,source+2)&&actor.attr2==half(cases,source+4),"Original hardware attributes preserved");
                FinalFantasyVIAtlas.Frame frame=atlas.actor(state,actor);
                for(int y=0;y<8;y++)for(int x=0;x<8;x++){int index=pixelIndex(part,actor.flipX?7-x:x,y),expected=index==0?0:color(actor.paletteBank,index);check(frame.image.getPixel(x,y)==expected,"Native 4bpp index, palette and flip reach the production bitmap");}
            }
            float feet=Math.max(owned.get(4).worldY,owned.get(5).worldY)+8;
            check(feet==(float)Math.floor(state.worldY),"Indicator feet attached to authoritative native point");
        }
        System.out.println("PASS CPU-replay avatar attributes and synthetic 4bpp pixels: "+visible+" visible / "+hidden+" hidden poses; no natural world screenshot claim");
    }
    static FinalFantasyVIAtlas.MapImage map(ZipFile zip,JSONObject catalog,int id)throws Exception{
        JSONArray maps=catalog.getJSONArray("maps");JSONObject data=null;for(int n=0;n<maps.length();n++)if(maps.getJSONObject(n).getInt("id")==id){data=maps.getJSONObject(n);break;}
        check(data!=null,"Original world metadata exists");System.out.println("world-probe phase original world"+id+" bitmap decode");Bitmap image;
        try(InputStream input=zip.getInputStream(zip.getEntry(data.getString("image")))){BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;image=BitmapFactory.decodeStream(input,null,options);}
        int size=id==2?2048:4096;check(image!=null&&image.getWidth()==size&&image.getHeight()==size,"Original downloaded world dimensions");
        return new FinalFantasyVIAtlas.MapImage(id,size,size,"CPU world renderer fixture "+id,image,Collections.singletonList(new FinalFantasyVIAtlas.Layer(image,2,2,0,0)),Collections.emptyList(),Color.BLACK);
    }
    static int blend5(int first,int second){
        int r=Math.min(31,((((first>>>19)&31)*8+((second>>>19)&31)*8)>>4));
        int g=Math.min(31,((((first>>>11)&31)*8+((second>>>11)&31)*8)>>4));
        int b=Math.min(31,((((first>>>3)&31)*8+((second>>>3)&31)*8)>>4));return expand(r,g,b);
    }
    static int drawingPixel(List<FinalFantasyVITrackingView.Drawing> drawings,int x,int y){for(FinalFantasyVITrackingView.Drawing d:drawings)if(x>=d.x&&y>=d.y&&x<d.x+d.image.getWidth()&&y<d.y+d.image.getHeight())return d.image.getPixel(x-d.x,y-d.y);return 0;}
    static void composedPixels(FinalFantasyVIAtlas.MapImage map,FinalFantasyVIState.Snapshot state,List<FinalFantasyVITrackingView.Drawing> drawings)throws Exception{
        List<FinalFantasyVIState.Actor> owned=FinalFantasyVIWorldGraphics.actors(state);check(drawings.size()==6,"All six glyph parts survive map-edge bounds");
        for(int part=0;part<6;part++){
            FinalFantasyVIState.Actor actor=owned.get(part);int xx=(int)actor.worldX,yy=(int)actor.worldY;
            for(int y=0;y<8;y++)for(int x=0;x<8;x++){
                int index=pixelIndex(part,actor.flipX?7-x:x,y),expected=0;
                if(index!=0){expected=color(actor.paletteBank,index);if(actor.semiTransparent){int background=map.image.getPixel(Math.floorMod(xx+x,map.width),Math.floorMod(yy+y,map.height));expected=blend5(expected,background);}}
                check(drawingPixel(drawings,xx+x,yy+y)==expected,"World composition retains transparent pixels, native OBJ priority and 5-bit forest blend over wrapped terrain");
            }
        }
    }
    static Bitmap draw(FinalFantasyVITrackingView view){Bitmap bitmap=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(bitmap));return bitmap;}
    static void terrainSamples(FinalFantasyVITrackingView view,Bitmap bitmap,FinalFantasyVIAtlas.MapImage map){
        float scale=view.scale();int samples=0;
        for(int y=71;y<bitmap.getHeight();y+=137)for(int x=53;x<bitmap.getWidth();x+=173){
            if(Math.abs(x-bitmap.getWidth()/2)<120&&Math.abs(y-bitmap.getHeight()/2)<140)continue;
            double mx=(x+.5-view.panX)/scale,my=(y+.5-view.panY)/scale;
            if(Math.abs(mx-Math.rint(mx))<.06||Math.abs(my-Math.rint(my))<.06)continue;
            int expected=map.image.getPixel(Math.floorMod((int)Math.floor(mx),map.width),Math.floorMod((int)Math.floor(my),map.height));
            check(bitmap.getPixel(x,y)==expected,"World BitmapShader repeats original terrain without edge fill or filtering");samples++;
        }
        check(samples>30,"Terrain sampler covers both screen dimensions");
    }
    static void label(Bitmap bitmap,String text){System.out.println("CPU/synthetic fixture PNG, not captured gameplay: "+text);}
    static void png(Bitmap bitmap,String name)throws Exception{try(FileOutputStream out=new FileOutputStream(root+"/"+name)){check(bitmap.compress(Bitmap.CompressFormat.PNG,100,out),"Private fixture PNG written");}}
    static void viewEdges(FinalFantasyVIAtlas.MapImage map)throws Exception{
        int normal=firstCase(0x27,false),forest=firstCase(0x2b,false),casesRun=0;
        int[][] positions=map.id==0?new int[][]{{0,0},{65535,0},{0,65535},{65535,65535},{25,37}}:new int[][]{{0,0},{65535,65535}};
        for(int[] position:positions)for(int[] size:new int[][]{{1920,1080},{1240,1080}}){
            FinalFantasyVIState.Snapshot state=state(casesRun%2==0?normal:forest,map.id,2,position[0],position[1],true);
            if(casesRun==0)System.out.println("world-probe phase world"+map.id+" composition");
            List<FinalFantasyVITrackingView.Drawing> drawings=FinalFantasyVICompositor.compose(map,state,frames(state));composedPixels(map,state,drawings);
            if(casesRun==0)System.out.println("world-probe phase world"+map.id+" View construction");
            FinalFantasyVITrackingView view=new FinalFantasyVITrackingView(context);view.setHudEmbedded(true);view.showPickups=false;view.layout(0,0,size[0],size[1]);view.apply(new FinalFantasyVITrackingView.Update(state,map,drawings));
            view.zoom=4f/view.scale();view.center();check(Math.abs(view.scale()-4f)<.0001f,"Integer pixel magnification for repeat comparison");
            check(Math.abs(view.panX+state.worldX*view.scale()-size[0]/2f)<.001f&&Math.abs(view.panY+state.worldY*view.scale()-size[1]/2f)<.001f,"Continuous native point follows center on both displays");
            if(casesRun==0)System.out.println("world-probe phase world"+map.id+" View draw");Bitmap image=draw(view);terrainSamples(view,image,map);
            // An entire-map pan must show the same glyph and terrain, including portions crossing zero.
            view.following=false;view.panX-=map.width*view.scale();view.panY-=map.height*view.scale();Bitmap repeated=draw(view);
            for(int y=size[1]/2-120;y<size[1]/2+50;y+=3)for(int x=size[0]/2-50;x<size[0]/2+50;x+=3)check(image.getPixel(x,y)==repeated.getPixel(x,y),"Owned glyph repeats at both world seams without clipping");
            if(position[0]==0&&position[1]==0){label(image,"World"+map.id+" edge "+size[0]+" x "+size[1]);png(image,"cpu-world-"+map.id+"-edge-"+size[0]+".png");}
            image.recycle();repeated.recycle();for(FinalFantasyVITrackingView.Drawing d:drawings)d.image.recycle();casesRun++;
        }
        System.out.println("PASS original world"+map.id+" terrain, composited avatar at "+casesRun+" edge/display cases; no clipping and native 5-bit forest blending");
    }
    static void staticIndicator(FinalFantasyVIAtlas.MapImage map)throws Exception{
        for(int[] size:new int[][]{{1920,1080},{1240,1080}}){
            FinalFantasyVIState.Snapshot state=state(-1,2,5,0x7ffff,0x7ffff,false);check(state.world&&state.player==null&&FinalFantasyVIWorldGraphics.actors(state).isEmpty(),"Vehicle has native point without an unproven sprite");
            check(state.worldX==2047.99609375f&&state.worldY==2047.99609375f,"Native trench subpixel boundary retained");
            FinalFantasyVITrackingView view=new FinalFantasyVITrackingView(context);view.setHudEmbedded(true);view.showPickups=false;view.layout(0,0,size[0],size[1]);view.apply(new FinalFantasyVITrackingView.Update(state,map,Collections.emptyList()));
            Bitmap first=draw(view);terrainSamples(view,first,map);Thread.sleep(160);Bitmap second=draw(view);
            for(int y=size[1]/2-24;y<=size[1]/2+24;y++)for(int x=size[0]/2-24;x<=size[0]/2+24;x++)check(first.getPixel(x,y)==second.getPixel(x,y),"Vehicle position indicator does not pulse");
            check(first.getPixel(size[0]/2,size[1]/2)==Color.rgb(35,142,238),"Static native position is centered");label(first,"Trench native point "+size[0]+" x "+size[1]);png(first,"cpu-world-trench-"+size[0]+".png");first.recycle();second.recycle();
        }
        System.out.println("PASS world2 native 2048-pixel wrap, both displays, static unpulsed vehicle position indicator");
    }
    static void run(String apk)throws Exception{
        rom=Files.readAllBytes(Paths.get(root,"rom.gba"));cases=Files.readAllBytes(Paths.get(root,"avatar-native-cases.bin"));check(cases.length==256*60,"Recorded original-code CPU avatar cases supplied");
        try(ZipFile zip=new ZipFile(root+"/pack.zip")){
            JSONObject catalog;try(InputStream input=zip.getInputStream(zip.getEntry("maps/catalog.json"))){catalog=new JSONObject(new String(read(input),StandardCharsets.UTF_8));}
            Constructor<FinalFantasyVIAtlas> constructor=FinalFantasyVIAtlas.class.getDeclaredConstructor(JSONObject.class);constructor.setAccessible(true);atlas=constructor.newInstance(catalog);
            System.out.println("world-probe phase CPU OAM pixel decode");originalOamPixels();FinalFantasyVIAtlas.MapImage first=map(zip,catalog,0);viewEdges(first);first.image.recycle();
            FinalFantasyVIAtlas.MapImage ruin=map(zip,catalog,1);viewEdges(ruin);ruin.image.recycle();
            FinalFantasyVIAtlas.MapImage trench=map(zip,catalog,2);staticIndicator(trench);trench.image.recycle();
        }
        Files.write(Paths.get(root,"cpu-world-proof.json"),("{\"fixtureKind\":\"Original-code CPU OAM and synthetic OBJ pixels\",\"naturalWorldCapture\":false,\"checks\":"+checks+",\"displayWidths\":[1920,1240],\"worldIds\":[0,1,2]}").getBytes(StandardCharsets.UTF_8));
        System.out.println("PASS "+checks+" production world renderer checks using CPU/synthetic fixtures only");
    }
    public static void main(String[] args)throws Exception{
        try{
            Looper.prepareMainLooper();if(args.length>1)root=args[1];context=context(args[0]);
            // app_process does not receive ActivityThread's normal font-map bind message.
            // Load the platform's preinstalled map once, before native bitmap code can choose a fallback.
            if(android.graphics.Typeface.DEFAULT==null){
                System.out.println("world-probe phase load preinstalled Android font map");
                Method fonts=android.graphics.Typeface.class.getDeclaredMethod("loadPreinstalledSystemFontMap");fonts.setAccessible(true);fonts.invoke(null);
            }
            check(android.graphics.Typeface.DEFAULT!=null,"Android font map initialized before native bitmap work");
            System.out.println("world-probe phase main-thread context and font ready");
            new Thread(()->{try{Looper.prepare();run(args[0]);System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}},"ffvi-world-cpu-audit").start();
            Looper.loop();
        }catch(Throwable error){error.printStackTrace();System.exit(1);}
    }
}
