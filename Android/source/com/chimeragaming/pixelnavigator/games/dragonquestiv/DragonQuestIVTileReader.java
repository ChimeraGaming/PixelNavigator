package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.util.*;import java.io.*;

/** Reads original tile objects in the existing guarded field batches. */
final class DragonQuestIVTileReader {
 static final long COUNT=0xeb388L,POOL=0xecf50L;long pool,nextPool;int count,nextCount;
 static long number(Map<Long,byte[]> rows,long at){byte[] b=DragonQuestIVState.collect(rows,at,4);return b==null?0:DragonQuestIVState.word(b,0);}
 void initial(DragonQuestIVState r,List<Object> ranges)throws Exception{r.request(ranges,COUNT,4);r.request(ranges,POOL,4);if(count>0&&DragonQuestIVState.pointer(pool,count*148))r.request(ranges,DragonQuestIVState.physical(pool),count*148);}
 void dependent(DragonQuestIVState r,Map<Long,byte[]> initial,List<Object> ranges)throws Exception{long n=number(initial,COUNT);nextCount=n<=2048?(int)n:0;nextPool=number(initial,POOL);r.request(ranges,COUNT,4);r.request(ranges,POOL,4);if((nextCount!=count||nextPool!=pool)&&nextCount>0&&DragonQuestIVState.pointer(nextPool,nextCount*148))r.request(ranges,DragonQuestIVState.physical(nextPool),nextCount*148);}
 List<DragonQuestIVTileFrame> decode(Map<Long,byte[]> initial,Map<Long,byte[]> dependent,boolean world)throws IOException{
  if(world||number(dependent,COUNT)!=nextCount||number(dependent,POOL)!=nextPool||nextCount>0&&!DragonQuestIVState.pointer(nextPool,nextCount*148)){pool=0;count=0;return Collections.emptyList();}byte[] rows=nextCount==0?new byte[0]:DragonQuestIVState.collect(nextPool==pool&&nextCount==count?initial:dependent,DragonQuestIVState.physical(nextPool),nextCount*148);if(rows==null)return Collections.emptyList();List<DragonQuestIVTileFrame> result=DragonQuestIVTileFrame.decode(rows,nextCount);pool=nextPool;count=nextCount;return result;
 }
}
