package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.io.*;import java.util.*;

/** Joins native VRAM-copy controls to the two existing field-state batches. */
final class DragonQuestIVTextureReader {
 static final long COUNT=0xfe558L,POOL=0xffc54L;long field,pool,nextField,nextPool,source;int count,nextCount;
 void initial(DragonQuestIVState reader,List<Object> ranges)throws Exception{reader.request(ranges,COUNT,4);reader.request(ranges,POOL,4);if(DragonQuestIVState.pointer(field,104))reader.request(ranges,DragonQuestIVState.physical(field)+88,16);if(count>0&&DragonQuestIVState.pointer(pool,count*36))reader.request(ranges,DragonQuestIVState.physical(pool),count*36);}
 void dependent(DragonQuestIVState reader,Map<Long,byte[]> initial,List<Object> ranges)throws Exception{nextField=DragonQuestIVEffectReader.number(initial,DragonQuestIVEffectReader.FIELD);nextPool=DragonQuestIVEffectReader.number(initial,POOL);long n=DragonQuestIVEffectReader.number(initial,COUNT);nextCount=n<=4096?(int)n:0;reader.request(ranges,COUNT,4);reader.request(ranges,POOL,4);if(nextField!=field&&DragonQuestIVState.pointer(nextField,104))reader.request(ranges,DragonQuestIVState.physical(nextField)+88,16);if((nextPool!=pool||nextCount!=count)&&nextCount>0&&DragonQuestIVState.pointer(nextPool,nextCount*36))reader.request(ranges,DragonQuestIVState.physical(nextPool),nextCount*36);}
 List<DragonQuestIVTextureFrame> decode(Map<Long,byte[]> initial,Map<Long,byte[]> dependent,boolean world)throws IOException{
  if(world||DragonQuestIVEffectReader.number(dependent,DragonQuestIVEffectReader.FIELD)!=nextField||DragonQuestIVEffectReader.number(dependent,POOL)!=nextPool||DragonQuestIVEffectReader.number(dependent,COUNT)!=nextCount||!DragonQuestIVState.pointer(nextField,104)||nextCount>0&&!DragonQuestIVState.pointer(nextPool,nextCount*36)){field=pool=source=0;count=0;return Collections.emptyList();}
  byte[] meta=DragonQuestIVState.collect(nextField==field?initial:dependent,DragonQuestIVState.physical(nextField)+88,16);if(meta==null)return Collections.emptyList();int definitions=DragonQuestIVState.integer(meta,0);long nextSource=DragonQuestIVState.word(meta,4);if(definitions<0||definitions>8192||definitions>0&&!DragonQuestIVState.pointer(nextSource,8))throw new IOException("Native texture source bounds");
  byte[] rows=nextCount==0?new byte[0]:DragonQuestIVState.collect(nextPool==pool&&nextCount==count?initial:dependent,DragonQuestIVState.physical(nextPool),nextCount*36);if(rows==null)return Collections.emptyList();List<DragonQuestIVTextureFrame> result=DragonQuestIVTextureFrame.decode(rows,nextCount);field=nextField;pool=nextPool;count=nextCount;source=nextSource;return result;
 }
}
