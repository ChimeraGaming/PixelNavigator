package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.util.*;import java.io.*;

/** Adds native animated field objects to the existing state batches. */
final class DragonQuestIVEffectReader {
 static final long FIELD=0xe9528L,COUNT=0xf8448L,POOL=0xfd444L;
 long field,pool,nextField,nextPool,source;int count,nextCount;
 void initial(DragonQuestIVState reader,List<Object> ranges)throws Exception{
  reader.request(ranges,FIELD,4);reader.request(ranges,COUNT,4);reader.request(ranges,POOL,4);
  if(DragonQuestIVState.pointer(field,44))reader.request(ranges,DragonQuestIVState.physical(field)+20,12);
  if(count>0&&DragonQuestIVState.pointer(pool,count*108))reader.request(ranges,DragonQuestIVState.physical(pool),count*108);
 }
 static long number(Map<Long,byte[]> rows,long address){byte[] b=DragonQuestIVState.collect(rows,address,4);return b==null?0:DragonQuestIVState.word(b,0);}
 void dependent(DragonQuestIVState reader,Map<Long,byte[]> initial,List<Object> ranges)throws Exception{
  nextField=number(initial,FIELD);nextPool=number(initial,POOL);long n=number(initial,COUNT);nextCount=n<=2048?(int)n:0;
  reader.request(ranges,FIELD,4);reader.request(ranges,COUNT,4);reader.request(ranges,POOL,4);
  if(nextField!=field&&DragonQuestIVState.pointer(nextField,44))reader.request(ranges,DragonQuestIVState.physical(nextField)+20,12);
  if((nextPool!=pool||nextCount!=count)&&nextCount>0&&DragonQuestIVState.pointer(nextPool,nextCount*108))reader.request(ranges,DragonQuestIVState.physical(nextPool),nextCount*108);
 }
 List<DragonQuestIVEffectFrame> decode(Map<Long,byte[]> initial,Map<Long,byte[]> dependent,boolean world)throws IOException{
  if(world||number(dependent,FIELD)!=nextField||number(dependent,POOL)!=nextPool||number(dependent,COUNT)!=nextCount||!DragonQuestIVState.pointer(nextField,44)||nextCount>0&&!DragonQuestIVState.pointer(nextPool,nextCount*108)){field=pool=source=0;count=0;return Collections.emptyList();}
  long context=DragonQuestIVState.physical(nextField)+20;byte[] metadata=DragonQuestIVState.collect(nextField==field?initial:dependent,context,12);if(metadata==null)return Collections.emptyList();int models=DragonQuestIVState.integer(metadata,0);long nextSource=DragonQuestIVState.word(metadata,4);if(models<0||models>65535||models>0&&!DragonQuestIVState.pointer(nextSource,8))throw new IOException("Native animated field section bounds");
  byte[] rows=nextCount==0?new byte[0]:DragonQuestIVState.collect(nextPool==pool&&nextCount==count?initial:dependent,DragonQuestIVState.physical(nextPool),nextCount*108);if(rows==null)return Collections.emptyList();List<DragonQuestIVEffectFrame> values=DragonQuestIVEffectFrame.decode(rows,nextCount);field=nextField;pool=nextPool;count=nextCount;source=nextSource;return values;
 }
}
