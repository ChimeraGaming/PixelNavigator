import android.content.*;
import android.graphics.*;
import android.os.Looper;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiv.*;

public class Bof4Probe {
    public static final class Replay {
        final byte[] bytes;
        final long missing;
        Replay(byte[] bytes){this(bytes,-1);}
        Replay(byte[] bytes,long missing){this.bytes=bytes;this.missing=missing;}
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
            Map<Long,byte[]> result=new HashMap<>();
            for(Object request:requests){long at=((Number)request.getClass().getMethod("getFirst").invoke(request)).longValue();int size=((Number)request.getClass().getMethod("getSecond").invoke(request)).intValue();if(at!=missing)result.put(at,Arrays.copyOfRange(bytes,(int)at,(int)at+size));}
            return result;
        }
    }
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static Object get(Object value,String field)throws Exception{return value.getClass().getMethod("get"+field).invoke(value);}
    static int n(Object value,String field)throws Exception{return ((Number)get(value,field)).intValue();}
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);String root=args[0];byte[] battleBytes=Files.readAllBytes(Paths.get(root,"battle-ram.bin"));
        Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVTrackingView");
        if(args.length>1&&args[1].equals("--live")) {
            Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
            Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class,space).newInstance(55355,Enum.valueOf((Class)space,"ACHIEVEMENT_RAM"));
            long[] times=new long[20];String state="";
            try {for(int i=0;i<times.length;i++) {
                long start=System.nanoTime();Object live=Bof4BattleSupport.read(client);times[i]=(System.nanoTime()-start)/1000000;
                if(live!=null){List<?> members=(List<?>)get(live,"Party");check(members.size()==6,"Live party member missing");List<?> groups=(List<?>)get(live,"Enemies");state="Battle "+get(groups.get(0),"Name");}
                else {check(Bof4BattleSupport.exitedBattle(),"Live read failed");state=Boolean.TRUE.equals(Bof4BattleSupport.world(client))?"World":"Field";}
            }}finally{client.getClass().getMethod("close").invoke(client);}
            Arrays.sort(times);System.out.println("PASS: 20 installed live reads; "+state+"; median "+times[10]+" ms, maximum "+times[19]+" ms.");return;
        }
        Object battle=Bof4BattleSupport.read(new Replay(battleBytes));check(battle!=null,"Native battle absent");
        List<?> enemies=(List<?>)get(battle,"Enemies"),party=(List<?>)get(battle,"Party");check(enemies.size()==2,"Encounter lost an enemy type");check(party.size()==6,"Party stride lost members");
        check(get(enemies.get(0),"Name").equals("Shadow"),"Shadow label mismatch");check(get(enemies.get(1),"Name").equals("Bandit"),"Bandit label mismatch");
        check(n(enemies.get(0),"Quantity")==2&&n(enemies.get(0),"CurrentHp")==3000,"Shadow group HP mismatch");
        check(n(enemies.get(1),"Quantity")==2&&n(enemies.get(1),"CurrentHp")==1000,"Bandit group HP mismatch");
        Set<String> names=new HashSet<>();for(Object member:party)names.add((String)get(member,"Name"));check(names.containsAll(Arrays.asList("Ryu","Nina","Cray","Ershin","Scias","Ursula")),"Party names mismatch");
        byte[] defeated=battleBytes.clone();boolean changed=false;
        for(int slot=0;slot<6;slot++){int record=0x1c6f5c+slot*456;if(new String(defeated,record,6,"US-ASCII").equals("Shadow")){Arrays.fill(defeated,record+20,record+24,(byte)0);changed=true;break;}}
        check(changed,"No Shadow record to defeat");Object damaged=Bof4BattleSupport.read(new Replay(defeated));List<?> remaining=(List<?>)get(damaged,"Enemies");
        check(n(remaining.get(0),"Quantity")==1&&n(remaining.get(0),"CurrentHp")==1500&&n(remaining.get(0),"MaxHp")==1500,"Defeated enemy remains in group HP");
        for(int scene:new int[]{0x0805,0x046b}) {byte[] stale=battleBytes.clone();stale[0x116fad]=0;stale[0x11c944]=(byte)scene;stale[0x11c945]=(byte)(scene>>8);check(Bof4BattleSupport.read(new Replay(stale))==null,"Inactive mode keeps battle open");check(Bof4BattleSupport.exitedBattle(),"Confirmed encounter exit held battle");}
        byte[] active=Files.readAllBytes(Paths.get(root,"flee-battle-ram.bin"));
        check(Bof4BattleSupport.read(new Replay(active))!=null,"New native battle missing");
        check(!Bof4BattleSupport.exitedBattle(),"Active battle reported as exited");
        for(int i=0;i<3;i++) {
            byte[] escaped=Files.readAllBytes(Paths.get(root,"flee-"+i+"-ram.bin"));
            check(Bof4BattleSupport.decode(Arrays.copyOfRange(escaped,0x11c944,0x11c948),Arrays.copyOfRange(escaped,0x11dff8,0x11e034),Arrays.copyOfRange(escaped,0x1c6f5c,0x1c6f5c+2360),Arrays.copyOfRange(escaped,0x1c7a54,0x1c7a54+2232))!=null,"Escape capture does not reproduce retained enemy records");
            check(Bof4BattleSupport.read(new Replay(escaped))==null&&Bof4BattleSupport.exitedBattle(),"Real escaped encounter retained BattleDex");
            check(Bof4BattleSupport.read(new Replay(escaped,0x1c6f5c))==null&&Bof4BattleSupport.exitedBattle(),"Valid cleanup flag was ignored after an unrelated missing enemy read");
            check(Bof4BattleSupport.read(new Replay(active))!=null,"Battle did not reopen after escape");
        }
        check(Bof4BattleSupport.read(new Replay(active,0x116fad))==null&&!Bof4BattleSupport.exitedBattle(),"Missing mode read falsely confirms exit");
        check(Bof4BattleSupport.read(new Replay(active,0x1c6f5c))==null&&!Bof4BattleSupport.exitedBattle(),"Missing enemy records falsely confirm exit");
        byte[] empty=active.clone();Arrays.fill(empty,0x11dff8,0x11dff8+60,(byte)255);
        check(Bof4BattleSupport.read(new Replay(empty))==null&&!Bof4BattleSupport.exitedBattle(),"Hidden battle labels falsely confirm cleanup");
        byte[] scripted=Files.readAllBytes(Paths.get(root,"current-battle-ram.bin"));Object cyclops=Bof4BattleSupport.read(new Replay(scripted));
        check(cyclops!=null&&((List<?>)get(cyclops,"Enemies")).size()==1,"Scripted Sanctum battle was rejected by its retained field scene");
        check(get(((List<?>)get(cyclops,"Enemies")).get(0),"Name").equals("Cyclops"),"Cyclops encounter missing");
        Replay world=new Replay(Files.readAllBytes(Paths.get(root,"world-ram.bin"))),field=new Replay(Files.readAllBytes(Paths.get(root,"field-ram.bin")));
        check(Boolean.TRUE.equals(Bof4BattleSupport.world(world)),"E005 world not recognized");check(Boolean.FALSE.equals(Bof4BattleSupport.world(field)),"World palette overrides Sanctum");
        check(Arrays.equals(Arrays.copyOfRange(world.bytes,0x36200,0x36204),Arrays.copyOfRange(field.bytes,0x36200,0x36204)),"Capture does not reproduce retained-palette regression");
        System.out.println("PASS: Shadow/Bandit and scripted Cyclops; three real escaped states with retained living enemy records; immediate native-mode exit and battle reentry; incomplete-read tolerance; six party members; world to Sanctum.");
        if(args.length<2)return;
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);Context context=(Context)thread.getMethod("getSystemContext").invoke(at);
        context=context.createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        Bof4FieldParty.update(field);Bitmap fieldSprite=Bof4FieldParty.sprite(context,0);check(fieldSprite!=null,"Sanctum field party bank did not identify Ryu");
        for(String member:Arrays.asList("ryu","nina","cray","scias","ursula","ershin","fou_lu")){
            for(int facing=0;facing<8;facing++)try(java.io.InputStream in=context.getAssets().open("games/breath_of_fire_iv/actors/player_"+member+"_"+facing+".png")){
                Bitmap sprite=BitmapFactory.decodeStream(in);check(sprite!=null&&sprite.getWidth()>10&&sprite.getHeight()>20,"Missing field direction for "+member);sprite.recycle();
            }
        }
        Bof4BattleSupport.read(new Replay(battleBytes));
        check(Bof4MapAssets.arena(context)!=null,"Captured urban arena missing");
        check(Bof4MapAssets.image(context,"world/terrain.png")!=null,"Original world terrain missing");
        Bof4BattlePanel panel=new Bof4BattlePanel(context);
        for(int width:new int[]{1920,1240}) {
            Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);panel.draw(canvas,new Paint(),battle,0);
            try(java.io.OutputStream out=Files.newOutputStream(Paths.get(root,"battle-"+width+".png"))){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
            image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);canvas=new Canvas(image);canvas.drawColor(Color.rgb(2,7,17));Object position=Class.forName("com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVWorldPosition").getConstructor(int.class,int.class,int.class).newInstance(34,97,1);
            Bof4WorldMap.draw(canvas,context,position,"Live",1);
            try(java.io.OutputStream out=Files.newOutputStream(Paths.get(root,"world-"+width+".png"))){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
        }
        System.out.println("PASS: battle and world layout renders at 1920x1080 and 1240x1080.");
    }
}
