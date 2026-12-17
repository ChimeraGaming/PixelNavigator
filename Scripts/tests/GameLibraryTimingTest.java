package com.chimeragaming.pixelnavigator.ui;

import java.util.Arrays;
import java.util.List;

public final class GameLibraryTimingTest {
    private static final class Game {
        private final String name;

        Game(String name) { this.name = name; }
        String getDisplayName() { return name; }
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) {
        List<?> ordered = LibraryOrder.sorted(Arrays.asList(
                new Game("Pokémon Crown"), new Game("Pokémon 10"),
                new Game("Metroid Fusion"), new Game("Pokemon 2"),
                new Game("Pokémon Clover")), "getDisplayName");
        String[] expected = {"Pokemon 2", "Pokémon 10", "Pokémon Clover",
                "Pokémon Crown", "Metroid Fusion"};
        for (int i = 0; i < expected.length; i++) {
            check(expected[i].equals(((Game) ordered.get(i)).getDisplayName()),
                    "Library order at " + i);
        }

        long boot = 1_000_000;
        long now = boot + 3_600_000;
        check(!GamePlaytime.interruptedSession(now, now - 60_000, boot, boot),
                "Active same-boot session was interrupted");
        check(GamePlaytime.interruptedSession(now, boot - 1, boot, boot),
                "A session from before the current boot was retained");
        check(GamePlaytime.interruptedSession(now, now + 1, boot, boot),
                "A backwards clock change was retained");
        check(GamePlaytime.interruptedSession(now, now - 60_000, boot, boot - 180_000),
                "A large clock change was retained");
        check(!GamePlaytime.interruptedSession(now, now - 60_000, boot, boot - 60_000),
                "A small clock adjustment interrupted playtime");
        System.out.println("Library ordering and playtime clock checks passed");
    }
}
