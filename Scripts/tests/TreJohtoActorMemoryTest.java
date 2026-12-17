import com.chimeragaming.pixelnavigator.ui.TreJohtoActorMemory;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public final class TreJohtoActorMemoryTest {
    private static Set<Integer> ids(Integer... values) {
        return new HashSet<>(Arrays.asList(values));
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) {
        // An authored actor begins at localId 1. Its observed location changes
        // before it leaves the game's active loading range.
        Set<Integer> loaded = ids(1);
        Set<Integer> observed = ids(1);
        check(TreJohtoActorMemory.hiddenStartIds(loaded, observed).contains(1),
                "loaded actor must not also appear at its ROM start tile");
        check(!TreJohtoActorMemory.drawLastObserved(1, loaded),
                "loaded actor must be drawn only by the live renderer");

        // After the actor unloads, the observed position remains visible and
        // its original tile stays empty. An unseen actor still uses ROM art.
        loaded.clear();
        Set<Integer> hidden = TreJohtoActorMemory.hiddenStartIds(loaded, observed);
        check(hidden.contains(1), "unloaded observed actor must stay off its start tile");
        check(!hidden.contains(2), "unseen actor should keep its ROM start tile");
        check(TreJohtoActorMemory.drawLastObserved(1, loaded),
                "unloaded actor should appear at its last observed tile");

        loaded.add(1);
        check(!TreJohtoActorMemory.drawLastObserved(1, loaded),
                "reloaded actor must replace its remembered copy");
        System.out.println("TRE actor memory tests passed");
    }
}
