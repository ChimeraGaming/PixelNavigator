package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Method;

public final class GameLibraryUi {
    private GameLibraryUi() {}

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    public static void installSort(Activity activity, LinearLayout body, Object system, String category) {
        if (body.getChildCount() == 0) return;
        View back = body.getChildAt(0);
        body.removeViewAt(0);

        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.addView(back, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(activity, 38)));
        row.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1));

        TextView sort = new TextView(activity);
        sort.setGravity(Gravity.CENTER);
        sort.setTextSize(12);
        sort.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        sort.setTextColor(Color.rgb(123, 189, 231));
        sort.setPadding(dp(activity, 10), 0, dp(activity, 10), 0);
        sort.setText("Sort By: " + LibraryOrder.mode(activity));
        GradientDrawable background = new GradientDrawable();
        background.setColor(Color.rgb(2, 7, 17));
        background.setStroke(dp(activity, 1), Color.rgb(35, 55, 68));
        background.setCornerRadius(dp(activity, 4));
        sort.setBackground(background);
        row.addView(sort, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(activity, 38)));
        sort.setOnClickListener(view -> {
            String[] labels = {"Recent", "Alphanumerical"};
            int selected = "Recent".equals(LibraryOrder.mode(activity)) ? 0 : 1;
            DarkDropdown.show(activity, sort, labels, selected, index -> {
                LibraryOrder.setMode(activity, labels[index]);
                try {
                    Method show = activity.getClass().getDeclaredMethod(
                            "showGames", system.getClass(), String.class);
                    show.setAccessible(true);
                    show.invoke(activity, system, category);
                } catch (ReflectiveOperationException error) {
                    Toast.makeText(activity, "Could not refresh games", Toast.LENGTH_SHORT).show();
                }
            });
        });
        body.addView(row, 0, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }
}
