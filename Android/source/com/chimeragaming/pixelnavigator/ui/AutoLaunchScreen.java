package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.text.TextUtils;
import android.view.Display;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.List;

public final class AutoLaunchScreen {
    private static final String PREFS = "pixelnavigator_settings";
    private static final String KEY = "auto_launch_screen";
    private static final String LAUNCH_DISPLAY_KEY = "emulator_launch_display";

    private AutoLaunchScreen() { }

    public static void addToGrid(Activity activity, GridLayout grid) {
        LinearLayout row = new LinearLayout(activity);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(activity, 12), dp(activity, 3), dp(activity, 8), dp(activity, 3));

        TextView label = new TextView(activity);
        label.setText("Auto Launch Screen");
        label.setTextSize(14);
        label.setTextColor(Color.WHITE);
        row.addView(label);

        TextView choice = new TextView(activity);
        choice.setTextSize(12);
        choice.setTextColor(Color.rgb(80, 160, 255));
        choice.setText(selectedLabel(activity) + " \u25be");
        choice.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        choice.setSingleLine(true);
        choice.setEllipsize(TextUtils.TruncateAt.END);
        choice.setPadding(dp(activity, 6), 0, 0, 0);
        choice.setOnClickListener(view -> showChoices(activity, row, choice));
        row.addView(choice, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.MATCH_PARENT, 1));
        row.setOnClickListener(view -> showChoices(activity, row, choice));

        LinearLayout cell = new LinearLayout(activity);
        cell.addView(row, new LinearLayout.LayoutParams(
                AboutPage.settingsLabelWidth(activity) + dp(activity, 70),
                ViewGroup.LayoutParams.MATCH_PARENT));

        GridLayout.LayoutParams position = new GridLayout.LayoutParams();
        position.width = 0;
        position.height = dp(activity, 54);
        position.columnSpec = GridLayout.spec(0, 1f);
        position.rowSpec = GridLayout.spec(4);
        int margin = dp(activity, 3);
        position.setMargins(margin, margin, margin, margin);
        grid.addView(cell, position);
    }

    private static void showChoices(Activity activity, LinearLayout row, TextView choice) {
        String[] labels = { "Ask every time", "Top screen (Display 0)",
                "Bottom screen (Display 4)", "Opposite screen" };
        DarkDropdown.show(activity, row, labels, selectedIndex(activity), selected -> {
            SharedPreferences.Editor editor = activity.getSharedPreferences(PREFS, 0).edit();
            if (selected == 0) editor.remove(KEY);
            else if (selected == 3) editor.putString(KEY, "opposite");
            else {
                String displayId = selected == 1 ? "0" : "4";
                editor.putString(KEY, displayId);
                editor.putString(LAUNCH_DISPLAY_KEY, displayId);
            }
            editor.apply();
            choice.setText(selectedLabel(activity) + " \u25be");
        });
    }

    public static Integer preferredDisplay(Activity activity, List<?> displays) {
        String selected = activity.getSharedPreferences(PREFS, 0).getString(KEY, null);
        if (selected == null) return null;
        if ("opposite".equals(selected)) {
            Display current = activity.getDisplay();
            if (current == null) return null;
            int currentId = current.getDisplayId();
            int targetId = currentId == 0 ? 4 : currentId == 4 ? 0 : -1;
            for (Object available : displays) {
                int id = ((Display) available).getDisplayId();
                if (id == targetId) return id;
            }
            if (targetId == -1) {
                for (Object available : displays) {
                    int id = ((Display) available).getDisplayId();
                    if (id != currentId) return id;
                }
            }
            return null;
        }
        int id;
        try {
            id = Integer.parseInt(selected);
        } catch (NumberFormatException exception) {
            return null;
        }
        for (Object available : displays) {
            if (((Display) available).getDisplayId() == id) return id;
        }
        return null;
    }

    private static int selectedIndex(Activity activity) {
        String selected = activity.getSharedPreferences(PREFS, 0).getString(KEY, null);
        return "0".equals(selected) ? 1 : "4".equals(selected) ? 2
                : "opposite".equals(selected) ? 3 : 0;
    }

    private static String selectedLabel(Activity activity) {
        int index = selectedIndex(activity);
        return index == 1 ? "Top (0)" : index == 2 ? "Bottom (4)"
                : index == 3 ? "Opposite" : "Ask";
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
