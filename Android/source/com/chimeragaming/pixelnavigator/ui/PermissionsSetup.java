package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.UriPermission;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.net.Uri;
import android.provider.Settings;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

public final class PermissionsSetup extends View {
    private static final String PREFS = "pixelnavigator_permissions_setup";
    private static final String RELEASE_SETUP_VERSION = "0.4.5";
    private static final String RELEASE_SETUP_INSTALL = "completed_0_4_5_install";
    private static final WeakHashMap<Activity, Boolean> returnToSettings = new WeakHashMap<>();
    private final Activity activity;
    private final boolean fromSettings;
    private final Bitmap background;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint imagePaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF[] buttons = {new RectF(), new RectF(), new RectF(), new RectF()};
    private final RectF continueButton = new RectF();
    private final String[] names = {
            "Retroarch Profile", "ROM Library", "Playtime Tracking", "App Updates"
    };

    private PermissionsSetup(Activity activity) {
        super(activity);
        this.activity = activity;
        this.fromSettings = Boolean.TRUE.equals(returnToSettings.get(activity));
        int id = getResources().getIdentifier("retroarch_setup_background", "drawable",
                activity.getPackageName());
        background = BitmapFactory.decodeResource(getResources(), id);
        setContentDescription(fromSettings
                ? "Permissions checklist. Review access, then return to Settings."
                : "Permissions setup. Grant access for each row, then continue.");
    }

    public static boolean maybeShow(Activity activity, Object page) {
        if (!"SYSTEMS".equals(String.valueOf(page))) return false;
        return maybeShowOnLaunch(activity);
    }

    public static boolean maybeShowOnLaunch(Activity activity) {
        if (!isPending(activity)) return false;
        returnToSettings.remove(activity);
        show(activity);
        return true;
    }

    public static boolean isPending(Activity activity) {
        SharedPreferences preferences = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        PackageInfo packageInfo = packageInfo(activity);
        if (packageInfo != null && RELEASE_SETUP_VERSION.equals(packageInfo.versionName)) {
            return preferences.getLong(RELEASE_SETUP_INSTALL, -1L) != packageInfo.lastUpdateTime;
        }
        return !preferences.getBoolean("completed", false);
    }

    private static PackageInfo packageInfo(Activity activity) {
        try {
            return activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0);
        } catch (Exception ignored) {
            return null;
        }
    }

    public static void show(Activity activity) {
        PermissionsSetup page = new PermissionsSetup(activity);
        SetupPageClose.show(activity, page, () -> {
            if (page.fromSettings) page.showPage("SETTINGS");
            else if (isPending(activity)) activity.finish();
            else page.showPage("SYSTEMS");
        });
    }

    public static void refresh(Activity activity) {
        invalidateSetup(activity.findViewById(android.R.id.content));
    }
    private static void invalidateSetup(View view) {
        if (view instanceof PermissionsSetup) { view.invalidate(); return; }
        if (view instanceof ViewGroup) for (int i = 0; i < ((ViewGroup)view).getChildCount(); i++)
            invalidateSetup(((ViewGroup)view).getChildAt(i));
    }

    public static void attachSettings(Activity activity, android.widget.LinearLayout row) {
        row.setClickable(true);
        row.setFocusable(true);
        row.setContentDescription("Open permissions checklist");
        row.setOnClickListener(view -> {
            returnToSettings.put(activity, true);
            show(activity);
        });
    }

    private boolean granted(int row) {
        if (row == 0) {
            return RetroArchSetupFlow.isVerified(activity);
        }
        if (row == 1) {
            String saved = activity.getSharedPreferences("pixelnavigator_system_rom_folders", Context.MODE_PRIVATE)
                    .getString("root_rom_directory", null);
            if (saved == null) return false;
            for (UriPermission permission : activity.getContentResolver().getPersistedUriPermissions()) {
                if (saved.equals(permission.getUri().toString()) && permission.isReadPermission()) return true;
            }
            return false;
        }
        if (row == 2) return GamePlaytime.usageAccess(activity);
        return activity.getPackageManager().canRequestPackageInstalls();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth(), h = getHeight();
        canvas.drawColor(Color.rgb(2, 7, 17));
        if (background != null) {
            canvas.drawBitmap(background,
                    new Rect(5, 5, background.getWidth() - 5, background.getHeight() - 5),
                    new RectF(0, 0, w, h), imagePaint);
        }
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTypeface(Typeface.DEFAULT_BOLD);
        paint.setColor(Color.WHITE);
        paint.setTextSize(Math.min(h * 0.059f, w * 0.048f));
        canvas.drawText("PERMISSIONS", w * 0.5f, h * 0.18f, paint);
        paint.setTypeface(Typeface.DEFAULT);
        paint.setColor(Color.rgb(190, 200, 207));
        paint.setTextSize(Math.min(h * 0.026f, w * 0.023f));
        canvas.drawText(fromSettings ? "Review access for each feature."
                : "Retroarch Profile and ROM Library are required to continue.", w * 0.5f,
                h * 0.225f, paint);

        float left = w * 0.105f, right = w * 0.895f;
        float rowHeight = h * 0.105f, gap = h * 0.015f;
        for (int row = 0; row < names.length; row++) {
            float top = h * 0.30f + row * (rowHeight + gap);
            RectF outline = new RectF(left, top, right, top + rowHeight);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(Color.rgb(3, 14, 24));
            canvas.drawRoundRect(outline, h * 0.012f, h * 0.012f, paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(2f, h * 0.0017f));
            paint.setColor(Color.rgb(40, 78, 99));
            canvas.drawRoundRect(outline, h * 0.012f, h * 0.012f, paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setTextAlign(Paint.Align.LEFT);
            paint.setColor(Color.WHITE);
            paint.setTypeface(Typeface.DEFAULT);
            paint.setTextSize(Math.min(h * 0.032f, w * 0.027f));
            float titleX = left + w * 0.025f;
            float titleY = outline.centerY() - (paint.ascent() + paint.descent()) * 0.5f;
            canvas.drawText(names[row], titleX, titleY, paint);
            if (row >= 2) {
                float after = titleX + paint.measureText(names[row]);
                paint.setColor(Color.rgb(190, 200, 207));
                paint.setTextSize(Math.min(h * 0.022f, w * 0.018f));
                canvas.drawText(" (Optional)", after, titleY, paint);
            }

            boolean granted = granted(row);
            RectF button = buttons[row];
            float buttonWidth = Math.min(w * 0.25f, h * 0.36f);
            button.set(right - buttonWidth - w * 0.015f, top + h * 0.016f,
                    right - w * 0.015f, top + rowHeight - h * 0.016f);
            paint.setColor(granted ? Color.rgb(32, 178, 109) : Color.rgb(14, 151, 224));
            paint.setStyle(Paint.Style.STROKE);
            canvas.drawRoundRect(button, h * 0.008f, h * 0.008f, paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTypeface(Typeface.DEFAULT_BOLD);
            paint.setTextSize(Math.min(h * 0.024f, buttonWidth * 0.083f));
            canvas.drawText(granted ? "ACCESS GRANTED" : "GRANT ACCESS",
                    button.centerX(), button.centerY() - (paint.ascent() + paint.descent()) * 0.5f,
                    paint);
        }
        continueButton.set(w * 0.36f, h * 0.82f, w * 0.64f, h * 0.92f);
        if (!fromSettings && (!granted(0) || !granted(1))) {
            continueButton.setEmpty();
            return;
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(2f, h * 0.002f));
        paint.setColor(Color.rgb(14, 151, 224));
        canvas.drawRoundRect(continueButton, h * 0.012f, h * 0.012f, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setTextSize(h * 0.032f);
        canvas.drawText(fromSettings ? "BACK TO SETTINGS" : "CONTINUE", w * 0.5f,
                continueButton.centerY() - (paint.ascent() + paint.descent()) * 0.5f, paint);
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) invalidate();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (event.getAction() != MotionEvent.ACTION_UP) return true;
        float x = event.getX(), y = event.getY();
        for (int row = 0; row < buttons.length; row++) {
            if (!buttons[row].contains(x, y)) continue;
            performClick();
            request(row);
            return true;
        }
        if (continueButton.contains(x, y)) {
            performClick();
            if (fromSettings) {
                showPage("SETTINGS");
                return true;
            }
            if (!granted(0) || !granted(1)) {
                invalidate();
                return true;
            }
            SharedPreferences.Editor editor = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit().putBoolean("completed", true);
            PackageInfo packageInfo = packageInfo(activity);
            if (packageInfo != null && RELEASE_SETUP_VERSION.equals(packageInfo.versionName)) {
                editor.putLong(RELEASE_SETUP_INSTALL, packageInfo.lastUpdateTime);
            }
            editor.apply();
            RetroAchievementsLink.offerSetup(activity, () -> showPage("SYSTEMS"));
        }
        return true;
    }

    private void request(int row) {
        if (row == 0) {
            try {
                Class<?> step = Class.forName("com.chimeragaming.pixelnavigator.MainActivity$RetroArchLinkStep");
                Method show = activity.getClass().getDeclaredMethod("showRetroArchNetworkSetup", step);
                show.setAccessible(true);
                Object versionCheck = step.getField("VERSION_CHECK").get(null);
                show.invoke(activity, versionCheck);
            } catch (Exception ignored) { }
        } else if (row == 1) {
            RomLibrarySetup.show(activity);
        } else if (row == 2) {
            activity.startActivity(new Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS));
        } else {
            Intent intent = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:" + activity.getPackageName()));
            activity.startActivity(intent);
        }
    }

    private void showPage(String destination) {
        try {
            returnToSettings.remove(activity);
            Class<?> page = Class.forName("com.chimeragaming.pixelnavigator.MainActivity$Page");
            Method show = activity.getClass().getDeclaredMethod("showShell", page);
            show.setAccessible(true);
            show.invoke(activity, page.getField(destination).get(null));
        } catch (Exception exception) {
            activity.recreate();
        }
    }

    @Override public boolean performClick() {
        super.performClick();
        return true;
    }
}
