package com.chimeragaming.pixelnavigator.games.dragonwars;
import java.lang.reflect.*;import java.util.*;

/** Coherent native maze, party and encounter state. The emulator connection is read only. */
public final class DragonWarsState {
 static final int[] WIDTH={50,34,17,18,18,18,18,18,18,16,8,14,16,18,8,16,17,16,8,18,15,16,16,18,8,17,16,34,16,32,8,8},HEIGHT={33,34,18,18,17,17,18,18,18,16,8,15,16,17,8,16,18,16,8,18,17,16,16,16,8,17,16,33,16,32,8,8};
 public static final class Member {
  public final int slot,kind,status,hp,maxHp,mp,maxMp,gold;public final String name;
  Member(byte[] s,int slot){this.slot=slot;int at=256+96*slot;kind=u(s,at)&7;status=u(s,at)&248;hp=word(s,at+1);maxHp=word(s,at+16);mp=word(s,at+5);maxMp=u(s,at+15)*2;gold=word(s,at+7);StringBuilder b=new StringBuilder();for(int i=0;i<8;i++){int v=u(s,at+88+i);if(v==255)break;b.append(DragonNativeText.glyph(v));}name=b.toString().trim();}
 }
 public static final class Group {
  public final int slot,id,model,nameId,paletteId,count,distance,hp,memberHp,maxMemberHp;public final byte[] record;
  Group(byte[] s,int slot){this.slot=slot;int at=80+16*slot,t=144+16*slot;id=u(s,at);model=u(s,at+1);nameId=id;paletteId=u(s,at+12);count=u(s,at+7);distance=u(s,at+8);hp=u(s,at+2)|(u(s,at+3)<<8)|(u(s,at+4)<<16);memberHp=word(s,at+5);maxMemberHp=word(s,t+2);record=Arrays.copyOfRange(s,t,t+16);}
 }
 public static final class Snapshot {
  public final int area,x,y,facing,width,height,portraitModel,portraitName;public final boolean battle;public final byte[] ram,sram;public final Member[] party;public final Group[] enemies;
  Snapshot(byte[] r,byte[] s,List<Member> members){ram=r.clone();sram=s.clone();area=u(s,0xa2b);x=u(s,0xa29);y=u(s,0xa2a);facing=u(s,0xa2c);width=WIDTH[area];height=HEIGHT[area];battle=u(r,0x5f2)==255;portraitModel=u(r,0x520);portraitName=u(r,0x540);party=members.toArray(new Member[0]);List<Group> groups=new ArrayList<>();if(battle)for(int i=0;i<4;i++){Group g=new Group(s,i);if(g.id!=255&&g.count>0&&g.model<=60&&g.maxMemberHp>0)groups.add(g);}enemies=groups.toArray(new Group[0]);}
  public int read(int address){return address<2048?u(ram,address):address>=0x6000&&address<0x8000?u(sram,address-0x6000):0;}
 }
 boolean sceneReady;final Object client;final Method read;final Constructor<?> pair;final List<Object> ranges=new ArrayList<>(),guards=new ArrayList<>();public volatile String status="Waiting for Dragon Wars";
 public DragonWarsState(Object client)throws Exception{this.client=client;read=client.getClass().getMethod("readBatch",List.class,long.class);pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);range(0,2048);range(0x6000,8192);guards.add(pair.newInstance(0x6a29L,4));guards.add(pair.newInstance(0x607L,2));guards.add(pair.newInstance(0x5f2L,1));}
 void range(long at,int size)throws Exception{while(size>0){int n=Math.min(size,256-(int)(at&255));ranges.add(pair.newInstance(at,n));at+=n;size-=n;}}
 @SuppressWarnings("unchecked") public Snapshot readNative(){try{if(!sceneReady){Map<Long,byte[]> probe=(Map<Long,byte[]>)read.invoke(client,guards,250L);byte[] p=probe.get(0x6a29L),dims=probe.get(0x607L);if(p==null||p.length!=4||dims==null||dims.length!=2)return unavailable();int area=p[2]&255;if(area>=32||(p[0]&255)>=WIDTH[area]||(p[1]&255)>=HEIGHT[area]||(p[3]&255)>3||(dims[0]&255)!=WIDTH[area]||(dims[1]&255)!=HEIGHT[area]){status="Waiting for gameplay";return null;}}Map<Long,byte[]> blocks=(Map<Long,byte[]>)read.invoke(client,ranges,250L);byte[] r=new byte[2048],s=new byte[8192];for(int at=0;at<2048;at+=256){byte[] b=blocks.get((long)at);if(b==null||b.length!=256)return unavailable();System.arraycopy(b,0,r,at,256);}for(int at=0x6000;at<0x8000;at+=256){byte[] b=blocks.get((long)at);if(b==null||b.length!=256)return unavailable();System.arraycopy(b,0,s,at-0x6000,256);}Map<Long,byte[]> pose=(Map<Long,byte[]>)read.invoke(client,guards,250L);if(!guard(pose,0x6a29,s,0xa29,4)||!guard(pose,0x607,r,0x607,2)||!guard(pose,0x5f2,r,0x5f2,1)){sceneReady=false;status="Entering area";return null;}Snapshot next=decode(r,s);sceneReady=next!=null;status=next==null?"Waiting for gameplay":"Live";return next;}catch(Exception e){return unavailable();}}
 Snapshot unavailable(){sceneReady=false;status="Connection interrupted";return null;}
 static boolean guard(Map<Long,byte[]> blocks,long key,byte[] a,int at,int n){byte[] b=blocks.get(key);if(b==null||b.length!=n)return false;for(int i=0;i<n;i++)if(b[i]!=a[at+i])return false;return true;}
 static int u(byte[] a,int at){return at<0||at>=a.length?0:a[at]&255;}static int word(byte[] a,int at){return u(a,at)|(u(a,at+1)<<8);}
 public static Snapshot decode(byte[] r,byte[] s){if(r==null||r.length!=2048||s==null||s.length!=8192)return null;int area=u(s,0xa2b),facing=u(s,0xa2c);if(area>=32||facing>=4||u(r,0x607)!=WIDTH[area]||u(r,0x608)!=HEIGHT[area]||u(s,0xa29)>=WIDTH[area]||u(s,0xa2a)>=HEIGHT[area]||(u(r,0x5f2)!=0&&u(r,0x5f2)!=255))return null;List<Member> party=new ArrayList<>();for(int i=0;i<7;i++){int at=256+96*i;if(word(s,at+16)==0)continue;Member m=new Member(s,i);if(m.kind>6||m.name.isEmpty())return null;party.add(m);}return party.isEmpty()?null:new Snapshot(r,s,party);}
}
