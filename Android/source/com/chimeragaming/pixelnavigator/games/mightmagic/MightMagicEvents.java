package com.chimeragaming.pixelnavigator.games.mightmagic;
import java.io.*;import java.nio.charset.StandardCharsets;import java.util.*;
/** Original map-script prompts and fixed encounter locations. */
public final class MightMagicEvents{
 public static final class Event{
  public final int level,x,y,facings;public final boolean encounter;public final List<String> prompts;
  Event(int level,int x,int y,boolean encounter,int facings,List<String> prompts){this.level=level;this.x=x;this.y=y;this.encounter=encounter;this.facings=facings;this.prompts=Collections.unmodifiableList(prompts);}
  public boolean available(MightMagicState.Snapshot state){return state!=null&&state.level==level&&state.eventAvailable(x,y);}
  public String title(){return encounter?"Encounter":"Information";}
  public String detail(){StringBuilder text=new StringBuilder();for(String prompt:prompts){if(text.length()>0)text.append("\n\n");text.append(prompt);}if(encounter){if(text.length()>0)text.append("\n\n");text.append("An encounter can start here.");}if(text.length()>0)text.append("\n\n");return text.append("Availability and dialogue can change with your party and progress.").toString();}
 }
 public final List<Event> events;
 private MightMagicEvents(List<Event> events){this.events=Collections.unmodifiableList(events);}
 public static MightMagicEvents read(InputStream stream)throws IOException{
  DataInputStream in=new DataInputStream(new BufferedInputStream(stream));if(in.readInt()!=0x4d4e4531)throw new IOException("Original event catalog format");int count=in.readUnsignedShort();if(count<1||count>55*256)throw new IOException("Event count");List<Event> rows=new ArrayList<>();Set<Integer> seen=new HashSet<>();
  for(int i=0;i<count;i++){int level=in.readUnsignedByte(),x=in.readUnsignedByte(),y=in.readUnsignedByte(),kind=in.readUnsignedByte(),facings=in.readUnsignedByte(),n=in.readUnsignedByte();if(level<1||level>55||x>15||y>15||kind>1||facings<1||facings>15||!seen.add(level*256+y*16+x))throw new IOException("Original event bounds");List<String> prompts=new ArrayList<>();for(int j=0;j<n;j++){int length=in.readUnsignedShort();if(length<1||length>8192)throw new IOException("Original prompt size");byte[] raw=new byte[length];in.readFully(raw);String text=new String(raw,StandardCharsets.UTF_8);for(int c=0;c<text.length();c++)if(text.charAt(c)!='\n'&&(text.charAt(c)<32||text.charAt(c)>126))throw new IOException("Original prompt character");prompts.add(text);}if(n==0&&kind==0)throw new IOException("Empty original event");rows.add(new Event(level,x,y,kind==1,facings,prompts));}
  if(in.read()!=-1)throw new IOException("Original event catalog tail");return new MightMagicEvents(rows);
 }
}
