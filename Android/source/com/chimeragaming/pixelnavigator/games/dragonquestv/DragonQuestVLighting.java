package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.IOException;
import java.util.List;

/** Current native point/spot light and the original field upload transform. */
public final class DragonQuestVLighting {
 public static final Light NONE=new Light(new float[20],0,false);
 public static final class Light {
  public final int kind;public final boolean active;private final float[] source;public final DragonQuestVBaseLights.Base base;
  Light(float[] source,int kind,boolean active){this(source,kind,active,DragonQuestVBaseLights.NONE);}
  Light(float[] source,int kind,boolean active,DragonQuestVBaseLights.Base base){this.source=source;this.kind=kind;this.active=active;this.base=base;}
  Light withBase(DragonQuestVBaseLights.Base value){return value.active?new Light(source,kind,active,value):this;}
  public float[] uniforms(float[] m)throws IOException {
   float[] out=new float[24];if(!active)return out;if(m==null||m.length!=16)throw new IOException("Native light transform");
   float a=m[0],b=m[4],c=m[8],d=m[1],e=m[5],f=m[9],g=m[2],h=m[6],i=m[10];
   float A=e*i-f*h,B=c*h-b*i,C=b*f-c*e,D=f*g-d*i,E=a*i-c*g,F=c*d-a*f,G=d*h-e*g,H=b*g-a*h,I=a*e-b*d;
   float det=a*A+b*D+c*G;if(!Float.isFinite(det)||Math.abs(det)<.00001f)throw new IOException("Native light inverse");float r=1/Math.abs(det);A*=r;B*=r;C*=r;D*=r;E*=r;F*=r;G*=r;H*=r;I*=r;
   float x=source[0]-m[12],y=source[1]-m[13],z=source[2]-m[14];out[0]=(A*x+B*y)+C*z;out[1]=(D*x+E*y)+F*z;out[2]=(G*x+H*y)+I*z;out[3]=1;
   x=-((A*source[4]+B*source[5])+C*source[6]);y=-((D*source[4]+E*source[5])+F*source[6]);z=-((G*source[4]+H*source[5])+I*source[6]);float length=(float)Math.sqrt((x*x+y*y)+z*z);if(!Float.isFinite(length)||length<.000001f){if(kind==2)throw new IOException("Native light direction");}else{out[4]=x/length;out[5]=y/length;out[6]=z/length;}
   out[7]=source[7];for(int n=8;n<12;n++)out[n]=source[n]*128;System.arraycopy(source,12,out,12,8);out[17]=(float)Math.cos(source[17]);out[18]=(float)Math.cos(source[18]);
   for(int n=0;n<3;n++){int p=n*4;out[20+n]=(float)Math.sqrt((m[p]*m[p]+m[p+1]*m[p+1])+m[p+2]*m[p+2]);}out[23]=1;return out;
  }
 }
 int pointer;
 void discover(DragonQuestVActors.Discovery memory)throws IOException{pointer=DragonQuestVActors.word(memory.read(0x72bb94,8),0);if(pointer!=0&&!DragonQuestVActors.address(pointer,80))throw new IOException("Native light address");}
 void requests(List<Integer> addresses,List<Integer> sizes){addresses.add(0x72bb94);sizes.add(8);if(pointer!=0){addresses.add(pointer);sizes.add(80);}}
 static Light decode(byte[] raw)throws IOException{
  if(raw==null||raw.length!=80)throw new IOException("Native light record");int kind=DragonQuestVActors.word(raw,48);if(kind!=1&&kind!=2)throw new IOException("Native point/spot kind");float[] source=new float[20];for(int n=0;n<20;n++){if(n==12)continue;source[n]=Float.intBitsToFloat(DragonQuestVActors.word(raw,n*4));if(n!=19&&(!Float.isFinite(source[n])||Math.abs(source[n])>1000000))throw new IOException("Native light value");}source[12]=Float.intBitsToFloat(kind);if(source[13]<=0)throw new IOException("Native light radius");return new Light(source,kind,true);
 }
 Light read(byte[][] blocks,int index)throws IOException{byte[] metadata=blocks[index];if(DragonQuestVActors.word(metadata,0)!=pointer)throw new IOException("Native light binding changed");if(pointer==0||metadata[4]==0)return NONE;return decode(blocks[index+1]);}
 int blockCount(){return pointer==0?1:2;}
}
