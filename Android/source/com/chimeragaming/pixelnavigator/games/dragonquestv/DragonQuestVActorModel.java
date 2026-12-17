package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;
import java.nio.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/** Original bind-space actor vertices with native skin weights. */
public final class DragonQuestVActorModel {
 public final String name;public final int bones;public final int[] usedBones;public final List<Part> parts;
 public static final class Part{
  public final String texture;public final int count;public final float[] positions,uv,colors,weights;public final int[] joints;public final ShortBuffer indices;
  Part(String texture,int count,float[] p,float[] uv,float[] colors,float[] weights,int[] joints,ShortBuffer indices){this.texture=texture;this.count=count;positions=p;this.uv=uv;this.colors=colors;this.weights=weights;this.joints=joints;this.indices=indices;}
  public void skin(float[] matrices,FloatBuffer out){
   out.position(0);for(int i=0;i<count;i++){float x=positions[i*3],y=positions[i*3+1],z=positions[i*3+2],wx=0,wy=0,wz=0;
    for(int j=0;j<4;j++){int joint=joints[i*4+j];if(joint<0)continue;int at=joint*16;float weight=weights[i*4+j];wx+=(matrices[at]*x+matrices[at+4]*y+matrices[at+8]*z+matrices[at+12])*weight;wy+=(matrices[at+1]*x+matrices[at+5]*y+matrices[at+9]*z+matrices[at+13])*weight;wz+=(matrices[at+2]*x+matrices[at+6]*y+matrices[at+10]*z+matrices[at+14])*weight;}
    out.put(wx).put(wy).put(wz).put(uv[i*2]).put(uv[i*2+1]);for(int c=0;c<4;c++)out.put(colors[i*4+c]);
   }out.position(0);
  }
 }
 DragonQuestVActorModel(String name,int bones,List<Part> parts){this.name=name;this.bones=bones;this.parts=Collections.unmodifiableList(parts);TreeSet<Integer> used=new TreeSet<>();for(Part part:parts)for(int joint:part.joints)if(joint>=0)used.add(joint);usedBones=new int[used.size()];int index=0;for(int joint:used)usedBones[index++]=joint;}
 static int integer(DataInputStream in)throws IOException{return Integer.reverseBytes(in.readInt());}
 static int half(DataInputStream in)throws IOException{return Short.toUnsignedInt(Short.reverseBytes(in.readShort()));}
 static float number(DataInputStream in)throws IOException{float n=Float.intBitsToFloat(integer(in));if(!Float.isFinite(n))throw new IOException("Native actor value");return n;}
 static String text(DataInputStream in,int max)throws IOException{int n=half(in);if(n>max)throw new IOException("Native actor name length");byte[] data=new byte[n];in.readFully(data);for(byte b:data)if(b<32||b>126)throw new IOException("Native actor name");return new String(data,StandardCharsets.US_ASCII);}
 public static DragonQuestVActorModel read(InputStream stream)throws IOException{
  DataInputStream in=new DataInputStream(new BufferedInputStream(stream));if(integer(in)!=0x41355144||integer(in)!=1)throw new IOException("Native actor format");int bones=integer(in);if(bones<1||bones>256)throw new IOException("Native skeleton bounds");String name=text(in,64);int count=integer(in);if(count<1||count>4096)throw new IOException("Native actor part count");List<Part> parts=new ArrayList<>();int total=0;
  for(int p=0;p<count;p++){
   String texture=text(in,64);if(!texture.isEmpty()&&!texture.matches("[0-9a-f]{64}"))throw new IOException("Native actor texture");int vertices=integer(in),indexCount=integer(in);if(vertices<1||vertices>256||indexCount<0||indexCount>(vertices-2)*3||indexCount%3!=0||total>100000-vertices)throw new IOException("Native actor mesh bounds");total+=vertices;
   float[] positions=new float[vertices*3],uv=new float[vertices*2],colors=new float[vertices*4],weights=new float[vertices*4];int[] joints=new int[vertices*4];
   for(int i=0;i<vertices;i++){
    for(int c=0;c<3;c++)positions[i*3+c]=number(in);for(int c=0;c<3;c++)half(in);
    for(int c=0;c<4;c++)colors[i*4+c]=in.readUnsignedByte()/16f;for(int c=0;c<2;c++)uv[i*2+c]=(short)half(in)/4096f;
    for(int c=0;c<4;c++)weights[i*4+c]=(short)half(in)/4096f;float sum=0;
    for(int c=0;c<4;c++){int joint=(short)half(in);if(joint < -1||joint>=bones)throw new IOException("Native skin joint index");joints[i*4+c]=joint;if(joint>=0)sum+=weights[i*4+c];}if(Math.abs(sum-1)>.001)throw new IOException("Native skin weight sum");
   }
   ShortBuffer indices=ByteBuffer.allocateDirect(indexCount*2).order(ByteOrder.nativeOrder()).asShortBuffer();for(int i=0;i<indexCount;i++){int index=half(in);if(index>=vertices)throw new IOException("Native actor index");indices.put((short)index);}indices.position(0);parts.add(new Part(texture,vertices,positions,uv,colors,weights,joints,indices));
  }
  if(in.read()!=-1)throw new IOException("Native actor trailing data");return new DragonQuestVActorModel(name,bones,parts);
 }
}
