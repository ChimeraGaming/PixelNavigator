package com.chimeragaming.pixelnavigator.ui;

import java.util.HashSet;
import java.util.Set;

/** Keeps a previously seen actor off its authored tile while it is unloaded. */
public final class TreJohtoActorMemory {
    private TreJohtoActorMemory() {}

    public static Set<Integer> hiddenStartIds(Set<Integer> loadedIds,
                                               Set<Integer> observedIds) {
        Set<Integer> hidden = new HashSet<>(loadedIds);
        hidden.addAll(observedIds);
        return hidden;
    }

    public static boolean drawLastObserved(int localId, Set<Integer> loadedIds) {
        return !loadedIds.contains(localId);
    }
}
