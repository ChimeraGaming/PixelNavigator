package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Environment;
import android.provider.DocumentsContract;
import android.view.MotionEvent;
import android.view.View;
import java.io.File;
import java.util.Locale;

public final class RomLibrarySetup extends View {
    private final Activity activity;
    private final Bitmap background;
    private final Bitmap noImage;
    private final Bitmap yesImage;
    private final Paint imagePaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF negative = new RectF();
    private final RectF positive = new RectF();
    private final RectF link = new RectF();
    private final RectF skip = new RectF();
    private boolean missing;

    private RomLibrarySetup(Activity activity, boolean missing) {
        super(activity);
        this.activity = activity;
        this.missing = missing;
        background = load("retroarch_setup_background");
        noImage = load("retroarch_setup_no");
        yesImage = load("retroarch_setup_yes");
        setContentDescription(missing ? "ROM Library not found. Link ROM Library or skip."
                : "Set up ROM Library. No or Yes.");
    }

    private Bitmap load(String name) {
        int id = getResources().getIdentifier(name, "drawable", getContext().getPackageName());
        return BitmapFactory.decodeResource(getResources(), id);
    }

    public static void show(Activity activity) {
        SetupPageClose.show(activity, new RomLibrarySetup(activity, false), () -> finish(activity));
    }

    public static void showMissing(Activity activity) {
        SetupPageClose.show(activity, new RomLibrarySetup(activity, true), () -> finish(activity));
    }

    public static void selectionFinished(Activity activity, boolean linked) {
        if (linked) PermissionsSetup.show(activity);
        else showMissing(activity);
    }

    private static void finish(Activity activity) {
        PermissionsSetup.show(activity);
    }

    private void findLibrary() {
        String saved = activity.getSharedPreferences("pixelnavigator_system_rom_folders",
                Context.MODE_PRIVATE).getString("root_rom_directory", null);
        if (saved != null) {
            RootRomDirectory.pickForSetup(activity, Uri.parse(saved));
            return;
        }
        File storage = Environment.getExternalStorageDirectory();
        File[] children = storage.listFiles();
        if (children != null) {
            for (File child : children) {
                String name = child.getName().toLowerCase(Locale.ROOT);
                if (child.isDirectory() && ("roms".equals(name) || "rom".equals(name))) {
                    Uri initial = DocumentsContract.buildTreeDocumentUri(
                            "com.android.externalstorage.documents", "primary:" + child.getName());
                    RootRomDirectory.pickForSetup(activity, initial);
                    return;
                }
            }
        }
        showMissing(activity);
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth(), h = getHeight();
        canvas.drawColor(Color.rgb(2, 7, 17));
        if (background != null) {
            // The bright source-image border must stay off screen.
            canvas.drawBitmap(background,
                    new Rect(5, 5, background.getWidth() - 5, background.getHeight() - 5),
                    new RectF(0, 0, w, h), imagePaint);
        }
        textPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.NORMAL));
        textPaint.setTextAlign(Paint.Align.CENTER);
        textPaint.setColor(Color.WHITE);
        textPaint.setTextSize(Math.min(h * 0.047f, w * 0.043f));
        canvas.drawText(missing ? "ROM Library was not found."
                : "Set up your ROM Library now?", w * 0.5f, h * 0.58f, textPaint);
        textPaint.setColor(Color.rgb(190, 200, 207));
        textPaint.setTextSize(Math.min(h * 0.029f, w * 0.028f));
        canvas.drawText(missing ? "Please link your ROM Library below."
                : "We will find your NES, GB/GBC, GBA, PS1 and PS2 folders.",
                w * 0.5f, h * 0.65f, textPaint);
        negative.setEmpty();
        positive.setEmpty();
        link.setEmpty();
        skip.setEmpty();
        if (missing) {
            float bw = Math.min(w * 0.42f, h * 0.52f);
            float bh = h * 0.105f;
            link.set((w - bw) * 0.5f, h * 0.73f, (w + bw) * 0.5f, h * 0.73f + bh);
            textPaint.setColor(Color.rgb(12, 144, 215));
            textPaint.setStyle(Paint.Style.STROKE);
            textPaint.setStrokeWidth(Math.max(2f, h * 0.002f));
            canvas.drawRoundRect(link, h * 0.015f, h * 0.015f, textPaint);
            textPaint.setStyle(Paint.Style.FILL);
            textPaint.setTypeface(Typeface.DEFAULT_BOLD);
            textPaint.setTextSize(Math.min(h * 0.038f, bw * 0.075f));
            canvas.drawText("LINK ROM LIBRARY", w * 0.5f, link.centerY() - (textPaint.ascent() + textPaint.descent()) * 0.5f, textPaint);
            skip.set(w * 0.32f, h * 0.86f, w * 0.68f, h * 0.98f);
            textPaint.setColor(Color.rgb(190, 200, 207));
            textPaint.setTypeface(Typeface.DEFAULT);
            textPaint.setTextSize(h * 0.025f);
            canvas.drawText("SKIP FOR NOW", w * 0.5f, h * 0.93f, textPaint);
        } else {
            drawChoice(canvas, noImage, w * 0.34f, h * 0.78f, h * 0.24f, negative);
            drawChoice(canvas, yesImage, w * 0.66f, h * 0.78f, h * 0.24f, positive);
        }
    }

    private void drawChoice(Canvas canvas, Bitmap image, float x, float y, float height, RectF bounds) {
        if (image == null) return;
        float width = height * image.getWidth() / image.getHeight();
        bounds.set(x - width * 0.5f, y - height * 0.5f, x + width * 0.5f, y + height * 0.5f);
        canvas.drawBitmap(image, null, bounds, imagePaint);
        bounds.inset(-getWidth() * 0.03f, -getHeight() * 0.04f);
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (event.getAction() != MotionEvent.ACTION_UP) return true;
        float x = event.getX(), y = event.getY();
        if (missing) {
            if (link.contains(x, y)) {
                performClick();
                RootRomDirectory.pickForSetup(activity, null);
            } else if (skip.contains(x, y)) {
                performClick();
                finish(activity);
            }
        } else if (negative.contains(x, y)) {
            performClick();
            finish(activity);
        } else if (positive.contains(x, y)) {
            performClick();
            findLibrary();
        }
        return true;
    }

    @Override public boolean performClick() {
        super.performClick();
        return true;
    }
}
