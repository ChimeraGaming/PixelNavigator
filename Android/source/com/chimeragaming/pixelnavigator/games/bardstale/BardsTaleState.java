package com.chimeragaming.pixelnavigator.games.bardstale;
import java.lang.reflect.*;
import java.util.*;

/** Original 16 by 16 maze, position and facing from Mesen CPU memory. */
public final class BardsTaleState {
 public static final class Snapshot {
  public final int level,x,y,facing,party;public final byte[] layers;public final boolean frameDrawn,battle;public BardsTaleBattle encounter;private final byte[] inventory;
  Snapshot(int level,int x,int y,int facing,int party,byte[] layers,boolean drawn,byte[] inventory,boolean battle){this.battle=battle;this.inventory=inventory;this.level=level;this.x=x;this.y=y;this.facing=facing;this.party=party;this.layers=layers;frameDrawn=drawn;}
  public boolean rawOwns(int item){if(item<=0||item>255)return false;for(int member=0;member<party;member++)for(int slot=0;slot<8;slot++)if((inventory[member*43+slot]&255)==item)return true;return false;}
  public boolean owns(int item){if(item<=0||item>255)return false;for(int member=0;member<party;member++)for(int slot=0;slot<8;slot++)if((inventory[member*43+slot]&127)==item)return true;return false;}
  public boolean townEntrance(int x,int y,int facing){return level==0&&facing>=0&&facing<4&&(cell(1,x,y)&(1<<facing))!=0;}
  public int cell(int layer,int x,int y){if(layer<0||layer>4||x<0||x>15||y<0||y>15)return 0;int value=layers[layer*128+y*8+x/2]&255;return (x&1)==0?value>>>4:value&15;}
 }
 static final long[] ADDRESSES={0x5c,0x200,0x707f,0x7d80,0x7e00,0x7f00,0x6abe,0x6b00,0x202,0x372,0x328,0x6f54,0x327};static final int[] SIZES={36,3,4,128,256,256,66,157,1,1,6,60,7};
 final Object client;final Constructor<?> pair;final Method read;final List<Object> ranges=new ArrayList<>();public volatile String status="Waiting for The Bard's Tale";
 public BardsTaleState(Object client)throws Exception{this.client=client;pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);read=client.getClass().getMethod("readBatch",List.class,long.class);for(int i=0;i<ADDRESSES.length;i++)ranges.add(pair.newInstance(ADDRESSES[i],SIZES[i]));}
 @SuppressWarnings("unchecked") public Snapshot readNative(){
  try{
   Map<Long,byte[]> blocks=(Map<Long,byte[]>)read.invoke(client,ranges,250L);for(int i=0;i<ADDRESSES.length;i++){byte[] data=blocks.get(ADDRESSES[i]);if(data==null||data.length!=SIZES[i]){status="Connection interrupted";return null;}}
   byte[] pose=blocks.get(0x5cL),field=blocks.get(0x200L);if(blocks.get(0x202L)[0]!=field[2]){status="Entering area";return null;}
   byte[] layers=new byte[640];System.arraycopy(blocks.get(0x7d80L),0,layers,0,128);System.arraycopy(blocks.get(0x7e00L),0,layers,128,256);System.arraycopy(blocks.get(0x7f00L),0,layers,384,256);
   byte[] inventory=new byte[223];System.arraycopy(blocks.get(0x6abeL),0,inventory,0,66);System.arraycopy(blocks.get(0x6b00L),0,inventory,66,157);
   Snapshot state=create(pose[0]&255,field[2]&255,pose[32]&255,pose[31]&255,pose[34]&255,blocks.get(0x707fL),0,layers,(pose[24]&255)==28,inventory,blocks.get(0x372L)[0]==1);if(state!=null&&state.battle){byte[] ids=blocks.get(0x328L),guard=blocks.get(0x327L);boolean coherent=true;for(int i=0;i<6;i++)if(ids[i]!=guard[i+1])coherent=false;if(coherent)state.encounter=BardsTaleBattle.decode(ids,blocks.get(0x6f54L));}status=state==null?"Waiting for gameplay":"Live";return state;
  }catch(Exception unavailable){status="Connection interrupted";return null;}
 }
 public static Snapshot decode(byte[] ram,byte[] sram){
  if(ram==null||ram.length!=0x800||sram==null||sram.length!=0x2000)return null;
  Snapshot state=create(ram[0x5c]&255,ram[0x202]&255,ram[0x7c]&255,ram[0x7b]&255,ram[0x7e]&255,sram,0x107f,Arrays.copyOfRange(sram,0x1d80,0x2000),(ram[0x74]&255)==28,Arrays.copyOfRange(sram,0xabe,0xb9d),ram[0x372]==1);if(state!=null&&state.battle)state.encounter=BardsTaleBattle.decode(Arrays.copyOfRange(ram,0x328,0x32e),Arrays.copyOfRange(sram,0xf54,0xf90));return state;
 }
 private static Snapshot create(int count,int level,int x,int y,int facing,byte[] signature,int at,byte[] layers,boolean drawn,byte[] inventory,boolean battle){
  if(count<1||count>6||level>15||x>15||y>15||facing>3)return null;
  // The cartridge initializes these four work-RAM identifiers at C523.
  for(int i=0;i<4;i++)if((signature[at+i]&255)!=i+1)return null;
  boolean populated=false;for(int i=0;i<128;i++)if(layers[i]!=0)populated=true;if(!populated)return null;
  return new Snapshot(level,x,y,facing,count,layers,drawn,inventory,battle);
 }
}
