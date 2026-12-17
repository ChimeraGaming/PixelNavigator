package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.IOException;
import java.util.*;

/** Current native pickup registrations and cast positions, including offscreen objects. */
public final class DragonQuestVPickups {
 static final int CONTEXT=0x843930,COUNTS=CONTEXT+0x1e0,CAST=CONTEXT+0x200,TABLE=CONTEXT+0x8540,STRIDE=112;
 static final class Slot { final int slot,source,index;Slot(int slot,int source,int index){this.slot=slot;this.source=source;this.index=index;} }
 public static final class Pickup {
  public final int flag,item,extra,mode,source;public final float x,y,z;
  Pickup(int flag,int item,int extra,int mode,int source,float x,float y,float z){this.flag=flag;this.item=item;this.extra=extra;this.mode=mode;this.source=source;this.x=x;this.y=y;this.z=z;}
  public int gold(){return item<=-1000?-item-1000:0;}
 }
 List<Slot> slots;int scene,actorCount,pickupCount;String identity="";
 static int word(byte[] b,int at){return DragonQuestVActors.word(b,at);}
 static int half(byte[] b,int at){return (short)((b[at]&255)|((b[at+1]&255)<<8));}
 static int actors(byte[] b)throws IOException{int n=word(b,0);if(n<0||n>300)throw new IOException("Native cast count");return n;}
 static int pickups(byte[] b)throws IOException{int n=half(b,4);if(n<0||n>64)throw new IOException("Native pickup count");return n;}
 public boolean ready(int address){return slots!=null&&scene==address;}
 public void invalidate(){slots=null;}
 void discover(DragonQuestVActors.Memory memory,DragonQuestVState.Field field)throws IOException{
  byte[] initial=memory.read(COUNTS,8);int n=actors(initial),k=pickups(initial);
  List<Integer> addresses=new ArrayList<>(),sizes=new ArrayList<>();
  for(int start=0;start<n;start+=146){addresses.add(CAST+start*STRIDE);sizes.add(Math.min(146,n-start)*STRIDE);}
  addresses.add(COUNTS);sizes.add(8);addresses.add(0x72b694);sizes.add(4);
  int[] a=new int[addresses.size()],c=new int[a.length];for(int i=0;i<a.length;i++){a[i]=addresses.get(i);c[i]=sizes.get(i);}byte[][] blocks=memory.readMany(a,c);
  if(!Arrays.equals(initial,blocks[blocks.length-2])||word(blocks[blocks.length-1],0)!=field.sceneAddress)throw new IOException("Native pickup discovery changed");
  Slot[] registrations=new Slot[k];
  for(int i=0;i<n;i++){byte[] row=blocks[i/146];int at=(i%146)*STRIDE,index=half(row,at+94),source=word(row,at+84);
   if(index<0||index>=k)continue;if(source<0||source>65535||registrations[index]!=null)throw new IOException("Native pickup cast identity");registrations[index]=new Slot(i,source,index);
  }
  List<Slot> found=new ArrayList<>();for(Slot slot:registrations)if(slot!=null)found.add(slot);
  slots=found;scene=field.sceneAddress;identity=field.nativeIdentity;actorCount=n;pickupCount=k;
 }
 public int[][] requests(){
  if(slots==null)throw new IllegalStateException("Native pickup layout not ready");
  int count=slots.size()+3+(pickupCount==0?0:1);int[] a=new int[count],n=new int[count];int at=0;
  a[at]=COUNTS;n[at++]=8;if(pickupCount>0){a[at]=TABLE;n[at++]=pickupCount*8;}
  for(Slot slot:slots){a[at]=CAST+slot.slot*STRIDE;n[at++]=STRIDE;}
  a[at]=COUNTS;n[at++]=8;a[at]=0x72b694;n[at]=4;return new int[][]{a,n};
 }
 public List<Pickup> read(DragonQuestVActors.Memory memory,DragonQuestVState.Field field)throws IOException{
  if(slots==null||scene!=field.sceneAddress||!identity.equals(field.nativeIdentity))discover(memory,field);
  int[][] plan=requests();byte[][] blocks=memory.readMany(plan[0],plan[1]);
  if(actors(blocks[0])!=actorCount||pickups(blocks[0])!=pickupCount||!Arrays.equals(blocks[0],blocks[blocks.length-2])||word(blocks[blocks.length-1],0)!=field.sceneAddress){invalidate();throw new IOException("Native pickup layout changed");}
  List<Pickup> out=new ArrayList<>();int cursor=1;byte[] registrations=pickupCount==0?null:blocks[cursor++];
  for(Slot slot:slots){byte[] row=blocks[cursor++];if(word(row,84)!=slot.source||half(row,94)!=slot.index){invalidate();throw new IOException("Native pickup actor changed");}
   int at=slot.index*8,flag=half(registrations,at)&65535,item=half(registrations,at+2),extra=half(registrations,at+4),mode=registrations[at+6]&255;
   if(flag>=10240||field.isClaimed(flag))continue;
   float x=Float.intBitsToFloat(word(row,0)),y=Float.intBitsToFloat(word(row,4)),z=Float.intBitsToFloat(word(row,8));
   if(!Float.isFinite(x)||!Float.isFinite(y)||!Float.isFinite(z)||Math.abs(x)>1000000||Math.abs(y)>1000000||Math.abs(z)>1000000)throw new IOException("Native pickup position");
   out.add(new Pickup(flag,item,extra,mode,slot.source,x,y,z));
  }
  return Collections.unmodifiableList(out);
 }
}
