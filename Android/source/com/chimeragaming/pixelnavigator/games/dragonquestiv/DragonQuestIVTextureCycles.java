package com.chimeragaming.pixelnavigator.games.dragonquestiv;
import java.io.*;import java.nio.*;import java.util.*;

/** Original indexed VRAM-copy frames and their palette-expanded scene destinations. */
final class DragonQuestIVTextureCycles {
 static final class Binding{final String target;final int x,depth,width,height;final byte[] palette;Binding(String target,int x,int depth,int width,int height,byte[] palette){this.target=target;this.x=x;this.depth=depth;this.width=width;this.height=height;this.palette=palette;}}
 static final class Cycle{final int index,offset,x,y,width,height;final byte[][] frames;Cycle(int index,int offset,int x,int y,int width,int height,byte[][] frames){this.index=index;this.offset=offset;this.x=x;this.y=y;this.width=width;this.height=height;this.frames=frames;}}
 static final class Update{final String target;final int x,y,width,height;final ByteBuffer rgba;Update(String target,int x,int y,int width,int height,ByteBuffer rgba){this.target=target;this.x=x;this.y=y;this.width=width;this.height=height;this.rgba=rgba;}}
 final Binding[] bindings;final Map<Integer,Cycle> cycles;final long bytes;
 DragonQuestIVTextureCycles(Binding[] bindings,Map<Integer,Cycle> cycles,long bytes){this.bindings=bindings;this.cycles=cycles;this.bytes=bytes;}
 static DragonQuestIVTextureCycles read(DataInputStream in)throws IOException{
  byte[] magic=new byte[8];in.readFully(magic);if(!Arrays.equals(magic,new byte[]{'D','Q','4','C','Y','C','0','1'}))throw new IOException("Native texture cycle format");int nb=in.readInt(),nc=in.readInt();if(nb<0||nb>8192||nc<1||nc>8192)throw new IOException("Native texture cycle counts");Binding[] bindings=new Binding[nb];Map<Integer,Cycle> cycles=new HashMap<>();long bytes=0;
  for(int i=0;i<nb;i++){int length=in.readInt();if(length<1||length>65)throw new IOException("Native texture target bounds");byte[] name=new byte[length];in.readFully(name);String target=new String(name,"US-ASCII");if(!target.matches("(?:[0-9]{1,4}|f[0-9a-f]{64})"))throw new IOException("Native texture target identity");int x=in.readInt(),depth=in.readInt(),w=in.readInt(),h=in.readInt(),size=in.readInt();if(x<0||x>2048||depth<0||depth>1||w<1||w>256||h<1||h>256||size!=(depth==0?64:1024))throw new IOException("Native texture palette bounds");byte[] palette=new byte[size];in.readFully(palette);bytes+=size;bindings[i]=new Binding(target,x,depth,w,h,palette);}
  for(int i=0;i<nc;i++){int index=in.readInt(),offset=in.readInt(),x=in.readInt(),y=in.readInt(),w=in.readInt(),h=in.readInt(),nf=in.readInt();if(index<0||index>=8192||offset<4||offset>2097152||x<0||x>2048||y<0||y>256||w<1||w>2048||h<1||y+h>256||nf<1||nf>65535)throw new IOException("Native texture copy bounds");long size=(long)w*h*nf;bytes+=size;if(bytes>16777216)throw new IOException("Native texture cycle budget");byte[][] frames=new byte[nf][];for(int phase=0;phase<nf;phase++){int duration=in.readInt();if(duration<0||duration>65535)throw new IOException("Native texture frame duration");frames[phase]=new byte[w*h];in.readFully(frames[phase]);}if(cycles.put(index,new Cycle(index,offset,x,y,w,h,frames))!=null)throw new IOException("Duplicate native texture cycle");}
  if(in.read()!=-1)throw new IOException("Unexpected native texture data");return new DragonQuestIVTextureCycles(bindings,Collections.unmodifiableMap(cycles),bytes);
 }
 List<Update> updates(List<DragonQuestIVTextureFrame> states,long source,Map<Integer,Integer> applied){
  List<Update> result=new ArrayList<>();for(DragonQuestIVTextureFrame state:states){Cycle c=cycles.get(state.index);if(c==null||state.header!=source+c.offset||state.frames!=c.frames.length||state.phase>=c.frames.length)continue;Integer previous=applied.get(c.index);if(previous!=null&&previous==state.phase)continue;byte[] frame=c.frames[state.phase];
   for(Binding b:bindings){int pixels=b.depth==0?2:1,left=Math.max(c.x,b.x),right=Math.min(c.x+c.width,b.x+b.width/pixels),top=c.y,bottom=Math.min(c.y+c.height,b.height);if(right<=left||bottom<=top)continue;int w=(right-left)*pixels,h=bottom-top;ByteBuffer rgba=ByteBuffer.allocateDirect(w*h*4);for(int y=top;y<bottom;y++)for(int x=left;x<right;x++){int value=frame[(y-c.y)*c.width+x-c.x]&255;if(pixels==2){rgba.put(b.palette,(value&15)*4,4);rgba.put(b.palette,(value>>>4)*4,4);}else rgba.put(b.palette,value*4,4);}rgba.position(0);result.add(new Update(b.target,(left-b.x)*pixels,top,w,h,rgba));}
   applied.put(c.index,state.phase);
  }return result;
 }
}
