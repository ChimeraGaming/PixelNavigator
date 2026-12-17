package com.chimeragaming.pixelnavigator.games.swordsserpents;

import java.lang.reflect.*;
import java.util.*;

/** Read-only native UNROM maze, party, claim, lock and encounter state. */
public final class SwordsSerpentsState {
 public static final class Snapshot {
  public final int level,x,y,facing,players,enemyType,enemyCount,model,palette,frame,treasury,experience,spinProgress,rewardVisits,poleProgress;
  public final boolean battle;
  public final byte[] nativeRam;
  public final int[] partyHp,partyMaxHp,enemyHp;
  Snapshot(byte[] ram,int level,int x,int y,int facing,int players,boolean battle,int count){
   nativeRam=ram.clone();this.level=level;this.x=x;this.y=y;this.facing=facing;this.players=players;this.battle=battle;enemyCount=count;enemyType=u(ram,0x84);model=u(ram,0x52);palette=u(ram,0x5d);frame=u(ram,0x51);treasury=word(ram,0x9c);experience=word(ram,0x9e);spinProgress=u(ram,0x94);rewardVisits=u(ram,0x95);poleProgress=u(ram,0x96);
   partyHp=new int[4];partyMaxHp=new int[4];for(int i=0;i<4;i++){partyHp[i]=u(ram,0x609+32*i);partyMaxHp[i]=u(ram,0x615+32*i);}enemyHp=new int[battle?count:0];for(int i=0;i<enemyHp.length;i++)enemyHp[i]=u(ram,0x684+16*i);
  }
  public boolean claimed(int address,int mask){return address>=0x2a9&&address<=0x2c8&&(u(nativeRam,address)&mask)!=0;}
  public int flag(int address){return address>=0&&address<nativeRam.length?u(nativeRam,address):0;}
  public boolean owns(int item){if(item<0||item>60)return false;for(int i=0;i<4;i++)for(int j=0;j<6;j++)if((u(nativeRam,0x60c+32*i+j)&127)==item)return true;return false;}
 }
 final Object client;final Method read;final Constructor<?> pair;final List<Object> ranges=new ArrayList<>();
 public volatile String status="Waiting for Swords and Serpents";
 static final long[] ADDRESSES={0x2e,0x4f,0x80,0x2a0,0x600,0x680,0x2d};
 static final int[] SIZES={8,17,48,48,128,128,9};
 public SwordsSerpentsState(Object client)throws Exception{this.client=client;read=client.getClass().getMethod("readBatch",List.class,long.class);pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);for(int i=0;i<ADDRESSES.length;i++)ranges.add(pair.newInstance(ADDRESSES[i],SIZES[i]));}
 @SuppressWarnings("unchecked") public Snapshot readNative(){try{
  Map<Long,byte[]> blocks=(Map<Long,byte[]>)read.invoke(client,ranges,250L);for(int i=0;i<ADDRESSES.length;i++){byte[] b=blocks.get(ADDRESSES[i]);if(b==null||b.length!=SIZES[i]){status="Connection interrupted";return null;}}
  byte[] pose=blocks.get(0x2eL),guard=blocks.get(0x2dL);for(int i=0;i<8;i++)if(pose[i]!=guard[i+1]){status="Entering area";return null;}
  byte[] ram=new byte[2048];for(int i=0;i<ADDRESSES.length;i++)System.arraycopy(blocks.get(ADDRESSES[i]),0,ram,(int)ADDRESSES[i],SIZES[i]);Snapshot v=decode(ram);status=v==null?"Waiting for gameplay":"Live";return v;
 }catch(Exception unavailable){status="Connection interrupted";return null;}}
 static int u(byte[] b,int at){return b[at]&255;}
 static int word(byte[] b,int at){return u(b,at)|(u(b,at+1)<<8);}
 public static Snapshot decode(byte[] ram){
  if(ram==null||ram.length!=2048)return null;int level=u(ram,0x35),x=u(ram,0x2e),y=u(ram,0x2f),f=u(ram,0x32),players=u(ram,0x82);
  if(level>15||x>15||y>15||f>3||players<1||players>4||word(ram,0x33)!=0x9570+512*level)return null;
  for(int i=0;i<4;i++){int at=0x600+32*i;if(u(ram,at+11)>2||u(ram,at+21)<1||u(ram,at+9)>u(ram,at+21))return null;for(int j=0;j<6;j++)if(u(ram,at+j)<32||u(ram,at+j)>126)return null;}
  int count=u(ram,0x83),model=u(ram,0x52),enemyModel=(u(ram,0x680)&15)*2;boolean battle=word(ram,0x4f)!=0&&enemyModel>=2&&enemyModel<=28&&(model==enemyModel||model==enemyModel+1)&&count>=1&&count<=8;
  return new Snapshot(ram,level,x,y,f,players,battle,count);
 }
}
