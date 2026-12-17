package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class RetroArchSettingsStatus {
    private static final String KEY = "retroarch_network_verified";

    private RetroArchSettingsStatus() {}

    public static void attach(Activity activity, LinearLayout row) {
        View value = row.getChildAt(1);
        if (!(value instanceof TextView)) return;
        SharedPreferences settings = activity.getSharedPreferences("pixelnavigator_settings", Context.MODE_PRIVATE);
        Binding binding = new Binding(settings, (TextView) value);
        row.addOnAttachStateChangeListener(binding);
        if (row.isAttachedToWindow()) binding.onViewAttachedToWindow(row);
        else binding.refresh();
    }

    private static final class Binding implements View.OnAttachStateChangeListener,
            SharedPreferences.OnSharedPreferenceChangeListener {
        private final SharedPreferences settings;
        private final TextView value;

        Binding(SharedPreferences settings, TextView value) {
            this.settings = settings;
            this.value = value;
        }

        @Override public void onViewAttachedToWindow(View row) {
            settings.registerOnSharedPreferenceChangeListener(this);
            refresh();
        }

        @Override public void onViewDetachedFromWindow(View row) {
            settings.unregisterOnSharedPreferenceChangeListener(this);
        }

        @Override public void onSharedPreferenceChanged(SharedPreferences preferences, String key) {
            if (key == null || KEY.equals(key)) refresh();
        }

        private void refresh() {
            String status = settings.getBoolean(KEY, false) ? "Verified on port 55355" : "Not verified";
            String text = status + "  \u2022  Configure";
            if (!text.contentEquals(value.getText())) value.setText(text);
        }
    }
}
