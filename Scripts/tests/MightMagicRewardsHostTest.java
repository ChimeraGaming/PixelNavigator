import com.chimeragaming.pixelnavigator.games.mightmagic.*;
import java.nio.file.*;import java.util.*;
public final class MightMagicRewardsHostTest {
 static int checks;static void check(boolean v,String why){checks++;if(!v)throw new AssertionError(why);}
 static MightMagicState.Snapshot decode(byte[] r,byte[] s){return MightMagicState.decode(r,s);}
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);for(int level:new int[]{6,25})for(String phase:new String[]{"before","declined","full","picked","revisited-owned"}){
   String name="level"+level+"-"+phase;byte[] ram=Files.readAllBytes(root.resolve(name+".ram.bin")),sram=Files.readAllBytes(root.resolve(name+".sram.bin"));MightMagicState.Snapshot state=decode(ram,sram);check(state!=null&&state.level==level,"Original6502 fixture decodes");MightMagicRewards.Reward reward=MightMagicRewards.remaining(state);
   boolean remaining=!phase.equals("picked")&&!(level==6&&phase.equals("revisited-owned"));check((reward!=null)==remaining,"Actual distinct native claim behavior: "+name);if(reward!=null){check(reward.name.equals(level==6?"VELLUM SCROLL":"MAP OF DESERT"),"Original item name");check(reward.available(state)==!phase.equals("full"),"Full bags affect availability, not collection");check(reward.x==(level==6?1:6)&&reward.y==(level==6?2:14),"Original native location");}
  }
  byte[] ram=Files.readAllBytes(root.resolve("level6-before.ram.bin")),sram=Files.readAllBytes(root.resolve("level6-before.sram.bin"));
  for(int count=1;count<=6;count++)for(int owner=0;owner<count;owner++)for(int slot=0;slot<12;slot++){
   byte[] r=ram.clone(),s=sram.clone();r[0xa6]=(byte)count;for(int i=0;i<count;i++){r[0xa7+i]=(byte)(i*5);Arrays.fill(s,0xf31+i*5*128,0xf3d+i*5*128,(byte)0);}s[0xf31+owner*5*128+slot]=(byte)231;MightMagicState.Snapshot state=decode(r,s);check(state!=null&&state.owns(231),"Native inventory fixture layout for each active member/slot");check(MightMagicRewards.remaining(state)==null,"Owned unique scroll collapses row");s[0xf31+owner*5*128+slot]=103;state=decode(r,s);check(!state.owns(231)&&state.owns(103),"Raw item IDs do not use Bard flag masking");
  }
  byte[] r=ram.clone(),s=sram.clone();r[0xa6]=1;r[0xa7]=0;s[0xf31+5*128]=(byte)231;check(MightMagicRewards.remaining(decode(r,s))!=null,"Inactive inventory does not satisfy unique reward");r[0xa7]=34;check(decode(r,s)==null,"Party inventory outside original SRAM is rejected");
  r=Files.readAllBytes(root.resolve("level25-before.ram.bin"));s=Files.readAllBytes(root.resolve("level25-before.sram.bin"));s[0xf31]=(byte)242;check(MightMagicRewards.remaining(decode(r,s))!=null,"An owned duplicate does not falsely claim the desert-map event");s[0x300+14*16+6]&=127;check(MightMagicRewards.remaining(decode(r,s))==null,"Only this reward's native post-grant event flag collapses it");
  System.out.println("PASS "+checks+" native reward fixture and ownership checks.");
 }
}
