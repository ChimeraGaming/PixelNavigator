import com.chimeragaming.pixelnavigator.games.zeldaalttp.AlttpState;
import java.nio.file.*;
import java.util.*;
public final class AlttpStateAudit {
    static AlttpState.Snapshot decode(byte[] all){return AlttpState.decode(Arrays.copyOfRange(all,0,32),Arrays.copyOfRange(all,32,544),Arrays.copyOfRange(all,544,896),Arrays.copyOfRange(all,896,928),Arrays.copyOfRange(all,928,929));}
    public static void main(String[] args) throws Exception {
        Path root=Paths.get(args[0]);int count=0,offscreen=0;
        for(String line:Files.readAllLines(root.resolve("expected.csv"))){
            String[] row=line.split(",");byte[] bytes=Files.readAllBytes(root.resolve(row[0]));
            AlttpState.Snapshot s=decode(bytes);
            if(s==null || s.x!=Integer.parseInt(row[1]) || s.y!=Integer.parseInt(row[2]) ||
                s.room!=Integer.parseInt(row[3]) || s.area!=Integer.parseInt(row[4]) ||
                s.actors.size()!=Integer.parseInt(row[5]))throw new AssertionError("Native mismatch: "+row[0]);
            for(AlttpState.Actor a:s.actors)if(a.x<s.cameraX || a.x>=s.cameraX+240 || a.y<s.cameraY || a.y>=s.cameraY+160)offscreen++;
            byte[] wrong=bytes.clone();wrong[12]='X';if(decode(wrong)!=null)throw new AssertionError("Wrong ROM accepted");
            wrong=bytes.clone();wrong[32+0x5d]=1;if(decode(wrong)!=null)throw new AssertionError("Transition accepted");
            wrong=bytes.clone();Arrays.fill(wrong,544+0xd0,544+0xe0,(byte)0);
            if(!decode(wrong).actors.isEmpty())throw new AssertionError("Inactive slots retained");
            if(AlttpState.decode(new byte[1],null,null,null,null)!=null)throw new AssertionError("Truncated read accepted");
            for(int area=0;area<144;area++){
                byte[] atlas=bytes.clone();atlas[32+0x62]=0;
                atlas[32+0x76]=(byte)area;atlas[32+0x77]=0;
                atlas[32+0x160]=(byte)area;atlas[32+0x161]=0;
                String key=decode(atlas).displayKey();
                if(!key.equals(area<128?"atlas:"+(area/64):"world:"+area))throw new AssertionError("Atlas transition "+area);
            }
            count++;
        }
        System.out.println("PASS "+count+" native mGBA fixtures; "+offscreen+" loaded offscreen actor observations; all 144 overworld records retain the correct atlas/special-area identity; wrong ROM, transitions, inactive slots and short reads rejected.");
    }
}
