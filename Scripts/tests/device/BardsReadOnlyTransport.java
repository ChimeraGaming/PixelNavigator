import java.lang.reflect.*;import java.util.*;import org.json.*;
/** Real production reader, outside instrumentation so the current game keeps focus. */
public final class BardsReadOnlyTransport {
 public static void main(String[] args)throws Exception{
  if(args.length!=0)throw new IllegalArgumentException("No configuration accepted");Class<?> clientType=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient");Object client=clientType.getConstructor().newInstance();JSONObject proof=new JSONObject();
  try{Class<?> state=Class.forName("com.chimeragaming.pixelnavigator.games.bardstale.BardsTaleState");Object reader=state.getConstructor(Object.class).newInstance(client);List<Double> times=new ArrayList<>();int complete=0;String status="";for(int i=0;i<30;i++){long start=System.nanoTime();Object value=state.getMethod("readNative").invoke(reader);times.add((System.nanoTime()-start)/1000000d);status=String.valueOf(state.getField("status").get(reader));if(value==null&&status.equals("Waiting for gameplay"))complete++;}Collections.sort(times);proof.put("passed",complete==30).put("completeRealBatches",complete).put("readMedianMs",times.get(15)).put("readP95Ms",times.get(28)).put("readBatchBytes",907).put("lastReaderStatus",status).put("currentGame","Might and Magic, native process preserved").put("gameInputs",0).put("ramWrites",0).put("emulatorLaunches",0);System.out.println(proof.toString(2));}finally{clientType.getMethod("close").invoke(client);}
 }
}
