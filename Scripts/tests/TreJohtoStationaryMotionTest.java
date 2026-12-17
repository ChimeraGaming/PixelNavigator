import com.chimeragaming.pixelnavigator.ui.EclatNativeMotion;
import com.chimeragaming.pixelnavigator.ui.TreJohtoNativeMotion;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** A settled TRE player converges to the save tile without snapping mid-step. */
public final class TreJohtoStationaryMotionTest {
    private static final Method SETTLE;
    private static final Field MOTION;
    private static final Field WORLD_X;
    private static final Field WORLD_Y;

    static {
        try {
            SETTLE = TreJohtoNativeMotion.class.getDeclaredMethod(
                    "settleIfStationary", int.class, int.class, int.class, int.class,
                    byte[].class, int.class);
            SETTLE.setAccessible(true);
            MOTION = TreJohtoNativeMotion.class.getDeclaredField("motion");
            MOTION.setAccessible(true);
            WORLD_X = EclatNativeMotion.class.getDeclaredField("worldX");
            WORLD_X.setAccessible(true);
            WORLD_Y = EclatNativeMotion.class.getDeclaredField("worldY");
            WORLD_Y.setAccessible(true);
        } catch (Exception error) {
            throw new ExceptionInInitializerError(error);
        }
    }

    private static byte[] scroll(int x) {
        return new byte[] {(byte) x, (byte) (x >>> 8), 0, 0};
    }

    private static byte[] fieldPlayer() {
        byte[] oam = new byte[1024];
        oam[0] = 0x38;
        oam[1] = (byte) 0x80;
        oam[2] = 0x70;
        oam[3] = (byte) 0x80;
        return oam;
    }

    private static void sample(TreJohtoNativeMotion tracker, int tileX,
            int scrollX, int slot) throws Exception {
        SETTLE.invoke(tracker, 2, 17, tileX, 22, scroll(scrollX), slot);
    }

    private static float x(EclatNativeMotion motion) throws Exception {
        return WORLD_X.getFloat(motion);
    }

    private static float y(EclatNativeMotion motion) throws Exception {
        return WORLD_Y.getFloat(motion);
    }

    private static void equal(float actual, float expected, String label) {
        if (Math.abs(actual - expected) > 0.01f)
            throw new AssertionError(label + ": expected " + expected + ", got " + actual);
    }

    public static void main(String[] args) throws Exception {
        TreJohtoNativeMotion tracker = new TreJohtoNativeMotion();
        EclatNativeMotion pixels = (EclatNativeMotion) MOTION.get(tracker);
        byte[] oam = fieldPlayer();

        pixels.update(2, 17, 11, 22, oam, scroll(0), 0, 32, true);
        pixels.update(2, 17, 11, 22, oam, scroll(8), 0, 32, true);
        equal(x(pixels), 11.5f, "walking pixels");

        sample(tracker, 12, 8, 0);
        sample(tracker, 12, 8, 0);
        equal(x(pixels), 11.5f, "first stationary sample");
        sample(tracker, 12, 8, 0);
        equal(x(pixels), 11.75f, "first correction");
        sample(tracker, 12, 8, 0);
        equal(x(pixels), 12f, "settled tile");

        pixels.update(2, 17, 13, 22, oam, scroll(16), 0, 32, true);
        sample(tracker, 13, 16, 0);
        equal(x(pixels), 12.5f, "moving pixel");
        sample(tracker, 13, 16, 2);
        sample(tracker, 13, 16, 2);
        equal(x(pixels), 12.5f, "slot switch guard");
        sample(tracker, 13, 16, 2);
        equal(x(pixels), 12.75f, "correction after stable slot");

        equal(y(pixels), 22f, "stationary Y");
        System.out.println("TRE stationary motion tests passed");
    }
}
