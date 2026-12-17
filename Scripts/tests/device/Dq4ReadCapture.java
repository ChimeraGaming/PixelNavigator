import java.io.*;
import java.lang.reflect.*;
import java.util.*;
public final class Dq4ReadCapture {
 public static void main(String[] args)throws Exception {
  if(args.length!=1||!args[0].matches("/data/local/tmp/dq4-item-audit/[a-z0-9-]+-ram\\.bin"))throw new IllegalArgumentException("Private RAM capture filename required");
  File target=new File(args[0]);if(target.exists())throw new IOException("Preserve prior capture");target.getParentFile().mkdirs();
  Class<?> space=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"),type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=type.getConstructor(int.class,space).newInstance(55355,space.getField("ACHIEVEMENT_RAM").get(null));
  Constructor<?> pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);Method read=type.getMethod("readBatch",List.class,long.class);byte[] ram=new byte[2097152];long start=System.nanoTime();
  try{for(int at=0;at<ram.length;at+=32768){List<Object> ranges=new ArrayList<>();for(int n=0;n<32768;n+=1024)ranges.add(pair.newInstance((long)at+n,1024));Map<?,?> rows=(Map<?,?>)read.invoke(client,ranges,1500L);for(int n=0;n<32768;n+=1024){byte[] bytes=(byte[])rows.get((long)at+n);if(bytes==null||bytes.length!=1024)throw new IOException("Incomplete RAM read at "+Integer.toHexString(at+n));System.arraycopy(bytes,0,ram,at+n,1024);}}
   try(FileOutputStream out=new FileOutputStream(target)){out.write(ram);}System.out.println("Captured "+ram.length+" bytes read-only in "+(System.nanoTime()-start)/1000000+"ms");
  }finally{type.getMethod("close").invoke(client);}
 }
}
