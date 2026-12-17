package com.chimeragaming.pixelnavigator.games.jak;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

final class PrecursorWorldSurface {
    private PrecursorWorldSurface() {}

    static Bitmap layer(AssetManager assets, String path, int sample, int oceanColor) throws IOException {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        options.inSampleSize = sample;
        options.inMutable = oceanColor != 0;
        Bitmap bitmap;
        try (InputStream input = GameAssetOpener.open(assets, path)) {
            bitmap = BitmapFactory.decodeStream(input, null, options);
        }
        if (bitmap == null) throw new IOException("Could not decode " + path);
        if (oceanColor != 0) {
            // A local map renders the far ocean across its full rectangle. Keep enclosed pools
            // but clear ocean connected to that artificial crop edge in the stitched map.
            OceanMask mask = new OceanMask(bitmap, oceanColor);
            mask.clearBorder();
            mask.writeTo(bitmap);
        }
        return bitmap;
    }

    private static final class OceanMask {
        final int width, height, color;
        final int[] pixels;
        private int[] spans;
        private int pending;

        OceanMask(Bitmap bitmap, int color) {
            this.width = bitmap.getWidth();
            this.height = bitmap.getHeight();
            this.color = color;
            pixels = new int[width * height];
            spans = new int[Math.max(16, width * 2)];
            bitmap.getPixels(pixels, 0, width, 0, 0, width, height);
        }

        void clearBorder() {
            for (int x = 0; x < width; x++) {
                clearFrom(x, 0);
                clearFrom(x, height - 1);
            }
            for (int y = 1; y < height - 1; y++) {
                clearFrom(0, y);
                clearFrom(width - 1, y);
            }
        }

        private void clearFrom(int x, int y) {
            if (pixels[y * width + x] != color) return;
            clearSpan(x, y);
            while (pending > 0) {
                int end = spans[--pending];
                int start = spans[--pending];
                int row = start / width;
                int left = start - row * width;
                int right = end - row * width;
                if (row > 0) visitRow(left, right, row - 1);
                if (row + 1 < height) visitRow(left, right, row + 1);
            }
        }

        private void visitRow(int left, int right, int row) {
            for (int x = left; x <= right; x++) {
                if (pixels[row * width + x] == color) x = clearSpan(x, row);
            }
        }

        private int clearSpan(int x, int row) {
            int offset = row * width;
            int left = x, right = x;
            while (left > 0 && pixels[offset + left - 1] == color) left--;
            while (right + 1 < width && pixels[offset + right + 1] == color) right++;
            Arrays.fill(pixels, offset + left, offset + right + 1, 0);
            if (pending + 2 > spans.length) spans = Arrays.copyOf(spans, spans.length * 2);
            spans[pending++] = offset + left;
            spans[pending++] = offset + right;
            return right;
        }

        void writeTo(Bitmap bitmap) {
            bitmap.setPixels(pixels, 0, width, 0, 0, width, height);
        }
    }
}
