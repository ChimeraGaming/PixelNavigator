package com.chimeragaming.pixelnavigator.ui;

import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;

/** Read-only menu identification from TRE's own display and main callback. */
public final class TreJohtoNativeMenuDetector {
    private static final long MAIN = 0x030032e0L;
    public static final long BAG_CALLBACK = 0x081f7311L;

    public enum Kind { PARTY, BAG, SUMMARY, OTHER }

    private TreJohtoNativeMenuDetector() {}

    /** Call on a worker thread, ideally with the display capture. */
    public static long callback2(RetroArchMemoryClient client) {
        if (client == null) return 0;
        byte[] main = client.read(MAIN, 0x38);
        if (main == null || main.length < 8) return 0;
        return (main[4] & 255L) | ((main[5] & 255L) << 8)
                | ((main[6] & 255L) << 16) | ((main[7] & 255L) << 24);
    }

    public static Kind detect(TreJohtoLiveFrame.Frame frame, long callback2) {
        if (frame == null || !frame.isMode0()) return Kind.OTHER;
        Kind basic = detect(frame, callback2, null);
        if (basic != Kind.OTHER) return basic;
        return detect(frame, callback2, TreJohtoLiveFrame.renderArgb(frame));
    }

    public static Kind detect(TreJohtoLiveFrame.Frame frame) { return detect(frame, 0); }

    /** Accept already rendered pixels to avoid drawing the frame a second time. */
    public static Kind detect(TreJohtoLiveFrame.Frame frame, long callback2, int[] pixels) {
        if (frame == null || !frame.isMode0()) return Kind.OTHER;
        int bg0 = half(frame.io, 8), bg1 = half(frame.io, 10), bg2 = half(frame.io, 12);
        // Confirmed in three native Bag captures from separate pocket states.
        if (bg0 == 0x1f01 && bg1 == 0x1e00 && bg2 == 0x1d0e) return Kind.BAG;
        if (callback2 == BAG_CALLBACK && bg0 == 0x1f01 && bg1 == 0x1e00) return Kind.BAG;
        // Confirmed in the native Party capture. The slot contents can change.
        if (bg0 == 0x1f01 && bg1 == 0x1e02 && bg2 == 0x5c00) return Kind.PARTY;
        // Summary uses a purple title strip and a green left portrait panel.
        // Requiring both regions avoids treating the striped Bag as Summary.
        if (pixels != null && looksLikeSummary(pixels)) return Kind.SUMMARY;
        return Kind.OTHER;
    }

    private static boolean looksLikeSummary(int[] pixels) {
        if (pixels.length < TreJohtoLiveFrame.WIDTH * TreJohtoLiveFrame.HEIGHT) return false;
        int title = pixels[2 * TreJohtoLiveFrame.WIDTH + 5];
        int portrait = pixels[60 * TreJohtoLiveFrame.WIDTH + 5];
        int titleR = title >> 16 & 255, titleG = title >> 8 & 255, titleB = title & 255;
        int portraitR = portrait >> 16 & 255, portraitG = portrait >> 8 & 255;
        int portraitB = portrait & 255;
        return titleR >= 130 && titleB >= 150 && titleR > titleG + 20
                && titleB > titleG + 30 && portraitG >= 140
                && portraitG > portraitR + 20 && portraitG > portraitB + 20;
    }

    private static int half(byte[] data, int at) {
        return (data[at] & 255) | ((data[at + 1] & 255) << 8);
    }
}
