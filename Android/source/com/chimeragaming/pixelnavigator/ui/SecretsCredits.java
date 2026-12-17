package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Pixel-sized artwork for the hidden credits page. */
public final class SecretsCredits extends View {
    private static final int HEIGHT = 248;
    private static final int BACKGROUND = Color.rgb(2, 7, 17);
    private static final int PANEL = Color.rgb(8, 22, 42);
    private static final int BLUE = Color.rgb(34, 166, 222);
    private static final int LIGHT = Color.rgb(229, 246, 255);
    private static final int MUTED = Color.rgb(155, 190, 218);

    private final Bitmap pixels;
    private final Paint paint = new Paint();
    private final Rect destination = new Rect();

    public static void replace(Activity activity, LinearLayout body) {
        while (body.getChildCount() > 1) body.removeViewAt(1);
        if (body.getChildAt(0) instanceof TextView) {
            TextView back = (TextView) body.getChildAt(0);
            back.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
            back.getPaint().setAntiAlias(false);
            back.getPaint().setSubpixelText(false);
        }
        float density = activity.getResources().getDisplayMetrics().density;
        int available = activity.getResources().getDisplayMetrics().heightPixels;
        int height = Math.min(Math.round(400 * density), available - Math.round(70 * density));
        body.addView(new SecretsCredits(activity, height), new LinearLayout.LayoutParams(-1, height));
    }

    private SecretsCredits(Activity activity, int height) {
        super(activity);
        setContentDescription("Secrets. You found the Viking's hidden page. Beta testers: OneVikings22.");
        int screenWidth = activity.getResources().getDisplayMetrics().widthPixels;
        int width = Math.max(320, Math.round(HEIGHT * screenWidth / (float) height));
        pixels = Bitmap.createBitmap(width, HEIGHT, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(pixels);
        canvas.drawColor(BACKGROUND);
        box(canvas, 4, 4, width - 4, HEIGHT - 4, BLUE);
        box(canvas, 7, 7, width - 7, HEIGHT - 7, PANEL);
        box(canvas, 14, 14, width - 14, 66, Color.rgb(12, 38, 65));
        textCentered(canvas, "SECRETS", width / 2, 50, 26, LIGHT);
        box(canvas, 14, 66, width - 14, 68, BLUE);

        textCentered(canvas, "YOU FOUND THE VIKING'S", width / 2, 101, 13, MUTED);
        textCentered(canvas, "HIDDEN PAGE.", width / 2, 122, 13, MUTED);
        box(canvas, 22, 138, width - 22, 139, Color.rgb(30, 91, 129));

        textCentered(canvas, "BETA TESTERS", width / 2, 165, 16, BLUE);
        textCentered(canvas, "OneVikings22", width / 2, 204, 22, LIGHT);
        box(canvas, 22, 220, width - 22, 221, Color.rgb(30, 91, 129));
    }

    private void box(Canvas canvas, int left, int top, int right, int bottom, int color) {
        paint.setColor(color);
        canvas.drawRect(left, top, right, bottom, paint);
    }

    private void text(Canvas canvas, String value, int left, int baseline, int size, int color) {
        paint.setColor(color);
        paint.setAntiAlias(false);
        paint.setSubpixelText(false);
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        paint.setTextSize(size);
        canvas.drawText(value, left, baseline, paint);
    }

    private void textCentered(Canvas canvas, String value, int center, int baseline, int size, int color) {
        paint.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        paint.setTextSize(size);
        text(canvas, value, Math.round(center - paint.measureText(value) / 2), baseline, size, color);
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawColor(BACKGROUND);
        float scale = Math.min(getWidth() / (float) pixels.getWidth(), getHeight() / (float) HEIGHT);
        int width = Math.round(pixels.getWidth() * scale);
        int height = Math.round(HEIGHT * scale);
        destination.set((getWidth() - width) / 2, (getHeight() - height) / 2,
                (getWidth() + width) / 2, (getHeight() + height) / 2);
        paint.setFilterBitmap(false);
        paint.setAntiAlias(false);
        canvas.drawBitmap(pixels, null, destination, paint);
    }
}
