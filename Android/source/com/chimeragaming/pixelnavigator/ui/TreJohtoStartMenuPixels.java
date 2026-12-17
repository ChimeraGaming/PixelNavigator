package com.chimeragaming.pixelnavigator.ui;

/** Recognizes TRE's native Start menu from a fresh 240 by 160 game frame. */
final class TreJohtoStartMenuPixels {
    private static final int WIDTH = 240;
    private static final int HEIGHT = 160;
    // Pixel masks from the cartridge's Start screen. Each bit is an ink pixel.
    private static final int[] POK = {
            0x3c722, 0x228a4, 0x228a8, 0x228b0, 0x228b0,
            0x3c8b0, 0x208a8, 0x208a4, 0x20722};
    private static final int[] BAG = {
            0x3c71c, 0x228a2, 0x228a0, 0x228a0, 0x3c8a0,
            0x22fa6, 0x228a2, 0x228a2, 0x3c89c};
    private static final int[] ARROW = {1, 2, 3, 4, 5, 4, 3, 2, 1};

    static final class State {
        final int partyY;
        final int bagY;
        final int cursorY;

        State(int partyY, int bagY, int cursorY) {
            this.partyY = partyY;
            this.bagY = bagY;
            this.cursorY = cursorY;
        }

        int stepsTo(boolean bag) {
            int delta = (bag ? bagY : partyY) - cursorY;
            int steps = Math.round(delta / 16f);
            if (Math.abs(steps) > 7 || Math.abs(delta - steps * 16) > 1)
                return Integer.MIN_VALUE;
            return steps;
        }
    }

    private static final class Match {
        final int x;
        final int y;
        final int errors;

        Match(int x, int y, int errors) {
            this.x = x;
            this.y = y;
            this.errors = errors;
        }
    }

    private TreJohtoStartMenuPixels() {}

    static State detect(int[] pixels) {
        if (pixels == null || pixels.length < WIDTH * HEIGHT) return null;
        Match party = word(pixels, POK);
        Match bag = word(pixels, BAG);
        if (party.errors > 5 || bag.errors > 5 || Math.abs(party.x - bag.x) > 1
                || Math.abs(bag.y - party.y - 16) > 1) return null;
        Match cursor = cursor(pixels, party.x - 7, party.y);
        if (cursor.errors > 4) return null;
        State state = new State(party.y, bag.y, cursor.y);
        return state.stepsTo(false) == Integer.MIN_VALUE ? null : state;
    }

    static boolean panelSuspected(int[] pixels) {
        if (pixels == null || pixels.length < WIDTH * HEIGHT) return false;
        return light(pixels[100 * WIDTH + 174]) && light(pixels[100 * WIDTH + 230])
                && dark(pixels[100 * WIDTH + 238]);
    }

    private static Match word(int[] pixels, int[] rows) {
        Match best = new Match(-1, -1, Integer.MAX_VALUE);
        for (int y = 0; y < 132; y++) {
            for (int x = 170; x <= 200; x++) {
                int errors = 0;
                for (int row = 0; row < rows.length && errors < best.errors; row++) {
                    int bits = rows[row];
                    for (int column = 0; column < 18; column++) {
                        boolean expected = (bits & (1 << (17 - column))) != 0;
                        if (dark(pixels[(y + row) * WIDTH + x + column]) != expected)
                            errors++;
                    }
                }
                if (errors < best.errors) best = new Match(x, y, errors);
            }
        }
        return best;
    }

    private static Match cursor(int[] pixels, int x, int partyY) {
        Match best = new Match(x, -1, Integer.MAX_VALUE);
        if (x < 0 || x + 4 >= WIDTH) return best;
        for (int row = -7; row <= 7; row++) {
            for (int offset = -1; offset <= 1; offset++) {
                int y = partyY + row * 16 + offset;
                if (y < 0 || y + ARROW.length > HEIGHT) continue;
                int errors = 0;
                for (int dy = 0; dy < ARROW.length; dy++) {
                    for (int dx = 0; dx < 5; dx++) {
                        boolean expected = dx < ARROW[dy];
                        if (dark(pixels[(y + dy) * WIDTH + x + dx]) != expected)
                            errors++;
                    }
                }
                if (errors < best.errors) best = new Match(x, y, errors);
            }
        }
        return best;
    }

    private static boolean dark(int color) {
        return (color >> 16 & 255) < 150 && (color >> 8 & 255) < 150
                && (color & 255) < 150;
    }

    private static boolean light(int color) {
        return (color >> 16 & 255) > 225 && (color >> 8 & 255) > 225
                && (color & 255) > 225;
    }
}
