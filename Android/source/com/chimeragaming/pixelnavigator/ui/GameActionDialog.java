package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.ScrollView;
import android.widget.TextView;
import java.lang.reflect.Method;

public final class GameActionDialog {
    private GameActionDialog() { }

    public static void show(Activity activity, Object game, PopupMenu source,
            PopupMenu.OnMenuItemClickListener listener) {
        Menu menu = source.getMenu();
        boolean achievements = false;
        for (int index = 0; index < menu.size(); index++)
            if ("View Achievements".contentEquals(menu.getItem(index).getTitle()) || "No RetroAchievements".contentEquals(menu.getItem(index).getTitle())) achievements = true;
        if (!achievements) menu.add("View Achievements");
        if (RetroAchievementsView.unsupportedRom(activity, game)) {
            for (int index = 0; index < menu.size(); index++) {
                MenuItem item = menu.getItem(index);
                if ("View Achievements".contentEquals(item.getTitle()))
                    item.setTitle("No RetroAchievements").setEnabled(false);
            }
        }
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout panel = new LinearLayout(activity);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setPadding(dp(activity, 16), dp(activity, 14), dp(activity, 16), dp(activity, 14));
        GradientDrawable background = new GradientDrawable();
        background.setColor(Color.rgb(2, 7, 17));
        background.setStroke(dp(activity, 1), Color.rgb(40, 78, 99));
        background.setCornerRadius(dp(activity, 10));
        panel.setBackground(background);

        TextView title = new TextView(activity);
        title.setText(gameName(game));
        title.setTextColor(Color.WHITE);
        title.setTextSize(20);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setGravity(Gravity.CENTER);
        title.setMaxLines(2);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setPadding(dp(activity, 8), dp(activity, 4), dp(activity, 8), dp(activity, 14));
        panel.addView(title, new LinearLayout.LayoutParams(-1, -2));

        if (DawnOfSoulsMods.isTarget(game) || AlttpMods.isTarget(game) || FinalFantasyIIIMods.isTarget(game) || DragonQuestIVMods.isTarget(game) || DragonQuestVMods.isTarget(game) || WizardryLegacyMods.isTarget(game)) {
            TextView modNotice = new TextView(activity);
            modNotice.setText("Modified with Mods");
            modNotice.setTextSize(15);
            modNotice.setTypeface(Typeface.DEFAULT_BOLD);
            modNotice.setTextColor(Color.rgb(102, 211, 238));
            modNotice.setPadding(dp(activity, 14), 0, dp(activity, 10), dp(activity, 6));
            panel.addView(modNotice, new LinearLayout.LayoutParams(-1, -2));
            TextView gameSettings = new TextView(activity);
            gameSettings.setText("Game Settings - View mods");
            gameSettings.setTextSize(16);
            gameSettings.setTextColor(Color.rgb(232, 240, 247));
            gameSettings.setGravity(Gravity.CENTER_VERTICAL);
            gameSettings.setPadding(dp(activity, 14), 0, dp(activity, 10), 0);
            gameSettings.setOnClickListener(view -> {
                dialog.dismiss();
                if (DragonQuestVMods.isTarget(game)) DragonQuestVMods.showSettings(activity);
                else if (DragonQuestIVMods.isTarget(game)) DragonQuestIVMods.showSettings(activity);
                else if (FinalFantasyIIIMods.isTarget(game)) FinalFantasyIIIMods.showSettings(activity);
                else if (WizardryLegacyMods.isTarget(game)) WizardryLegacyMods.showSettings(activity);
                else if (AlttpMods.isTarget(game)) AlttpMods.showSettings(activity);
                else DawnOfSoulsMods.showSettings(activity);
            });
            panel.addView(gameSettings, new LinearLayout.LayoutParams(-1, dp(activity, 44)));
        }

        ScrollView scroll = new ScrollView(activity);
        scroll.setFillViewport(false);
        LinearLayout options = new LinearLayout(activity);
        options.setOrientation(LinearLayout.VERTICAL);
        for (int index = 0; index < menu.size(); index++) {
            MenuItem item = menu.getItem(index);
            TextView option = new TextView(activity);
            option.setText(item.getTitle());
            option.setTextSize(16);
            option.setTextColor(item.isEnabled() ? Color.rgb(232, 240, 247)
                    : Color.rgb(133, 148, 160));
            option.setGravity(Gravity.CENTER_VERTICAL);
            option.setPadding(dp(activity, 14), 0, dp(activity, 10), 0);
            option.setEnabled(item.isEnabled());
            if (item.isEnabled()) option.setOnClickListener(view -> {
                dialog.dismiss();
                if ("View Achievements".contentEquals(item.getTitle())) RetroAchievementsView.show(activity, game);
                else listener.onMenuItemClick(item);
            });
            options.addView(option, new LinearLayout.LayoutParams(-1, dp(activity, 44)));
            if (index + 1 < menu.size()) {
                View divider = new View(activity);
                divider.setBackgroundColor(Color.rgb(24, 46, 62));
                options.addView(divider, new LinearLayout.LayoutParams(-1, dp(activity, 1)));
            }
        }
        scroll.addView(options);
        int available = activity.getResources().getDisplayMetrics().heightPixels
                - dp(activity, (DawnOfSoulsMods.isTarget(game) || AlttpMods.isTarget(game) || FinalFantasyIIIMods.isTarget(game) || DragonQuestIVMods.isTarget(game) || DragonQuestVMods.isTarget(game) || WizardryLegacyMods.isTarget(game)) ? 210 : 130);
        int desired = dp(activity, menu.size() * 45);
        panel.addView(scroll, new LinearLayout.LayoutParams(-1,
                Math.max(dp(activity, 44), Math.min(desired, available))));

        dialog.setContentView(panel);
        Window window = dialog.getWindow();
        if (window != null) window.setBackgroundDrawableResource(android.R.color.transparent);
        dialog.show();
        if (window != null) {
            window.setGravity(Gravity.CENTER);
            int width = activity.getResources().getDisplayMetrics().widthPixels - dp(activity, 40);
            window.setLayout(Math.min(dp(activity, 480), width),
                    ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private static String gameName(Object game) {
        try {
            Method method = game.getClass().getMethod("getDisplayName");
            String name = (String) method.invoke(game);
            if (name != null && !name.isEmpty()) return name;
        } catch (Exception ignored) { }
        return "Game";
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
