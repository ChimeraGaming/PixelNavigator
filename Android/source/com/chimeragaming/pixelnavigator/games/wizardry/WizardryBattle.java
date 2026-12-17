package com.chimeragaming.pixelnavigator.games.wizardry;
import java.util.*;

/** Original four enemy groups, their identification state and native HP slots. */
public final class WizardryBattle {
 public interface Memory {int byteAt(int address);}
 public static final class Group {
  public final int id,count;public final boolean identified;public final int[] hp,maxHp;
  Group(int id,int count,boolean known,int[] hp,int[] max){this.id=id;this.count=count;identified=known;this.hp=hp;maxHp=max;}
 }
 public final List<Group> groups;
 WizardryBattle(List<Group> g){groups=Collections.unmodifiableList(g);}
 public static boolean engaged(int depth,byte[] windows){if(depth<3||depth>30||windows==null||windows.length<depth)return false;for(int i=0;i+2<depth;i++)if((windows[i]&255)==0x57&&(windows[i+1]&255)==0x58&&(windows[i+2]&255)==0x59)return true;return false;}
 public static boolean engaged(byte[] ram){return ram!=null&&ram.length==2048&&engaged(ram[0x28]&255,Arrays.copyOfRange(ram,0x110,0x12e));}
 public static WizardryBattle decode(Memory m){
  int depth=m.byteAt(0x28);byte[] windows=new byte[30];for(int i=0;i<30;i++){int v=m.byteAt(0x110+i);if(v<0)return null;windows[i]=(byte)v;}if(!engaged(depth,windows))return null;List<Group> groups=new ArrayList<>();
  for(int g=0;g<4;g++){
   int count=m.byteAt(0x7ac5+g),id=m.byteAt(0x7ad2+g),known=m.byteAt(0x238+g);if(count<0||count>9)return null;if(count==0)continue;if(id<0||id>100||known<0||known>1)return null;
   List<Integer> hp=new ArrayList<>(),max=new ArrayList<>();for(int s=0;s<9;s++){int i=g*9+s,status=m.byteAt(0x7bba+i);if(status<0)return null;if(status>=5)continue;int lo=m.byteAt(0x7be4+i),hi=m.byteAt(0x7c0e+i),ml=m.byteAt(0x7c38+i),mh=m.byteAt(0x7c62+i);if(lo<0||hi<0||ml<0||mh<0)return null;int h=lo+hi*256,maximum=ml+mh*256;if(maximum<1||maximum>32767||h<1||h>maximum)return null;hp.add(h);max.add(maximum);}
   if(hp.size()!=count)return null;int[] h=new int[count],maxima=new int[count];for(int i=0;i<count;i++){h[i]=hp.get(i);maxima[i]=max.get(i);}groups.add(new Group(id,count,known==1,h,maxima));
  }return new WizardryBattle(groups);
 }
 public static WizardryBattle decode(byte[] ram,byte[] sram){if(ram==null||ram.length!=2048||sram==null||sram.length!=8192)return null;return decode(a->a<2048?ram[a]&255:a>=0x6000&&a<0x8000?sram[a-0x6000]&255:-1);}
}
