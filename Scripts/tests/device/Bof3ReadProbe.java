import java.lang.reflect.*;
import java.util.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiii.Bof3NativeBattle;
import com.chimeragaming.pixelnavigator.games.breathoffireiii.Bof3FieldState;

/** Read the live tracker path without modifying game RAM or application preferences. */
public class Bof3ReadProbe {
 public static void main(String[] args)throws Exception {
  Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace");
  Object client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor(int.class,space).newInstance(55355,Enum.valueOf((Class)space,"ACHIEVEMENT_RAM"));
  double[] times=new double[12];
  try {
   for(int i=0;i<times.length;i++) {
    long start=System.nanoTime();Object battle=Bof3NativeBattle.read(client);times[i]=(System.nanoTime()-start)/1000000.0;
    Bof3FieldState.Frame field=Bof3FieldState.frame;
    if(field!=null&&(field.camera==null||field.camera.length!=18))throw new AssertionError("Native camera was not sampled with field state");
    System.out.println(String.format(Locale.US,"Sample %d: %.2f ms battle=%s fieldArea=%s clock=%s camera=%s",i,times[i],battle!=null,field==null?"none":String.valueOf(field.area),field==null?"none":String.valueOf(field.clock),field==null?"none":Arrays.toString(field.camera)));
   }
   Arrays.sort(times);System.out.println(String.format(Locale.US,"Live read median %.2f ms, max %.2f ms",(times[5]+times[6])/2,times[11]));
  } finally {client.getClass().getMethod("close").invoke(client);}
 }
}
