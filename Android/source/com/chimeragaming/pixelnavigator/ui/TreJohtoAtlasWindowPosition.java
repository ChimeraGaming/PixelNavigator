package com.chimeragaming.pixelnavigator.ui;

/** Keeps a bounded atlas window moving with the player one tile at a time. */
public final class TreJohtoAtlasWindowPosition {
    private TreJohtoAtlasWindowPosition() {}

    /**
     * Return the nearest window edge that leaves the player inside the safe band.
     * A one-tile step across a band edge changes the window by one tile; recentering
     * there would jump the displayed atlas by dozens of tiles.
     */
    public static int follow(int current, int player, int length, int border) {
        if (length <= 0 || border < 0 || border * 2 >= length) {
            throw new IllegalArgumentException("Invalid atlas window band");
        }
        int position = player - current;
        if (position < border) return player - border;
        int lastInside = length - border - 1;
        if (position > lastInside) return player - lastInside;
        return current;
    }
}
