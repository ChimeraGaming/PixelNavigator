package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.provider.Settings;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Opens Android's Usage Access screen from the playtime settings row. */
public final class PlaytimeUsageAccessRow implements View.OnClickListener,
        View.OnAttachStateChangeListener, ViewTreeObserver.OnWindowFocusChangeListener {
    private final Activity activity;
    private final LinearLayout row;
    private final TextView status;
    private ViewTreeObserver observer;

    private PlaytimeUsageAccessRow(Activity activity, LinearLayout row) {
        this.activity = activity;
        this.row = row;
        this.status = (TextView) row.getChildAt(1);
        row.setClickable(true);
        row.setFocusable(true);
        row.setOnClickListener(this);
        row.addOnAttachStateChangeListener(this);
        refresh();
    }

    public static void attach(Activity activity, LinearLayout row) {
        new PlaytimeUsageAccessRow(activity, row);
    }

    public static String status(Activity activity) {
        return GamePlaytime.usageAccess(activity) ? "Enabled" : "Enable";
    }

    private void refresh() {
        status.setText(status(activity));
    }

    @Override public void onClick(View view) {
        if (GamePlaytime.usageAccess(activity)) {
            refresh();
            return;
        }
        PopupTheme.apply(new AlertDialog.Builder(activity)
                .setTitle("Enable playtime tracking")
                .setMessage("PixelNavigator needs Usage Access to measure real time spent in RetroArch after launching a game. On the next screen, select PixelNavigator and allow usage access.")
                .setNegativeButton("Cancel", null)
                .setPositiveButton("Open Settings", (dialog, which) ->
                        activity.startActivity(new Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS)))
                .show());
    }

    @Override public void onViewAttachedToWindow(View view) {
        observer = row.getViewTreeObserver();
        observer.addOnWindowFocusChangeListener(this);
        refresh();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        if (observer != null && observer.isAlive()) observer.removeOnWindowFocusChangeListener(this);
        observer = null;
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        if (hasFocus) refresh();
    }
}
