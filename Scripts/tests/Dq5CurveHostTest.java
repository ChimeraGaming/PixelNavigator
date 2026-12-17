import com.chimeragaming.pixelnavigator.games.dragonquestv.DragonQuestVCurves;
import java.io.*;
import java.nio.*;
import java.nio.file.*;
import java.util.*;

public final class Dq5CurveHostTest {
    static long checks;
    static int integer(DataInputStream input) throws IOException { return Integer.reverseBytes(input.readInt()); }
    static void expectReject(Runnable action) {
        checks++;
        try { action.run(); } catch (IllegalArgumentException expected) { return; }
        throw new AssertionError("Invalid curve accepted");
    }
    public static void main(String[] args) throws Exception {
        int curves, ticks = 0;
        long started = System.nanoTime();
        try (DataInputStream input = new DataInputStream(new BufferedInputStream(new FileInputStream(args[0])))) {
            if (input.readInt() != 0x44513543) throw new AssertionError("Native fixture header");
            curves = integer(input);
            for (int index = 0; index < curves; index++) {
                int length = integer(input), count = integer(input);
                byte[] raw = new byte[length]; input.readFully(raw);
                DragonQuestVCurves.Curve curve = DragonQuestVCurves.read(raw, 0, raw.length);
                if (curve.nativeBytes != length) throw new AssertionError("Native curve size");
                int[] expected = new int[count];
                for (int frame = 0; frame < count; frame++) {
                    expected[frame] = integer(input); checks++; ticks++;
                    if (curve.valueAt(frame) != expected[frame])
                        throw new AssertionError("Native mismatch: curve " + index + " tick " + frame);
                }
                for (int frame = count - 1; frame >= 0; frame -= Math.max(1, count / 17)) {
                    checks++;
                    if (curve.valueAt(frame) != expected[frame]) throw new AssertionError("Reverse seek mismatch");
                }
                checks++;
                if (curve.valueAt(Long.MAX_VALUE) != expected[count - 1]) throw new AssertionError("End hold mismatch");
                expectReject(() -> curve.valueAt(-1));
                if (raw.length > 4) expectReject(() -> DragonQuestVCurves.read(raw, 0, raw.length - 1));
            }
            if (input.read() != -1) throw new AssertionError("Fixture trailing bytes");
        }
        expectReject(() -> DragonQuestVCurves.read(null, 0, 0));
        expectReject(() -> DragonQuestVCurves.read(new byte[4], -1, 4));
        expectReject(() -> DragonQuestVCurves.read(new byte[4], 0, 5));
        expectReject(() -> DragonQuestVCurves.read(new byte[]{1,0,7,0}, 0, 4));
        expectReject(() -> DragonQuestVCurves.read(new byte[]{1,0,0,0,0,1}, 0, 6));
        String report = "{\"passed\":true,\"uniqueNativeCurves\":" + curves
                + ",\"nativeTicks\":" + ticks + ",\"checks\":" + checks
                + ",\"elapsedMs\":" + (System.nanoTime()-started)/1000000
                + ",\"gameplayInputs\":0,\"deviceWrites\":0}";
        Files.write(Paths.get(args[1]), (report+"\n").getBytes("UTF-8"));
        System.out.println(report);
    }
}
