import android.content.Context;
import java.lang.reflect.*;
import java.util.*;

/** Read-only timing against the running emulator. Does not change settings or game state. */
public class UnboundLiveObjectsProbe {
 public static void main(String[] args) {
  try { run(args); } catch(Throwable error) { error.printStackTrace();System.exit(1); }
 }
 static void run(String[] args)throws Exception {
  Context context=UnboundObjectsProbe.context(args[0]);String pkg=UnboundObjectsProbe.PKG;
  Class<?> clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=clientType.getConstructor().newInstance();
  Class<?> stateType=Class.forName(pkg+"UnboundStateReader"),objectsType=Class.forName(pkg+"UnboundLiveObjectReader"),catalogType=Class.forName(pkg+"UnboundMapObjectCatalog"),locationType=Class.forName(pkg+"UnboundLocation"),identityType=Class.forName(pkg+"UnboundPlayerOamIdentity");
  Object stateReader=stateType.getConstructor(clientType).newInstance(client),reader=objectsType.getConstructor(clientType).newInstance(client),catalog=catalogType.getConstructor(Context.class).newInstance(context);
  Class<?> spriteType=Class.forName("com.chimeragaming.pixelnavigator.games.gba.GbaPlayerSpriteReader");Object spriteReader=spriteType.getConstructor(clientType,boolean.class).newInstance(client,false);
  List<Long> visualTimes=new ArrayList<>();int battleVisuals=0;
  Class<?> batching=Class.forName("com.chimeragaming.pixelnavigator.ui.UnboundMemoryFrame");
  boolean batch=args.length>1 && args[1].equals("batch");List<Long> batches=new ArrayList<>();int hits=0,misses=0;
  List<Long> times=new ArrayList<>();int sprites=0,transitions=0;Object last=null;
  try {
   for(int i=0;i<30;i++) {
    long sampleStart=System.nanoTime();if(batch)batching.getMethod("begin",Object.class).invoke(null,client);
    try {
    long visualStart=System.nanoTime();if((Boolean)spriteType.getMethod("hasBattleOpponentSprite",int.class).invoke(spriteReader,64))battleVisuals++;visualTimes.add((System.nanoTime()-visualStart)/1000000L);
    long start=System.nanoTime();Object state=stateType.getMethod("readOverworldState").invoke(stateReader);
    if(state==null){transitions++;continue;}
    Object location=state.getClass().getMethod("getLocation").invoke(state);int sprite=((Number)state.getClass().getMethod("getPlayerSpriteId").invoke(state)).intValue();
    Object frame=objectsType.getMethod("readPlayerFrame",int.class).invoke(reader,sprite);if(frame==null){transitions++;continue;}
    Map<Integer,Object> characters=new HashMap<>();for(Object definition:(List<?>)catalogType.getMethod("objects",locationType).invoke(catalog,location))characters.put(((Number)definition.getClass().getMethod("getLocalId").invoke(definition)).intValue(),definition);
    Object identity=frame.getClass().getMethod("getIdentity").invoke(frame);
    List<?> live=(List<?>)objectsType.getMethod("read",locationType,Map.class,identityType).invoke(reader,location,characters,identity);sprites=Math.max(sprites,live.size());last=location;
    times.add((System.nanoTime()-start)/1000000L);
    } finally {if(batch){hits+=((Number)batching.getMethod("hits").invoke(null)).intValue();misses+=((Number)batching.getMethod("misses").invoke(null)).intValue();batching.getMethod("end").invoke(null);batches.add((System.nanoTime()-sampleStart)/1000000L);}}
   }
  } finally {objectsType.getMethod("close").invoke(reader);clientType.getMethod("close").invoke(client);}
  Collections.sort(visualTimes);System.out.println("READ ONLY: fresh hardware battle sprite check "+battleVisuals+"/30 positives; median "+visualTimes.get(15)+" ms, p95 "+visualTimes.get(28)+" ms, max "+visualTimes.get(29)+" ms. No added polling delay.");
  if(batch){Collections.sort(batches);System.out.println("BATCHED TOTAL: median "+batches.get(15)+" ms, p95 "+batches.get(28)+" ms, max "+batches.get(29)+" ms; "+hits+" cached reads, "+misses+" fresh fallbacks. Includes snapshot transfer and sprite rendering.");}
  if(times.isEmpty()){System.out.println("Live game currently in transition, menu or battle; no confirmed overworld frames available.");return;}
  Collections.sort(times);System.out.println("READ ONLY: "+times.size()+"/30 confirmed overworld samples, "+transitions+" transition samples; median "+times.get(times.size()/2)+" ms, p95 "+times.get(Math.min(times.size()-1,(int)Math.ceil(times.size()*0.95)-1))+" ms, max "+times.get(times.size()-1)+" ms; up to "+sprites+" live map sprites. "+last);
 }
}
