import com.chimeragaming.pixelnavigator.ui.TreJohtoNativeMotion;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** The field player must never be rebound to battle/menu graphics. */
public final class TreJohtoFieldOamTest {
    private static final Method PLAYER_SLOT;
    private static final Method SURF_COMPANION;
    private static final Method COMPOSE_SURF;
    private static final Method SUSPEND;
    private static final Field PLAYER_ATTRIBUTE;

    static {
        try {
            PLAYER_SLOT = TreJohtoNativeMotion.class.getDeclaredMethod(
                    "playerSlot", byte[].class,
                    Class.forName("com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite"));
            PLAYER_SLOT.setAccessible(true);
            SURF_COMPANION = TreJohtoNativeMotion.class.getDeclaredMethod(
                    "surfCompanionSlot", byte[].class, int.class);
            SURF_COMPANION.setAccessible(true);
            COMPOSE_SURF = TreJohtoNativeMotion.class.getDeclaredMethod(
                    "composeSurfPixels", int[].class, int[].class,
                    int.class, int.class, int[].class);
            COMPOSE_SURF.setAccessible(true);
            SUSPEND = TreJohtoNativeMotion.class.getDeclaredMethod("suspendFieldMotion");
            SUSPEND.setAccessible(true);
            PLAYER_ATTRIBUTE = TreJohtoNativeMotion.class.getDeclaredField("playerAttribute");
            PLAYER_ATTRIBUTE.setAccessible(true);
        } catch (Exception error) {
            throw new ExceptionInInitializerError(error);
        }
    }

    private static void half(byte[] data, int at, int value) {
        data[at] = (byte) value;
        data[at + 1] = (byte) (value >>> 8);
    }

    private static byte[] emptyOam() {
        byte[] oam = new byte[1024];
        for (int slot = 0; slot < 128; slot++) half(oam, slot * 8, 0x0200);
        return oam;
    }

    private static void sprite(byte[] oam, int slot, int shapeAndY,
                               int sizeAndX, int attr2) {
        int at = slot * 8;
        half(oam, at, shapeAndY);
        half(oam, at + 2, sizeAndX);
        half(oam, at + 4, attr2);
    }

    private static int slot(TreJohtoNativeMotion motion, byte[] oam) throws Exception {
        return (Integer) PLAYER_SLOT.invoke(motion, oam, null);
    }

    public static void main(String[] args) throws Exception {
        TreJohtoNativeMotion motion = new TreJohtoNativeMotion();
        byte[] battle = emptyOam();
        // 64x64 menu sprite centered on the player's usual x120, feet y88.
        sprite(battle, 5, 24, 0xc000 | 88, 0x0800);
        if (slot(motion, battle) != -1)
            throw new AssertionError("battle menu sprite became the player");

        byte[] wrongTile = emptyOam();
        sprite(wrongTile, 2, 0x8000 | 56, 0x8000 | 112, 0x0801);
        if (slot(motion, wrongTile) != -1)
            throw new AssertionError("unbound 16x32 NPC became the player");

        byte[] field = emptyOam();
        sprite(field, 2, 0x8000 | 56, 0x8000 | 112, 0x0800);
        if (slot(motion, field) != 2)
            throw new AssertionError("real field player was not acquired");
        if (PLAYER_ATTRIBUTE.getInt(motion) != 0x0800)
            throw new AssertionError("real player attribute was not cached");

        if (slot(motion, battle) != -1)
            throw new AssertionError("menu sprite matched cached field player");
        SUSPEND.invoke(motion);
        if (PLAYER_ATTRIBUTE.getInt(motion) != -1 || slot(motion, field) != 2)
            throw new AssertionError("field player did not rebind after battle");

        // Captured TRE surf OAM: tile-0 32x32 rider at (104,53), tile-16
        // 32x32 surf base at (104,61). The paired sprite is one player.
        byte[] surfing = emptyOam();
        sprite(surfing, 0, 0x0035, 0x8068, 0x0800);
        sprite(surfing, 2, 0x003d, 0x8068, 0x0810);
        SUSPEND.invoke(motion);
        if (slot(motion, surfing) != 0
                || (Integer) SURF_COMPANION.invoke(null, surfing, 0) != 2)
            throw new AssertionError("native surf rider and base did not bind");

        byte[] unpaired = emptyOam();
        sprite(unpaired, 0, 0x0035, 0x8068, 0x0800);
        sprite(unpaired, 2, 0x003d, 0x8098, 0x0810);
        SUSPEND.invoke(motion);
        if (slot(motion, unpaired) != -1)
            throw new AssertionError("unrelated 32x32 actor became surf player");

        int[] rider = new int[32 * 32];
        int[] base = new int[32 * 32];
        rider[20 * 32 + 14] = 0xff123456;
        base[12 * 32 + 14] = 0xff000000;
        base[25 * 32 + 14] = 0xff000000;
        int[] bounds = new int[2];
        int[] combined = (int[]) COMPOSE_SURF.invoke(null,
                rider, base, 0, 8, bounds);
        if (bounds[0] != 32 || bounds[1] != 40
                || combined[20 * 32 + 14] != 0xff123456
                || combined[33 * 32 + 14] != 0xff000000)
            throw new AssertionError("surf OAM layers were not composed in native order");
        System.out.println("TRE field OAM gate tests passed");
    }
}
