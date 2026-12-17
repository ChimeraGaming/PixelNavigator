import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import android.view.View;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.util.*;

/** Isolated object-memory replay and original-artwork rendering. No live memory writes. */
public class UnboundObjectsProbe {
 static final String PKG="com.chimeragaming.pixelnavigator.games.pokemonunbound.";
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static void half(byte[] bytes,int at,int value){bytes[at]=(byte)value;bytes[at+1]=(byte)(value>>8);}
 static void set(Object value,String name,Object item)throws Exception{Field f=value.getClass().getDeclaredField(name);f.setAccessible(true);f.set(value,item);}
 static Object get(Object value,String name)throws Exception{Field f=value.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(value);}
 static class Replay implements AutoCloseable {
  final DatagramSocket socket=new DatagramSocket(0,InetAddress.getByName("127.0.0.1"));
  final byte[] events=new byte[576],sprites=new byte[4352],oam=new byte[1024],vram=new byte[32768],palette=new byte[512];
  final Thread thread;volatile Throwable failure;
  Replay()throws Exception {
   for(int i=0;i<128;i++)half(oam,i*8,0x200);
   half(oam,0,0x8000|60);half(oam,2,0x8000|112);
   half(sprites,0,0x8000|60);half(sprites,2,0x8000|112);
   events[0]=1;events[2]=1;events[8]=(byte)255;events[9]=66;events[10]=3;half(events,16,36);half(events,18,28);
   Arrays.fill(vram,(byte)0x11);half(palette,2,0x7fff);half(palette,34,0x03ff);
   thread=new Thread(()->{while(!socket.isClosed())try {
    DatagramPacket request=new DatagramPacket(new byte[65507],65507);socket.receive(request);
    String[] parts=new String(request.getData(),0,request.getLength(),"US-ASCII").trim().split("\\s+");
    check(parts[0].equals("READ_CORE_MEMORY"),"Replay received a write");
    long address=Long.parseLong(parts[1],16);int count=Integer.parseInt(parts[2]);byte[] base;long origin;
    if(address>=0x07000000L){base=oam;origin=0x07000000L;}
    else if(address>=0x06010000L){base=vram;origin=0x06010000L;}
    else if(address>=0x05000200L){base=palette;origin=0x05000200L;}
    else if(address>=0x02036e38L){base=events;origin=0x02036e38L;}
    else{base=sprites;origin=0x0202063cL;}
    int offset=(int)(address-origin);check(offset>=0 && offset+count<=base.length,"Unexpected replay range");
    StringBuilder response=new StringBuilder(parts[0]+" "+parts[1]);
    for(int i=0;i<count;i++){int b=base[offset+i]&255;response.append(' ').append("0123456789ABCDEF".charAt(b>>4)).append("0123456789ABCDEF".charAt(b&15));}
    byte[] bytes=response.toString().getBytes("US-ASCII");socket.send(new DatagramPacket(bytes,bytes.length,request.getAddress(),request.getPort()));
   }catch(Throwable error){if(!socket.isClosed())failure=error;}},"unbound-object-replay");thread.start();
  }
  public void close()throws Exception{socket.close();thread.join(1000);if(failure!=null)throw new AssertionError(failure);}
 }
 static Context context(String apk)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> c=thread.getDeclaredConstructor();c.setAccessible(true);Object system=c.newInstance();
  Context base=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.android.shell",0);
  AssetManager assets=AssetManager.class.getConstructor().newInstance();AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,apk);
  return new RomVersionsProbe.MemoryContext(base,assets);
 }
 static int opaque(Bitmap bitmap){int count=0;for(int y=0;y<bitmap.getHeight();y++)for(int x=0;x<bitmap.getWidth();x++)if(Color.alpha(bitmap.getPixel(x,y))>0)count++;return count;}
 public static void main(String[] args) {
  try { run(args); } catch(Throwable error) { error.printStackTrace();System.exit(1); }
 }
 static void run(String[] args)throws Exception {
  Context context=context(args[0]);System.out.println("Object probe context ready");Class<?> locationType=Class.forName(PKG+"UnboundLocation");
  Object location=locationType.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(29,21,3,66,0x775014,0xbbac10);
  Class<?> readerType=Class.forName(PKG+"UnboundLiveObjectReader"),clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"),spaceType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
  Class<?> identityType=Class.forName(PKG+"UnboundPlayerOamIdentity"),definitionType=Class.forName(PKG+"UnboundMapObjectDefinition");
  Object identity=identityType.getConstructor(int.class,int.class,int.class,int.class,int.class).newInstance(0,0,0x803c,0x8070,0);
  Object definition=definitionType.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(1,49,0,29,15,0);
  Map<Integer,Object> characters=new HashMap<>();characters.put(1,definition);
  try(Replay replay=new Replay()) {
   Object client=clientType.getConstructor(int.class,spaceType).newInstance(replay.socket.getLocalPort(),spaceType.getField("SYSTEM_MEMORY").get(null));
   Object reader=readerType.getConstructor(clientType).newInstance(client);
   Method read=readerType.getMethod("read",locationType,Map.class,identityType);
   System.out.println("Object probe first read");read.invoke(reader,location,characters,identity);System.out.println("Object probe first read complete");
   check(((Set<?>)readerType.getMethod("authoredIdsToSuppress").invoke(reader)).isEmpty(),"Distant authored NPC suppressed");
   half(replay.oam,8,0x4000|10);half(replay.oam,10,0xc000|150);half(replay.oam,12,0x1020);
   List<?> withEffect=(List<?>)read.invoke(reader,location,characters,identity);
   check(withEffect.size()==1 && !((Map<?,?>)get(reader,"learnedFieldProps")).isEmpty(),"Large effect fixture not rendered: "+withEffect.size());
   half(replay.oam,8,0x200);
   check(((List<?>)read.invoke(reader,location,characters,identity)).isEmpty(),"Removed battle graphic remains cached");
   replay.events[36]=1;replay.events[40]=1;replay.events[41]=49;replay.events[44]=1;replay.events[45]=66;replay.events[46]=3;half(replay.events,52,39);half(replay.events,54,27);
   half(replay.oam,16,0x8000|44);half(replay.oam,18,0x8000|160);half(replay.oam,20,0x3020);
   half(replay.sprites,68,0x8000|44);half(replay.sprites,70,0x8000|160);half(replay.sprites,72,0x3020);
   check(((List<?>)read.invoke(reader,location,characters,identity)).size()==1,"Visible NPC fixture not rendered");
   replay.events[37]=0x20;
   check(((List<?>)read.invoke(reader,location,characters,identity)).isEmpty(),"Hidden NPC retained live cached sprite");
   read.invoke(reader,location,characters,identity);
   Set<?> hidden=(Set<?>)readerType.getMethod("authoredIdsToSuppress").invoke(reader);
   check(hidden.equals(Collections.singleton(1)),"Explicitly hidden NPC not suppressed");
   replay.events[46]=4;read.invoke(reader,location,characters,identity);
   check(((Set<?>)readerType.getMethod("authoredIdsToSuppress").invoke(reader)).isEmpty(),"Other-map NPC suppressed current NPC");
   replay.events[46]=3;replay.events[37]=0x40;half(replay.oam,16,0x200);
   read.invoke(reader,location,characters,identity);
   check(((Set<?>)readerType.getMethod("authoredIdsToSuppress").invoke(reader)).isEmpty(),"Distance culling treated as explicit hiding");
   readerType.getMethod("close").invoke(reader);clientType.getMethod("close").invoke(client);
  }
  System.out.println("Object replay complete");Class<?> catalogType=Class.forName(PKG+"UnboundMapObjectCatalog");Object catalog=catalogType.getConstructor(Context.class).newInstance(context);
  List<?> originals=(List<?>)catalogType.getMethod("objects",locationType).invoke(catalog,location);check(originals.size()==17,"Original field catalog missing");
  Object original=originals.get(0);int graphics=((Number)definitionType.getMethod("getGraphicsId").invoke(original)).intValue();
  check(catalogType.getMethod("sprite",int.class).invoke(catalog,graphics)!=null,"Original NPC artwork missing");
  Class<?> viewType=Class.forName(PKG+"UnboundTrackingView");Class<?> unsafeType=Class.forName("sun.misc.Unsafe");Field uf=unsafeType.getDeclaredField("theUnsafe");uf.setAccessible(true);
  Object view=unsafeType.getMethod("allocateInstance",Class.class).invoke(uf.get(null),viewType);
  Field viewContext=View.class.getDeclaredField("mContext");viewContext.setAccessible(true);viewContext.set(view,context);set(view,"paint",new Paint());set(view,"mapObjectCatalog",catalog);
  Class<?> sceneType=Class.forName(PKG+"UnboundTrackingView$DisplayedMap"),flagsType=Class.forName(PKG+"UnboundFlagSnapshot");Constructor<?> sceneCtor=sceneType.getDeclaredConstructors()[0];sceneCtor.setAccessible(true);
  Method draw=viewType.getDeclaredMethod("drawAuthoredObjects",Canvas.class,sceneType,float.class,float.class,float.class);draw.setAccessible(true);
  try(Replay replay=new Replay()) {
   Object client=clientType.getConstructor(int.class,spaceType).newInstance(replay.socket.getLocalPort(),spaceType.getField("SYSTEM_MEMORY").get(null));
   Class<?> spriteType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.GbaPlayerSpriteReader");
   Object spriteReader=spriteType.getConstructor(clientType,boolean.class).newInstance(client,false);set(view,"playerSpriteReader",spriteReader);
   Method battle=viewType.getDeclaredMethod("hasBattleVisual",List.class);battle.setAccessible(true);
   List<?> stale=Collections.singletonList(new Object());
   half(replay.oam,8,30);half(replay.oam,10,0xc000|150);
   check((Boolean)battle.invoke(view,stale),"Current 64 x 64 battle opponent rejected");
   check(!(Boolean)battle.invoke(view,Collections.emptyList()),"Empty battle data accepted");
   for(int i=0;i<128;i++){half(replay.oam,i*8,0xa0);half(replay.oam,i*8+2,0x130);half(replay.oam,i*8+4,0xc00);}
   check(!(Boolean)battle.invoke(view,stale),"Captured Trainer Card OAM accepted with stale opponent data");
   half(replay.oam,8,30);half(replay.oam,10,0x8000|150);
   check(!(Boolean)battle.invoke(view,stale),"32 x 32 menu icon accepted as battle");
   clientType.getMethod("close").invoke(client);
  }
  badgeRender(context,uf.get(null),unsafeType);
  Bitmap map=BitmapFactory.decodeFile(args[1]);check(map!=null,"Original map missing");
  for(int width:new int[]{1240,1920}) {
   float scale=Math.min(width/(float)map.getWidth(),1080f/map.getHeight());float left=(width-map.getWidth()*scale)/2,top=(1080-map.getHeight()*scale)/2;
   Bitmap layer=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);
   Object scene=sceneCtor.newInstance(location,map,map,Collections.emptyList(),Collections.emptyList(),Collections.singletonList(original),Collections.emptyList(),Collections.emptySet(),null,Collections.emptyList(),null);
   draw.invoke(view,new Canvas(layer),scene,left,top,scale);check(opaque(layer)>100,"Distant original NPC missing at "+width);
   Bitmap render=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(render);canvas.drawColor(Color.rgb(2,7,17));canvas.drawBitmap(map,null,new RectF(left,top,left+map.getWidth()*scale,top+map.getHeight()*scale),new Paint());canvas.drawBitmap(layer,0,0,null);
   try(FileOutputStream out=new FileOutputStream("/data/local/tmp/unbound-npc-"+width+".png")){render.compress(Bitmap.CompressFormat.PNG,100,out);}
   layer.eraseColor(Color.TRANSPARENT);scene=sceneCtor.newInstance(location,map,map,Collections.emptyList(),Collections.emptyList(),Collections.singletonList(original),Collections.emptyList(),Collections.singleton(1),null,Collections.emptyList(),null);
   draw.invoke(view,new Canvas(layer),scene,left,top,scale);check(opaque(layer)==0,"Hidden native NPC resurrected at "+width);
   Object flagged=definitionType.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(1,graphics,0,29,15,45);byte[] standard=new byte[288];standard[45/8]|=1<<(45%8);
   Object flags=flagsType.getConstructor(byte[].class,byte[].class).newInstance(standard,new byte[512]);layer.eraseColor(Color.TRANSPARENT);
   scene=sceneCtor.newInstance(location,map,map,Collections.emptyList(),Collections.emptyList(),Collections.singletonList(flagged),Collections.emptyList(),Collections.emptySet(),flags,Collections.emptyList(),null);
   draw.invoke(view,new Canvas(layer),scene,left,top,scale);check(opaque(layer)==0,"Story-hidden NPC resurrected at "+width);
   Object bedroom=locationType.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(4,7,4,1,0x2d52fc,0xb82858);
   List<?> bedroomObjects=(List<?>)catalogType.getMethod("objects",locationType).invoke(catalog,bedroom);
   check(bedroomObjects.size()==5,"Original bedroom fixture missing");layer.eraseColor(Color.TRANSPARENT);
   scene=sceneCtor.newInstance(bedroom,map,map,Collections.emptyList(),Collections.emptyList(),bedroomObjects,Collections.emptyList(),Collections.emptySet(),flags,Collections.emptyList(),null);
   draw.invoke(view,new Canvas(layer),scene,left,top,scale);check(opaque(layer)==0,"Bedroom script placeholders drawn as extra players at "+width);
   Object scriptOnly=definitionType.getConstructor(int.class,int.class,int.class,int.class,int.class,int.class).newInstance(1,graphics,255,29,15,0);layer.eraseColor(Color.TRANSPARENT);
   scene=sceneCtor.newInstance(location,map,map,Collections.emptyList(),Collections.emptyList(),Collections.singletonList(scriptOnly),Collections.emptyList(),Collections.emptySet(),null,Collections.emptyList(),null);
   draw.invoke(view,new Canvas(layer),scene,left,top,scale);check(opaque(layer)==0,"Script-only template used as authored NPC at "+width);
   layer.recycle();render.recycle();
  }
  System.out.println("PASS: distant NPC fallback, explicit hiding, story flags, bedroom player placeholders, script-only templates and other-map isolation; large battle graphic disappears on next read; original NPC artwork rendered at both Thor sizes. Isolated replay only.");
 }
 static void badgeRender(Context context,Object unsafe,Class<?> unsafeType)throws Exception {
  Bitmap strip;try(InputStream input=context.getAssets().open("games/pokemon_unbound/hud/badges.png")){strip=BitmapFactory.decodeStream(input);}
  check(strip.getWidth()==256 && strip.getHeight()==32,"Complete original badge sheet missing");
  Class<?> hudType=Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView");Object hud=unsafeType.getMethod("allocateInstance",Class.class).invoke(unsafe,hudType);
  Class<?> artworkType=Class.forName(hudType.getName()+"$BadgeArtwork");Constructor<?> ctor=artworkType.getDeclaredConstructor(Bitmap.class,int.class,boolean[].class);ctor.setAccessible(true);
  boolean[] all=new boolean[8];Arrays.fill(all,true);Object artwork=ctor.newInstance(strip,32,all);
  Object lazy=Class.forName("kotlin.InitializedLazyImpl").getConstructor(Object.class).newInstance(artwork);set(hud,"badgeArtwork$delegate",lazy);set(hud,"artworkPaint",new Paint());set(hud,"uiPaint",new Paint());
  ColorMatrix gray=new ColorMatrix();gray.setSaturation(0);set(hud,"unearnedBadgeFilter",new ColorMatrixColorFilter(gray));
  Method draw=hudType.getDeclaredMethod("drawBadges",Canvas.class,RectF.class,boolean[].class);draw.setAccessible(true);
  for(int width:new int[]{1240,1920}) {
   float scale=width/1240f;set(hud,"artScale",scale);RectF bounds=new RectF(160*scale,940,width*.67f,1065);
   for(boolean earned:new boolean[]{true,false}) {
    boolean[] states=new boolean[8];Arrays.fill(states,earned);Bitmap layer=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);draw.invoke(hud,new Canvas(layer),bounds,states);
    float step=(bounds.width()-20*scale)/8;
    for(int i=0;i<8;i++) {
     int left=Math.round(bounds.left+10*scale+i*step),right=Math.round(bounds.left+10*scale+(i+1)*step),x0=width,y0=1080,x1=0,y1=0,maxAlpha=0;
     for(int y=(int)bounds.top;y<(int)bounds.bottom;y++)for(int x=left;x<right;x++){int alpha=Color.alpha(layer.getPixel(x,y));if(alpha>=(earned?128:16)){x0=Math.min(x0,x);x1=Math.max(x1,x+1);y0=Math.min(y0,y);y1=Math.max(y1,y+1);maxAlpha=Math.max(maxAlpha,alpha);}}
     int sx0=32,sy0=32,sx1=0,sy1=0;for(int y=0;y<32;y++)for(int x=0;x<32;x++)if(Color.alpha(strip.getPixel(i*32+x,y))>0){sx0=Math.min(sx0,x);sx1=Math.max(sx1,x+1);sy0=Math.min(sy0,y);sy1=Math.max(sy1,y+1);}
     check(x1>x0 && y1>y0,"Badge missing at "+width);
     float sourceRatio=(sx1-sx0)/(float)(sy1-sy0),renderRatio=(x1-x0)/(float)(y1-y0);
     check(Math.abs(sourceRatio-renderRatio)<.18f,"Badge proportions changed at "+width+" badge "+i+" source "+sourceRatio+" rendered "+renderRatio+" bounds "+x0+","+y0+","+x1+","+y1);
     check(earned?maxAlpha==255:maxAlpha<=32,"Badge earned state changed");
    }
    if(earned){Bitmap render=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(render);canvas.drawColor(Color.rgb(2,7,17));canvas.drawBitmap(layer,0,0,null);try(FileOutputStream out=new FileOutputStream("/data/local/tmp/unbound-badges-"+width+".png")){render.compress(Bitmap.CompressFormat.PNG,100,out);}render.recycle();}
    layer.recycle();
   }
  }
  System.out.println("PASS: original badge proportions and earned/dim states on both Thor screens; current battle sprite recognized, stale Trainer Card opponent rejected.");
  strip.recycle();
 }

}
