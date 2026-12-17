package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.Toast;
import android.graphics.Color;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import java.lang.reflect.Method;

public final class DawnOfSoulsMods {
    private static final String GAME_ID = "final_fantasy_i_ii_dawn_of_souls_mob22";
    private static final String NOTICE_PREFS = "pixelnavigator_mod_notices";
    private static final String ACKNOWLEDGED = GAME_ID + ".acknowledged";
    private static boolean continuingLaunch;

    private DawnOfSoulsMods() { }

    public static boolean isTarget(Object game) {
        if (game == null) return false;
        try {
            Method getId = game.getClass().getMethod("getId");
            return GAME_ID.equals(getId.invoke(game));
        } catch (Exception ignored) {
            return false;
        }
    }

    public static String modList() {
        return "This game has been modified with mods:\n\n"
                + "- Mod of Balance 2.2\n"
                + "- Critical Hit Rate Fix\n"
                + "- Improved Equipment Stat Viewing\n"
                + "- Unrunnable Battle Notification\n"
                + "- Auto-Name Update 0.2\n"
                + "- Angel Ring as a Drop";
    }

    static boolean needsNotice(Activity activity, Object game) {
        if (!isTarget(game) || continuingLaunch) return false;
        boolean automatic = activity.getSharedPreferences("pixelnavigator_settings", 0).getBoolean("quick_launch", true);
        return !automatic || !activity.getSharedPreferences(NOTICE_PREFS, 0).getBoolean(ACKNOWLEDGED, false);
    }

    public static boolean showBeforeLaunch(Activity activity, Object game) {
        if (!needsNotice(activity, game)) return false;
        PopupTheme.show(noticeDialog(activity, game));
        return true;
    }

    static AlertDialog noticeDialog(Activity activity, Object game) {
        return new AlertDialog.Builder(activity)
                .setTitle(colored("Final Fantasy I & II: Dawn of Souls", Color.WHITE))
                .setMessage(colored(modList(), Color.rgb(215, 225, 234)))
                .setPositiveButton("Launch game", (clicked, which) -> continueLaunch(activity, game))
                .setNegativeButton("Cancel", null)
                .create();
    }

    public static void showSettings(Activity activity) {
        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setTitle(colored("Game Settings", Color.WHITE))
                .setMessage(colored(modList(), Color.rgb(215, 225, 234)))
                .setPositiveButton("Close", null)
                .create();
        PopupTheme.show(dialog);
    }

    private static CharSequence colored(String text, int color) {
        SpannableString value = new SpannableString(text);
        value.setSpan(new ForegroundColorSpan(color), 0, value.length(), 0);
        return value;
    }

    private static void continueLaunch(Activity activity, Object game) {
        continuingLaunch = true;
        try {
            Method method = activity.getClass().getDeclaredMethod("launchGame", game.getClass());
            method.setAccessible(true);
            method.invoke(activity, game);
            activity.getSharedPreferences(NOTICE_PREFS, 0).edit().putBoolean(ACKNOWLEDGED, true).apply();
        } catch (Exception error) {
            Toast.makeText(activity, "Could not launch game", Toast.LENGTH_LONG).show();
        } finally {
            continuingLaunch = false;
        }
    }
}
