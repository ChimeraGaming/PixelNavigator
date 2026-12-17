import com.chimeragaming.pixelnavigator.games.castlevaniacotm.*;
import java.util.*;
import java.nio.file.*;
public class CotmTimingProbe {
 public static void main(String[] args)throws Exception {
  Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
  Map<Integer,Integer> types=new HashMap<>();for(String row:Files.readAllLines(Paths.get(args[0]))){String[] cols=row.split(" ");types.put(Integer.parseInt(cols[0]),Integer.parseInt(cols[1]));}
  long[] times=new long[20];int success=0,count=0,flips=0;
  try{for(int i=0;i<20;i++){
   long start=System.nanoTime();Map<Long,byte[]> snapshot=CotmEntities.snapshot(client);
   if(snapshot!=null){success++;List<CotmEntities.Entity> actors=CotmEntities.parse(snapshot,types);count=actors.size();flips=0;for(CotmEntities.Entity actor:actors)if(actor.flipX)flips++;}
   times[i]=(System.nanoTime()-start)/1000000;
  }Arrays.sort(times);System.out.println("CotM full snapshots="+success+"/20; native actors="+count+", flipped="+flips+"; median="+times[10]+"ms; max="+times[19]+"ms");}
  finally{client.getClass().getMethod("close").invoke(client);}
 }
}
