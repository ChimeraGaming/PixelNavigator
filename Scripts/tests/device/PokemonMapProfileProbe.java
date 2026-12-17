import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

/** Verify installed map profiles and replay a captured Palimpsest event, without network access. */
public final class PokemonMapProfileProbe {
 static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
 static Object get(Object o,String name)throws Exception{return o.getClass().getMethod(name).invoke(o);}
 static void set(Object o,String name,Object value)throws Exception{Field f=o.getClass().getDeclaredField(name);f.setAccessible(true);f.set(o,value);}
 public static void main(String[] args)throws Exception{
  Class<?> configs=Class.forName("com.chimeragaming.pixelnavigator.games.generic.FireRedGameConfigs");Object all=configs.getField("INSTANCE").get(null);Method find=configs.getMethod("find",String.class);
  String[] names={"pokemon_hearth","pokemon_dreamstone_mysteries","pokemon_elite_redux","pokemon_emerald_seaglass","pokemon_palimpsest"};long[] sb1={0x030051f4L,0x030069e8L,0x0300340cL,0x030051b8L,0x03004854L};long[] sb2={0x030051f0L,0x030069e4L,0x03003410L,0x030051bcL,0x03004850L};
  long[] events={0x02001690L,0x0200183cL,0x02021dbcL,0x0200564cL,0x02005cb0L};long[] flags={0x123cL,0x148cL,0x1978L,0x13c0L,0xd34L};
  for(int i=0;i<names.length;i++){Object c=find.invoke(all,names[i]);check((Long)get(c,"getSaveBlockPointer")==sb1[i],names[i]+" SB1");check((Long)get(c,"getSaveBlock2Pointer")==sb2[i],names[i]+" SB2");check((Boolean)get(c,"getPreferSaveBlockLocation"),names[i]+" location source");check((Long)get(c,"getFlagsOffset")==flags[i],names[i]+" native flags");check((Boolean)get(c,"getSceneSpritesSupported"),names[i]+" live actors enabled");Object l=get(c,"getSceneLayout");check((Long)get(l,"getObjectEventsAddress")==events[i],names[i]+" native actors");check((Integer)get(l,"getGraphicsIdOffset")==4 && (Boolean)get(l,"getGraphicsIdIs16Bit"),names[i]+" native graphics field");}
  Object config=find.invoke(all,"pokemon_palimpsest"),layout=get(config,"getSceneLayout");check((Long)get(layout,"getObjectEventsAddress")==0x02005cb0L,"Palimpsest event address");check((Integer)get(layout,"getGraphicsIdOffset")==4,"Native graphics offset");check((Boolean)get(layout,"getGraphicsIdIs16Bit"),"Native graphics width");check((Integer)get(layout,"getObjectEventSize")==36,"Native event stride");check((Boolean)get(layout,"getMatchPlayerAtScreenCenter"),"Native player anchor");
  Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field singleton=unsafe.getDeclaredField("theUnsafe");singleton.setAccessible(true);Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.games.pokemonclover.GbaOverworldSceneReader");Object reader=unsafe.getMethod("allocateInstance",Class.class).invoke(singleton.get(null),type);set(reader,"layout",layout);
  byte[] ram=Files.readAllBytes(Paths.get(args[0]));Method decode=type.getDeclaredMethod("readEvent",byte[].class,int.class,int.class);decode.setAccessible(true);Object event=decode.invoke(reader,Arrays.copyOfRange(ram,0x5cb0,0x5cb0+36),0,0);
  check(event!=null,"Captured active event");check((Boolean)get(event,"isPlayer"),"Captured player identity");check((Integer)get(event,"getMapX")==12 && (Integer)get(event,"getMapY")==8,"Captured player coordinates");check((Integer)get(event,"getGraphicsId")==0,"Captured native graphics ID");
  Object npc=decode.invoke(reader,Arrays.copyOfRange(ram,0x5cb0+36,0x5cb0+72),1,0);check(npc!=null && !(Boolean)get(npc,"isPlayer"),"Captured NPC identity");check((Integer)get(npc,"getGraphicsId")==182,"Captured NPC graphics ID");
  for(String id:args[1].split(","))find.invoke(all,id);
  System.out.println("Installed Pokemon profiles initialized; five native location, actor and flag layouts plus captured Palimpsest player/NPC identities passed. No live RAM writes or network client.");
 }
}
