package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;import java.util.*;

/** Native normal-lighting environment and original three-light selection. */
public final class DragonQuestVBaseLights {
 public static final Base NONE=new Base(null,null);
 public static final class Base {
  public final boolean active;final float[] ambient;final float[][] sources;
  Base(float[] ambient,float[][] sources){this.ambient=ambient;this.sources=sources;active=ambient!=null;}
  public float[] uniforms(float[] matrix)throws IOException {
   float[] result=new float[32];if(!active)return result;if(matrix==null||matrix.length!=16)throw new IOException("Native normal-light transform");result[15]=1;
   List<Selected> selected=new ArrayList<>();
   for(float[] s:sources){int kind=Float.floatToRawIntBits(s[12]);float[] direction=new float[3];float strength=1;
    if(kind==0){for(int i=0;i<3;i++)direction[i]=-s[4+i];}
    else{float x=matrix[12]-s[0],y=matrix[13]-s[1],z=matrix[14]-s[2],square=(x*x+y*y)+z*z;if(square>=s[13]*s[13])continue;float distance=(float)Math.sqrt(square);if(distance>0){direction[0]=-x/distance;direction[1]=-y/distance;direction[2]=-z/distance;}float denominator=(s[14]+s[15]*distance)+s[16]*distance*distance;strength=denominator==0?1:1/denominator;
     if(kind==2&&strength>.01f){float theta=-((s[4]*direction[0]+s[5]*direction[1])+s[6]*direction[2]),outer=(float)Math.cos(s[18]);if(theta<=outer)strength=0;else{float inner=(float)Math.cos(s[17]);if(theta<inner)strength*=1-(inner-theta)/(inner-outer);}}
    }
    strength=Math.max(0,Math.min(1,strength));if(strength>.01f)selected.add(new Selected(s,direction,strength));
   }
   selected.sort((a,b)->Float.compare(b.strength,a.strength));
   for(int axis=0;axis<3;axis++){int p=axis*4;float length=(float)Math.sqrt((matrix[p]*matrix[p]+matrix[p+1]*matrix[p+1])+matrix[p+2]*matrix[p+2]);if(!Float.isFinite(length)||length<.000001f)throw new IOException("Native normal-light axis");for(int i=0;i<Math.min(3,selected.size());i++){float[] d=selected.get(i).direction;result[p+i]=(matrix[p]/length*d[0]+matrix[p+1]/length*d[1])+matrix[p+2]/length*d[2];}}
   for(int i=0;i<Math.min(3,selected.size());i++){Selected l=selected.get(i);float amount=l.strength*128;for(int c=0;c<4;c++)result[16+i*4+c]=l.source[8+c]*amount;}for(int c=0;c<4;c++)result[28+c]=ambient[c]*128;return result;
  }
 }
 static final class Selected{final float[] source,direction;final float strength;Selected(float[] s,float[] d,float a){source=s;direction=d;strength=a;}}
 static final class Binding{int owner,context,override,geometry,flags,environment;}
 static final class Environment{int address;byte[] header;int[] pointers;}
 final List<Binding> bindings=new ArrayList<>();final Map<Integer,Environment> environments=new LinkedHashMap<>();final Map<Integer,Integer> modes=new LinkedHashMap<>();Map<Integer,Base> values=Collections.emptyMap();
 static int word(byte[] b,int at){return DragonQuestVActors.word(b,at);}
 void discover(int owner,int geometry,DragonQuestVActors.Discovery memory)throws IOException{
  Binding b=new Binding();b.owner=owner;b.geometry=geometry;b.context=word(memory.read(owner+16,4),0);b.override=word(memory.read(owner+28,4),0);b.flags=word(memory.read(geometry+48,4),0)&65535;
  if(!DragonQuestVActors.address(b.context,0x538))throw new IOException("Native normal-light context");int mode=memory.read(b.context+0x534,1)[0]&255;modes.put(b.context,mode);
  if(mode!=0&&(b.flags&1)==0){b.environment=b.override!=0?b.override:b.context+0x280;Environment e=environments.get(b.environment);if(e==null){e=new Environment();e.address=b.environment;e.header=memory.read(e.address,160);int count=word(e.header,144);if(count<0||count>32)throw new IOException("Native normal-light count");e.pointers=new int[count];for(int i=0;i<count;i++){e.pointers[i]=word(e.header,16+i*4);if(!DragonQuestVActors.address(e.pointers[i],80))throw new IOException("Native normal-light pointer");}environments.put(e.address,e);}}
  bindings.add(b);
 }
 void requests(List<Integer> addresses,List<Integer> sizes){
  for(int context:modes.keySet()){addresses.add(context+0x534);sizes.add(1);}for(Environment e:environments.values()){addresses.add(e.address);sizes.add(160);for(int pointer:e.pointers){addresses.add(pointer);sizes.add(80);}}
  for(Binding b:bindings){addresses.add(b.owner+16);sizes.add(16);addresses.add(b.geometry+48);sizes.add(4);}
 }
 int read(byte[][] blocks,int at)throws IOException{
  for(Map.Entry<Integer,Integer> mode:modes.entrySet())if((blocks[at++][0]&255)!=mode.getValue())throw new IOException("Native normal-light mode changed");Map<Integer,Base> current=new HashMap<>();
  for(Environment e:environments.values()){byte[] header=blocks[at++];if(word(header,144)!=e.pointers.length)throw new IOException("Native normal-light list changed");float[] ambient=new float[4];for(int i=0;i<4;i++)ambient[i]=DragonQuestVMaterials.number(header,i*4);float[][] sources=new float[e.pointers.length][];for(int i=0;i<sources.length;i++){if(word(header,16+i*4)!=e.pointers[i])throw new IOException("Native normal-light binding changed");byte[] raw=blocks[at++];int kind=word(raw,48);if(kind<0||kind>2)throw new IOException("Native normal-light kind");sources[i]=new float[20];for(int n=0;n<19;n++)if(n!=12)sources[i][n]=DragonQuestVMaterials.number(raw,n*4);sources[i][12]=Float.intBitsToFloat(kind);}current.put(e.address,new Base(ambient,sources));}
  Map<Integer,Base> next=new HashMap<>();for(Binding b:bindings){byte[] raw=blocks[at++];if(word(raw,0)!=b.context||word(raw,12)!=b.override||(word(blocks[at++],0)&65535)!=b.flags)throw new IOException("Native normal-light owner changed");next.put(b.owner,current.getOrDefault(b.environment,NONE));}values=next;return at;
 }
 Base value(int owner){return values.getOrDefault(owner,NONE);}
}
