import com.chimeragaming.pixelnavigator.games.metroidfusion.*;
import java.lang.reflect.*;
import java.nio.file.*;
import java.util.*;

public class FusionLiveCapture {
 public static final class RecordingClient {
  final Object client;final Method read;final Map<Long,byte[]> captures=new HashMap<>();
  RecordingClient()throws Exception {client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();read=client.getClass().getMethod("readBatch",List.class,long.class);}
  @SuppressWarnings("unchecked") public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {Map<Long,byte[]> values=(Map<Long,byte[]>)read.invoke(client,requests,timeout);captures.putAll(values);return values;}
  void save(String prefix)throws Exception {
   byte[] ram=new byte[0x40000],iram=new byte[0x8000],pal=new byte[1024],vram=new byte[0x8000];
   for(Map.Entry<Long,byte[]> e:captures.entrySet()){long at=e.getKey();byte[] target;long base;
    if(at>=0x06010000L && at<0x06018000L){target=vram;base=0x06010000L;}
    else if(at>=0x05000000L && at<0x05000400L){target=pal;base=0x05000000L;}
    else if(at>=0x03000000L && at<0x03008000L){target=iram;base=0x03000000L;}
    else if(at>=0x02000000L && at<0x02040000L){target=ram;base=0x02000000L;}else continue;
    System.arraycopy(e.getValue(),0,target,(int)(at-base),e.getValue().length);
   }
   String root="/data/local/tmp/fusion-"+prefix;
   Files.write(Paths.get(root+"-iram.bin"),iram);Files.write(Paths.get(root+"-ram.bin"),ram);Files.write(Paths.get(root+"-pal.bin"),pal);Files.write(Paths.get(root+"-vram.bin"),vram);
  }
 }
 public static void main(String[] args)throws Exception {
  RecordingClient client=new RecordingClient();FusionEntities reader=new FusionEntities(client);Set<Long> bodies=new HashSet<>();Set<String> effects=new HashSet<>();int count=0;long until=android.os.SystemClock.uptimeMillis()+20000;
  try{while(android.os.SystemClock.uptimeMillis()<until){FusionEntities.Snapshot s=reader.read();if(s==null)continue;bodies.add(s.body);
    for(FusionEntities.Effect e:s.effects){effects.add(e.name+":"+e.table+":"+e.frame);if(e.name.equals("Projectile") && count==0){client.save("shot");count++;System.out.println("Captured shot at "+e.x+","+e.y+" native table "+Long.toHexString(e.table)+" frame "+e.frame);}}
   }System.out.println("Observed "+bodies.size()+" Samus poses, "+effects.size()+" native effect/animation frames; saved shots="+count);
  }finally{client.client.getClass().getMethod("close").invoke(client.client);}
 }
}
