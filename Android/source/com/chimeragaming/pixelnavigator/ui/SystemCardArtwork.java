package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.os.Build;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import java.lang.reflect.Method;

public final class SystemCardArtwork {
    private static Bitmap nesLogo;
    private SystemCardArtwork() {}

    public static void adjust(Activity activity, Object system, LinearLayout card) {
        if (card.getChildCount() == 0 || !(card.getChildAt(0) instanceof ImageView)) return;
        if (card.getChildCount() > 1) card.getChildAt(1).setVisibility(View.GONE);
        ImageView art = (ImageView) card.getChildAt(0);
        art.setScaleType(ImageView.ScaleType.FIT_CENTER);
        art.setScaleX(1f);
        art.setScaleY(1f);
        try {
            Method id = system.getClass().getMethod("getId");
            Object systemId = id.invoke(system);
            card.setTag("system_card:" + systemId);
            if ("nes".equals(systemId)) {
                if (nesLogo == null) {
                    int resource = activity.getResources().getIdentifier("system_nes", "drawable", activity.getPackageName());
                    BitmapFactory.Options options = new BitmapFactory.Options();
                    options.inScaled = false;
                    Bitmap source = BitmapFactory.decodeResource(activity.getResources(), resource, options);
                    if (source != null) {
                        int width = source.getWidth(), height = source.getHeight();
                        int[] pixels = new int[width * height], queue = new int[width * height];
                        source.getPixels(pixels, 0, width, 0, 0, width, height);
                        int end = 0;
                        for (int x = 0; x < width; x++) {
                            end = clearBackground(pixels, queue, x, end);
                            end = clearBackground(pixels, queue, (height - 1) * width + x, end);
                        }
                        for (int y = 0; y < height; y++) {
                            end = clearBackground(pixels, queue, y * width, end);
                            end = clearBackground(pixels, queue, y * width + width - 1, end);
                        }
                        for (int at = 0; at < end; at++) {
                            int index = queue[at], x = index % width, y = index / width;
                            if (x > 0) end = clearBackground(pixels, queue, index - 1, end);
                            if (x + 1 < width) end = clearBackground(pixels, queue, index + 1, end);
                            if (y > 0) end = clearBackground(pixels, queue, index - width, end);
                            if (y + 1 < height) end = clearBackground(pixels, queue, index + width, end);
                        }
                        int left = width, top = height, right = 0, bottom = 0;
                        for (int y = 0; y < height; y++) for (int x = 0; x < width; x++)
                            if (Color.alpha(pixels[y * width + x]) > 0) {
                                left = Math.min(left, x); top = Math.min(top, y);
                                right = Math.max(right, x + 1); bottom = Math.max(bottom, y + 1);
                            }
                        Bitmap transparent = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
                        nesLogo = left < right && top < bottom
                                ? Bitmap.createBitmap(transparent, left, top, right - left, bottom - top) : transparent;
                        if (nesLogo != transparent) transparent.recycle();
                        source.recycle();
                    }
                }
                if (nesLogo != null) art.setImageBitmap(nesLogo);
            }
        } catch (Exception ignored) { }
    }

    private static int clearBackground(int[] pixels, int[] queue, int index, int end) {
        int color = pixels[index], blue = Color.blue(color);
        if (Color.alpha(color) > 0 && blue < 80
                && blue >= Color.red(color) + 4 && blue >= Color.green(color) + 2) {
            pixels[index] = Color.TRANSPARENT;
            queue[end++] = index;
        }
        return end;
    }

    public static int cardWidth(Activity activity, int columns) {
        int width = activity.getWindow().getDecorView().getWidth();
        if (width <= 0 && Build.VERSION.SDK_INT >= 30)
            width = activity.getWindowManager().getCurrentWindowMetrics().getBounds().width();
        if (width <= 0) width = activity.getResources().getDisplayMetrics().widthPixels;
        float density = activity.getResources().getDisplayMetrics().density;
        int outerPadding = Math.round(10f * density) * 2;
        int margins = Math.round(3f * density) * 2 * columns;
        return Math.max(1, (width - outerPadding - margins) / Math.max(1, columns));
    }
}
