import com.chimeragaming.pixelnavigator.ui.MonomythPortrait;
import java.nio.file.*;
import java.util.*;
public final class MonomythCoatProbe {
 public static void main(String[] args)throws Exception {
  Path root=Paths.get(args[0]);int checks=0;for(String line:Files.readAllLines(root.resolve("colors.tsv"))){String[] s=line.split("\\t");int actual=MonomythPortrait.adjust(Integer.parseInt(s[0]),Integer.parseInt(s[1]),Integer.parseInt(s[2]),Integer.parseInt(s[3]));if(actual!=Integer.parseInt(s[4]))throw new AssertionError("Native color mismatch "+line+" actual="+actual);checks++;}
  byte[] inputs=Files.readAllBytes(root.resolve("inputs.bin")),expected=Files.readAllBytes(root.resolve("outputs.bin")),rules=Files.readAllBytes(root.resolve("coats.bin"));List<String> rows=Files.readAllLines(root.resolve("palettes.tsv"));
  for(int n=0;n<rows.size();n++){String[] s=rows.get(n).split("\\t");byte[] actual=MonomythPortrait.transform(Arrays.copyOfRange(inputs,n*32,n*32+32),rules,Integer.parseInt(s[0]),Long.parseLong(s[1]),Long.parseLong(s[2]),Integer.parseInt(s[3]),Integer.parseInt(s[4]),s[5].equals("1"));for(int b=0;b<32;b++){if(actual[b]!=expected[n*32+b])throw new AssertionError("Native palette mismatch row "+n+" byte "+b);checks++;}}
  System.out.println("PASS "+checks+" exact native HSL color and coat palette checks");
 }
}
