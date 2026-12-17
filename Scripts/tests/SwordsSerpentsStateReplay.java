import java.nio.file.*;
import com.chimeragaming.pixelnavigator.games.swordsserpents.SwordsSerpentsState;
public final class SwordsSerpentsStateReplay {
 static int checks=0;
 static SwordsSerpentsState.Snapshot check(Path root,String file,int x,int y,int facing,boolean battle)throws Exception{
  byte[] b=Files.readAllBytes(root.resolve(file+".ram.bin"));SwordsSerpentsState.Snapshot s=SwordsSerpentsState.decode(b);if(s==null||s.level!=0||s.x!=x||s.y!=y||s.facing!=facing||s.battle!=battle)throw new AssertionError(file+" pose / native encounter mode");checks+=5;for(int i=0;i<4;i++){if(s.partyHp[i]!=(b[0x609+32*i]&255)||s.partyMaxHp[i]!=(b[0x615+32*i]&255))throw new AssertionError("Native party HP");checks+=2;}if(battle)for(int i=0;i<s.enemyHp.length;i++){if(s.enemyHp[i]!=(b[0x684+16*i]&255))throw new AssertionError("Native enemy HP");checks++;}return s;
 }
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);Path first=root.resolve("native-session-1"),second=root.resolve("native-session-2");if(SwordsSerpentsState.decode(Files.readAllBytes(first.resolve("native-title.ram.bin")))!=null)throw new AssertionError("Title guard");checks++;
  check(first,"native-walkable",0,5,2,false);check(first,"native-step-south",0,4,2,true);check(first,"native-battle-confirm",0,4,2,true);
  check(second,"native-field",0,5,2,false);check(second,"native-first-step",0,4,2,false);check(second,"native-story",0,3,2,false);check(second,"native-turn-east",0,3,1,false);
  SwordsSerpentsState.Snapshot before=check(second,"native-fixed-encounter",2,3,1,true),during=check(second,"native-normal-attacks-4",2,3,1,true),after=check(second,"native-normal-attacks-8",2,3,1,false);SwordsSerpentsState.Snapshot completed=check(second,"native-normal-attacks-24",2,3,1,false);
  if(before.enemyHp[0]!=15||during.enemyHp[0]!=5||after.enemyHp.length!=0)throw new AssertionError("Actual battle entry, native HP loss and map return");checks+=3;
  if(before.claimed(0x2a9,16)||after.claimed(0x2a9,16)||!completed.claimed(0x2a9,16))throw new AssertionError("Native encounter claim after battle");checks+=2;
  byte[] malformed=Files.readAllBytes(second.resolve("native-field.ram.bin"));malformed[0x34]++;if(SwordsSerpentsState.decode(malformed)!=null)throw new AssertionError("Reject partial map load");checks++;
  System.out.println("Native captured-state replay passed: "+checks+" checks; actual title, NPC, motion, enemy HP, encounter claim and battle-to-map transition.");
 }
}
