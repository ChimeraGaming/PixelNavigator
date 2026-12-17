package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import java.util.Arrays;
import java.util.LinkedHashMap;

/** Reuse identical decoded artwork while native presence and position stay fresh. */
public final class UnboundSpriteBitmaps {
    private static final ThreadLocal<LinkedHashMap<Key,Bitmap>> CACHE =
        ThreadLocal.withInitial(() -> new LinkedHashMap<Key,Bitmap>(64, .75f, true));

    private static final class Key {
        final int[] pixels;
        final int width, height, hash;
        Key(int[] pixels, int width, int height, boolean copy) {
            this.pixels = copy ? pixels.clone() : pixels;
            this.width = width;
            this.height = height;
            hash = 31*(31*Arrays.hashCode(pixels)+width)+height;
        }
        @Override public int hashCode() { return hash; }
        @Override public boolean equals(Object other) {
            if (!(other instanceof Key)) return false;
            Key key = (Key) other;
            return width == key.width && height == key.height && Arrays.equals(pixels, key.pixels);
        }
    }

    private UnboundSpriteBitmaps() {}

    public static Bitmap bitmap(int[] pixels, int width, int height) {
        LinkedHashMap<Key,Bitmap> cache = CACHE.get();
        Bitmap bitmap = cache.get(new Key(pixels, width, height, false));
        if (bitmap != null && !bitmap.isRecycled()) return bitmap;
        bitmap = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
        cache.put(new Key(pixels, width, height, true), bitmap);
        while (cache.size() > 64) cache.remove(cache.keySet().iterator().next());
        return bitmap;
    }
}
