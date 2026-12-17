import android.graphics.Bitmap;
import com.chimeragaming.pixelnavigator.games.castlevaniacotm.CotmCoordinates;
import java.io.File;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.imageio.ImageIO;
import kotlin.Pair;

public final class CotmReplay {
    public static final class Memory {
        final byte[] ram, rom, vram, palette;
        boolean disconnected, transition;
        int largeReads;
        int batches;
        Memory(String root) throws Exception {
            ram = Files.readAllBytes(new File(root, "paused.bin").toPath());
            rom = Files.readAllBytes(new File(root, "cotm.gba").toPath());
            vram = Files.readAllBytes(new File(root, "vram.bin").toPath());
            palette = Files.readAllBytes(new File(root, "palette.bin").toPath());
        }
        public byte[] read(long address, int count) {
            if (disconnected) return null;
            if (count > 512) largeReads++;
            if (transition && address == 0x20253fcL) return new byte[]{3, 19};
            if (transition && address == 0x20045d8L) return new byte[]{0};
            byte[] bytes;
            int at;
            if (address >= 0x8000000L) { bytes = rom; at = (int)(address - 0x8000000L); }
            else if (address >= 0x6000000L) { bytes = vram; at = (int)(address - 0x6000000L); }
            else if (address >= 0x3000000L) { return new byte[count]; }
            else if (address >= 0x5000000L) { bytes = palette; at = (int)(address - 0x5000000L); }
            else { bytes = ram; at = (int)(address - 0x2000000L); }
            return at >= 0 && at + count <= bytes.length ? Arrays.copyOfRange(bytes, at, at + count) : null;
        }
        public Map<Long, byte[]> readBatch(List<Pair<Long, Integer>> requests, long timeout) {
            batches++;
            Map<Long, byte[]> result = new HashMap<>();
            for (Pair<Long, Integer> pair : requests) {
                boolean before = transition;
                transition = before && batches > 1;
                result.put(pair.first, read(pair.first, pair.second));
                transition = before;
            }
            return result;
        }
        void fixed(int at, float value) {
            int bits = Math.round(value * 65536);
            for (int i = 0; i < 4; i++) ram[at + i] = (byte)(bits >>> (i * 8));
        }
    }
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
    private static void near(float value, float expected) {
        check(Math.abs(value - expected) < 0.01, value + " != " + expected);
    }
    public static void main(String[] args) throws Exception {
        Bitmap castle = new Bitmap(ImageIO.read(new File(args[1])));
        Memory memory = new Memory(args[0]);
        long start = System.nanoTime();
        float[] first = CotmCoordinates.frame(memory, castle);
        check(first != null && first.length == 6, "Captured room must register");
        near(first[0], 3); near(first[1], 18);
        near(first[2], 1816.875f); near(first[3], 1189.25f);
        System.out.println("Room registration: " + (System.nanoTime() - start) / 1000000 + " ms");
        int largeReads = memory.largeReads;
        memory.fixed(0x34, 883.5f); memory.fixed(0x38, 149);
        float[] moved = CotmCoordinates.frame(memory, castle);
        near(moved[2] - first[2], 8); near(moved[3] - first[3], 4);
        check(memory.largeReads == largeReads, "Movement must reuse the room anchor");
        check(!CotmCoordinates.facingLeft(), "Nathan must face right after moving right");
        memory.fixed(0x34, 882.5f); CotmCoordinates.frame(memory, castle);
        check(CotmCoordinates.facingLeft(), "Nathan must face left after moving left");
        CotmCoordinates.frame(memory, castle);
        check(CotmCoordinates.facingLeft(), "Nathan must retain facing while stopped");
        memory.fixed(0x34, 883.5f); CotmCoordinates.frame(memory, castle);
        memory.ram[0x2316c] = 0; memory.ram[0x2316d] = 2;
        float[] scrolled = CotmCoordinates.frame(memory, castle);
        near(scrolled[2], moved[2]); near(scrolled[3], moved[3]);
        near(scrolled[4], 1732);
        memory.ram[0x45d8] = 0;
        check(CotmCoordinates.frame(memory, castle) == null, "Menus must hide stale positions");
        memory.ram[0x45d8] = 6; memory.disconnected = true;
        check(CotmCoordinates.frame(memory, castle) == null, "Disconnection must wait safely");
        Memory changing = new Memory(args[0]); changing.transition = true;
        check(CotmCoordinates.frame(changing, castle) == null, "Transition must hide position");
        changing.transition = false;
        check(CotmCoordinates.frame(changing, castle).length == 6, "Stable room must recover after transition");
        memory.disconnected = false;
        memory.ram[0x253fc] = 6; memory.ram[0x253fd] = 0;
        float[] corridor = CotmCoordinates.frame(memory, castle);
        near(corridor[2], 1092 + 883.5f / 4); near(corridor[3], 1348 + 149f / 4);
        check(corridor[2] < 1600, "Identical artwork must not select the opposite corridor");
        int[] counts = {6,26,8,25,4,26,9,28,26,24,20,6,21,3,25};
        int checked = 0;
        for (int area = 0; area < counts.length; area++) for (int room = 0; room < counts[area]; room++) {
            memory.ram[0x253fc] = (byte)area; memory.ram[0x253fd] = (byte)room;
            float[] frame = CotmCoordinates.frame(memory, castle);
            check(frame != null && frame.length == 6, "Missing origin " + area + "/" + room);
            check(frame[2] > 0 && frame[3] > 0, "Invalid origin " + area + "/" + room);
            checked++;
        }
        memory.rom[0xa0] = 0;
        check(CotmCoordinates.frame(memory, castle) == null, "A different ROM must hide the marker");
        System.out.println("PASS: captured room, movement, camera wrap, menus, disconnection, transition recovery,");
        System.out.println("opposite-corridor regression, wrong ROM, and " + checked + " native room origins");
    }
}
