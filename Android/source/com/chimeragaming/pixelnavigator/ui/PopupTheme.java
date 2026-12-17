package com.chimeragaming.pixelnavigator.ui;

import android.app.Dialog;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.Window;

public final class PopupTheme {
    private PopupTheme() { }

    public static void apply(Dialog dialog) {
        Window window = dialog.getWindow();
        if (window == null) return;
        float density = dialog.getContext().getResources().getDisplayMetrics().density;
        GradientDrawable background = new GradientDrawable();
        background.setColor(Color.rgb(2, 7, 17));
        background.setStroke(Math.max(1, Math.round(density)), Color.rgb(40, 78, 99));
        background.setCornerRadius(Math.round(density * 10));
        window.setBackgroundDrawable(background);
    }

    public static void show(Dialog dialog) {
        dialog.show();
        apply(dialog);
    }
}
