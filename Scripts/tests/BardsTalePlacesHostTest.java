import com.chimeragaming.pixelnavigator.games.bardstale.*;
import java.nio.file.*;import java.util.*;
public final class BardsTalePlacesHostTest {
 static int checks;static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
 public static void main(String[] args)throws Exception{
  Path root=Paths.get(args[0]);byte[] ram=Files.readAllBytes(root.resolve("native-session3/field-step2.ram.bin")),sram=Files.readAllBytes(root.resolve("native-session3/field-step2.sram.bin")),maps=Files.readAllBytes(root.resolve("native-maps/mazes.bin"));String[] names={"Adventurers' Guild","Scarlet Bard","Dragonbreath","Archmage Inn","Drawnblade","Review Council","Garth's Equipment Shoppe","Temple"};int[][] points={{5,13,8},{0,14,9},{4,3,9},{13,5,9},{7,13,9},{10,14,22},{6,15,15},{8,15,10}};
  check(BardsTalePlaces.SOURCE.length==8,"Only eight independently verified service records");Set<String> unique=new HashSet<>();
  for(int level=0;level<16;level++){
   ram[0x202]=(byte)level;System.arraycopy(maps,level*640,sram,0x1d80,640);BardsTaleState.Snapshot state=BardsTaleState.decode(ram,sram);check(state!=null,"Original loaded maze");int doors=0;
   for(int y=0;y<16;y++)for(int x=0;x<16;x++)for(int face=0;face<4;face++){boolean expected=level==0&&(state.cell(1,x,y)&(1<<face))!=0;check(state.townEntrance(x,y,face)==expected,"Exact native town entrance bit, no dungeon extrapolation");if(expected){doors++;check((state.cell(0,x,y)&(1<<face))==0,"Original town entrance is traversable");}}
   check(doors==(level==0?54:0),"Town scope only");check(!state.townEntrance(0,0,-1)&&!state.townEntrance(0,0,4)&&!state.townEntrance(-1,0,0)&&!state.townEntrance(16,0,0),"Entrance bounds");
   for(int i=0;i<names.length;i++){BardsTalePlaces.Place place=BardsTalePlaces.SOURCE[i];check(names[i].equals(place.name)&&place.level==0&&place.x==points[i][0]&&place.y==points[i][1]&&place.type==points[i][2],"Original names and native event types");check(place.available(state)==(level==0),"Service source floor and live event availability");if(level==0)check(unique.add(place.x+","+place.y),"No duplicate marker");}
  }
  ram[0x202]=0;System.arraycopy(maps,0,sram,0x1d80,640);for(BardsTalePlaces.Place place:BardsTalePlaces.SOURCE){byte[] copy=sram.clone();int at=0x1f80+place.y*8+place.x/2;copy[at]&=(byte)((place.x&1)==0?15:240);check(!place.available(BardsTaleState.decode(ram,copy)),"Cleared native event removes service marker");check(!place.available(null),"No stale marker without a state");}
  System.out.println("PASS "+checks+" Bard service/entrance checks across16 original native mazes");
 }
}
