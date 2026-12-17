package com.chimeragaming.pixelnavigator.games.mightmagic;
import java.util.*;
/** Original cartridge enemy identities and observed encounter values. */
public final class MightMagicBattle {
 public static final String[] NAMES={"FLESH EATER","BATTLE RAT","SLITHER BEAST","GNOME","GOBLIN","GREMLIN","GUARDSMAN","KOBOLD","MUTANT LARVA","ORC","POLTERGEIST","RABID JACKAL","SKELETON","SNAKE","SPRITE","VAMPIRE BAT","MINOR DEMON","DEMON DOG","DUNG BEETLE","FIRE ANT","GHOUL","GNOLL","HAG","LOCUST PLAGUE","ORC LEADER","RABID LEPER","ROTTING CORPSE","SAVAGE SHREW","MANGORADRA","THIEF","TROGLODYTE","ZOMBIE","ACIDIC BLOB","CENTAUR","CLERIC","MINOR INCUBUS","FIRE BEETLE","GARGOYLE","GARGANTU ANT","DINOLIZARD","GIANT SPIDER","HARPY","HIPPOGRIFF","KILLER BEES","PEGASUS","SHADOW BEAST","WILD BOAR","WOLVERINE","CAVE MAN","CARYATID GUARD","COCKATRICE","CYCLOPS","DRUID","RHINO BEETLE","CENTIPEDE","MAGICIAN","MILITIAMAN","ORC","CHIEFTAIN OGRE","SATYR","SWARMING WASPS","UNICORN","WEREWOLF","WIGHT","CAVE MAN CHIEF","BASILISK","CELESTIAL STAG","DUST DEMON","GIANT SCORPION","5 HEADED HYDRA","WARRIOR CAT","MINOTAUR","OGRE CHIEF","PANTHRO MIST","PHANTOM","SWORDSMAN","TROLL","WOOD GOLEM","WRAITH","YETI","DEADLY SPORES","ENCHANTRESS","FIRE LIZARD","GIANT SLOTH","GRIFFIN","PYRO HYDRA","MONONOKE","MANTICORE","MEDUSA","RAKSHASHA","STONE GOLEM","CAVE TROLL","HILL TROLL","WARLOCK","WEREBEAR","WICKED WITCH","ASSASSIN","BANSHEE","CAVE GIANT","CHIMERA","AIR ELEMENTAL","EXECUTIONER","GORGON","LESSER DEMON","LESSER INCUBUS","MUMMY","NECROMANCER","SPECTER","WHITE WOLF","WYVERN","GREEN DRAGON","BLUE DRAGON","EVIL EYE","EARTHELEMENTAL","GHOST","FROST GIANT","STONE GIANT","8 HEADED HYDRA","LAVA BEAST","MANTIS WARRIOR","NAGA","DINOBEETLE","SPHINX","VAMPIRE","WARRIOR","WIZARD","WHITE DRAGON","GRAY DRAGON","ARCH DRUID","CHAOTIC KNIGHT","GREATER DEMON","GREAT INCUBUS","FIRE ELEMENTAL","GUARDIAN","STORM GIANT","12HEADED HYDRA","INVISIBLE EYES","MAGE","MASTER THIEF","STEEL GOLEM","MUMMY","BLACK DRAGON","RED DRAGON","XX!XX!XX!XX","BLACK KNIGHT","DEMON LORD","ARCH INCUBUS","GOLD DRAGON","SILVER DRAGON","DIAMOND GOLEM","16HEADED HYDRA","HIGH CLERIC","KIRIN","LICH","ARCH MAGE","MASTER ARCHER","PHOENIX","ROC","SAND WORM","TITAN","ALGAE BEAST","WATER RAT","LAMPREY","GIANT LEECH","CROCODILE","GIANT CRAB","BARRACUDA","GIANT SQUID","ELECTRIC EEL","SEA HAG","HIPPOCAMPUS","SHARK","SIREN","WATERELEMENTAL","SEA SERPENT","SEA DRAGON","SCORPION","DARK RIDER","WINGED BEAST","SEA BEAST","DEMON KING","SUCCUBUS QUEEN","TYRANNOSAURUS","ALIEN","NATIVES","VOLCANO GIANT","PAUL PEAD","PIRATE","PIRATE CAPTAIN","GRAY MINOTAUR","LORD ARCHER","BRONTASAURUS","STEGOSAURUS","KILLER CADAVER","OKRIM","SHELTEM"};
 public static final class Enemy {
  public final int id,hp,condition;
  Enemy(int id,int hp,int condition){this.id=id;this.hp=hp;this.condition=condition;}
  public String name(){return NAMES[id];}
  public String condition(){if(condition==0)return "";String[] codes={"PA","ST","HE","AS","MI","SI","BL","AF"};int bit=0;for(int i=0;i<8;i++)if((condition&(128>>i))!=0)bit=i;return "Status "+codes[bit];}
 }
 public final List<Enemy> enemies;public final int mode,foodThreshold,firstVisible;
 MightMagicBattle(List<Enemy> enemies,int mode,int threshold,int visible){firstVisible=visible>=0&&visible<enemies.size()?visible:0;this.enemies=Collections.unmodifiableList(enemies);this.mode=mode;foodThreshold=threshold;}
 public static boolean isBattle(int mode){return mode==0x40||mode==0x41||mode==0x42;}
 public static boolean shouldPresent(MightMagicState.Snapshot previous,MightMagicState.Snapshot next){return next!=null&&next.encounter!=null;}
 static MightMagicBattle decode(int mode,byte[] identities,byte[] values,int threshold,int visible){
  if(!isBattle(mode)||identities==null||identities.length!=31||values==null||values.length!=48)return null;
  int count=identities[0]&255;if(count<1||count>15)return null;List<Enemy> enemies=new ArrayList<>();
  for(int i=0;i<count;i++){int group=identities[1+i]&255,species=identities[16+i]&255,id=(group-1)*16+species-1;if(group<1||species<1||species>16||id<0||id>=NAMES.length)return null;enemies.add(new Enemy(id,values[i]&255,values[32+i]&255));}
  return new MightMagicBattle(enemies,mode,threshold,visible);
 }
 public List<Enemy> visibleEnemies(){return enemies.subList(firstVisible,Math.min(enemies.size(),firstVisible+6));}
 public String describe(){StringBuilder text=new StringBuilder("LIVE ENCOUNTER "+firstVisible+"\n");for(int i=0;i<enemies.size();i++){Enemy e=enemies.get(i);text.append(i+1).append(". ").append(e.name()).append("   HP ").append(e.hp);String state=e.condition();if(!state.isEmpty())text.append("   ").append(state);text.append("\n");}return text.append("\n").toString();}
 public String bribe(MightMagicState.Snapshot state){
  String timing=mode==0x42?"Bribe is a pre-combat option. Combat has started.\n\n":mode==0x41?"This forced encounter skips the bribe menu.\n\n":"Available before choosing Attack.\n\n";
  return "BRIBE\n"+timing+"Gems: guaranteed if your first character has gems.\nGold: roll 1 or 2; succeeds on 1.\nFood: roll 1 to 100; must be below "+foodThreshold+" in this area.\n\nA successful offer takes ALL of that resource from EVERY party member. Failed or cancelled offers do not spend it.\n\nFirst character: "+state.resource(0x21,2)+" gems, "+state.resource(0x29,3)+" gold, "+state.resource(0x2f,1)+" food.";
 }

}
