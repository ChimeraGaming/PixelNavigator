package com.chimeragaming.pixelnavigator.games.wizardry;
import java.lang.reflect.*;import java.util.*;

/** Original MMC3 scenario coordinates, roster inventories and battle slots. */
public final class WizardryScenarioState {
 public static final class Snapshot {
  public final int level,x,y,facing,party;public final boolean battleMode;public final WizardryBattle battle;final byte[] eventTypes,encounterCells;final boolean[] partyItems,rosterItems;
  Snapshot(int l,int x,int y,int f,int count,boolean b,WizardryBattle fight,byte[] events,boolean[] items,boolean[] roster,byte[] encounters){level=l;this.x=x;this.y=y;facing=f;party=count;battleMode=b;battle=fight;eventTypes=events;partyItems=items;rosterItems=roster;encounterCells=encounters;}
  public boolean encounterActive(int index){return index>=0&&index<encounterCells.length&&encounterCells[index]!=0;}
  public boolean hasItem(int id){return id>=0&&id<partyItems.length&&partyItems[id];}
  public boolean rosterHasItem(int id){return id>=0&&id<rosterItems.length&&rosterItems[id];}
  public boolean eventIs(int index,int type){return index>=0&&index<16&&(eventTypes[index*4]&255)==type;}
 }
 final Object client;final Method read;final Constructor<?> pair;final int scenario;public volatile String status="Waiting for Wizardry";
 public WizardryScenarioState(Object client,int scenario)throws Exception{if(scenario!=2&&scenario!=3)throw new IllegalArgumentException("Scenario");this.client=client;this.scenario=scenario;read=client.getClass().getMethod("readBatch",List.class,long.class);pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);}
 void range(List<Object> q,long address,int size)throws Exception{while(size>0){int n=Math.min(size,256-((int)address&255));q.add(pair.newInstance(address,n));address+=n;size-=n;}}
 static boolean size(byte[] b,int n){return b!=null&&b.length==n;}
 @SuppressWarnings("unchecked") public Snapshot readNative(){try{
  List<Object> q=new ArrayList<>();range(q,0xe9,4);range(q,0x600,4);range(q,0x6b80,8);range(q,0x6400,1920);range(q,0x7fc0,40);range(q,scenario==2?0x6e79:0x6de0,64);range(q,0x7500,256);range(q,0x95,4);range(q,scenario==2?0x2ae:0x28e,4);range(q,scenario==2?0x390:0x370,210);range(q,0xec,1);range(q,0x603,1);
  Map<Long,byte[]> blocks=(Map<Long,byte[]>)read.invoke(client,q,250L);byte[] ram=new byte[2048],sram=new byte[8192];for(Map.Entry<Long,byte[]> e:blocks.entrySet()){long at=e.getKey();byte[] data=e.getValue();if(data==null)continue;for(int i=0;i<data.length;i++){long a=at+i;if(a<2048){ram[(int)a]=data[i];}else if(a>=0x6000&&a<0x8000){sram[(int)a-0x6000]=data[i];}}}
  for(Object raw:q){Object first=raw.getClass().getMethod("getFirst").invoke(raw),second=raw.getClass().getMethod("getSecond").invoke(raw);if(!size(blocks.get(((Number)first).longValue()),((Number)second).intValue())){status="Connection interrupted";return null;}}
  byte[] pose=blocks.get(0xe9L),mode=blocks.get(0x600L);if(pose[3]!=blocks.get(0xecL)[0]||mode[3]!=blocks.get(0x603L)[0]){status="Entering area";return null;}
  Snapshot next=decode(ram,sram,scenario);status=next==null?"Waiting for gameplay":"Live";return next;
 }catch(Exception unavailable){status="Connection interrupted";return null;}}
 public static Snapshot decode(byte[] ram,byte[] sram,int scenario){if(ram==null||ram.length!=2048||sram==null||sram.length!=8192)return null;int x=ram[0xea]&255,y=ram[0xeb]&255,level=ram[0xec]&255,facing=ram[0xe9]&255,count=sram[0xb81]&255,mode=ram[0x603]&255;boolean battle=mode==(scenario==2?12:10);if(mode!=(scenario==2?2:8)&&!battle)return null;if(x>19||y>19||level<1||level>6||facing>3||count<1||count>6||(sram[0xb80]&255)>20)return null;
  int limit=scenario==2?138:110,state=scenario==2?2:3;boolean[] owned=new boolean[limit],global=new boolean[limit];boolean[] active=new boolean[20];for(int i=0;i<count;i++){int id=sram[0xb82+i]&255;if(id>=20||active[id])return null;active[id]=true;}
  for(int id=0;id<20;id++){int pointer=(sram[0x1fc0+id*2]&255)|((sram[0x1fc1+id*2]&255)<<8);if(pointer!=0x6400+id*96)return null;int at=pointer-0x6000,slots=sram[at+0x53]&255;if(slots>8)return null;for(int slot=0;slot<slots;slot++){int item=sram[at+0x4b+slot]&255;if(item>=limit)return null;if(active[id])owned[item]=true;if((sram[at]&255)==state)global[item]=true;}}
  int event=(scenario==2?0x6e79:0x6de0)-0x6000;return new Snapshot(level,x,y,facing,count,battle,battle?battle(ram,scenario):null,Arrays.copyOfRange(sram,event,event+64),owned,global,Arrays.copyOfRange(sram,0x1500,0x1600));
 }
 static WizardryBattle battle(byte[] ram,int scenario){int shift=scenario==2?0:32;List<WizardryBattle.Group> groups=new ArrayList<>();for(int group=0;group<4;group++){int id=ram[0x2ae-shift+group]&255;if(id==255)continue;if(id>=(scenario==2?90:78))return null;List<Integer> hp=new ArrayList<>(),max=new ArrayList<>();for(int slot=6+group*9;slot<15+group*9;slot++){if((ram[0x390-shift+slot]&255)>=5)continue;int h=(ram[0x3ba-shift+slot]&255)|((ram[0x3e4-shift+slot]&255)<<8),m=(ram[0x40e-shift+slot]&255)|((ram[0x438-shift+slot]&255)<<8);if(h<1||m<1||m>32767||h>m)return null;hp.add(h);max.add(m);}if(hp.isEmpty())continue;int[] values=new int[hp.size()],maxima=new int[hp.size()];for(int i=0;i<values.length;i++){values[i]=hp.get(i);maxima[i]=max.get(i);}groups.add(new WizardryBattle.Group(id,values.length,(ram[0x95+group]&255)==0,values,maxima));}return new WizardryBattle(groups);}
}
