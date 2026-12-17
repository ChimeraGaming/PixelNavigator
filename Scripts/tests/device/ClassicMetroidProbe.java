import android.content.*;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import com.chimeragaming.pixelnavigator.games.metroidclassic.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.io.*;
import java.util.*;

public class ClassicMetroidProbe {
    public static class Replay {
        byte[] cpu,ram,palette,header;
        Replay(int frame)throws Exception {this("/data/local/tmp/classic-metroid/",frame);}
        Replay(String folder,int frame)throws Exception {String root=folder+frame+"-";
            cpu=Files.readAllBytes(Paths.get(root+"iram.bin"));ram=Files.readAllBytes(Paths.get(root+"ram.bin"));
            palette=Files.readAllBytes(Paths.get(root+"pal.bin"));header=Files.readAllBytes(Paths.get(root+"header.bin"));}
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
            Map<Long,byte[]> result=new HashMap<>();
            for(Object request:requests){long address=((Number)request.getClass().getMethod("getFirst").invoke(request)).longValue();
                int length=((Number)request.getClass().getMethod("getSecond").invoke(request)).intValue();byte[] source;long base;
                if(address==0x080000a0L){source=header;base=address;}
                else if(address>=0x03000000L && address<0x03008000L){source=cpu;base=0x03000000L;}
                else if(address>=0x02000000L && address<0x02040000L){source=ram;base=0x02000000L;}
                else {source=palette;base=0x05000000L;}
                int at=(int)(address-base);result.put(address,Arrays.copyOfRange(source,at,at+length));}
            return result;
        }
    }
    static void check(boolean condition,String message){if(!condition)throw new AssertionError(message);}
    static Object get(Object o,String name)throws Exception {Field f=o.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(o);}
    static void set(Object o,String name,Object value)throws Exception {Field f=o.getClass().getDeclaredField(name);f.setAccessible(true);f.set(o,value);}
    static Context context()throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
        Context context=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
        Field opPackage=context.getClass().getDeclaredField("mOpPackageName");opPackage.setAccessible(true);opPackage.set(context,"com.android.shell");
        android.app.Application app=new android.app.Application();Method attach=android.app.Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(app,context);
        Field initial=thread.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(system,app);Field current=thread.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,system);
        context.setTheme(context.getApplicationInfo().theme);
        return new ContextThemeWrapper(context,context.getApplicationInfo().theme){@Override public Object getSystemService(String name){return name.equals("autofill")?null:super.getSystemService(name);}};
    }
    static Object update(ClassicMetroidTrackingView view,ClassicMetroidState.Snapshot state)throws Exception {
        Class<?> image=Class.forName(view.getClass().getName()+"$Image"),update=Class.forName(view.getClass().getName()+"$Update");
        Constructor<?> imageCtor=image.getDeclaredConstructors()[0];imageCtor.setAccessible(true);List<Object> images=new ArrayList<>();
        for(ClassicMetroidState.Drawing d:state.drawings)images.add(imageCtor.newInstance(d.x,d.renderY,state.region.sprite(d,state.palette)));
        Constructor<?> ctor=update.getDeclaredConstructors()[0];ctor.setAccessible(true);
        Object result=ctor.newInstance(state,state.region.render(Arrays.copyOfRange(state.wram,0,1024)),state.region.render(Arrays.copyOfRange(state.wram,1024,2048)),images);
        Method apply=view.getClass().getDeclaredMethod("apply",update);apply.setAccessible(true);apply.invoke(view,result);return result;
    }
    public static void main(String[] args)throws Exception {
        Context context=context();
        if(args.length>0 && args[0].equals("live")) {
            Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
            ClassicMetroidState live=new ClassicMetroidState(context,client);long[] elapsed=new long[20];int valid=0;
            for(int n=0;n<20;n++){long start=android.os.SystemClock.uptimeMillis();ClassicMetroidState.Snapshot state=live.read();elapsed[n]=android.os.SystemClock.uptimeMillis()-start;
                if(state!=null){valid++;if(n==0)System.out.println("Live "+state.region.name+": "+state.actors.size()+" actors, "+state.drawings.size()+" sprite tiles, player "+state.x+","+state.y);}}
            Arrays.sort(elapsed);client.getClass().getMethod("close").invoke(client);
            check(valid==20,"Live gameplay reads failed: "+live.status);System.out.println("Live reads "+valid+"/20, median "+elapsed[10]+" ms, max "+elapsed[19]+" ms");System.exit(0);
        }
        Replay replay=new Replay(0);ClassicMetroidState reader=new ClassicMetroidState(context,replay);
        ClassicMetroidState.Snapshot first=reader.read();check(first!=null,"Captured native state was rejected");
        check(first.a[0]==3 && first.a[1]==14 && first.a[2]==9,"Name table A mapped to wrong world cell");
        check(first.b[0]==2 && first.b[1]==14 && first.b[2]==23,"Name table B mapped to wrong world cell");
        check(first.x==830 && first.y==3553,"Player anchor differs from native room and position");
        ClassicMetroidState.Drawing head=drawing(first,14,822,3537),torso=drawing(first,30,822,3545),hips=drawing(first,46,822,3553),feet=drawing(first,59,822,3561);
        check(head!=null && torso!=null && hips!=null && feet!=null,"Captured Samus frame pieces missing");
        check(torso.renderY-head.renderY==6 && hips.renderY-torso.renderY==6 && feet.renderY-hips.renderY==6,"Samus pieces do not use native six-pixel stride");
        check(head.renderY==first.y-12 && feet.renderY==first.y+6,"Samus corrected frame anchor is wrong");
        checkNativeSamus(first);
        check(first.actors.size()>=3 && first.drawings.size()>16,"Offscreen enemies or native power-up missing");
        for(ClassicMetroidState.Actor actor:first.actors)check(actor.item || actor.hp>0 && actor.max>=actor.hp,"Invalid native health");
        int actorCount=first.actors.size();
        int hp=first.actors.get(0).hp;replay.cpu[0x7200+0x44b]=(byte)Math.max(1,hp-1);
        ClassicMetroidState.Snapshot damage=reader.read();check(damage.actors.get(0).hp==Math.max(1,hp-1),"Damage did not update health");
        replay.ram[0x30af4+0x40]=0;check(reader.read().actors.size()==actorCount-1,"Removed enemy retains HP indicator");
        replay.ram[0x30af4+0x40]=5;replay.ram[0x30af7+0x40]=(byte)0x81;
        ClassicMetroidState.Snapshot drop=reader.read();check(drop.actors.get(0).item && drop.actors.get(0).hp==0,"Energy drop did not become an item");
        replay.ram[0x30af4+0x40]=0;check(reader.read().actors.size()==actorCount-1,"Collected drop retains item pulse");
        replay=new Replay(0);reader=new ClassicMetroidState(context,replay);first=reader.read();
        ClassicMetroidState.Actor offscreen=first.actors.get(0);
        check(offscreen.x==966 && offscreen.y==3400,"Offscreen enemy world anchor is wrong");
        Set<String> tiles=new HashSet<>();for(ClassicMetroidState.Drawing d:first.drawings)check(tiles.add(d.x+":"+d.y+":"+d.tile),"Native and reconstructed sprite duplicated");
        int[] expected={204,205,220,221};
        for(int tile:expected)check(hasTile(first,tile,offscreen.x-8,offscreen.y-8,offscreen.x+8,offscreen.y+8),"Offscreen Ripper tile missing: "+tile);
        for(int n=0;n<256;n+=4)replay.cpu[0x7400+n]=(byte)255;
        ClassicMetroidState.Snapshot hidden=reader.read();
        for(int tile:expected)check(hasTile(hidden,tile,offscreen.x-8,offscreen.y-8,offscreen.x+8,offscreen.y+8),"Enemy disappeared with screen sprite list: "+tile);
        replay.ram[0x30af4+0x40]=0;
        ClassicMetroidState.Snapshot dead=reader.read();
        for(int tile:expected)check(!hasTile(dead,tile,offscreen.x-8,offscreen.y-8,offscreen.x+8,offscreen.y+8),"Dead enemy restored from room placement: "+tile);
        int beforeItems=items(dead);replay.cpu[0x7948]=(byte)255;
        check(items(reader.read())==beforeItems-1,"Collected loaded power-up restored from ROM placement");
        replay=new Replay(0);reader=new ClassicMetroidState(context,replay);first=reader.read();
        System.arraycopy(replay.cpu,0x7948,replay.cpu,0x7950,8);replay.cpu[0x7950]=8;replay.cpu[0x7952]+=32;
        ClassicMetroidState.Snapshot secondItem=reader.read();
        check(items(secondItem)==items(first)+1 && itemAt(secondItem,2*256+136,14*240+152),"Second native item slot missing");
        replay.cpu[0x7950]=(byte)255;check(items(reader.read())==items(first),"Collected second-slot item remains");
        // Expand the replay view across doors to exercise a distant native tank and its saved flag.
        replay=new Replay(0);reader=new ClassicMetroidState(context,replay);first=reader.read();
        Arrays.fill(first.region.doors,0);first=reader.read();
        int[] extent=ClassicMetroidState.bounds(first.region,first.cpu,first.wram,first.a,first.b);
        check(extent[1]>=9,"Captured corridor does not include distant item room");
        check(itemAt(first,9*256+40,14*240+24),"Distant energy-tank sprite/indicator missing");
        replay.ram[0x30886]=2;replay.ram[0x30887]=(byte)((9<<5)|14);replay.ram[0x30888]=(byte)((8<<2)|(9>>3));
        check(!itemAt(reader.read(),9*256+40,14*240+24),"Collected distant energy tank still indicated");
        replay=new Replay(0);reader=new ClassicMetroidState(context,replay);first=reader.read();
        replay.cpu[0x7231]=1;check(reader.read()==null && "Paused".equals(reader.status),"Pause not recognized");replay.cpu[0x7231]=0;
        replay.header[12]='X';check(reader.read()==null && "Different game".equals(reader.status),"Wrong game not rejected");replay.header[12]='F';
        check(first.region.doors[19]==2 && first.region.doors[18]==1,"Native right/left doors are reversed");
        ClassicMetroidState.Snapshot boundary=new ClassicMetroidState(context,new Replay("/data/local/tmp/classic-boundary/",0)).read();
        check(boundary!=null && boundary.a[0]==5 && boundary.b[0]==4 && boundary.x==1280,"Captured boundary state was mapped incorrectly");
        int[] originalBounds=ClassicMetroidState.bounds(first.region,first.cpu,first.wram,first.a,first.b),boundaryBounds=ClassicMetroidState.bounds(boundary.region,boundary.cpu,boundary.wram,boundary.a,boundary.b);
        check(Arrays.equals(originalBounds,new int[]{1,5,14,14}) && Arrays.equals(originalBounds,boundaryBounds),"Continuous corridor splits at an internal name-table boundary");
        ClassicMetroidTrackingView view=new ClassicMetroidTrackingView(context);Object original=update(view,first);
        Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"metroid_classic_nes");
        Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
        View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
        for(int width:new int[]{1240,1920}) {
            hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);update(view,first);
            Method fit=view.getClass().getDeclaredMethod("fit");fit.setAccessible(true);fit.invoke(view);
            set(view,"zoom",3f);set(view,"overview",false);Method center=view.getClass().getDeclaredMethod("center");center.setAccessible(true);center.invoke(view);
            Bitmap render=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(render));
            try(FileOutputStream out=new FileOutputStream("/data/local/tmp/classic-metroid-"+width+".png")){render.compress(Bitmap.CompressFormat.PNG,100,out);}
            set(view,"following",false);set(view,"panX",31f);set(view,"panY",43f);update(view,first);
            check((Float)get(view,"panX")==31f && (Float)get(view,"panY")==43f,"Stationary updates reset panning");
            Method scale=view.getClass().getDeclaredMethod("scale");scale.setAccessible(true);float fixed=(Float)scale.invoke(view);
            byte[] changedCpu=first.cpu.clone();changedCpu[0x49]=0;
            Constructor<?> snapshot=ClassicMetroidState.Snapshot.class.getDeclaredConstructors()[0];snapshot.setAccessible(true);
            ClassicMetroidState.Snapshot vertical=(ClassicMetroidState.Snapshot)snapshot.newInstance(first.region,changedCpu,first.wram,first.palette,first.a,first.b,first.x,first.y,first.drawings,first.actors);
            Object resized=update(view,vertical);
            check(((Float)get(resized,"width")).floatValue()!=((Float)get(original,"width")).floatValue() || ((Float)get(resized,"height")).floatValue()!=((Float)get(original,"height")).floatValue(),"Room-shape replay did not change dimensions");
            check((Float)scale.invoke(view)==fixed,"Switching to a differently sized room changed zoom scale");
            update(view,first);check((Float)scale.invoke(view)==fixed,"Returning to the original room changed zoom scale");
            fit.invoke(view);check((Float)get(view,"zoom")==1f && (Boolean)get(view,"overview"),"Explicit fit did not reset the overview");
            float beforeBoundary=(Float)scale.invoke(view);update(view,boundary);
            check((Float)scale.invoke(view)==beforeBoundary,"Captured name-table handoff changes zoom");
            fit.invoke(view);Bitmap boundaryRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(boundaryRender));
            try(FileOutputStream out=new FileOutputStream("/data/local/tmp/classic-boundary-"+width+".png")){boundaryRender.compress(Bitmap.CompressFormat.PNG,100,out);}
            checkLoadedPortal(view,boundary);
        }
        int changes=0;String before="";
        for(int n=0;n<20;n++){ClassicMetroidState.Snapshot state=new ClassicMetroidState(context,new Replay(n)).read();check(state!=null,"Saved shot frame rejected: "+n);
            StringBuilder key=new StringBuilder();for(ClassicMetroidState.Drawing d:state.drawings)key.append(d.x).append(':').append(d.y).append(':').append(d.tile).append(':').append(d.attr).append(';');
            if(!key.toString().equals(before))changes++;before=key.toString();}
        check(changes>1,"Live sprite/projectile animation frames did not change");
        System.out.println("Native room cells, player position, both enemies, damage/removal, energy-drop pulse/removal, paused/wrong-ROM handling, 20 animation captures and both HUD sizes passed; changed frames="+changes);
        System.out.println("Offscreen native frame pieces, screen-list independence, distant placements and saved item flags passed.");
        System.out.println("Samus native piece stride, fixed room-transition zoom scale, explicit fit and both aspect ratios passed.");
        System.out.println("Captured internal corridor handoff, native door sides and loaded backgrounds beyond the overview bounds passed.");
        System.exit(0);
    }
    static boolean hasTile(ClassicMetroidState.Snapshot state,int tile,int x1,int y1,int x2,int y2){for(ClassicMetroidState.Drawing d:state.drawings)if(d.tile==tile && d.x>=x1 && d.x<=x2 && d.y>=y1 && d.y<=y2)return true;return false;}
    static ClassicMetroidState.Drawing drawing(ClassicMetroidState.Snapshot state,int tile,int x,int y){for(ClassicMetroidState.Drawing d:state.drawings)if(d.tile==tile && d.x==x && d.y==y)return d;return null;}
    static void checkNativeSamus(ClassicMetroidState.Snapshot state)throws Exception {
        byte[] oam=Files.readAllBytes(Paths.get("/data/local/tmp/classic-metroid/0-oam.bin")),vram=Files.readAllBytes(Paths.get("/data/local/tmp/classic-metroid/0-vram.bin"));
        Bitmap nativeImage=Bitmap.createBitmap(24,26,Bitmap.Config.ARGB_8888),tracked=Bitmap.createBitmap(24,26,Bitmap.Config.ARGB_8888);
        Canvas expected=new Canvas(nativeImage),actual=new Canvas(tracked);Paint paint=new Paint();paint.setFilterBitmap(false);
        for(int slot=75;slot>=67;slot--){int a=half(oam,slot*8),b=half(oam,slot*8+2),c=half(oam,slot*8+4);int[] pixels=new int[64];
            for(int y=0;y<8;y++)for(int x=0;x<8;x++){int sx=(b&4096)!=0?7-x:x,sy=(b&8192)!=0?7-y:y;
                int value=((vram[0x10000+(c&1023)*32+sy*4+sx/2]&255)>>((sx&1)*4))&15;
                pixels[y*8+x]=value==0?0:color(state.palette,256+(c>>12)*16+value);}
            expected.drawBitmap(Bitmap.createBitmap(pixels,8,8,Bitmap.Config.ARGB_8888),(b&511)-92,(a&255)-123,paint);
        }
        int[][] nativePieces={{822,3537,14},{830,3537,13},{822,3545,30},{830,3545,29},{822,3553,46},{830,3553,45},{822,3561,59},{830,3561,60},{818,3545,23}};
        for(int n=nativePieces.length-1;n>=0;n--){int[] piece=nativePieces[n];ClassicMetroidState.Drawing d=drawing(state,piece[2],piece[0],piece[1]);check(d!=null,"Native Samus piece missing");
            actual.drawBitmap(state.region.sprite(d,state.palette),d.x-818,d.renderY-3541,paint);}
        check(nativeImage.sameAs(tracked),"Tracked Samus differs from captured GBA sprite composition");
    }
    static int half(byte[] b,int at){return (b[at]&255)|((b[at+1]&255)<<8);}
    static int color(byte[] b,int index){int c=half(b,index*2);return Color.rgb((c&31)*255/31,((c>>5)&31)*255/31,((c>>10)&31)*255/31);}
    static void checkLoadedPortal(ClassicMetroidTrackingView view,ClassicMetroidState.Snapshot state)throws Exception {
        // Place the original two door cells at their native world positions in a copied replay.
        byte[] cpu=state.cpu.clone(),wram=state.wram.clone();cpu[0x30c]=0;cpu[0x30e]=(byte)240;cpu[0x30d]=104;cpu[0x49]=3;
        System.arraycopy(state.region.rooms[19],0,wram,0,1024);System.arraycopy(state.region.rooms[24],0,wram,1024,1024);
        Constructor<?> ctor=ClassicMetroidState.Snapshot.class.getDeclaredConstructors()[0];ctor.setAccessible(true);
        ClassicMetroidState.Snapshot portal=(ClassicMetroidState.Snapshot)ctor.newInstance(state.region,cpu,wram,state.palette,new int[]{5,14,19},new int[]{6,14,24},1520,3464,Collections.emptyList(),Collections.emptyList());
        Object update=update(view,portal);check((Integer)get(update,"maxX")==5,"Portal replay does not have an out-of-bounds loaded neighbor");
        set(view,"overview",false);Method center=view.getClass().getDeclaredMethod("center"),scale=view.getClass().getDeclaredMethod("scale");center.setAccessible(true);scale.setAccessible(true);center.invoke(view);
        Bitmap render=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(render));
        float s=(Float)scale.invoke(view),px=(Float)get(view,"panX"),py=(Float)get(view,"panY");int visible=0;
        for(int y=0;y<160;y++)for(int x=40;x<180;x++) {
            int sx=(int)(px+(1536+x)*s),sy=(int)(py+(3360+y)*s);
            if(sx>=0 && sx<render.getWidth() && sy>=0 && sy<render.getHeight()){int color=render.getPixel(sx,sy);if(color!=Color.BLACK && color!=Color.rgb(2,15,23))visible++;}
        }
        check(visible>20,"Loaded neighboring room background missing while its objects can be visible");
    }
    static int items(ClassicMetroidState.Snapshot state){int count=0;for(ClassicMetroidState.Actor actor:state.actors)if(actor.item)count++;return count;}
    static boolean itemAt(ClassicMetroidState.Snapshot state,int x,int y){for(ClassicMetroidState.Actor actor:state.actors)if(actor.item && actor.x==x && actor.y==y)return true;return false;}
}
