import java.lang.reflect.*;
import java.util.*;

/** Read-only timing of the production client's live Monomyth memory transport. */
public final class MonomythMemoryTiming {
    static Method method(Object value,String name,int count)throws Exception{for(Method m:value.getClass().getMethods())if(m.getName().equals(name)&&m.getParameterTypes().length==count)return m;throw new NoSuchMethodException(name);}
    static String summary(List<Long> samples){Collections.sort(samples);return "{\"minMs\":"+samples.get(0)/1000000.0+",\"p50Ms\":"+samples.get(samples.size()/2)/1000000.0+",\"p95Ms\":"+samples.get((samples.size()-1)*95/100)/1000000.0+",\"maxMs\":"+samples.get(samples.size()-1)/1000000.0+"}";}
    public static void main(String[] args)throws Exception{
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=type.getConstructor().newInstance();
        try{Class<?> pair=Class.forName("kotlin.Pair");Constructor<?> ctor=pair.getConstructor(Object.class,Object.class);long[] addresses={0x02038210L,0x020214d0L,0x05000200L,0x07000000L};int[] counts={1024,4352,512,1024};List<Object> ranges=new ArrayList<>();for(int i=0;i<addresses.length;i++)ranges.add(ctor.newInstance(addresses[i],counts[i]));List<Long> single=new ArrayList<>(),batch=new ArrayList<>();int frames=0;
            for(int pass=0;pass<28;pass++){
                long start=System.nanoTime();for(int i=0;i<addresses.length;i++){byte[] raw=(byte[])method(client,"read",2).invoke(client,addresses[i],counts[i]);if(raw==null||raw.length!=counts[i])throw new IllegalStateException("Incomplete sequential live memory");}if(pass>=4)single.add(System.nanoTime()-start);
                start=System.nanoTime();Map<?,?> result=(Map<?,?>)method(client,"readBatch",2).invoke(client,ranges,500L);for(int i=0;i<addresses.length;i++){byte[] raw=(byte[])result.get(addresses[i]);if(raw==null||raw.length!=counts[i])throw new IllegalStateException("Incomplete batched live memory");}if(pass>=4)batch.add(System.nanoTime()-start);frames++;
            }
            System.out.println("{\"passed\":true,\"cycles\":"+frames+",\"samples\":"+single.size()+",\"bytesPerSample\":6912,\"sequential\":"+summary(single)+",\"batched\":"+summary(batch)+"}");
        }finally{method(client,"close",0).invoke(client);}
    }
}
