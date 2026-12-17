package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.util.DisplayMetrics;

public final class ThorScreen {
    private ThorScreen() {}

    public static boolean bottomLayout(Activity activity) {
        DisplayMetrics metrics = activity.getResources().getDisplayMetrics();
        return metrics.widthPixels * 2 < metrics.heightPixels * 3;
    }
}
