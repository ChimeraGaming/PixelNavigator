package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;import java.nio.*;import java.util.*;

/** Original native PA texture frames selected by the game's current animation records. */
public final class DragonQuestVTextureFrames {
 public static final class Frame{
  public final int source,phase,pixels;final byte[] rgba;
  Frame(int source,int phase,byte[] rgba){this.source=source;this.phase=phase;this.rgba=rgba;pixels=rgba.length/4;}
  public byte[] bytes(){return rgba.clone();}
  public void rgba(ByteBuffer output){if(output.capacity()!=rgba.length)throw new IllegalArgumentException("Native texture buffer size");output.position(0);for(int i=0;i<rgba.length;i+=4)output.put(rgba[i]).put(rgba[i+1]).put(rgba[i+2]).put((byte)Math.min(255,(rgba[i+3]&255)*2));output.position(0);}
 }
 static final class Source{int address,pixels;boolean buffered;byte[] header;Frame[] frames;}
 static final class Layout{int owner,records,count;Source[] sources;int[] buffers;Frame[] last;final Map<String,Integer> materials=new LinkedHashMap<>();}
 static final class Result{int next;final Map<Integer,Map<String,Frame>> nodes=new HashMap<>();}
 final Map<Integer,Source> sources=new LinkedHashMap<>();final List<Layout> layouts=new ArrayList<>();long cachedBytes;
 static int word(byte[] data,int at){return DragonQuestVActors.word(data,at);}
 static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
 Source source(int address,DragonQuestVActors.Discovery memory)throws IOException{
  Source found=sources.get(address);if(found!=null)return found;byte[] first=memory.read(address,16);int count=half(first,8),pixels=half(first,10);
  if((word(first,0)&65535)!=0x4150||count>4096||pixels<1||cachedBytes+(long)count*pixels*4>32L*1024*1024)throw new IOException("Native texture animation bounds");
  byte[] header=memory.read(address,16+count*8);if(!Arrays.equals(first,Arrays.copyOf(header,16)))throw new IOException("Native texture source changed");Source value=new Source();value.address=address;value.pixels=pixels;value.buffered=(header[3]&8)!=0;value.header=header;value.frames=new Frame[count];
  for(int i=0;i<count;i++){int pointer=word(header,16+i*8);byte[] raw=memory.read(pointer,pixels*4);value.frames[i]=new Frame(address,i,raw);cachedBytes+=raw.length;}
  sources.put(address,value);return value;
 }
 void discover(int owner,int geometry,DragonQuestVActors.Discovery memory)throws IOException{
  byte[] metadata=memory.read(owner+0x1c0,8);int pointer=word(metadata,0),count=word(metadata,4);if(count<0||count>4096||count>0&&!DragonQuestVActors.address(pointer,count*16))throw new IOException("Native texture channel count");if(count==0)return;
  Layout layout=new Layout();layout.owner=owner;layout.records=pointer;layout.count=count;layout.sources=new Source[count];layout.buffers=new int[count];layout.last=new Frame[count];byte[] rows=memory.read(pointer,count*16);
  for(int i=0;i<count;i++){int original=word(rows,i*16);if(original!=0){if(!DragonQuestVActors.address(original,16))throw new IOException("Native texture source address");Source source=source(original,memory);layout.sources[i]=source;int buffer=word(rows,i*16+4);if(source.buffered&&buffer!=0){if(!DragonQuestVActors.address(buffer,source.pixels*4))throw new IOException("Native texture frame address");layout.buffers[i]=buffer;}}}
  byte[] mesh=memory.read(geometry,80);int materials=half(mesh,52),table=word(mesh,68);if(word(mesh,0)!=0x534d4c46||materials>4096||!DragonQuestVActors.address(table,materials*4))throw new IOException("Native animated material table");byte[] offsets=memory.read(table,materials*4);
  for(int i=0;i<materials;i++){byte[] material=memory.read(word(offsets,i*4),64);int texture=word(material,4);if(texture<0||texture>=count||layout.sources[texture]==null)continue;int end=16;while(end<48&&material[end]!=0){if(material[end]<32||material[end]>126)throw new IOException("Native animated material name");end++;}if(end==16||end==48)throw new IOException("Native animated material name bounds");String name=new String(material,16,end-16,java.nio.charset.StandardCharsets.US_ASCII);Integer old=layout.materials.put(name,texture);if(old!=null&&old!=texture)throw new IOException("Duplicate native animated material");}
  layouts.add(layout);
 }
 void requests(List<Integer> addresses,List<Integer> sizes){
  for(Source source:sources.values()){addresses.add(source.address);sizes.add(source.header.length);}
  for(Layout layout:layouts){addresses.add(layout.owner+0x1c0);sizes.add(8);addresses.add(layout.records);sizes.add(layout.count*16);for(int i=0;i<layout.count;i++)if(layout.buffers[i]!=0){addresses.add(layout.buffers[i]);sizes.add(layout.sources[i].pixels*4);}}
 }
 Result read(byte[][] blocks,int first)throws IOException{
  Result out=new Result();int at=first;for(Source source:sources.values())if(!Arrays.equals(blocks[at++],source.header))throw new IOException("Native texture frame source changed");
  for(Layout layout:layouts){byte[] metadata=blocks[at++],rows=blocks[at++];if(word(metadata,0)!=layout.records||word(metadata,4)!=layout.count)throw new IOException("Native texture channels changed");Frame[] frames=new Frame[layout.count];
   for(int i=0;i<frames.length;i++){Source source=layout.sources[i];if(word(rows,i*16)!=(source==null?0:source.address))throw new IOException("Native texture channel source changed");if(source==null)continue;int buffer=word(rows,i*16+4);if(source.buffered&&(buffer!=layout.buffers[i]))throw new IOException("Native interpolated texture buffer changed");
    if(layout.buffers[i]!=0){byte[] raw=blocks[at++];Frame previous=layout.last[i];frames[i]=previous!=null&&Arrays.equals(previous.rgba,raw)?previous:new Frame(source.address,-1,raw);layout.last[i]=frames[i];}
    else if(source.frames.length>0)frames[i]=source.frames[Math.min(half(rows,i*16+12),source.frames.length-1)];
   }
   Map<String,Frame> materialFrames=new HashMap<>();for(Map.Entry<String,Integer> entry:layout.materials.entrySet()){Frame frame=frames[entry.getValue()];if(frame!=null)materialFrames.put(entry.getKey(),frame);}out.nodes.put(layout.owner,Collections.unmodifiableMap(materialFrames));
  }
  out.next=at;return out;
 }
}
