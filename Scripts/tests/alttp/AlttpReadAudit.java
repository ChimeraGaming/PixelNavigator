import com.chimeragaming.pixelnavigator.games.zeldaalttp.*;
import kotlin.Pair;
import java.nio.file.*;
import java.util.*;
public class AlttpReadAudit {
    public static class Client {
        final Map<Long,byte[]> memory=new HashMap<>();boolean changeOnCheck;
        Client(Path root) throws Exception {
            byte[] b=Files.readAllBytes(root.resolve("fixtures/palace-admitted.bin"));
            memory.put(0x080000a0L,Arrays.copyOfRange(b,0,32));
            memory.put(0x03002b80L,Arrays.copyOfRange(b,32,544));
            memory.put(0x03003102L,Arrays.copyOfRange(b,544,896));
            memory.put(0x030038e4L,Arrays.copyOfRange(b,896,928));
            memory.put(0x0300388eL,Arrays.copyOfRange(b,928,929));
            memory.put(0x03002ec9L,new byte[]{8});
            Path g=root.resolve("graphics/palace-admitted");
            memory.put(0x06000000L,Files.readAllBytes(g.resolve("vram.bin")));
            memory.put(0x05000000L,Files.readAllBytes(g.resolve("palette.bin")));
            memory.put(0x04000000L,Files.readAllBytes(g.resolve("io.bin")));
        }
        public Map<Long,byte[]> readBatch(List<Object> requests,long timeout) {
            Map<Long,byte[]> result=new HashMap<>();
            for(Object request:requests){Pair<?,?> p=(Pair<?,?>)request;long address=(Long)p.first;int size=(Integer)p.second;
                for(Map.Entry<Long,byte[]> e:memory.entrySet())if(address>=e.getKey() && address+size<=e.getKey()+e.getValue().length){
                    byte[] bytes=Arrays.copyOfRange(e.getValue(),(int)(address-e.getKey()),(int)(address-e.getKey())+size);
                    if(changeOnCheck && requests.size()==1 && address==0x03002b80L)bytes[0x1e6]^=1;
                    result.put(address,bytes);break;
                }
            }return result;
        }
    }
    public static void main(String[] args) throws Exception {
        Path root=Paths.get(args[0]);Client client=new Client(root);AlttpState state=new AlttpState(client);
        AlttpState.Snapshot snapshot=state.read();if(snapshot==null)throw new AssertionError("Stable read failed");
        int[] pixels=state.background(snapshot,512);if(pixels==null || pixels.length!=262144)throw new AssertionError("Native graphics read failed");
        long revision=state.backgroundRevision;for(int i=0;i<8;i++)state.read();
        if(state.backgroundRevision!=revision)throw new AssertionError("Unchanged graphics marked dirty");
        client.memory.get(0x06000000L)[0xc000]^=1;
        for(int i=0;i<4;i++)state.read();if(state.backgroundRevision<=revision)throw new AssertionError("Tile change missed");
        client.changeOnCheck=true;if(state.read()!=null)throw new AssertionError("Mixed rooms accepted");
        System.out.println("PASS batched native reads, background capture, stable-cache reuse, tile-change detection and mixed-room rejection.");
    }
}
