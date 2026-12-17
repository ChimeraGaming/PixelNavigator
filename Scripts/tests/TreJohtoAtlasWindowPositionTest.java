import com.chimeragaming.pixelnavigator.ui.TreJohtoAtlasWindowPosition;

public final class TreJohtoAtlasWindowPositionTest {
    private static void equal(int actual, int expected, String label) {
        if (actual != expected) throw new AssertionError(label + ": " + actual + " != " + expected);
    }

    public static void main(String[] args) {
        int left = 0;
        // The old recentering changed the origin from 0 to 48 here, even
        // though the player had moved only one metatile.
        equal(TreJohtoAtlasWindowPosition.follow(left, 127, 160, 32), 0,
                "inside right edge");
        left = TreJohtoAtlasWindowPosition.follow(left, 128, 160, 32);
        equal(left, 1, "first right crossing");
        equal(TreJohtoAtlasWindowPosition.follow(left, 129, 160, 32), 2,
                "second right crossing");
        equal(TreJohtoAtlasWindowPosition.follow(left, 128, 160, 32), 1,
                "no reverse jump after turning around");
        equal(TreJohtoAtlasWindowPosition.follow(0, 23, 96, 24), -1,
                "first top crossing");
        equal(TreJohtoAtlasWindowPosition.follow(0, 72, 96, 24), 1,
                "first bottom crossing");
        equal(TreJohtoAtlasWindowPosition.follow(0, 77, 96, 24), 6,
                "missed samples advance only to safe band");

        // A map seam may change local map coordinates abruptly, but the
        // topology maps both sides to adjacent world metatiles.
        int worldBefore = 100 + 39;
        int worldAfter = 140 + 0;
        equal(TreJohtoAtlasWindowPosition.follow(13, worldBefore, 160, 32), 13,
                "seam before");
        equal(TreJohtoAtlasWindowPosition.follow(13, worldAfter, 160, 32), 13,
                "seam after");
        System.out.println("TRE atlas window continuity tests passed");
    }
}
