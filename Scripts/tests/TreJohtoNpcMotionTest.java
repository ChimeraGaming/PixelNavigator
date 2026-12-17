import com.chimeragaming.pixelnavigator.ui.TreJohtoNpcMotion;

public final class TreJohtoNpcMotionTest {
    private static void word(byte[] bytes, int at, int value) {
        bytes[at] = (byte) value;
        bytes[at + 1] = (byte) (value >>> 8);
    }

    private static void actor(byte[] oam, int slot, int x, int y) {
        int at = slot * 8;
        // GBA 16 x 32 sprite: tall shape, size 2.
        word(oam, at, 0x8000 | y);
        word(oam, at + 2, 0x8000 | x);
    }

    private static void scroll(byte[] scroll, int x, int y) {
        word(scroll, 0, x);
        word(scroll, 2, y);
    }

    private static void close(float actual, float expected) {
        if (Math.abs(actual - expected) > 0.001f)
            throw new AssertionError(actual + " != " + expected);
    }

    public static void main(String[] args) {
        byte[] oam = new byte[1024];
        actor(oam, 0, 100, 64);
        actor(oam, 5, 116, 64);
        float[] point = TreJohtoNpcMotion.position(oam, 5, 0, 10f, 20f, 11, 20);
        close(point[0], 11f);
        close(point[1], 20f);

        // The NPC moves three native pixels while the player's tile is fixed.
        actor(oam, 5, 119, 64);
        point = TreJohtoNpcMotion.position(oam, 5, 0, 10f, 20f, 11, 20);
        close(point[0], 11.1875f);

        // Moving the camera and player does not drag the NPC with them.
        actor(oam, 0, 92, 64);
        actor(oam, 5, 103, 64);
        point = TreJohtoNpcMotion.position(oam, 5, 0, 10.5f, 20f, 11, 20);
        close(point[0], 11.1875f);

        // A stale player anchor must not pull an NPC two tiles from its live tile.
        if (TreJohtoNpcMotion.position(oam, 5, 0, 12.5f, 20f, 11, 20) != null)
            throw new AssertionError("NPC accepted a drifting player anchor");

        if (TreJohtoNpcMotion.position(oam, 5, 0, 10.5f, 20f, 20, 20) != null)
            throw new AssertionError("unrelated OAM slot accepted");
        if (TreJohtoNpcMotion.position(oam, 0, 0, 10.5f, 20f, 11, 20) != null)
            throw new AssertionError("player slot accepted as NPC");
        word(oam, 5 * 8, 0x8200 | 64);
        if (TreJohtoNpcMotion.position(oam, 5, 0, 10.5f, 20f, 11, 20) != null)
            throw new AssertionError("hidden OAM slot accepted");

        // NPC world motion is independent of player correction during a camera move.
        byte[] bg2 = new byte[4];
        TreJohtoNpcMotion.Tracker tracker = new TreJohtoNpcMotion.Tracker();
        actor(oam, 0, 100, 64);
        actor(oam, 5, 116, 64);
        scroll(bg2, 0, 0);
        point = tracker.updateIfPlausible(oam, bg2, 5, 0, 10f, 20f, 42, 11, 20);
        close(point[0], 11f);
        close(point[1], 20f);
        actor(oam, 7, 220, 64);
        TreJohtoNpcMotion.Tracker unrelated = new TreJohtoNpcMotion.Tracker();
        if (unrelated.updateIfPlausible(oam, bg2, 7, 0, 10f, 20f,
                42, 11, 20) != null)
            throw new AssertionError("unrelated OAM slot entered live frame tracking");
        // The camera advances eight pixels while the NPC remains at its world tile.
        // A separate player-world value can drift or settle without affecting it.
        actor(oam, 0, 92, 64);
        actor(oam, 5, 108, 64);
        scroll(bg2, 8, 0);
        point = tracker.updateIfPlausible(oam, bg2, 5, 0, 10.5f, 20f, 42, 11, 20);
        close(point[0], 11f);
        float[] playerCoupled = TreJohtoNpcMotion.position(
                oam, 5, 0, 10.5f, 20f, 11, 20);
        close(playerCoupled[0], 11.5f);
        // Player settling to tile ten must not pull the cached NPC half a tile.
        close(point[0], 11f);

        // The NPC moves three real pixels with a stationary camera.
        actor(oam, 5, 111, 64);
        // The player phase can be temporarily wrong by more than one tile.
        // A previously admitted NPC must still complete its own pixel step.
        if (TreJohtoNpcMotion.position(oam, 5, 0, 12.5f, 20f, 11, 20) != null)
            throw new AssertionError("old coupled gate unexpectedly accepted player drift");
        point = tracker.updateIfPlausible(oam, bg2, 5, 0, 12.5f, 20f, 42, 11, 20);
        close(point[0], 11.1875f);

        // A valid actor can lead its raw tile while the player reanchors. It
        // must not disappear or restart its walk because of player-world drift.
        byte[] secondOam = new byte[1024];
        byte[] secondScroll = new byte[4];
        actor(secondOam, 0, 100, 64);
        actor(secondOam, 5, 116, 64);
        TreJohtoNpcMotion.Tracker leading = new TreJohtoNpcMotion.Tracker();
        leading.updateIfPlausible(secondOam, secondScroll, 5, 0,
                10f, 20f, 42, 11, 20);
        actor(secondOam, 5, 136, 64);
        point = leading.updateIfPlausible(secondOam, secondScroll, 5, 0,
                10f, 20f, 42, 11, 20);
        close(point[0], 12.25f);
        actor(secondOam, 5, 139, 64);
        if (TreJohtoNpcMotion.position(secondOam, 5, 0,
                12.5f, 20f, 11, 20) != null)
            throw new AssertionError("old gate unexpectedly accepted reanchor");
        point = leading.updateIfPlausible(secondOam, secondScroll, 5, 0,
                12.5f, 20f, 42, 11, 20);
        close(point[0], 12.4375f);
        if (!leading.matches(5, 42, 11, 20))
            throw new AssertionError("vetted NPC lost its identity");
        word(secondOam, 5 * 8, 0x8200 | 64);
        if (leading.updateIfPlausible(secondOam, secondScroll, 5, 0,
                12.5f, 20f, 42, 11, 20) != null)
            throw new AssertionError("hidden actor produced a new pixel sample");
        if (!leading.matches(5, 42, 11, 20))
            throw new AssertionError("one missing OAM frame lost a vetted actor");
        actor(secondOam, 5, 139, 64);
        point = leading.updateIfPlausible(secondOam, secondScroll, 5, 0,
                12.5f, 20f, 42, 11, 20);
        close(point[0], 12.4375f);
        if (leading.updateIfPlausible(secondOam, secondScroll, 5, 0,
                12.5f, 20f, 42, 20, 20) != null)
            throw new AssertionError("distant reused actor was not rechecked");

        // Slot reuse or a new graphics identity must re-anchor the actor.
        actor(oam, 6, 111, 64);
        point = tracker.updateIfPlausible(oam, bg2, 6, 0, 10.5f, 20f, 42, 11, 20);
        close(point[0], 11f);
        point = tracker.updateIfPlausible(oam, bg2, 6, 0, 10.5f, 20f, 43, 11, 20);
        close(point[0], 11f);

        word(oam, 6 * 8, 0x8200 | 64);
        if (tracker.updateIfPlausible(oam, bg2, 6, 0, 10.5f, 20f,
                43, 11, 20) != null)
            throw new AssertionError("hidden native NPC accepted");
        System.out.println("TRE native NPC pixel-motion tests passed");
    }
}
