import android.content.Context;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import com.chimeragaming.pixelnavigator.games.legacyofgoku.*;
import org.json.*;
import java.lang.reflect.*;
import java.io.*;
import java.util.*;

public class Legacy1Probe {
 static final String BASE="games/dragon_ball_z_legacy_of_goku/";
 public static final class ReplayClient {
  final byte[] ram,iram,header; boolean disconnected;
  ReplayClient(String capture)throws Exception {
   ram=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log1-"+capture+"-ram.bin"));
   iram=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log1-"+capture+"-iram.bin"));
   header=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log1-header.bin"));
  }
  public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
   Map<Long,byte[]> result=new HashMap<>();if(disconnected)return result;
   for(Object pair:requests) {
    long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();
    int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
    if(address==0x080000a0L){result.put(address,header.clone());continue;}
    byte[] base=address>=0x03000000L?iram:ram;int at=(int)(address-(address>=0x03000000L?0x03000000L:0x02000000L));
    result.put(address,Arrays.copyOfRange(base,at,at+length));
   }
   return result;
  }
 }
 static Object get(Object object,String name)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(object);}
 static void set(Object object,String name,Object value)throws Exception {Field f=object.getClass().getDeclaredField(name);f.setAccessible(true);f.set(object,value);}
 static void check(boolean value,String text){if(!value)throw new AssertionError(text);}
 static void near(float a,float b,String text){check(Math.abs(a-b)<.02f,text+": "+a+" != "+b);}
 static void word(byte[] b,int at,int value){for(int n=0;n<4;n++)b[at+n]=(byte)(value>>(8*n));}
 static Legacy1State.Actor actor(Legacy1State.Snapshot state,long pointer){for(Legacy1State.Actor a:state.actors)if(a.pointer==pointer)return a;throw new AssertionError("Actor absent");}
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
 static JSONObject json(Context context,String file)throws Exception {
  try(InputStream in=context.getAssets().open(BASE+file)){ByteArrayOutputStream bytes=new ByteArrayOutputStream();byte[] buf=new byte[8192];for(int n;(n=in.read(buf))!=-1;)bytes.write(buf,0,n);return new JSONObject(bytes.toString("UTF-8"));}
 }
 static Bitmap image(Context context,String file)throws Exception {try(InputStream in=context.getAssets().open(BASE+file)){Bitmap image=BitmapFactory.decodeStream(in);check(image!=null,"Missing image");return image;}}
 static List<Object> drawings(Context context,Object session,Legacy1State.Snapshot state,Method select,Constructor<?> draw)throws Exception {
  List<Object> result=new ArrayList<>();for(Legacy1State.Actor a:state.actors){Object art=select.invoke(null,session,a);if(art!=null)result.add(draw.newInstance(a,art,image(context,(String)get(art,"file"))));}return result;
 }
 public static void main(String[] args)throws Exception {
  Context context=context();ReplayClient replay=new ReplayClient("current");Legacy1State reader=new Legacy1State(replay);
  Legacy1State.Snapshot island=reader.read();check(island!=null && island.actors.size()==9 && island.player.pointer==0x02003880L,"Native island/player state rejected");
  check(actor(island,0x02003a00L).type==28 && actor(island,0x02003a40L).type==29,"Native magazines missing");
  Legacy1State.Snapshot later=new Legacy1State(new ReplayClient("now")).read();check(later!=null && later.player.index!=island.player.index,"Native idle animation did not advance");
  replay.disconnected=true;check(reader.read()==null,"Disconnected memory accepted");replay.disconnected=false;
  replay.header[12]='X';check(reader.read()==null,"Wrong ROM accepted");replay.header[12]='A';
  word(replay.iram,0x7b8,0x020038c0);check(reader.read()==null,"NPC replaced controlled player");word(replay.iram,0x7b8,0x02003880);
  word(replay.ram,0x3a00+0x38,0x08002553);Legacy1State.Snapshot collected=reader.read();check(collected!=null && collected.actors.size()==8,"Native pickup callback removal failed");word(replay.ram,0x3a00+0x38,0x08005d05);
  // Mutations below affect copied captures only. Definitions are original ROM bytes.
  byte[] definitions=java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("/data/local/tmp/log1-enemies.bin"));
  word(replay.ram,0x38c0+0x38,0x08005605);word(replay.ram,0x38c0+0x3c,0x02020000);replay.ram[0x20000+0x9a]=2;replay.ram[0x20000+0x9b]=0;
  for(int id=0;id<35;id++) {
   word(replay.ram,0x20000,id);int health=Legacy1State.integer(definitions,id*64+0x38),max=Math.max(1,health);
   word(replay.ram,0x20000+0x4c,health);word(replay.ram,0x20000+0x50,max);word(replay.ram,0x20000+0x54,777);word(replay.ram,0x20000+0x58,999);
   Legacy1State.Snapshot nativeHealth=reader.read();check(nativeHealth!=null && actor(nativeHealth,0x020038c0L).hp==health && actor(nativeHealth,0x020038c0L).maxHp==max,"Original enemy HP definition failed: "+id);
  }
  word(replay.ram,0x20000,1);word(replay.ram,0x20000+0x4c,30);word(replay.ram,0x20000+0x50,100);Legacy1State.Snapshot injured=reader.read();check(actor(injured,0x020038c0L).hp==30,"Damage read used Ki instead of HP");
  word(replay.ram,0x20000+0x4c,0);Legacy1State.Snapshot dead=reader.read();check(dead!=null && actor(dead,0x020038c0L).hp==0,"Death rejected valid native state");
  word(replay.ram,0x20000+0x4c,30);word(replay.ram,0x38c0+0x38,0x080057a9);Legacy1State.Snapshot friendly=reader.read();check(actor(friendly,0x020038c0L).maxHp==0,"Friendly NPC received HP");
  System.out.println("Captured island magazines, native idle changes, player identity, partial/wrong-ROM rejection and copied pickup removal passed; all 35 original enemy HP definitions, damage/death and NPC exclusion passed");
  LegacyOfGokuTrackingView view=new LegacyOfGokuTrackingView(context);Class<?> sessionClass=Class.forName(view.getClass().getName()+"$Session"),artClass=Class.forName(view.getClass().getName()+"$Art"),areaClass=Class.forName(view.getClass().getName()+"$Area"),drawClass=Class.forName(view.getClass().getName()+"$DrawActor");
  Constructor<?> sessionCtor=sessionClass.getDeclaredConstructor();sessionCtor.setAccessible(true);Object session=sessionCtor.newInstance();
  Constructor<?> artCtor=artClass.getDeclaredConstructor(JSONObject.class);artCtor.setAccessible(true);Constructor<?> drawCtor=drawClass.getDeclaredConstructors()[0];drawCtor.setAccessible(true);Constructor<?> areaCtor=areaClass.getDeclaredConstructors()[0];areaCtor.setAccessible(true);
  JSONObject catalog=json(context,"sprites/catalog.json");Map<String,Object> frames=(Map<String,Object>)get(session,"frames");Iterator<String> keys=catalog.getJSONObject("frames").keys();while(keys.hasNext()){String k=keys.next();frames.put(k,artCtor.newInstance(catalog.getJSONObject("frames").getJSONObject(k)));}
  Map<Long,long[]> tables=(Map<Long,long[]>)get(session,"tables");keys=catalog.getJSONObject("tables").keys();while(keys.hasNext()){String k=keys.next();JSONArray a=catalog.getJSONObject("tables").getJSONArray(k);long[] values=new long[4];for(int i=0;i<4;i++)values[i]=a.getLong(i);tables.put(Long.parseLong(k,16),values);}
  Map<Integer,Object> props=(Map<Integer,Object>)get(session,"props");keys=catalog.getJSONObject("props").keys();while(keys.hasNext()){String k=keys.next();props.put(Integer.parseInt(k),artCtor.newInstance(catalog.getJSONObject("props").getJSONObject(k)));}
  check(props.size()==34,"Not all original pickup types are available");
  Map<Long,Object> effects=(Map<Long,Object>)get(session,"effects");keys=catalog.getJSONObject("effects").keys();while(keys.hasNext()){String k=keys.next();JSONObject effect=catalog.getJSONObject("effects").getJSONObject(k);effects.put(Long.parseLong(effect.getString("graphics"),16),artCtor.newInstance(effect));}

  Method select=view.getClass().getDeclaredMethod("art",sessionClass,Legacy1State.Actor.class);select.setAccessible(true);
  Method apply=view.getClass().getDeclaredMethod("apply",Legacy1State.Snapshot.class,areaClass,Bitmap.class,List.class);apply.setAccessible(true);Method scale=view.getClass().getDeclaredMethod("scale");scale.setAccessible(true);Method healthBounds=view.getClass().getDeclaredMethod("healthBounds",drawClass);healthBounds.setAccessible(true);Method bitmap=view.getClass().getDeclaredMethod("bitmap",String.class);bitmap.setAccessible(true);
  JSONObject mapJson=json(context,"maps/catalog.json").getJSONArray("maps").getJSONObject(0);Object area=areaCtor.newInstance(mapJson);Bitmap map=BitmapFactory.decodeFile("/data/local/tmp/log1-map.png");check(map!=null && map.getWidth()==480 && map.getHeight()==320,"Original replay map failed to load");
  List<Object> islandActors=drawings(context,session,island,select,drawCtor);check(islandActors.size()==8,"Native actors/items did not all resolve artwork");
  ReplayClient field=new ReplayClient("orbs");Legacy1State fieldReader=new Legacy1State(field);Legacy1State.Snapshot fieldState=fieldReader.read();check(fieldState!=null,"Captured forest state failed");
  List<Object> fieldActors=drawings(context,session,fieldState,select,drawCtor);int fieldItems=0,fieldEnemies=0,fieldScenery=0;
  for(Object draw:fieldActors){Object art=get(draw,"art");Legacy1State.Actor a=(Legacy1State.Actor)get(draw,"actor");if((Boolean)get(art,"item"))fieldItems++;if(a.hp>0)fieldEnemies++;if(a.callback==0x0800689bL)fieldScenery++;}
  check(fieldItems==7 && fieldEnemies==36 && fieldScenery==14,"Forest live item/enemy/scenery classification failed: "+fieldItems+"/"+fieldEnemies+"/"+fieldScenery);
  Legacy1State.Actor charge=actor(fieldState,0x02004440L);check(charge.type==31 && charge.x==864 && charge.y==376 && charge.callback==0x0800d03dL,"Visible native green charge coordinates/type changed");
  for(int type=31;type<=33;type++){field.ram[0x4440+0x14]=(byte)type;Object art=select.invoke(null,session,actor(fieldReader.read(),0x02004440L));check(art==props.get(type) && (Boolean)get(art,"item"),"Flight-charge color not classified as an item: "+type);}
  field.ram[0x4440+0x14]=31;word(field.ram,0x4440+0x38,0x0800d11d);Legacy1State.Snapshot cooldown=fieldReader.read();check(cooldown!=null && select.invoke(null,session,actor(cooldown,0x02004440L))==null,"Collected charge remains available during respawn cooldown");
  word(field.ram,0x4440+0x38,0x0800d03d);check(select.invoke(null,session,actor(fieldReader.read(),0x02004440L))==props.get(31),"Native charge respawn failed");
  JSONObject fieldJson=json(context,"maps/catalog.json").getJSONArray("maps").getJSONObject(2);Object fieldArea=areaCtor.newInstance(fieldJson);Bitmap fieldMap=BitmapFactory.decodeFile("/data/local/tmp/log1-orbs-map.png");check(fieldMap!=null && fieldMap.getWidth()==1200 && fieldMap.getHeight()==800,"Original forest map failed to load");
  System.out.println("Captured forest: three flight charges, three health herbs, one Senzu Bean, 36 living enemies and 14 destructibles; copied all-color/cooldown/respawn checks passed");

  ReplayClient poses=new ReplayClient("current");word(poses.ram,0x3880+8,0x08014670);poses.ram[0x3880+0x12]=0;
  Bitmap first=null;for(int direction=0;direction<4;direction++) {
   poses.ram[0x3880+0x13]=(byte)direction;Legacy1State.Snapshot pose=new Legacy1State(poses).read();Object art=select.invoke(null,session,pose.player);check(art!=null,"Native direction missing");Bitmap current=image(context,(String)get(art,"file"));if(direction==0)first=current;else check(!current.sameAs(first),"Facing retained first pose");
  }
  poses.ram[0x3880+0x13]=0;poses.ram[0x3880+0x12]=1;Object animated=select.invoke(null,session,new Legacy1State(poses).read().player);check(animated!=null && !first.sameAs(image(context,(String)get(animated,"file"))),"Animation index retained previous pixels");
  System.out.println("All four native facing frames and immediate animation index selection passed; installed builtin sprite catalog and original replay map load successfully");
  Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"dragon_ball_z_legacy_of_goku");Class<?> function=Class.forName("kotlin.jvm.functions.Function0");Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class<?>[]{function},(o,m,a)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
  View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,view,callback);
  for(int width:new int[]{1240,1920}) {
   set(view,"map",map);set(view,"zoom",1f);apply.invoke(view,island,area,map,islandActors);hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));hud.layout(0,0,width,1080);apply.invoke(view,island,area,map,islandActors);
   Bitmap render=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(render));try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy1-"+width+".png")){render.compress(Bitmap.CompressFormat.PNG,100,out);}render.recycle();
   set(view,"zoom",4f);apply.invoke(view,island,area,map,islandActors);Method center=view.getClass().getDeclaredMethod("center");center.setAccessible(true);center.invoke(view);CastlevaniaPanProbe.drag(view,view.getWidth()/2f,view.getHeight()/2f);check(!(Boolean)get(view,"following"),"Zoomed drag did not suspend following");float manualX=(Float)get(view,"panX"),manualY=(Float)get(view,"panY");
   for(int n=0;n<20;n++){apply.invoke(view,island,area,map,islandActors);near((Float)get(view,"panX"),manualX,"Stationary frame resets X");near((Float)get(view,"panY"),manualY,"Stationary frame resets Y");}
   CastlevaniaPanProbe.pinch(view,view.getWidth()/2f,view.getHeight()/2f);float retained=(Float)get(view,"zoom");check(retained>4,"Pinch failed");
   ReplayClient moving=new ReplayClient("current");moving.ram[0x3880+0x20]+=5;Legacy1State.Snapshot moved=new Legacy1State(moving).read();apply.invoke(view,moved,area,map,drawings(context,session,moved,select,drawCtor));check((Boolean)get(view,"following"),"Movement does not resume following");near((Float)get(view,"zoom"),retained,"Movement changed zoom");
   Object enemyDraw=null;List<Object> injuredActors=drawings(context,session,injured,select,drawCtor);for(Object draw:injuredActors)if(((Legacy1State.Actor)get(draw,"actor")).hp>0)enemyDraw=draw;check(enemyDraw!=null,"Enemy art absent");
   float barWidth=0;for(float zoom:new float[]{1,4}) {
    set(view,"zoom",zoom);apply.invoke(view,injured,area,map,injuredActors);RectF bar=(RectF)healthBounds.invoke(view,enemyDraw);if(barWidth==0)barWidth=bar.width();else near(barWidth,bar.width(),"HP bar scales with zoom");
    Object art=get(enemyDraw,"art");Legacy1State.Actor enemy=(Legacy1State.Actor)get(enemyDraw,"actor");float factor=(Float)scale.invoke(view);near(bar.bottom,(Float)get(view,"panY")+(enemy.y+(Integer)get(art,"y")+(Integer)get(enemyDraw,"visibleTop"))*factor-3*context.getResources().getDisplayMetrics().density,"HP anchor not above opaque head");
    set(view,"panX",(Float)get(view,"panX")+view.getWidth()/2f-bar.centerX());set(view,"panY",(Float)get(view,"panY")+view.getHeight()/2f-bar.centerY());bar=(RectF)healthBounds.invoke(view,enemyDraw);
    Bitmap content=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(content));check(content.getPixel((int)(bar.left+bar.width()*.15f),(int)bar.centerY())==Color.rgb(245,74,53),"Native HP fill absent");check(content.getPixel((int)(bar.left+bar.width()*.7f),(int)bar.centerY())==Color.rgb(79,31,30),"HP ratio incorrect");content.recycle();
   }
   Bitmap clear=Bitmap.createBitmap(480,320,Bitmap.Config.ARGB_8888);view.setBackgroundColor(Color.TRANSPARENT);set(view,"zoom",1f);Object loot=null;for(Object draw:islandActors)if((Boolean)get(get(draw,"art"),"item")){loot=draw;break;}check(loot!=null,"Item art absent");
   set(view,"map",clear);apply.invoke(view,island,area,clear,Collections.singletonList(loot));Object art=get(loot,"art");Legacy1State.Actor item=(Legacy1State.Actor)get(loot,"actor");float factor=(Float)scale.invoke(view),cx=view.getWidth()/2f,cy=view.getHeight()/2f;
   set(view,"panX",cx-(item.x+(Integer)get(art,"x")+(Integer)get(art,"width")/2f)*factor);set(view,"panY",cy-(item.y+(Integer)get(art,"y")+(Integer)get(art,"height")/2f)*factor);
   Bitmap pulse=Bitmap.createBitmap(view.getWidth(),view.getHeight(),Bitmap.Config.ARGB_8888);view.draw(new Canvas(pulse));int gold=0;float halfW=(Integer)get(art,"width")*factor/2,halfH=(Integer)get(art,"height")*factor/2;
   for(int y=0;y<pulse.getHeight();y++)for(int x=0;x<pulse.getWidth();x++)if(Math.abs(x-cx)>halfW+1 || Math.abs(y-cy)>halfH+1){int color=pulse.getPixel(x,y);if(Color.alpha(color)>0 && Color.red(color)>240 && Color.green(color)>195 && Color.green(color)<225 && Color.blue(color)<85)gold++;}check(gold>30,"Item gold pulse absent");
   set(view,"actors",Collections.emptyList());pulse.eraseColor(Color.TRANSPARENT);view.draw(new Canvas(pulse));check(pulse.sameAs(Bitmap.createBitmap(pulse.getWidth(),pulse.getHeight(),Bitmap.Config.ARGB_8888)),"Removed item left its pulse");pulse.recycle();clear.recycle();view.setBackgroundColor(Color.rgb(2,15,23));
   System.out.println(width+"x1080: island actors/items, native HP ratio and fixed bar/head anchor, item pulse/removal, stationary drag/pinch and movement-follow passed");
   set(view,"map",fieldMap);set(view,"zoom",1f);apply.invoke(view,fieldState,fieldArea,fieldMap,fieldActors);
   Bitmap fieldRender=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);hud.draw(new Canvas(fieldRender));try(FileOutputStream out=new FileOutputStream("/data/local/tmp/legacy1-orbs-"+width+".png")){fieldRender.compress(Bitmap.CompressFormat.PNG,100,out);}fieldRender.recycle();
   Method itemCount=view.getClass().getDeclaredMethod("itemCount");itemCount.setAccessible(true);check((Integer)itemCount.invoke(view)==7,"Forest item counter not updated");
   apply.invoke(view,cooldown,fieldArea,fieldMap,drawings(context,session,cooldown,select,drawCtor));check((Integer)itemCount.invoke(view)==6,"Collected charge counter failed");
   apply.invoke(view,fieldState,fieldArea,fieldMap,fieldActors);check((Integer)itemCount.invoke(view)==7,"Charge respawn counter failed");
   System.out.println(width+"x1080: original forest items/pulses, native 36-enemy HP bars, item counter 7 to 6 on charge collection and 7 on native respawn");

  }
  ((java.util.concurrent.ScheduledExecutorService)get(session,"worker")).shutdownNow();
  Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();Legacy1State live=new Legacy1State(client);long[] times=new long[300];int success=0;Set<String> selected=new HashSet<>();
  for(int i=0;i<times.length;i++){long start=android.os.SystemClock.uptimeMillis();Legacy1State.Snapshot state=live.read();times[i]=android.os.SystemClock.uptimeMillis()-start;if(state!=null){success++;for(Legacy1State.Actor a:state.actors){Object art=select.invoke(null,session,a);if(a.graphics<109)check(art!=null,"Live native pose not extracted: "+Long.toHexString(a.table)+" dir="+a.direction+" index="+a.index);selected.add(a.pointer+":"+a.table+":"+a.direction+":"+a.index);}}}
  client.getClass().getMethod("close").invoke(client);Arrays.sort(times);check(success>=290,"Live reads failed: "+success+"/300");System.out.println("Live ALGE: "+success+"/300, median="+times[150]+"ms, p95="+times[284]+"ms, max="+times[299]+"ms, "+selected.size()+" native poses");
 }
}
