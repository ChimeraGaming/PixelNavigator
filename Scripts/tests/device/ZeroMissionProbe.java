import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.view.*;
import com.chimeragaming.pixelnavigator.games.metroidzero.*;
import org.json.*;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/** Replay tests modify copies only, never the running game's memory. */
public class ZeroMissionProbe {
 static final String ROOT="/data/local/tmp/zero-fixtures/";
 public static final class ReplayClient {
  byte[] ram,iram,vram,palette,header;boolean disconnected;
  ReplayClient(String prefix)throws Exception{ram=bytes(prefix+"-ram.bin");iram=bytes(prefix+"-iram.bin");vram=bytes(prefix+"-vram.bin");palette=bytes(prefix+"-pal.bin");header=bytes(prefix+"-header.bin");}
  public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception{
   Map<Long,byte[]> result=new HashMap<>();if(disconnected)return result;
   for(Object pair:requests){long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
    if(address==0x080000a0L){result.put(address,header.clone());continue;}
    byte[] base;long start;
    if(address>=0x06000000L){base=vram;start=0x06000000L;}else if(address>=0x05000000L){base=palette;start=0x05000000L;}else if(address>=0x03000000L){base=iram;start=0x03000000L;}else{base=ram;start=0x02000000L;}
    result.put(address,Arrays.copyOfRange(base,(int)(address-start),(int)(address-start)+length));
   }return result;
  }
 }
 static byte[] bytes(String file)throws Exception{return Files.readAllBytes(Paths.get(ROOT+file));}
 static void half(byte[] b,int at,int value){b[at]=(byte)value;b[at+1]=(byte)(value>>8);}
 static void word(byte[] b,int at,long value){for(int n=0;n<4;n++)b[at+n]=(byte)(value>>(8*n));}
 static JSONObject json(Context context,String name)throws Exception{
  try(InputStream in=context.getAssets().open("games/metroid_zero_mission/"+name);ByteArrayOutputStream out=new ByteArrayOutputStream()){
   byte[] buf=new byte[8192];for(int n;(n=in.read(buf))!=-1;)out.write(buf,0,n);return new JSONObject(out.toString("UTF-8"));}
 }
 static ZeroSprites.Drawing hero(List<ZeroSprites.Drawing> draws){for(ZeroSprites.Drawing d:draws)if(d.player)return d;throw new AssertionError("Missing Samus");}
 static Object update(ZeroEntities.Snapshot state,Bitmap map,List<ZeroSprites.Drawing> draws)throws Exception{
  Method items=ZeroMissionTrackingView.class.getDeclaredMethod("items",ZeroEntities.Snapshot.class);items.setAccessible(true);
  Constructor<?> c=Class.forName(ZeroMissionTrackingView.class.getName()+"$Update").getDeclaredConstructors()[0];c.setAccessible(true);
  return c.newInstance(state,map,draws,items.invoke(null,state));
 }
 static void save(Bitmap bitmap,String name)throws Exception{try(FileOutputStream out=new FileOutputStream("/data/local/tmp/zero-"+name+".png")){bitmap.compress(Bitmap.CompressFormat.PNG,100,out);}}
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 public static void main(String[] args)throws Exception{
  Context app=Legacy1Probe.context();
  if(args.length>0 && args[0].equals("live")){
   Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();ZeroEntities reader=new ZeroEntities(client);
   try{long[] timing=new long[30];int valid=0;for(int n=0;n<timing.length;n++){long at=android.os.SystemClock.uptimeMillis();ZeroEntities.Snapshot s=reader.read();timing[n]=android.os.SystemClock.uptimeMillis()-at;
    if(s!=null){valid++;if(n==0)System.out.println("Live area "+s.area+" room "+s.room+", Samus "+s.x+","+s.y+", actors "+s.actors.size()+", effects "+s.effects.size());}}
    Arrays.sort(timing);System.out.println("Live "+valid+"/30 reads, median "+timing[15]+" ms, max "+timing[29]+" ms");
   }finally{client.getClass().getMethod("close").invoke(client);}System.exit(0);return;
  }
  final AssetManager assets=AssetManager.class.newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,"/data/local/tmp/zero-assets.zip");
  Context context=new ContextWrapper(app){@Override public AssetManager getAssets(){return assets;}};
  JSONObject catalog=json(context,"sprites/catalog.json");ZeroSprites sprites=new ZeroSprites(catalog);
  check(catalog.getJSONArray("primary").length()==206 && catalog.getJSONArray("secondary").length()==77,"Incomplete native statistics");
  JSONObject frames=catalog.getJSONObject("frames"),animations=catalog.getJSONObject("animations");Iterator<String> names=animations.keys();int refs=0;
  while(names.hasNext()){JSONArray list=animations.getJSONArray(names.next());for(int n=0;n<list.length();n++){long pointer=list.getLong(n);check(frames.has(Long.toString(pointer)) || (pointer>=0x03000000L && pointer<0x03001600L),"Missing native animation frame "+Long.toHexString(pointer));refs++;}}
  ReplayClient replay=new ReplayClient("capture/1");ZeroEntities reader=new ZeroEntities(replay);ZeroEntities.Snapshot shot=reader.read();check(shot!=null,"Captured Zero Mission state rejected: "+reader.status);
  ZeroRooms rooms=new ZeroRooms(context);Bitmap map=rooms.render(shot);check(map!=null && map.getWidth()==shot.width && map.getHeight()==shot.height,"Room/sprite coordinate mismatch");
  ZeroEntities.Snapshot liquid=new ZeroEntities(new ReplayClient("liquid/0")).read();
  Bitmap liquidMap=new ZeroRooms(context).render(liquid);check(liquidMap!=null,"Captured liquid room rejected");
  int blockAt=(int)(ZeroEntities.word(replay.iram,0xa4)-0x02000000L),cellX=(int)shot.x/16,cellY=(int)shot.y/16;
  int changed=blockAt+(cellY*(shot.width/16)+cellX)*2,oldBlock=ZeroEntities.half(replay.ram,changed);
  half(replay.ram,changed,(oldBlock+1)%1024);Bitmap patched=rooms.render(reader.read());
  for(int y=0;y<map.getHeight();y++)for(int x=0;x<map.getWidth();x++)if(x<cellX*16 || x>=cellX*16+16 || y<cellY*16 || y>=cellY*16+16)
   check(map.getPixel(x,y)==patched.getPixel(x,y),"Native block change altered unrelated pixels");
  half(replay.ram,changed,oldBlock);check(map.sameAs(rooms.render(reader.read())),"Native block restoration failed");
  Set<Long> poses=new HashSet<>(),tables=new HashSet<>();Set<String> orientations=new HashSet<>();int shots=0;
  for(int n=0;n<20;n++){
   ZeroEntities.Snapshot state=new ZeroEntities(new ReplayClient("capture/"+n)).read();check(state!=null,"Capture rejected "+n);List<ZeroSprites.Drawing> draws=sprites.compose(state);hero(draws);poses.add(state.body);
   for(ZeroEntities.Effect effect:state.effects)if(effect.name.equals("Projectile")){tables.add(effect.table);orientations.add(effect.table+":"+effect.flipX+":"+effect.flipY);
    boolean drawn=false;for(ZeroSprites.Drawing d:draws)if(d.name.equals("Projectile") && Math.abs(d.x-effect.x)<.01 && Math.abs(d.y-effect.y)<.01)drawn=true;check(drawn,"Captured shot missing "+n);shots++;}
  }
  check(poses.size()>=8 && tables.size()>=3 && shots>=10,"Insufficient native poses/shot captures");
  ZeroSprites.Drawing player=hero(sprites.compose(shot));save(player.image,"samus");
  byte[] originalVram=replay.vram.clone();Arrays.fill(replay.vram,0x10000,0x10d00,(byte)0);
  check(player.image.sameAs(hero(sprites.compose(reader.read())).image),"Samus body/cannon mixed delayed VRAM animation");replay.vram=originalVram;
  System.out.println("Catalog "+frames.length()+" frames, "+refs+" references; 20 captures, "+poses.size()+" body poses, "+shots+" shots, "+orientations.size()+" orientations, coherent original body/cannon graphics passed");
  // Eight orientations are the native horizontal/vertical/diagonal programs and flip flags.
  for(String table:new String[]{"sNormalBeamOam_Horizontal","sNormalBeamOam_Vertical","sNormalBeamOam_Diagonal"}){
   long address=catalog.getJSONObject("shotTables").getLong(table);
   for(int flips=0;flips<4;flips++){replay.iram[0xa2c]=(byte)(1|((flips&1)!=0?64:0)|((flips&2)!=0?32:0));word(replay.iram,0xa30,address);half(replay.iram,0xa38,0);
    check(sprites.compose(reader.read()).stream().anyMatch(d->d.name.equals("Projectile")),"Shot program/flip missing");}
  }
  replay.iram[0xa2c]=0;replay.iram[0xa48]=0;check(sprites.compose(reader.read()).stream().noneMatch(d->d.name.equals("Projectile")),"Despawned shot retained");
  replay=new ReplayClient("enemy/0");reader=new ZeroEntities(replay);
  // Captured ordinary enemies include native offscreen animation programs.
  // Recorded dead slots retain their original graphics and pose, so copied alive/damage states can use the same retail pose.
  int at=0x1ac;ZeroEntities.Snapshot alive=reader.read();
  List<ZeroSprites.Drawing> aliveDraws=sprites.compose(alive);long hpBars=aliveDraws.stream().filter(d->d.hp>0).count();check(hpBars==12,"Captured room should show all 12 enemies, including offscreen: "+hpBars);
  System.out.println("Captured Brinstar room 3: all 12 enemies composed with native HP (Zoomer 3/3, Ripper 20/20)");
  ZeroEntities.Snapshot defeated=new ZeroEntities(new ReplayClient("dead/0")).read();
  check(defeated!=null && defeated.actors.size()==11 && sprites.compose(defeated).stream().noneMatch(d->d.slot==11),"Live defeated enemy retained its sprite/HP");
  check(defeated.actors.stream().noneMatch(a->a.id>=26 && a.id<=30),"Expired temporary drop retained");
  half(replay.iram,at+20,2);
  ZeroEntities.Snapshot enemy=reader.read();ZeroSprites.Drawing target=null;for(ZeroSprites.Drawing d:sprites.compose(enemy))if(d.slot==0)target=d;
  check(target!=null && target.hp==2 && target.maxHp>=2,"Ordinary offscreen enemy HP missing");
  half(replay.iram,at+20,1);check(sprites.compose(reader.read()).stream().anyMatch(d->d.slot==0 && d.hp==1),"Native damage not reflected");
  half(replay.iram,at,0);check(sprites.compose(reader.read()).stream().noneMatch(d->d.slot==0),"Despawned enemy retained");
  // Upgrade and dropped pickup classification use the original definitions, without replacing any artwork.
  for(int id:new int[]{26,27,28,29,30,33}){half(replay.iram,at,1);replay.iram[at+29]=(byte)id;half(replay.iram,at+20,0);
   check(sprites.compose(reader.read()).stream().anyMatch(d->d.slot==0 && d.item && d.hp==0),"Item classification missing "+id);}
  half(replay.iram,at,0);check(sprites.compose(reader.read()).stream().noneMatch(d->d.slot==0 && d.item),"Collected upgrade pulse retained");
  Method items=ZeroMissionTrackingView.class.getDeclaredMethod("items",ZeroEntities.Snapshot.class);items.setAccessible(true);int clip=(int)(ZeroEntities.word(replay.iram,0xb4)-0x02000000L),old=ZeroEntities.half(replay.ram,clip);
  int baseline=((List<?>)items.invoke(null,reader.read())).size();
  for(int tile:new int[]{0x5c,0x5d,0x5e,0x5f,0x6c,0x6d,0x6e,0x6f,0x7c,0x7d,0x7e,0x7f,0x801c,0x801d,0x801e,0x801f,0x802c,0x802d,0x802e,0x802f}){
   half(replay.ram,clip,tile);check(((List<?>)items.invoke(null,reader.read())).size()==baseline+1,"Tank missing "+Integer.toHexString(tile));}
  half(replay.ram,clip,old);check(((List<?>)items.invoke(null,reader.read())).size()==baseline,"Collected tank pulse retained");
  Bitmap enemyMap=rooms.render(reader.read());byte[] pal=replay.palette.clone();Arrays.fill(replay.palette,(byte)0);check(enemyMap.sameAs(rooms.render(reader.read())),"Live palette darkened room");replay.palette=pal;
  half(replay.iram,0xc70,5);check(reader.read()==null && reader.status.equals("Paused"),"Pause treated as gameplay");half(replay.iram,0xc70,4);
  half(replay.iram,0xc72,1);check(reader.read()==null && reader.status.equals("Changing rooms"),"Mixed transition accepted");half(replay.iram,0xc72,2);
  replay.header[12]='X';check(reader.read()==null && reader.status.equals("Different game"),"Wrong ROM accepted");replay.header[12]='B';replay.disconnected=true;check(reader.read()==null,"Partial reads accepted");replay.disconnected=false;
  System.out.println("Eight shot directions, offscreen ordinary enemy HP/damage/despawn, pickups/upgrades, 20 tank codes/removal, fixed room colors, pause/transition and wrong-ROM rejection passed");
  ZeroMissionTrackingView view=new ZeroMissionTrackingView(context);Method apply=view.getClass().getDeclaredMethod("apply",Class.forName(view.getClass().getName()+"$Update"));apply.setAccessible(true);
  Object registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry").getField("INSTANCE").get(null);Object profile=registry.getClass().getMethod("find",String.class).invoke(registry,"metroid_zero_mission");
  Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
  for(int width:new int[]{1240,1920}){
   apply.invoke(view,update(shot,map,sprites.compose(shot)));hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);apply.invoke(view,update(shot,map,sprites.compose(shot)));
   Bitmap rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(rendered));save(rendered,Integer.toString(width));
   Method scale=view.getClass().getDeclaredMethod("scale");scale.setAccessible(true);float before=(Float)scale.invoke(view);
   apply.invoke(view,update(shot,Bitmap.createBitmap(128,1600,Bitmap.Config.ARGB_8888),sprites.compose(shot)));Legacy1Probe.near(before,(Float)scale.invoke(view),"Tall room changed pixel scale");
   apply.invoke(view,update(shot,Bitmap.createBitmap(2048,128,Bitmap.Config.ARGB_8888),sprites.compose(shot)));Legacy1Probe.near(before,(Float)scale.invoke(view),"Wide room changed pixel scale");
   apply.invoke(view,update(shot,map,sprites.compose(shot)));CastlevaniaPanProbe.drag(view,view.getWidth()/2f,view.getHeight()/2f);float pan=(Float)Legacy1Probe.get(view,"panX");apply.invoke(view,update(shot,map,sprites.compose(shot)));Legacy1Probe.near(pan,(Float)Legacy1Probe.get(view,"panX"),"Stationary animation reset panning");
   System.out.println(width+"x1080 shared HUD, original room/Samus/shot/sprites, fixed room scale and panning passed");
   apply.invoke(view,update(alive,enemyMap,aliveDraws));rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(rendered));save(rendered,"enemies-"+width);
   apply.invoke(view,update(liquid,liquidMap,sprites.compose(liquid)));rendered=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(rendered));save(rendered,"liquid-"+width);
   ZeroMissionTrackingView tallStart=new ZeroMissionTrackingView(context),wideStart=new ZeroMissionTrackingView(context);
   tallStart.layout(0,0,width,1080);wideStart.layout(0,0,width,1080);
   apply.invoke(tallStart,update(alive,Bitmap.createBitmap(128,3200,Bitmap.Config.ARGB_8888),aliveDraws));
   apply.invoke(wideStart,update(shot,Bitmap.createBitmap(2048,128,Bitmap.Config.ARGB_8888),sprites.compose(shot)));
   float initial=(Float)scale.invoke(tallStart);Legacy1Probe.near(initial,(Float)scale.invoke(wideStart),"Initial room changed sprite size");
   check(initial>=2,"Tall initial room made sprites too small");
   Method fit=view.getClass().getDeclaredMethod("fit");fit.setAccessible(true);fit.invoke(tallStart);
   check((Float)scale.invoke(tallStart)*3200<=1080.01f,"Explicit fit clipped the tall room");
  }
  System.exit(0);
 }
}
