package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import java.lang.reflect.Method;

public final class JakGameSupport {
    private static final String PRECURSOR_LEGACY = "jak_precursor_legacy_ps2";
    private static final String JAK_II = "jak_ii_ps2";
    private static final String JAK_3 = "jak_3_ps2";
    private static final String LOST_FRONTIER = "jak_lost_frontier_ps2";
    private static final String NOTICE_PREFS = "pixelnavigator_mod_notices";
    private static boolean continuing;

    private JakGameSupport() {}

    public static boolean isGameId(String id) {
        return isPatched(id) || LOST_FRONTIER.equals(id);
    }

    private static boolean isPatched(String id) {
        return PRECURSOR_LEGACY.equals(id) || JAK_II.equals(id) || JAK_3.equals(id);
    }

    private static String property(Object game, String key) {
        if (game == null) return "";
        try {
            return (String) game.getClass().getMethod(key).invoke(game);
        } catch (ReflectiveOperationException unavailable) {
            return "";
        }
    }

    private static String noticeKey(String id) {
        return id + ".ra_debug_patch.acknowledged";
    }

    static boolean needsNotice(Context context, String id) {
        if (!isPatched(id) || continuing) return false;
        boolean auto = context.getSharedPreferences("pixelnavigator_settings", Context.MODE_PRIVATE)
                .getBoolean("quick_launch", true);
        boolean acknowledged = context.getSharedPreferences(NOTICE_PREFS, Context.MODE_PRIVATE)
                .getBoolean(noticeKey(id), false);
        return !auto || !acknowledged;
    }

    public static boolean showBeforeLaunch(Activity activity, Object game) {
        String id = property(game, "getId");
        if (!needsNotice(activity, id)) return false;
        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setTitle(property(game, "getDisplayName"))
                .setMessage("The prepared disc uses Bartis1989's RetroAchievements compatibility patch, which disables debug mode.")
                .setPositiveButton("Launch game", (window, choice) -> launch(activity, game, id))
                .setNegativeButton("Cancel", null)
                .create();
        PopupTheme.show(dialog);
        return true;
    }

    private static void launch(Activity activity, Object game, String id) {
        continuing = true;
        try {
            Method launch = activity.getClass().getDeclaredMethod("launchGame", game.getClass());
            launch.setAccessible(true);
            launch.invoke(activity, game);
            activity.getSharedPreferences(NOTICE_PREFS, Context.MODE_PRIVATE).edit()
                    .putBoolean(noticeKey(id), true).apply();
        } catch (ReflectiveOperationException unavailable) {
            ErrorExplainer.show(activity, "Could not launch game", String.valueOf(unavailable));
        } finally {
            continuing = false;
        }
    }
}
