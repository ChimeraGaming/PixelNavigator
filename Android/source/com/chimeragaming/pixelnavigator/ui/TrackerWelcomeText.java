package com.chimeragaming.pixelnavigator.ui;

/** Game-specific controls and marker behavior shown after map installation. */
public final class TrackerWelcomeText {
    private TrackerWelcomeText() { }
    public static String items(String game) {
        return "dragon_warrior_iii".equals(game)
            ? "Unopened chests pulse. Other searchable containers use static markers. Collected treasures update as you play."
            : "Field and hidden items use pulsing rings so useful pickups are easy to find.";
    }
    public static String actors(String game) {
        return "dragon_warrior_iii".equals(game)
            ? "Your player and NPCs use their original sprites and positions. Characters do not pulse."
            : "ROMs reuse some NPCs as story triggers. A few may duplicate or appear in odd positions; hiding every trigger can also remove real NPCs.";
    }
}
