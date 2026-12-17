package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;import java.util.*;

/** Current original surface fades, material alpha and UV animation. */
public final class DragonQuestVMaterials {
 public static final class Value{
  public final float alpha,u,v,red,green,blue;public final float[] ambient,emission;
  Value(float alpha,float u,float v){this(alpha,u,v,1,1,1);}
  Value(float alpha,float u,float v,float red,float green,float blue){this(alpha,u,v,new float[]{red,green,blue},new float[]{1,1,1},new float[3]);}
  Value(float alpha,float u,float v,float[] diffuse,float[] ambient,float[] emission){this.alpha=alpha;this.u=u;this.v=v;red=diffuse[0];green=diffuse[1];blue=diffuse[2];this.ambient=ambient;this.emission=emission;}
 }
 static final class Surface{int address,next,group;String name;}
 static final class Layout{int owner,first,groupSource,groupId,uvPointer,uvCount;final List<Surface> surfaces=new ArrayList<>();}
 static final class Result{int next;final Map<Integer,Map<String,Value>> nodes=new HashMap<>();}
 final List<Layout> layouts=new ArrayList<>();
 static int word(byte[] b,int at){return DragonQuestVActors.word(b,at);}
 static int half(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
 static float number(byte[] b,int at)throws IOException{float value=Float.intBitsToFloat(word(b,at));if(!Float.isFinite(value)||Math.abs(value)>1000000)throw new IOException("Native material value");return value;}
 void discover(int owner,DragonQuestVActors.Discovery memory)throws IOException{
  Layout l=new Layout();l.owner=owner;l.first=word(memory.read(owner+0x14,4),0);l.groupSource=word(memory.read(owner+0x1e8,4),0);l.groupId=l.groupSource==0?0:word(memory.read(l.groupSource+0x70,4),0);if(l.groupId<0||l.groupId>=64)throw new IOException("Native fade group");
  byte[] uv=memory.read(owner+0x1a8,8);l.uvPointer=word(uv,0);l.uvCount=word(uv,4);if(l.uvCount<0||l.uvCount>4096||l.uvCount>0&&!DragonQuestVActors.address(l.uvPointer,l.uvCount*64))throw new IOException("Native UV channel bounds");
  Set<Integer> seen=new HashSet<>();int p=l.first;while(p!=0){if(!seen.add(p)||seen.size()>4096)throw new IOException("Native surface list");byte[] data=memory.read(p,36);Surface s=new Surface();s.address=p;s.next=word(data,16);s.group=word(data,20);byte[] group=memory.read(s.group,112);int end=16;while(end<48&&group[end]!=0){if(group[end]<32||group[end]>126)throw new IOException("Native material name");end++;}if(end==16||end==48)throw new IOException("Native material name bounds");s.name=new String(group,16,end-16,java.nio.charset.StandardCharsets.US_ASCII);l.surfaces.add(s);p=s.next;}layouts.add(l);
 }
 void requests(List<Integer> addresses,List<Integer> sizes){
  addresses.add(0x72a420);sizes.add(1024);addresses.add(0x72a620);sizes.add(384);
  for(Layout l:layouts){addresses.add(l.owner+0x14);sizes.add(4);addresses.add(l.owner+0x1e8);sizes.add(4);if(l.groupSource!=0){addresses.add(l.groupSource+0x70);sizes.add(4);}addresses.add(0x728420+l.groupId*128+120);sizes.add(4);addresses.add(l.owner+0x1a8);sizes.add(8);if(l.uvCount>0){addresses.add(l.uvPointer);sizes.add(l.uvCount*64);}for(Surface s:l.surfaces){addresses.add(s.address);sizes.add(36);addresses.add(s.group);sizes.add(112);}}
 }
 public static float alpha(byte[] surface,byte[] group,float groupFade,byte[] fades,byte[] colors)throws IOException{
  float value=1-groupFade;int fade=group[42]&255;if(fade!=255)value*=1-number(fades,fade*4);value*=number(surface,28);value*=number(surface,32);float material=number(group,76);int color=word(group,44);
  if(color!=-1){if(color<0||color>=4)throw new IOException("Native color channel");int p=color*96,mode=word(colors,p);float other=number(colors,p+28);if(mode==0)material+=other;else if(mode==1)material*=other;else if(mode==2)material=other;}
  value*=material;if(!Float.isFinite(value))throw new IOException("Native material alpha");return value;
 }
 public static float[] diffuse(byte[] group,byte[] colors)throws IOException{
  return color(group,colors,64,0);
 }
 public static float[] color(byte[] group,byte[] colors,int offset,int channelOffset)throws IOException{
  float[] value={number(group,offset),number(group,offset+4),number(group,offset+8)};int channel=word(group,44);if(channel!=-1){if(channel<0||channel>=4)throw new IOException("Native color channel");int at=channel*96+channelOffset,mode=word(colors,at);for(int i=0;i<3;i++){float other=number(colors,at+16+i*4);if(mode==0)value[i]+=other;else if(mode==1)value[i]*=other;else if(mode==2)value[i]=other;}}return value;
 }
 public static float[] uv(byte[] data,int at)throws IOException{
  if(word(data,at)==0)return new float[2];int total=half(data,at+56),elapsed=half(data,at+58);float fraction=total>0&&elapsed<total?(float)elapsed/total:1,previousU=number(data,at+44),previousV=number(data,at+48);return new float[]{(word(data,at+8)*(1f/4096f)-previousU)*fraction+previousU,(word(data,at+28)*(1f/4096f)-previousV)*fraction+previousV};
 }
 Result read(byte[][] blocks,int first)throws IOException{
  Result result=new Result();int at=first;byte[] fades=blocks[at++],colors=blocks[at++];
  for(Layout l:layouts){if(word(blocks[at++],0)!=l.first||word(blocks[at++],0)!=l.groupSource)throw new IOException("Native surface owner changed");if(l.groupSource!=0&&word(blocks[at++],0)!=l.groupId)throw new IOException("Native surface group changed");float fade=number(blocks[at++],0);byte[] metadata=blocks[at++];if(word(metadata,0)!=l.uvPointer||word(metadata,4)!=l.uvCount)throw new IOException("Native UV channels changed");byte[] uv=l.uvCount==0?null:blocks[at++];Map<String,Value> values=new HashMap<>();
   for(Surface s:l.surfaces){byte[] surface=blocks[at++],group=blocks[at++];if(word(surface,16)!=s.next||word(surface,20)!=s.group)throw new IOException("Native surface resource changed");float alpha=alpha(surface,group,fade,fades,colors),u=0,v=0;int channel=half(group,40);if(channel<l.uvCount){float[] offset=uv(uv,channel*64);u=offset[0];v=offset[1];}float[] rgb=diffuse(group,colors),ambient=color(group,colors,80,32),emission=color(group,colors,96,64);Value old=values.put(s.name,new Value(alpha,u,v,rgb,ambient,emission));if(old!=null&&(old.alpha!=alpha||old.u!=u||old.v!=v||old.red!=rgb[0]||old.green!=rgb[1]||old.blue!=rgb[2]||!Arrays.equals(old.ambient,ambient)||!Arrays.equals(old.emission,emission)))throw new IOException("Conflicting native material instances");}result.nodes.put(l.owner,Collections.unmodifiableMap(values));
  }result.next=at;return result;
 }
}
