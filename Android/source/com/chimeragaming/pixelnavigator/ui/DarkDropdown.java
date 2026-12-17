package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.PopupWindow;
import android.widget.TextView;

public final class DarkDropdown {
    public interface OnSelect {
        void select(int index);
    }

    private DarkDropdown() { }

    public static void show(Activity activity, View anchor, String[] labels,
            int selectedIndex, OnSelect onSelect) {
        LinearLayout options = new LinearLayout(activity);
        options.setOrientation(LinearLayout.VERTICAL);
        int inset = dp(activity, 5);
        options.setPadding(inset, inset, inset, inset);

        int textColor = Color.rgb(201, 209, 217);
        int selectedColor = Color.rgb(88, 166, 255);
        for (int index = 0; index < labels.length; index++) {
            TextView option = new TextView(activity);
            option.setText(labels[index]);
            option.setTextSize(14);
            option.setTextColor(index == selectedIndex ? selectedColor : textColor);
            option.setGravity(Gravity.CENTER_VERTICAL);
            option.setPadding(dp(activity, 14), 0, dp(activity, 12), 0);
            if (index == selectedIndex) {
                option.setTypeface(null, Typeface.BOLD);
                GradientDrawable selected = new GradientDrawable();
                selected.setColor(Color.rgb(10, 32, 51));
                selected.setCornerRadius(dp(activity, 4));
                option.setBackground(selected);
            }
            options.addView(option, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 42)));
        }

        int width = dp(activity, labels.length > 2 ? 245 : 155);
        int height = dp(activity, labels.length * 42 + 10);
        PopupWindow popup = new PopupWindow(options, width, height, true);
        GradientDrawable background = new GradientDrawable();
        background.setColor(Color.rgb(2, 7, 17));
        background.setStroke(dp(activity, 1), Color.rgb(40, 78, 99));
        background.setCornerRadius(dp(activity, 6));
        popup.setBackgroundDrawable(background);
        popup.setElevation(dp(activity, 8));
        popup.setOutsideTouchable(true);

        for (int index = 0; index < options.getChildCount(); index++) {
            final int choice = index;
            options.getChildAt(index).setOnClickListener(view -> {
                popup.dismiss();
                onSelect.select(choice);
            });
        }
        Point screen = new Point();
        activity.getDisplay().getRealSize(screen);
        int[] location = new int[2];
        anchor.getLocationOnScreen(location);
        int edge = dp(activity, 8);
        int x = Math.max(edge, Math.min(location[0] + anchor.getWidth() - width,
                screen.x - width - edge));
        int below = location[1] + anchor.getHeight() + dp(activity, 2);
        int y = below + height <= screen.y - edge
                ? below : location[1] - height - dp(activity, 2);
        y = Math.max(edge, y);
        popup.showAtLocation(anchor, Gravity.TOP | Gravity.LEFT, x, y);
    }

    public static void showMapView(Activity activity, View anchor, TextView value,
            PopupMenu.OnMenuItemClickListener listener) {
        String[] labels = { "Full Map", "Fit Map" };
        PopupMenu menu = new PopupMenu(activity, anchor);
        MenuItem[] items = new MenuItem[labels.length];
        for (int index = 0; index < labels.length; index++) {
            items[index] = menu.getMenu().add(labels[index]);
        }
        int selected = value.getText().toString().startsWith("Fit") ? 1 : 0;
        show(activity, anchor, labels, selected,
                index -> listener.onMenuItemClick(items[index]));
    }

    public static void showMenu(Activity activity, View anchor, PopupMenu menu,
            PopupMenu.OnMenuItemClickListener listener) {
        int count = menu.getMenu().size();
        String[] labels = new String[count];
        MenuItem[] items = new MenuItem[count];
        for (int index = 0; index < count; index++) {
            items[index] = menu.getMenu().getItem(index);
            labels[index] = items[index].getTitle().toString();
        }
        show(activity, anchor, labels, -1,
                index -> listener.onMenuItemClick(items[index]));
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
