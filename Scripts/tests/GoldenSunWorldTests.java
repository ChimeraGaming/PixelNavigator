import com.chimeragaming.pixelnavigator.games.goldensun.GoldenSunWorldState;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public final class GoldenSunWorldTests {
    public static final class Memory {
        final Map<Long,byte[]> pages=new HashMap<>();int calls;
        Memory() {
            byte[] header=new byte[30];byte[] title="Golden_Sun_AAGSE".getBytes(StandardCharsets.US_ASCII);
            System.arraycopy(title,0,header,0,title.length);header[18]=(byte)150;
            pages.put(0x080000a0L,header);
            byte[] map=new byte[4];map[0]=2;pages.put(0x02000400L,map);
            pages.put(0x02000060L,new byte[1]);
            byte[] globals=new byte[0x80];integer(globals,0x6c,0x02001000);pages.put(0x03001e50L,globals);
            byte[] owner=new byte[4];integer(owner,0,0x02002000);pages.put(0x02001014L,owner);
            byte[] actor=new byte[12];integer(actor,0,5603*65536);integer(actor,8,1309*65536);pages.put(0x02002008L,actor);
        }
        public Map<Long,byte[]> readBatch(List<?> requests,long timeout)throws Exception {
            calls++;Map<Long,byte[]> answer=new HashMap<>();
            for(Object pair:requests) {
                long address=((Number)pair.getClass().getMethod("getFirst").invoke(pair)).longValue();
                int length=((Number)pair.getClass().getMethod("getSecond").invoke(pair)).intValue();
                byte[] page=pages.get(address);
                if(page!=null && page.length>=length)answer.put(address,Arrays.copyOf(page,length));
            }
            return answer;
        }
    }
    private static void integer(byte[] data,int at,int value){for(int i=0;i<4;i++)data[at+i]=(byte)(value>>>(i*8));}
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception {
        Memory memory=new Memory();GoldenSunWorldState reader=new GoldenSunWorldState(memory);
        GoldenSunWorldState.Snapshot state=reader.read();
        check(state!=null && Math.abs(state.x-2801.5f)<.01f && Math.abs(state.y-654.5f)<.01f,"world coordinates use full 4096 map");
        check(memory.calls==3,"first read follows field and actor pointers");
        integer(memory.pages.get(0x02002008L),0,5604*65536);
        state=reader.read();check(state!=null && state.x==2802f && memory.calls==4,"cached actor updates in one memory batch");
        memory.pages.get(0x02000400L)[0]=3;
        check(reader.read()==null,"field map is not treated as world map");
        System.out.println("PASS: full world coordinates, live player update, and map transitions");
    }
}
