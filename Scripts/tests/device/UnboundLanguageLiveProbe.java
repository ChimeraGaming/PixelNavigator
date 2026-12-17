import android.content.Context;
import java.lang.reflect.*;
import java.util.*;

/** Read-only language and saved party names from the running emulator. */
public class UnboundLanguageLiveProbe {
 public static void main(String[] args){try{run(args);System.exit(0);}catch(Throwable error){error.printStackTrace();System.exit(1);}}
 static void run(String[] args)throws Exception{
  Context context=UnboundObjectsProbe.context(args[0]);Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");Object game=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"pokemon_unbound");
  Class<?> names=Class.forName("com.chimeragaming.pixelnavigator.ui.UnboundNames");names.getMethod("initialize",Context.class,Object.class).invoke(null,context,game);
  Class<?> clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=clientType.getConstructor().newInstance();
  try{
   List<Long> times=new ArrayList<>();for(int i=0;i<30;i++){long start=System.nanoTime();names.getMethod("refresh",Context.class,Object.class).invoke(null,context,client);times.add((System.nanoTime()-start)/1000000L);}
   String language=(String)names.getMethod("language",Object.class).invoke(null,game);UnboundLanguageProbe.check(language.equals("fr"),"Running French ROM signature not recognized");
   Class<?> contracts=Class.forName("com.chimeragaming.pixelnavigator.games.pokemon.PokemonLiveContracts");Object contract=contracts.getMethod("find",String.class).invoke(contracts.getField("INSTANCE").get(null),"pokemon_unbound");Object partyContract=UnboundLanguageProbe.call(contract,"getParty"),reader=partyContract.getClass().getMethod("reader",clientType).invoke(partyContract,client);
   List<?> party=(List<?>)UnboundLanguageProbe.call(reader,"readPartyOrNull");UnboundLanguageProbe.check(party!=null && !party.isEmpty(),"Live party unavailable");List<String> labels=new ArrayList<>();for(Object pokemon:party){String nickname=(String)UnboundLanguageProbe.call(pokemon,"getNickname");UnboundLanguageProbe.check(nickname!=null && !nickname.isEmpty(),"Live saved name missing");labels.add(nickname);}
   Collections.sort(times);System.out.println("READ ONLY: running French ROM recognized; saved party names "+labels+". Language read median "+times.get(15)+" ms, p95 "+times.get(28)+" ms, max "+times.get(29)+" ms. No added polling delay or game writes.");
  }finally{clientType.getMethod("close").invoke(client);}
 }
}
