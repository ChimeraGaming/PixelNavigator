import com.chimeragaming.pixelnavigator.ui.TreJohtoNativeMotion;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Collections;

/** A battle or map transition must discard queued sprite work from the old field. */
public final class TreJohtoFrameGenerationTest {
    public static void main(String[] args) throws Exception {
        TreJohtoNativeMotion tracker = new TreJohtoNativeMotion();
        Class<?> workType = Class.forName(
                "com.chimeragaming.pixelnavigator.ui.TreJohtoNativeMotion$FrameWork");
        Constructor<?> workConstructor = workType.getDeclaredConstructors()[0];
        workConstructor.setAccessible(true);
        Field generation = TreJohtoNativeMotion.class.getDeclaredField("fieldGeneration");
        Field pending = TreJohtoNativeMotion.class.getDeclaredField("pendingFrame");
        Field running = TreJohtoNativeMotion.class.getDeclaredField("frameWorkerRunning");
        Field closed = TreJohtoNativeMotion.class.getDeclaredField("closed");
        Method enqueue = TreJohtoNativeMotion.class.getDeclaredMethod("enqueueFrame", workType);
        Method suspend = TreJohtoNativeMotion.class.getDeclaredMethod("suspendFieldMotion");
        generation.setAccessible(true);
        pending.setAccessible(true);
        running.setAccessible(true);
        closed.setAccessible(true);
        enqueue.setAccessible(true);
        suspend.setAccessible(true);

        long before = generation.getLong(tracker);
        Object oldFrame = workConstructor.newInstance(before, new byte[1024], 1,
                null, Collections.emptyList());
        Object latestFrame = workConstructor.newInstance(before, new byte[1024], 1,
                null, Collections.emptyList());
        running.setBoolean(tracker, true);
        enqueue.invoke(tracker, oldFrame);
        enqueue.invoke(tracker, latestFrame);
        if (pending.get(tracker) != latestFrame)
            throw new AssertionError("queued frames were not replaced by the latest sample");
        running.setBoolean(tracker, false);
        suspend.invoke(tracker);
        if (pending.get(tracker) != null || generation.getLong(tracker) != before + 1)
            throw new AssertionError("battle left an old frame queued");

        tracker.close();
        if (!closed.getBoolean(tracker) || generation.getLong(tracker) != before + 2)
            throw new AssertionError("detaching did not invalidate frame work");
        System.out.println("TRE frame generation tests passed");
    }
}
