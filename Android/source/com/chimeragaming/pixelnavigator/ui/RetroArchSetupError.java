package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.pm.PackageInfo;

/** Keeps a folder-selection failure visible until the user acknowledges it. */
public final class RetroArchSetupError {
    private RetroArchSetupError() {}

    public static void show(Activity activity, String detail) {
        show(activity, detail, null);
    }

    public static void show(Activity activity, String detail, String targetPackage) {
        String message = detail == null || detail.trim().isEmpty()
                ? "PixelNavigator could not access the RetroArch folder."
                : detail;
        String target = targetPackage;
        if (target == null || target.isEmpty()) target = activity.getSharedPreferences("pixelnavigator_settings", 0).getString("retroarch_package", "com.retroarch");
        if (target == null || target.isEmpty()) target = "com.retroarch";
        String selected = target;
        try {
            PackageInfo info = activity.getPackageManager().getPackageInfo(target, 0);
            selected = activity.getPackageManager().getApplicationLabel(info.applicationInfo) + " " + info.versionName;
        } catch (Exception ignored) { }
        if (RetroArchSetupFlow.folderFailure(activity, detail, target)) return;
        ErrorExplainer.show(activity, "RetroArch setup needs a folder", message
                + "\nUsing: " + selected + " (" + target + ")");
    }
}
