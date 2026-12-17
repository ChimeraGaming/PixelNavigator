package com.chimeragaming.pixelnavigator.ui;

import java.awt.image.BufferedImage;
import java.io.File;
import java.util.Arrays;
import javax.imageio.ImageIO;

/** Host checks against native TRE frames captured from RetroArch. */
public final class TreJohtoTouchMapperTest {
    private TreJohtoTouchMapperTest() {}

    private static int[] pixels(String path) throws Exception {
        BufferedImage image = ImageIO.read(new File(path));
        if (image == null || image.getWidth() != 240 || image.getHeight() != 160)
            throw new IllegalArgumentException("Expected a 240x160 PNG: " + path);
        return image.getRGB(0, 0, 240, 160, null, 0, 240);
    }

    private static void expect(int[] actual, int... expected) {
        if (!Arrays.equals(actual, expected))
            throw new AssertionError("Expected " + Arrays.toString(expected)
                    + ", got " + Arrays.toString(actual));
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 7)
            throw new IllegalArgumentException(
                    "Pass Key Items, Medicine, Party, Bag popup, Party popup, Party ITEM PNG paths and Summary folder");
        TreJohtoNativeMenuDetector.Kind bag = TreJohtoNativeMenuDetector.Kind.BAG;
        TreJohtoNativeMenuDetector.Kind party = TreJohtoNativeMenuDetector.Kind.PARTY;
        int[] keys = pixels(args[0]), medicine = pixels(args[1]), oneParty = pixels(args[2]);
        int[] bagPopup = pixels(args[3]);
        int[] partyPopupCapture = pixels(args[4]);
        int[] partyPopupItem = pixels(args[5]);
        int[] bagPopupGive = pixels(args[6] + "/bag-potion-give/render.png");
        int[] bagPopupToss = pixels(args[6] + "/bag-potion-toss/render.png");
        int[][] summaries = new int[4][];
        for (int page = 0; page < 4; page++)
            summaries[page] = pixels(args[6] + "/summary-" + (page + 1) + "/render.png");

        if (TreJohtoTouchMapper.bagCursor(keys) != 0
                || TreJohtoTouchMapper.bagCursor(medicine) != 0
                || TreJohtoTouchMapper.partyCursor(oneParty, 1) != 0)
            throw new AssertionError("Native cursor was not recognized");
        if (TreJohtoTouchMapper.targetIndex(bag, medicine, 140, 40, 1) != 1
                || TreJohtoTouchMapper.currentIndex(bag, medicine, 1) != 0
                || TreJohtoTouchMapper.targetIndex(party, oneParty, 42, 45, 1) != 0
                || TreJohtoTouchMapper.currentIndex(party, oneParty, 1) != 0)
            throw new AssertionError("Explicit target or fresh cursor was not recognized");
        expect(TreJohtoTouchMapper.buttons(bag, keys, 140, 24, 1), 1);
        expect(TreJohtoTouchMapper.buttons(bag, medicine, 140, 24, 1), 1);
        expect(TreJohtoTouchMapper.buttons(bag, medicine, 140, 40, 1));
        expect(TreJohtoTouchMapper.buttons(bag, medicine, 140, 72, 1));
        expect(TreJohtoTouchMapper.buttons(bag, keys, 20, 14, 1), 32);
        expect(TreJohtoTouchMapper.buttons(bag, keys, 100, 14, 1), 16);
        expect(TreJohtoTouchMapper.buttons(bag, keys, 20, 82, 1), 2);

        expect(TreJohtoTouchMapper.buttons(party, oneParty, 42, 45, 1), 1);
        expect(TreJohtoTouchMapper.buttons(party, oneParty, 210, 145, 1), 2);
        expect(TreJohtoTouchMapper.buttons(party, oneParty, 120, 20, 1));
        expect(TreJohtoTouchMapper.buttons(party, partyPopupCapture, 185, 110, 1), 1);
        expect(TreJohtoTouchMapper.buttons(party, partyPopupCapture, 185, 145, 1), 2);
        expect(TreJohtoTouchMapper.buttons(party, partyPopupCapture, 185, 127, 1));
        expect(TreJohtoTouchMapper.buttons(party, partyPopupItem, 185, 127, 1), 1);
        if (TreJohtoTouchMapper.popupCurrentIndex(party, partyPopupCapture, 1) != 0
                || TreJohtoTouchMapper.popupCurrentIndex(party, partyPopupItem, 1) != 1
                || TreJohtoTouchMapper.popupTargetIndex(party, partyPopupCapture,
                        185, 127, 1) != 1
                || TreJohtoTouchMapper.popupButtonToward(party, 0, 1) != 128
                || TreJohtoTouchMapper.popupButtonToward(party, 1, 1) != 1
                || TreJohtoTouchMapper.popupButtonToward(party, 1, 2) != 2)
            throw new AssertionError("Party popup target or cursor was not recognized");

        for (int page = 0; page < 4; page++) {
            if (TreJohtoTouchMapper.pageCurrentIndex(summaries[page]) != page)
                throw new AssertionError("Summary tab cursor did not match page " + (page + 1));
        }
        TreJohtoNativeMenuDetector.Kind summary = TreJohtoNativeMenuDetector.Kind.SUMMARY;
        expect(TreJohtoTouchMapper.buttons(summary, summaries[0], 111, 7, 1), 16);
        expect(TreJohtoTouchMapper.buttons(summary, summaries[1], 95, 7, 1), 32);
        expect(TreJohtoTouchMapper.buttons(summary, summaries[0], 127, 7, 1));
        expect(TreJohtoTouchMapper.buttons(summary, summaries[3], 220, 7, 1), 2);

        int[] partyPopup = Arrays.copyOf(oneParty, oneParty.length);
        for (int y = 104; y < 130; y++)
            for (int x = 152; x < 233; x++) partyPopup[y * 240 + x] = 0xffffffff;
        expect(TreJohtoTouchMapper.buttons(party, partyPopup, 42, 45, 1));

        int[] popup = Arrays.copyOf(medicine, medicine.length);
        popup[132 * 240 + 200] = 0xffffffff;
        expect(TreJohtoTouchMapper.buttons(bag, popup, 140, 24, 1));
        if (TreJohtoTouchMapper.targetIndex(bag, bagPopup, 140, 24, 1) != -1
                || TreJohtoTouchMapper.currentIndex(bag, bagPopup, 1) != -1)
            throw new AssertionError("Native Bag popup was treated as a plain list");
        expect(TreJohtoTouchMapper.buttons(bag, bagPopup, 145, 125, 1), 1);
        expect(TreJohtoTouchMapper.buttons(bag, bagPopup, 200, 145, 1), 2);
        expect(TreJohtoTouchMapper.buttons(bag, bagPopup, 200, 125, 1));
        if (TreJohtoTouchMapper.popupCurrentIndex(bag, bagPopup, 1) != 0
                || TreJohtoTouchMapper.popupCurrentIndex(bag, bagPopupGive, 1) != 1
                || TreJohtoTouchMapper.popupCurrentIndex(bag, bagPopupToss, 1) != 2
                || TreJohtoTouchMapper.popupTargetIndex(bag, bagPopup, 200, 125, 1) != 1
                || TreJohtoTouchMapper.popupButtonToward(bag, 0, 1) != 16
                || TreJohtoTouchMapper.popupButtonToward(bag, 0, 2) != 128
                || TreJohtoTouchMapper.popupButtonToward(bag, 0, 3) != 2)
            throw new AssertionError("Bag popup target or cursor was not recognized");
        expect(TreJohtoTouchMapper.buttons(bag, bagPopupGive, 200, 125, 1), 1);
        expect(TreJohtoTouchMapper.buttons(bag, bagPopupToss, 145, 145, 1), 1);
        if (TreJohtoTouchMapper.targetIndex(bag, popup, 140, 24, 1) != -1
                || TreJohtoTouchMapper.currentIndex(bag, popup, 1) != -1)
            throw new AssertionError("Bag popup was treated as a plain list");
        expect(TreJohtoTouchMapper.buttons(bag, null, 140, 24, 1));
        expect(TreJohtoTouchMapper.buttons(party, oneParty, Float.NaN, 24, 1));
        if (TreJohtoTouchMapper.targetIndex(party, oneParty,
                Float.NaN, 24, 1) != -1)
            throw new AssertionError("Non-finite touch accepted");
        expect(TreJohtoTouchMapper.buttons(TreJohtoNativeMenuDetector.Kind.OTHER,
                keys, 140, 24, 1));
        System.out.println("TRE touch mapper capture checks passed");
    }
}
