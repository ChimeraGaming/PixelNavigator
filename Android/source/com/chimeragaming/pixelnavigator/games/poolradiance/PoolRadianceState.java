package com.chimeragaming.pixelnavigator.games.poolradiance;
import java.lang.reflect.*;import java.util.*;

/** Read scene, maze, wilderness, roster and battle state from game memory. */
public final class PoolRadianceState {
 public static final class Actor {
  public final int slot,roster,nameId,status,hp,maxHp,faction,x,y,glyph,orientation;public final String name;
  Actor(byte[] r,byte[] s,int instance,int source){int at=source-0x6000,record=0x6001+(at<0?0:(s[at+2]&15))*117-0x6000;slot=instance;x=u(r,0x69a+instance*4);y=u(r,0x69b+instance*4);glyph=u(r,0x69c+instance*4);orientation=u(r,0x69d+instance*4);roster=at<0?0:s[at+2]&15;status=u(s,at);hp=u(s,at+1);maxHp=u(s,record+32);faction=u(s,at+2)&0xc0;int type=u(s,record);nameId=(type==17||type==18)?u(s,record+1):0;StringBuilder b=new StringBuilder();if(nameId==0)for(int i=0;i<8;i++){int ch=u(s,record+i);if(ch==0)break;b.append((char)ch);}name=b.toString();}
 }
 public static final class Snapshot {
  public final int region,layout,x,y,facing,worldX,worldY,mode;public final boolean battle,world,walkable;public final byte[] ram,sram;public final Actor[] party,enemies;
  Snapshot(byte[] r,byte[] s,int count){ram=r.clone();sram=s.clone();region=u(r,0x6b);layout=u(r,0x6c);x=u(r,0x600);y=u(r,0x601);facing=(u(r,0x6b)>=25&&u(r,0x6b)<=27)?(u(r,0x605)/2)&3:u(r,0x602);worldX=u(s,0x15d5);worldY=u(s,0x15d6);mode=u(r,0xa6);battle=mode==2;world=region>=25&&region<=27;walkable=mode==1;party=new Actor[count];for(int i=0;i<count;i++){int slot=u(s,0x170b+i);party[i]=new Actor(r,s,slot,0x6ccd+22*slot);}List<Actor> current=new ArrayList<>();if(battle)for(int i=12;i<32;i++){Actor a=new Actor(r,s,i,0x6ccd+22*i);if(a.status!=0&&(a.status&128)==0&&a.hp>0)current.add(a);}enemies=current.toArray(new Actor[0]);}
  public int read(int address){return address<2048?u(ram,address):address>=0x6000&&address<0x8000?u(sram,address-0x6000):0;}
 }
 final Object client;final Method read;final Constructor<?> pair;final List<Object> ranges=new ArrayList<>(),guards=new ArrayList<>();public volatile String status="Waiting for Pool of Radiance";
 public PoolRadianceState(Object client)throws Exception{this.client=client;read=client.getClass().getMethod("readBatch",List.class,long.class);pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);range(0,2048);range(0x6000,8192);guards.add(pair.newInstance(0xa6L,1));guards.add(pair.newInstance(0x600L,3));guards.add(pair.newInstance(0x6bL,2));guards.add(pair.newInstance(0x75d5L,2));}
 void range(long at,int size)throws Exception{while(size>0){int n=Math.min(size,256-(int)(at&255));ranges.add(pair.newInstance(at,n));at+=n;size-=n;}}
 @SuppressWarnings("unchecked") public Snapshot readNative(){try{Map<Long,byte[]> blocks=(Map<Long,byte[]>)read.invoke(client,ranges,250L);byte[] r=new byte[2048],s=new byte[8192];for(int at=0;at<2048;at+=256){byte[] b=blocks.get((long)at);if(b==null||b.length!=256)return unavailable();System.arraycopy(b,0,r,at,256);}for(int at=0x6000;at<0x8000;at+=256){byte[] b=blocks.get((long)at);if(b==null||b.length!=256)return unavailable();System.arraycopy(b,0,s,at-0x6000,256);}Map<Long,byte[]> pose=(Map<Long,byte[]>)read.invoke(client,guards,250L);if(!guard(pose,0xa6,r,0xa6,1)||!guard(pose,0x600,r,0x600,3)||!guard(pose,0x6b,r,0x6b,2)||!guard(pose,0x75d5,s,0x15d5,2)){status="Entering area";return null;}Snapshot next=decode(r,s);status=next==null?"Waiting for gameplay":"Live";return next;}catch(Exception e){return unavailable();}}
 Snapshot unavailable(){status="Connection interrupted";return null;}
 static boolean guard(Map<Long,byte[]> blocks,long key,byte[] a,int at,int n){byte[] b=blocks.get(key);if(b==null||b.length!=n)return false;for(int i=0;i<n;i++)if(b[i]!=a[at+i])return false;return true;}
 static int u(byte[] a,int at){return at<0||at>=a.length?0:a[at]&255;}
 public static Snapshot decode(byte[] r,byte[] s){if(r==null||r.length!=2048||s==null||s.length!=8192)return null;int mode=u(r,0xa6),region=u(r,0x6b),layout=u(r,0x6c);if(mode!=1&&mode!=2&&mode!=5&&mode!=7)return null;if(region>29||layout>32||u(r,0x602)>3||u(r,0x600)>15||u(r,0x601)>15)return null;if(region>=25&&region<=27&&(u(s,0x15d5)>=48||u(s,0x15d6)>=45))return null;
  int count=0;boolean[] used=new boolean[16];for(int i=0;i<6;i++){int slot=u(s,0x170b+i);if(slot==255)break;if(slot>=16||used[slot])return null;used[slot]=true;int at=slot*117+1,kind=u(s,at);if(kind!=17&&kind!=18){boolean letter=false;for(int j=0;j<8;j++){int ch=u(s,at+j);if(ch==0)break;if(ch<32||ch>126)return null;letter=true;}if(!letter)return null;}else if(u(s,at+1)<1||u(s,at+1)>116)return null;count++;}if(count==0)return null;return new Snapshot(r,s,count);
 }
}
