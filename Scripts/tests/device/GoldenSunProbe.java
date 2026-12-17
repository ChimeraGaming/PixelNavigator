import android.content.Context;
import android.graphics.Bitmap;
import android.os.Looper;
import com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunState;
import com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunTrackingView;
import com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunBattleState;
import com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunBattlePanel;
import android.graphics.Canvas;
import android.graphics.Color;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import java.util.zip.*;

/** Read-only captured renderer and live memory timing probe. */
public final class GoldenSunProbe {
    public static final class Memory {
        final long[] bases={0x08000000L,0x02000000L,0x03000000L,0x05000000L,0x06000000L,0x04000000L,0x07000000L};final byte[][] buffers=new byte[7][];
        Memory(String capture) throws Exception {
            buffers[0]=Files.readAllBytes(Paths.get("/sdcard/ROMs/gba/Golden Sun.gba"));String[] names={"ram","iram","pal","vram","io","oam"};
            for(int i=1;i<buffers.length;i++)buffers[i]=Files.readAllBytes(Paths.get(capture+"/0-"+names[i-1]+".bin"));
        }
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout) throws Exception {
            Map<Long,byte[]> result=new HashMap<>();
            for(Object pair:requests) {
                long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
                for(int i=0;i<bases.length;i++)if(address>=bases[i] && address+length<=bases[i]+buffers[i].length)result.put(address,Arrays.copyOfRange(buffers[i],(int)(address-bases[i]),(int)(address-bases[i])+length));
            }
            return result;
        }
    }
    private static Object get(Object target,String name)throws Exception{Field field=target.getClass().getDeclaredField(name);field.setAccessible(true);return field.get(target);}
    private static void set(Object target,String name,Object value)throws Exception{Field field=target.getClass().getDeclaredField(name);field.setAccessible(true);field.set(target,value);}
    private static byte[] read(InputStream input)throws Exception{ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);return out.toByteArray();}
    public static void main(String[] args)throws Exception {
        if(args[0].equals("--live")) {
            Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();GoldenSunState reader=new GoldenSunState(client);GoldenSunBattleState battles=new GoldenSunBattleState(client);List<Long> times=new ArrayList<>();int valid=0;
            try{for(int i=0;i<30;i++){long start=System.nanoTime();GoldenSunBattleState.Snapshot battle=battles.read();GoldenSunState.Snapshot snapshot=battle==null?reader.read():null;times.add((System.nanoTime()-start)/1000000);if(snapshot!=null || battle!=null)valid++;}}finally{client.getClass().getMethod("close").invoke(client);}
            Collections.sort(times);System.out.println("Live snapshots "+valid+"/30; median "+times.get(15)+" ms; maximum "+times.get(29)+" ms");return;
        }
        Looper.prepare();android.graphics.Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);Object thread=Class.forName("android.app.ActivityThread").getMethod("systemMain").invoke(null);
        Context context=((Context)thread.getClass().getMethod("getSystemContext").invoke(thread)).createPackageContext("com.chimeragaming.pixelnavigator",3);
        if(args[0].equals("--battle")) {
            Memory memory=new Memory(args[1]);boolean crowded=args.length>5 && args[5].equals("--crowded");
            if(crowded) {
                byte[] ram=memory.buffers[1];int units=GoldenSunState.integer(memory.buffers[2],0x1f28)-0x02000000,battleAt=GoldenSunState.integer(memory.buffers[2],0x1e74)-0x02000000;
                for(int slot=1;slot<6;slot++){System.arraycopy(ram,units,ram,units+slot*332,332);ram[units+slot*332+0x38]=(byte)(20-slot);}
                for(int slot=2;slot<8;slot++){System.arraycopy(ram,0x500,ram,0x500+slot*332,332);ram[battleAt+0x2dc+slot]=(byte)slot;}
            }
            GoldenSunBattleState.Snapshot battle=new GoldenSunBattleState(memory).read();if(battle==null)throw new AssertionError("No captured battle");
            GoldenSunBattlePanel panel=new GoldenSunBattlePanel(context);Bitmap image=Bitmap.createBitmap(Integer.parseInt(args[3]),Integer.parseInt(args[4]),Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);canvas.drawColor(Color.rgb(2,7,17));panel.draw(canvas,image.getWidth(),image.getHeight(),battle);
            if(crowded){List<android.graphics.RectF> targets=(List<android.graphics.RectF>)get(panel,"targets");android.graphics.RectF target=targets.get(targets.size()-1);float s=((Number)get(panel,"scale")).floatValue(),x=((Number)get(panel,"left")).floatValue()+target.centerX()*s,y=((Number)get(panel,"top")).floatValue()+target.centerY()*s;android.view.MotionEvent down=android.view.MotionEvent.obtain(0,0,0,x,y,0),up=android.view.MotionEvent.obtain(0,1,1,x,y,0);panel.touch(down);panel.touch(up);down.recycle();up.recycle();if(((Number)get(panel,"selected")).intValue()!=5)throw new AssertionError("Enemy selection failed");canvas.drawColor(Color.rgb(2,7,17));panel.draw(canvas,image.getWidth(),image.getHeight(),battle);}
            try(OutputStream output=new FileOutputStream(args[2])){image.compress(Bitmap.CompressFormat.PNG,100,output);}
            System.out.println("Rendered BattleDex with "+battle.enemies.size()+" enemies and "+battle.party.size()+" party members at "+image.getWidth()+"x"+image.getHeight());return;
        }
        boolean items=args[0].equals("--items");Memory captured=new Memory(items?args[1]:args[0]);
        boolean uncollectedCoins=items && args.length>5 && args[5].equals("--uncollected");
        boolean uncollectedElixir=items && args.length>5 && args[5].equals("--uncollected-elixir");
        boolean chest=items && args.length>5 && args[5].equals("--chest");
        if(uncollectedCoins)captured.buffers[1][0x40+(0xf48>>3)]&=~(1<<(0xf48&7));
        if(uncollectedElixir)captured.buffers[1][0x40+(0xf41>>3)]&=~(1<<(0xf41&7));
        GoldenSunState.Snapshot snapshot=new GoldenSunState(captured).read();if(snapshot==null)throw new AssertionError("No captured field");
        GoldenSunTrackingView view=new GoldenSunTrackingView(context);Class<?> type=GoldenSunTrackingView.class;
        Class<?> sessionClass=Class.forName(type.getName()+"$Session");Constructor<?> sessionConstructor=sessionClass.getDeclaredConstructor();sessionConstructor.setAccessible(true);Object session=sessionConstructor.newInstance();
        Map<Long,byte[]> frames=(Map<Long,byte[]>)get(session,"frames");
        try(ZipInputStream zip=new ZipInputStream(context.getAssets().open("games/golden_sun/resources.zip"))){for(ZipEntry entry;(entry=zip.getNextEntry())!=null;){String name=entry.getName();if(name.startsWith("sprites/"))frames.put(Long.parseLong(name.substring(8,name.length()-4),16),read(zip));else if(name.equals("sprite-colorswaps.bin"))set(session,"swaps",read(zip));}}
        Method palette=type.getDeclaredMethod("palette",byte[].class,int.class);palette.setAccessible(true);set(session,"palette",palette.invoke(null,snapshot.palette,256));
        Method sprite=type.getDeclaredMethod("sprite",sessionClass,GoldenSunState.Actor.class,byte[].class);sprite.setAccessible(true);
        Class<?> drawClass=Class.forName(type.getName()+"$DrawActor");Constructor<?> draw=drawClass.getDeclaredConstructor(GoldenSunState.Actor.class,Bitmap.class);draw.setAccessible(true);List<Object> actors=new ArrayList<>();
        List<GoldenSunState.Actor> ordered=new ArrayList<>(snapshot.actors);Collections.sort(ordered,Comparator.comparingDouble(a->a.y));
        for(GoldenSunState.Actor actor:ordered){Bitmap image=(Bitmap)sprite.invoke(view,session,actor,snapshot.objVram);if(image!=null)actors.add(draw.newInstance(actor,image));}
        Method pickups=type.getDeclaredMethod("pickupSprites",sessionClass,GoldenSunState.Snapshot.class);pickups.setAccessible(true);
        actors.addAll((List<Object>)pickups.invoke(view,session,snapshot));
        if(args.length>2 && args[2].equals("--background"))actors.clear();
        Method planes=type.getDeclaredMethod("terrainPlanes",GoldenSunState.Terrain.class);planes.setAccessible(true);
        Method compose=type.getDeclaredMethod("compose",GoldenSunState.Snapshot.class,byte[][].class,List.class,Bitmap.class);compose.setAccessible(true);
        long start=System.nanoTime();Bitmap image=(Bitmap)compose.invoke(null,snapshot,planes.invoke(null,snapshot.terrain),actors,null);
        if(items) {
            set(session,"battlePanel",new GoldenSunBattlePanel(context));set(view,"active",session);
            Class<?> updateClass=Class.forName(type.getName()+"$Update");Constructor<?> update=updateClass.getDeclaredConstructor(GoldenSunState.Snapshot.class,Bitmap.class,String.class);update.setAccessible(true);set(view,"shown",update.newInstance(snapshot,image,"Vale"));set(view,"detected",true);
            int width=Integer.parseInt(args[3]),height=Integer.parseInt(args[4]);view.layout(0,0,width,height);
            if(uncollectedCoins || uncollectedElixir || chest) {
                int flag=chest?0xf02:uncollectedElixir?0xf41:0xf48;
                com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunItems.Marker marker=null;for(com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunItems.Marker candidate:snapshot.items)if(candidate.flag==flag)marker=candidate;if(marker==null)throw new AssertionError("Missing pickup marker");
                Method scaling=type.getDeclaredMethod("scale");scaling.setAccessible(true);float s=((Number)scaling.invoke(view)).floatValue();float x=((Number)get(view,"panX")).floatValue()+(marker.x-snapshot.terrain.x)*s,y=((Number)get(view,"panY")).floatValue()+(marker.y-snapshot.terrain.y)*s;
                Method tapping=type.getDeclaredMethod("tapItem",android.view.MotionEvent.class);tapping.setAccessible(true);android.view.MotionEvent tap=android.view.MotionEvent.obtain(0,0,1,x,y,0);if(!(Boolean)tapping.invoke(view,tap) || !get(view,"itemLabel").equals(chest?"Small Jewel":uncollectedElixir?"Elixir":"5 coins"))throw new AssertionError("Item label selection failed");tap.recycle();
            }
            image=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.draw(new Canvas(image));
        }
        try(OutputStream output=new FileOutputStream(items?args[2]:args[1])){image.compress(Bitmap.CompressFormat.PNG,100,output);}
        ((java.util.concurrent.ExecutorService)get(session,"worker")).shutdownNow();
        System.out.println("Rendered map "+snapshot.map+", "+image.getWidth()+"x"+image.getHeight()+", "+actors.size()+" actors, blend "+Integer.toHexString(GoldenSunState.half(snapshot.io,0x50))+", "+((System.nanoTime()-start)/1000000)+" ms including PNG encoding");
    }
}
