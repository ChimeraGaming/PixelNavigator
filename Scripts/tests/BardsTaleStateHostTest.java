import com.chimeragaming.pixelnavigator.games.bardstale.BardsTaleState;
import java.nio.file.*;
import java.util.*;
public final class BardsTaleStateHostTest {
 static int checks;static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);String[] cases={"field-spawn","field-east","field-step1","field-step2"};int[] xs={5,5,6,7},directions={2,0,0,0};byte[] reference=null;BardsTaleState.Snapshot last=null;
  for(int i=0;i<cases.length;i++){byte[] ram=Files.readAllBytes(root.resolve(cases[i]+".ram.bin")),sram=Files.readAllBytes(root.resolve(cases[i]+".sram.bin"));BardsTaleState.Snapshot state=BardsTaleState.decode(ram,sram);check(state!=null,"Real native walking state");check(state.level==0&&state.x==xs[i]&&state.y==14&&state.facing==directions[i]&&state.party==1,"Independent movement and facing "+cases[i]);check(state.frameDrawn,"Native first-person frame drawn");if(reference==null)reference=state.layers;else check(Arrays.equals(state.layers,reference),"Movement does not require a stable player pose or change the maze");last=state;}
  byte[] ram=Files.readAllBytes(root.resolve("field-step2.ram.bin")),sram=Files.readAllBytes(root.resolve("field-step2.sram.bin"));byte[] maps=Files.readAllBytes(Paths.get(args[1]));
  for(int level=0;level<16;level++){ram[0x202]=(byte)level;System.arraycopy(maps,level*640,sram,0x1d80,640);BardsTaleState.Snapshot state=BardsTaleState.decode(ram,sram);check(state!=null&&state.level==level,"Every original maze accepted");for(int y=0;y<16;y++)for(int x=0;x<16;x++)for(int layer=0;layer<5;layer++){int value=maps[level*640+layer*128+y*8+x/2]&255,expected=(x&1)==0?value>>>4:value&15;check(state.cell(layer,x,y)==expected,"Original packed native cell");}}
  ram[0x202]=16;check(BardsTaleState.decode(ram,sram)==null,"Map ID bound");ram[0x202]=0;ram[0x7c]=16;check(BardsTaleState.decode(ram,sram)==null,"Coordinate bound");ram[0x7c]=5;ram[0x7e]=4;check(BardsTaleState.decode(ram,sram)==null,"Facing bound");ram[0x7e]=0;ram[0x5c]=0;check(BardsTaleState.decode(ram,sram)==null,"Fresh title has no party and does not detect");ram[0x5c]=7;check(BardsTaleState.decode(ram,sram)==null,"Party count bound");ram[0x5c]=1;sram[0x107f]=0;check(BardsTaleState.decode(ram,sram)==null,"Original native work-RAM signature required");check(last.cell(-1,0,0)==0&&last.cell(0,-1,0)==0&&last.cell(0,16,0)==0,"Native cell bounds");
  System.out.println("PASS "+checks+" native maze/state checks across16original levels and4controlled movement captures. No device inputs or RAM writes.");
 }
}
