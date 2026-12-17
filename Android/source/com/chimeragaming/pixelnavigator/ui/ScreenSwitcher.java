package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.hardware.display.DisplayManager;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.List;

public final class ScreenSwitcher {
    private static final int BACKGROUND = Color.rgb(8, 11, 13);
    private static final int OUTLINE = Color.rgb(225, 70, 55);
    private ScreenSwitcher() { }

    public static void attach(View companion, LinearLayout settings) {
        Activity activity = activity(companion.getContext());
        if (activity == null) return;
        String gameId = gameId(companion);
        if (gameId == null) return;
        Button button = new Button(activity);
        button.setText("SWITCH SCREENS");
        button.setTextSize(18);
        button.setTextColor(Color.WHITE);
        button.setBackground(box(activity));
        LinearLayout.LayoutParams position = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 60));
        position.topMargin = dp(activity, 14);
        settings.addView(button, position);
        button.setOnClickListener(view -> choose(activity, gameId));
    }

    private static void choose(Activity activity, String gameId) {
        DisplayManager displays = (DisplayManager) activity.getSystemService(Context.DISPLAY_SERVICE);
        if (displays == null || displays.getDisplay(0) == null) {
            message(activity, "The top screen is unavailable.");
            return;
        }
        int bottom = -1;
        for (Display display : displays.getDisplays()) {
            if (display.getDisplayId() != 0) {
                bottom = display.getDisplayId();
                break;
            }
        }
        if (bottom < 0) {
            message(activity, "A second screen is unavailable.");
            return;
        }
        final int bottomId = bottom;
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout choices = new LinearLayout(activity);
        choices.setOrientation(LinearLayout.VERTICAL);
        choices.setPadding(dp(activity, 22), dp(activity, 18),
                dp(activity, 22), dp(activity, 18));
        choices.setBackground(dialogBox(activity));
        TextView title = new TextView(activity);
        title.setText("Show RetroArch on");
        title.setTextColor(Color.WHITE);
        title.setTextSize(19);
        choices.addView(title);
        addChoice(activity, choices, "Top screen (Display 0)", () -> {
            dialog.dismiss();
            switchScreens(activity, gameId, 0, bottomId);
        });
        addChoice(activity, choices, "Bottom screen (Display " + bottomId + ")", () -> {
            dialog.dismiss();
            switchScreens(activity, gameId, bottomId, 0);
        });
        dialog.setContentView(choices);
        Window window = dialog.getWindow();
        if (window != null) window.setBackgroundDrawableResource(android.R.color.transparent);
        dialog.show();
        if (window != null) window.setLayout(Math.min(dp(activity, 420),
                activity.getResources().getDisplayMetrics().widthPixels - dp(activity, 32)),
                ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    private static void addChoice(Activity activity, LinearLayout choices,
            String label, Runnable action) {
        Button button = new Button(activity);
        button.setText(label);
        button.setAllCaps(false);
        button.setTextColor(Color.WHITE);
        button.setTextSize(16);
        button.setBackground(dialogBox(activity));
        LinearLayout.LayoutParams position = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 52));
        position.topMargin = dp(activity, 12);
        choices.addView(button, position);
        button.setOnClickListener(view -> action.run());
    }

    private static GradientDrawable box(Activity activity) {
        GradientDrawable background = new GradientDrawable();
        background.setColor(BACKGROUND);
        background.setStroke(dp(activity, 1), OUTLINE);
        background.setCornerRadius(dp(activity, 4));
        return background;
    }

    private static GradientDrawable dialogBox(Activity activity) {
        GradientDrawable background = new GradientDrawable();
        background.setColor(Color.rgb(2, 7, 17));
        background.setStroke(dp(activity, 1), Color.rgb(40, 78, 99));
        background.setCornerRadius(dp(activity, 8));
        return background;
    }

    private static void switchScreens(Activity activity, String gameId,
            int retroDisplay, int companionDisplay) {
        try {
            ActivityManager manager = (ActivityManager) activity.getSystemService(Context.ACTIVITY_SERVICE);
            String packageName = retroArchPackage(activity, manager);
            if (packageName == null) {
                message(activity, "Open RetroArch first, then try Switch Screens again.");
                return;
            }
            ComponentName retroActivity = retroActivity(activity, packageName);
            if (retroActivity == null) {
                message(activity, "The active RetroArch screen could not be found.");
                return;
            }
            boolean companionMoved = moveCompanion(activity, gameId, companionDisplay);
            moveRetroArch(activity, retroActivity, retroDisplay);
            if (companionMoved) activity.finish();
        } catch (Exception exception) {
            message(activity, "Could not switch both screens. Try again with RetroArch open.");
        }
    }

    private static boolean moveCompanion(Activity activity, String gameId, int displayId) {
        if (activity.getDisplay() != null && activity.getDisplay().getDisplayId() == displayId)
            return false;
        Intent intent = new Intent(activity, activity.getClass());
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_MULTIPLE_TASK);
        intent.putExtra("companion_game", gameId);
        intent.putExtra("companion_only", true);
        ActivityOptions options = ActivityOptions.makeBasic().setLaunchDisplayId(displayId);
        activity.startActivity(intent, options.toBundle());
        return true;
    }

    private static ComponentName retroActivity(Activity activity, String packageName) {
        for (String className : new String[] {
                "com.retroarch.browser.retroactivity.RetroActivityFuture",
                packageName + ".browser.retroactivity.RetroActivityFuture" }) {
            ComponentName component = new ComponentName(packageName, className);
            try {
                activity.getPackageManager().getActivityInfo(component, 0);
                return component;
            } catch (android.content.pm.PackageManager.NameNotFoundException ignored) { }
        }
        return null;
    }

    private static void moveRetroArch(Activity activity, ComponentName retroActivity,
            int displayId) {
        ActivityOptions options = ActivityOptions.makeBasic().setLaunchDisplayId(displayId);
        Intent intent = new Intent(Intent.ACTION_MAIN);
        intent.setComponent(retroActivity);
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT
                | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        activity.startActivity(intent, options.toBundle());
    }

    private static String retroArchPackage(Activity activity, ActivityManager manager) {
        List<ActivityManager.RunningTaskInfo> tasks = manager.getRunningTasks(30);
        for (ActivityManager.RunningTaskInfo task : tasks) {
            if (task.topActivity == null) continue;
            String name = task.topActivity.getPackageName();
            if (name.equals("com.retroarch") || name.equals("com.retroarch.aarch64")
                    || name.equals("com.retroarch.ra32")) return name;
        }
        String saved = activity.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("retroarch_package", null);
        if (saved != null && activity.getPackageManager().getLaunchIntentForPackage(saved) != null)
            return saved;
        for (String name : new String[] { "com.retroarch", "com.retroarch.aarch64",
                "com.retroarch.ra32" }) {
            if (activity.getPackageManager().getLaunchIntentForPackage(name) != null) return name;
        }
        return null;
    }

    private static Activity activity(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) return (Activity) context;
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    private static String gameId(View companion) {
        try {
            java.lang.reflect.Field field = companion.getClass().getDeclaredField("game");
            field.setAccessible(true);
            Object game = field.get(companion);
            return (String) game.getClass().getMethod("getId").invoke(game);
        } catch (Exception exception) {
            return null;
        }
    }

    private static void message(Activity activity, String text) {
        Toast.makeText(activity, text, Toast.LENGTH_LONG).show();
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
