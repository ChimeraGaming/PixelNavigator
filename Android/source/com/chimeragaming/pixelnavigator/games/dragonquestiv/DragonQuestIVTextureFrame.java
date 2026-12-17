package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.io.IOException;import java.util.*;

/** Current original texture-copy controls, sampled without advancing the game. */
public final class DragonQuestIVTextureFrame {
 public final int index,phase,frames;public final long header;public final boolean running;
 DragonQuestIVTextureFrame(int index,int phase,int frames,long header,boolean running){this.index=index;this.phase=phase;this.frames=frames;this.header=header;this.running=running;}
 public static List<DragonQuestIVTextureFrame> decode(byte[] rows,int count)throws IOException{
  if(count<0||count>4096||rows.length!=count*36)throw new IOException("Native texture control bounds");List<DragonQuestIVTextureFrame> result=new ArrayList<>();Set<Integer> seen=new HashSet<>();
  for(int i=0;i<count;i++){int at=i*36;if(DragonQuestIVState.integer(rows,at+32)==0)continue;long header=DragonQuestIVState.word(rows,at+4),framesPointer=DragonQuestIVState.word(rows,at+8);int n=DragonQuestIVState.half(rows,at+20),phase=DragonQuestIVState.half(rows,at+22),flags=DragonQuestIVState.integer(rows,at+24),index=(flags>>>16)&0x1fff;
   if((flags&0x20000000)!=0)continue;
   if(n<1||phase>=n||!DragonQuestIVState.pointer(header,12)||!DragonQuestIVState.pointer(framesPointer,n*8)||framesPointer!=header+12||!seen.add(index))throw new IOException("Native texture control identity");
   result.add(new DragonQuestIVTextureFrame(index,phase,n,header,(flags&0x40000000)!=0));
  }return Collections.unmodifiableList(result);
 }
}
