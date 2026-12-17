import com.chimeragaming.pixelnavigator.ui.MonomythPokemonCodec;
import com.chimeragaming.pixelnavigator.ui.GbaPokemonRecord;
import java.nio.file.*;
import java.util.*;
public final class MonomythCodecProbe {
 public static void main(String[] args)throws Exception {
  Path root=Paths.get(args[0]);byte[] all=Files.readAllBytes(root.resolve("records.bin"));List<String> lines=Files.readAllLines(root.resolve("expected.tsv"));int checks=0;
  if(all.length!=lines.size()*100)throw new AssertionError("Fixture length");
  for(int n=0;n<lines.size();n++){
   byte[] raw=Arrays.copyOfRange(all,n*100,n*100+100);MonomythPokemonCodec.Record record=MonomythPokemonCodec.decode(raw);if(record==null)throw new AssertionError("Rejected native record "+n);
   GbaPokemonRecord.Details d=MonomythPokemonCodec.details(raw,record.species);List<Integer> values=new ArrayList<>();
   for(int v:new int[]{record.species,record.level,record.hp,record.maxHp,half(raw,90),half(raw,92),half(raw,94),half(raw,96),half(raw,98),d.heldItem,d.experience,d.friendship,d.ball,record.coat,d.abilitySlot,d.egg?1:0})values.add(v);
   for(int v:d.moves)values.add(v);for(int v:d.pp)values.add(v);for(int v:d.evs)values.add(v);for(int v:d.ivs)values.add(v);values.add(record.shiny?1:0);
   String[] expected=lines.get(n).split("\\t");if(expected.length!=values.size())throw new AssertionError("Expected field count");
   for(int i=0;i<values.size();i++){if(values.get(i)!=Integer.parseInt(expected[i]))throw new AssertionError("Native mismatch record="+n+" field="+i+" expected="+expected[i]+" actual="+values.get(i));checks++;}
   raw[32]^=1;if(MonomythPokemonCodec.decode(raw)!=null)throw new AssertionError("Corrupt checksum accepted");checks++;
  }
  System.out.println("PASS "+checks+" native getter and checksum checks across "+lines.size()+" records");
 }
 static int half(byte[] raw,int at){return(raw[at]&255)|((raw[at+1]&255)<<8);}
}
