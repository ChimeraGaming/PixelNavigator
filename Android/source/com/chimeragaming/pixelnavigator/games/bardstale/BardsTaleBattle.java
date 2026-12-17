package com.chimeragaming.pixelnavigator.games.bardstale;
import java.util.*;
/** Current native enemy groups and big-endian per-enemy HP. */
public final class BardsTaleBattle {
 public static final String[] NAMES={"Kobold","Kobold","Goblin","Hobgoblin","Orc","Orc Leader","Troll","Spider","Black Widow","Tarantula","Thief","DarkFighter","Dark Hunter","Berserker","LivingArmor","MangarGuard","Dark Knight","Ninja","Conjurer","Sorcerer","Wizard","H Sorcerer","High Wizard","Arcmage","Dark Sword","Wind Wolf","Warrior","Wind Ogre","Wind Giant","Dragon","Skeleton","Zombie","Ghoul","Vampire","VampireLord","Lich","Mad Dog","Giant Rat","Wolf","Werewolf","Jackalwere","Hound","Ogre","Stone Giant","Ogre Mage","Ice Giant","Ogre Lord","War Giant","Golem","Cloud Giant","Fire Giant","Doppler","Doppler","Mimic","BrassDragon","Grey Dragon","WhiteDragon","Red Dragon","BlackDragon","Seeker","Seeker","Eye Spy","Evil Eye","Spirit Sucker","Beholder","Xorn","Xorn","LesserDemon","Demon","Great Demon","Demon Lord","Demon Lord","Wight","Phantom","Ghost","Slime","Old Man","Old Man","Old Man","Old Man","Mongo","Aildrek","Aildrek","Aildrek","Mad Spirit","Crystal Golem","Mangar"};
 public static final class Group {
  public final int index,id;public final int[] hp;
  Group(int index,int id,int[] hp){this.index=index;this.id=id;this.hp=hp;}
  public String name(){return NAMES[id];}
 }
 public final List<Group> groups;
 BardsTaleBattle(List<Group> groups){this.groups=Collections.unmodifiableList(groups);}
 static BardsTaleBattle decode(byte[] ids,byte[] values){
  if(ids==null||ids.length!=6||values==null||values.length!=60)return null;List<Group> groups=new ArrayList<>();
  for(int g=0;g<3;g++){int id=ids[g]&255,count=ids[g+3]&255;if(id==0&&count==0)continue;if(id<1||id>=NAMES.length||count<1||count>10)return null;int[] hp=new int[count];for(int i=0;i<count;i++){int at=g*20+i*2;hp[i]=((values[at]&255)<<8)|(values[at+1]&255);}groups.add(new Group(g,id,hp));}
  return new BardsTaleBattle(groups);
 }
 public String describe(){StringBuilder out=new StringBuilder();for(Group g:groups){out.append(g.name()).append(" x").append(g.hp.length).append("\nHP");for(int hp:g.hp)out.append(' ').append(hp);out.append('\n');}return out.toString();}
}
