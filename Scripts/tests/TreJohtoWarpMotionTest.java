import com.chimeragaming.pixelnavigator.ui.EclatNativeMotion;
import java.lang.reflect.Field;

public final class TreJohtoWarpMotionTest {
    private static final int GROUP = 2;
    private static final int MAP = 17;

    private static byte[] scroll(int x, int y) {
        return new byte[] {(byte) x, (byte) (x >>> 8),
                (byte) y, (byte) (y >>> 8)};
    }

    private static float world(EclatNativeMotion motion, String axis) throws Exception {
        Field field = EclatNativeMotion.class.getDeclaredField(axis);
        field.setAccessible(true);
        return field.getFloat(motion);
    }

    private static void close(float actual, float expected) {
        if (Math.abs(actual - expected) > 0.001f)
            throw new AssertionError(actual + " != " + expected);
    }

    public static void main(String[] args) throws Exception {
        EclatNativeMotion motion = new EclatNativeMotion();
        motion.update(GROUP, MAP, 16, 5, null, scroll(0, 0), -1, 32, true);
        motion.update(GROUP, MAP, 16, 5, null, scroll(0, 8), -1, 32, true);
        if (motion.reanchorIfDistant(GROUP, MAP, 16, 5, 3f))
            throw new AssertionError("ordinary half-tile walking was re-anchored");
        close(world(motion, "worldY"), 5.5f);

        motion.update(GROUP, MAP, 16, 6, null, scroll(0, 16), -1, 32, true);
        if (motion.reanchorIfDistant(GROUP, MAP, 16, 6, 3f))
            throw new AssertionError("ordinary tile update was re-anchored");
        close(world(motion, "worldY"), 6f);

        // A scripted warp remains on map 2:17 while the tile position jumps.
        motion.update(GROUP, MAP, 18, 34, null, scroll(0, 16), -1, 32, true);
        if (!motion.reanchorIfDistant(GROUP, MAP, 18, 34, 3f))
            throw new AssertionError("same-map warp was not re-anchored");
        close(world(motion, "worldX"), 18f);
        close(world(motion, "worldY"), 34f);

        motion.update(GROUP, MAP, 18, 34, null, scroll(0, 24), -1, 32, true);
        if (motion.reanchorIfDistant(GROUP, MAP, 18, 34, 3f))
            throw new AssertionError("motion after warp was re-anchored");
        close(world(motion, "worldY"), 34.5f);

        // Battle graphics can replace BG2 scroll while the map ID stays the same.
        // The first overworld sample must use its live tile after the reset.
        motion.reset();
        motion.update(GROUP, MAP, 19, 25, null, scroll(200, 180), -1, 32, true);
        close(world(motion, "worldX"), 19f);
        close(world(motion, "worldY"), 25f);
        motion.update(GROUP, MAP, 19, 25, null, scroll(208, 180), -1, 32, true);
        close(world(motion, "worldX"), 19.5f);
        System.out.println("TRE same-map warp motion tests passed");
    }
}
