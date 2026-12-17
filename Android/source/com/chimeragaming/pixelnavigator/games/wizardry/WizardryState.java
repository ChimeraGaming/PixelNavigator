package com.chimeragaming.pixelnavigator.games.wizardry;
import java.lang.reflect.*;
import java.util.*;

/** Original USA cartridge coordinates and current party inventory, read without game writes. */
public final class WizardryState {
 public static final class Snapshot {
  public final int level,x,y,facing,party;public final boolean inventoryReady,battleMode;public final WizardryBattle battle;private final boolean[] owned;private byte[] roomEvents;
  Snapshot(int l,int x,int y,int f,int p){this(l,x,y,f,p,null);}
  Snapshot(int l,int x,int y,int f,int p,boolean[] items){this(l,x,y,f,p,items,false,null);}
  Snapshot(int l,int x,int y,int f,int p,boolean[] items,boolean battleMode,WizardryBattle battle){this.battleMode=battleMode;this.battle=battle;level=l;this.x=x;this.y=y;facing=f;party=p;owned=items;inventoryReady=items!=null;}
  public boolean encounterActive(int x,int y){return roomEvents!=null&&x>=0&&x<20&&y>=0&&y<20&&(roomEvents[y*4+x/8]&(0x80>>(x&7)))!=0;}
  public boolean hasItem(int id){return owned!=null&&id>=0&&id<owned.length&&owned[id];}
 }
 final Object client;final Method read;final Constructor<?> pair;int[] pages=new int[0];boolean battleNeeded;
 public volatile String status="Waiting for Wizardry";
 public WizardryState(Object client)throws Exception{this.client=client;read=client.getClass().getMethod("readBatch",List.class,long.class);pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);}
 void range(List<Object> q,long address,int size)throws Exception{while(size>0){int n=Math.min(size,256-((int)address&255));q.add(pair.newInstance(address,n));address+=n;size-=n;}}
 static boolean sized(byte[] b,int n){return b!=null&&b.length==n;}
 static int[] partyPages(byte[] raw,int count){if(!sized(raw,6))return null;int[] p=new int[count];for(int i=0;i<count;i++){p[i]=raw[i]&255;if(p[i]<0x60||p[i]>=0x74)return null;for(int j=0;j<i;j++)if(p[i]==p[j])return null;}return p;}
 static boolean addItems(boolean[] owned,byte[] slots){if(!sized(slots,9)||(slots[8]&255)>8)return false;for(int i=0;i<(slots[8]&255);i++){int id=slots[i]&255;if(id>100)return false;owned[id]=true;}return true;}
 @SuppressWarnings("unchecked") public Snapshot readNative(){try{
  int[] requested=pages;List<Object> q=new ArrayList<>();range(q,0x3b,4);range(q,0x7def,1);range(q,0x7ddc,6);range(q,0x28,1);range(q,0x110,30);range(q,0x540,80);for(int p:requested)range(q,p*256L+0x54,9);if(battleNeeded){range(q,0x7ac5,4);range(q,0x7ad2,4);range(q,0x238,4);range(q,0x7bba,204);range(q,0x7ac4,5);range(q,0x7ad1,5);}range(q,0x3d,1);range(q,0x7ddb,7);range(q,0x7dee,2);range(q,0x27,2);
  Map<Long,byte[]> b=(Map<Long,byte[]>)read.invoke(client,q,250L);byte[] pose=b.get(0x3bL),party=b.get(0x7defL),floor=b.get(0x3dL),last=b.get(0x7deeL),raw=b.get(0x7ddcL),tail=b.get(0x7ddbL);
  if(!sized(pose,4)||!sized(party,1)||!sized(floor,1)||!sized(last,2)){status="Connection interrupted";return null;}
  if(pose[2]!=floor[0]||party[0]!=last[1]||!sized(b.get(0x28L),1)||!sized(b.get(0x27L),2)||b.get(0x28L)[0]!=b.get(0x27L)[1]){status="Entering area";return null;}
  Snapshot s=create(pose,party[0]&255);if(s==null){status="Waiting for gameplay";pages=new int[0];return null;}
  int[] actual=partyPages(raw,s.party);boolean ready=actual!=null&&Arrays.equals(actual,requested)&&sized(tail,7);if(ready)for(int i=0;i<s.party;i++)if(raw[i]!=tail[i+1])ready=false;
  pages=actual==null?new int[0]:actual;boolean[] owned=ready?new boolean[101]:null;
  if(ready)for(int p:actual)if(!addItems(owned,b.get(p*256L+0x54)))ready=false;
  boolean mode=WizardryBattle.engaged(b.get(0x28L)[0]&255,b.get(0x110L)),coherent=sized(b.get(0x7ac5L),4)&&sized(b.get(0x7ac4L),5)&&sized(b.get(0x7ad2L),4)&&sized(b.get(0x7ad1L),5);if(coherent)for(int i=0;i<4;i++)if(b.get(0x7ac5L)[i]!=b.get(0x7ac4L)[i+1]||b.get(0x7ad2L)[i]!=b.get(0x7ad1L)[i+1])coherent=false;WizardryBattle battle=mode&&battleNeeded&&coherent?WizardryBattle.decode(a->{if(a==0x7dee)return last[0]&255;for(Map.Entry<Long,byte[]> e:b.entrySet()){long at=e.getKey();if(a>=at&&a<at+e.getValue().length)return e.getValue()[(int)(a-at)]&255;}return -1;}):null;battleNeeded=mode;status="Live";Snapshot result=new Snapshot(s.level,s.x,s.y,s.facing,s.party,ready?owned:null,mode,battle);byte[] rooms=b.get(0x540L);if(sized(rooms,80))result.roomEvents=rooms.clone();return result;
 }catch(Exception e){status="Connection interrupted";return null;}}
 static Snapshot create(byte[] pose,int count){int x=pose[0]&255,y=pose[1]&255,l=pose[2]&255,f=pose[3]&255;if(l<1||l>10||x>19||y>19||f>3||count<1||count>6)return null;return new Snapshot(l,x,y,f,count);}
 public static Snapshot decode(byte[] ram,byte[] sram){if(ram==null||ram.length!=2048||sram==null||sram.length!=8192)return null;Snapshot s=create(Arrays.copyOfRange(ram,0x3b,0x3f),sram[0x1def]&255);if(s==null)return null;int[] p=partyPages(Arrays.copyOfRange(sram,0x1ddc,0x1de2),s.party);boolean[] owned=p==null?null:new boolean[101];if(p!=null)for(int page:p){int at=(page-0x60)*256+0x54;if(!addItems(owned,Arrays.copyOfRange(sram,at,at+9))){owned=null;break;}}Snapshot result=new Snapshot(s.level,s.x,s.y,s.facing,s.party,owned,WizardryBattle.engaged(ram),WizardryBattle.decode(ram,sram));result.roomEvents=Arrays.copyOfRange(ram,0x540,0x590);return result;}
}
