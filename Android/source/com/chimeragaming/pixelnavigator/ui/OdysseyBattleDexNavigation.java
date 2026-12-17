package com.chimeragaming.pixelnavigator.ui;

import android.view.MotionEvent;
import android.view.View;
import java.util.List;

/** Open the selected Odyssey battle opponent's National Dex entry from its portrait. */
public final class OdysseyBattleDexNavigation {
    private OdysseyBattleDexNavigation() {}

    public static boolean touch(View tracker, MotionEvent event, Object panel,
                                List<?> opponents, int selected) {
        try {
            if (opponents == null || opponents.isEmpty() ||
                    !(Boolean) panel.getClass().getMethod("handlesSpecies", MotionEvent.class).invoke(panel, event))
                return false;
            Object opponent = opponents.get(Math.max(0, Math.min(selected, opponents.size() - 1)));
            int species = ((Number) opponent.getClass().getMethod("getSpecies").invoke(opponent)).intValue();
            return EncounterDexNavigation.open(tracker, species);
        } catch (ReflectiveOperationException unavailable) {
            return false;
        }
    }
}
