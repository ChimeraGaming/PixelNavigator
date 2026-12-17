package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.WeakHashMap;

public final class DebugLogSettings {
    private static final WeakHashMap<Controls, Boolean> ATTACHED_CONTROLS = new WeakHashMap<>();
    private static final int BLUE = Color.rgb(81, 174, 255);
    private static final int MUTED = Color.rgb(166, 180, 197);
    private static final int STATUS = Color.rgb(200, 207, 216);
    private static final int GREEN = Color.rgb(46, 230, 72);
    private static final int RED = Color.rgb(255, 72, 72);

    private DebugLogSettings() {}

    public static void attach(Activity activity, LinearLayout parent) {
        DebugLog.initialize(activity);
        parent.addView(new Controls(activity), new LinearLayout.LayoutParams(-1, -2));
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }

    private static Button button(Activity activity, int gravity, String tag) {
        Button button = new Button(activity, null, android.R.attr.borderlessButtonStyle);
        button.setTag(tag);
        button.setAllCaps(false);
        button.setGravity(gravity | Gravity.CENTER_VERTICAL);
        button.setTextSize(15);
        button.setPadding(dp(activity, 6), 0, dp(activity, 6), 0);
        button.setMinWidth(dp(activity, 48));
        button.setMinimumWidth(dp(activity, 48));
        button.setMinimumHeight(dp(activity, 48));
        return button;
    }

    private static View separator(Activity activity) {
        View separator = new View(activity);
        separator.setBackgroundColor(STATUS);
        separator.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        return separator;
    }

    private static void confirmSave(Activity activity, DebugLogSession session) {
        if (session == null) return;
        PopupTheme.show(new AlertDialog.Builder(activity)
                .setTitle("Save Latest Debug Log")
                .setMessage(session.fileName() + "\n\nSave this text file to attach to a GitHub issue.")
                .setNegativeButton("Cancel", null)
                .setPositiveButton("Save", (dialog, which) -> activity.startActivity(
                        new Intent(activity, DebugLogExportActivity.class)
                                .putExtra(DebugLogExportActivity.EXTRA_NAME, session.fileName())
                                .putExtra(DebugLogExportActivity.EXTRA_TEXT, session.text())))
                .create());
    }

    private static final class Controls extends LinearLayout {
        final Button toggle;
        final Button save;
        final TextView status;
        final GradientDrawable indicator;
        final View startDivider;

        Controls(Activity activity) {
            super(activity);
            setTag("debug_log_controls");
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);

            TextView label = new TextView(activity);
            label.setText("Debug Logging");
            label.setTextColor(Color.WHITE);
            label.setTextSize(16);
            addView(label, new LayoutParams(-2, -2, 0.85f));

            LinearLayout state = new LinearLayout(activity);
            state.setGravity(Gravity.CENTER_VERTICAL);
            status = new TextView(activity);
            status.setTag("debug_log_status");
            status.setTextSize(15);
            status.setTextColor(STATUS);
            status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            state.addView(status, new LayoutParams(-2, -2));

            indicator = new GradientDrawable();
            indicator.setShape(GradientDrawable.OVAL);
            View dot = new View(activity);
            dot.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            dot.setBackground(indicator);
            LayoutParams dotSize = new LayoutParams(dp(activity, 12), dp(activity, 12));
            dotSize.setMarginStart(dp(activity, 6));
            state.addView(dot, dotSize);
            addView(state, new LayoutParams(-2, -2, 0.75f));

            startDivider = separator(activity);
            addView(startDivider, new LayoutParams(dp(activity, 1), dp(activity, 18)));
            toggle = button(activity, Gravity.CENTER, "debug_log_toggle");
            toggle.setTextSize(19);
            toggle.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            addView(toggle, new LayoutParams(-2, -2, 1f));
            addView(separator(activity), new LayoutParams(dp(activity, 1), dp(activity, 18)));

            save = button(activity, Gravity.END, "debug_log_save");
            save.setText("Save Latest Debug Log");
            save.setPadding(dp(activity, 10), 0, 0, 0);
            addView(save, new LayoutParams(-2, -2, 0.45f));
            toggle.setOnClickListener(view -> {
                boolean ending = DebugLog.isLive();
                if (ending) DebugLog.end(activity);
                else DebugLog.start(activity);
                for (Controls controls : ATTACHED_CONTROLS.keySet()) controls.refresh();
                if (ending) confirmSave(activity, DebugLog.latest());
            });
            save.setOnClickListener(view -> {
                DebugLog.action("Opened Save Latest Debug Log");
                confirmSave(activity, DebugLog.latest());
            });
            refresh();
        }

        void refresh() {
            boolean live = DebugLog.isLive();
            toggle.setText(live ? "End" : "Start");
            toggle.setContentDescription(live ? "End Debug Logging" : "Start Debug Logging");
            toggle.setTextColor(live ? RED : GREEN);
            status.setText(live ? "Running" : "Idle");
            indicator.setColor(live ? GREEN : Color.rgb(230, 232, 236));
            startDivider.setVisibility(live ? INVISIBLE : VISIBLE);
            boolean hasLog = DebugLog.latest() != null;
            save.setEnabled(hasLog);
            save.setTextColor(hasLog ? BLUE : MUTED);
        }

        @Override protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            ATTACHED_CONTROLS.put(this, Boolean.TRUE);
            refresh();
        }

        @Override protected void onDetachedFromWindow() {
            ATTACHED_CONTROLS.remove(this);
            super.onDetachedFromWindow();
        }
    }
}
