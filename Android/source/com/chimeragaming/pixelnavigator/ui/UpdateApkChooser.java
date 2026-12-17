package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.List;

public final class UpdateApkChooser {
    private static final int BACKGROUND = Color.rgb(2, 7, 17);
    private UpdateApkChooser() {}
    public static void begin(Activity activity, Object update) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        try {
            List<ReleaseApkCatalog.Entry> choices = ReleaseApkBridge.choices(update);
            if (choices.isEmpty()) { download(activity, update); return; }
            if (!ReleaseApkCatalog.requiresChoice(choices)) {
                download(activity, ReleaseApkBridge.selected(update, ReleaseApkCatalog.select(choices, 0)));
                return;
            }
            show(activity, update, choices);
        } catch (Exception error) { failed(activity, error); }
    }
    private static void show(Activity activity, Object update, List<ReleaseApkCatalog.Entry> choices) {
        Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout content = new LinearLayout(activity);
        content.setOrientation(LinearLayout.VERTICAL); content.setBackgroundColor(BACKGROUND);
        int padding = dp(activity, 16);
        TextView title = text(activity, "Choose an APK", 20);
        title.setTypeface(Typeface.DEFAULT_BOLD); title.setPadding(padding, padding, padding, dp(activity, 8));
        content.addView(title);
        TextView description = text(activity, "Select the file to download and install.", 14);
        description.setPadding(padding, 0, padding, padding); content.addView(description);
        ListView list = new ListView(activity);
        list.setDivider(new ColorDrawable(Color.rgb(41, 61, 77))); list.setDividerHeight(dp(activity, 1));
        list.setAdapter(new BaseAdapter() {
            public int getCount() { return choices.size(); }
            public Object getItem(int position) { return choices.get(position); }
            public long getItemId(int position) { return position; }
            public boolean areAllItemsEnabled() { return false; }
            public boolean isEnabled(int position) { return choices.get(position).available(); }
            public View getView(int position, View recycled, ViewGroup parent) {
                ReleaseApkCatalog.Entry entry = choices.get(position);
                TextView row = recycled instanceof TextView ? (TextView) recycled : text(activity, "", 16);
                row.setText(entry.name + "\n" + entry.detail());
                row.setTextColor(entry.available() ? Color.WHITE : Color.GRAY);
                row.setPadding(padding, dp(activity, 12), padding, dp(activity, 12));
                row.setMinHeight(dp(activity, 64)); row.setSingleLine(false);
                row.setEllipsize(null); row.setHorizontallyScrolling(false);
                row.setContentDescription(entry.name + ", " + entry.detail());
                return row;
            }
        });
        list.setOnItemClickListener((parent, row, position, id) -> {
            try {
                Object selected = ReleaseApkBridge.selected(update, ReleaseApkCatalog.select(choices, position));
                dialog.dismiss(); download(activity, selected);
            } catch (Exception error) { failed(activity, error); }
        });
        content.addView(list, new LinearLayout.LayoutParams(-1, 0, 1));
        Button cancel = new Button(activity);
        cancel.setText("Cancel"); cancel.setAllCaps(false); cancel.setTextColor(Color.WHITE);
        cancel.setBackgroundColor(Color.rgb(24, 39, 55)); cancel.setMinHeight(dp(activity, 48));
        cancel.setOnClickListener(view -> dialog.dismiss());
        content.addView(cancel, new LinearLayout.LayoutParams(-1, dp(activity, 48)));
        dialog.setContentView(content); dialog.setCanceledOnTouchOutside(false); dialog.show();
        int width = activity.getWindow().getDecorView().getWidth();
        int height = activity.getWindow().getDecorView().getHeight();
        if (width <= 0) width = activity.getResources().getDisplayMetrics().widthPixels;
        if (height <= 0) height = activity.getResources().getDisplayMetrics().heightPixels;
        dialog.getWindow().setBackgroundDrawableResource(activity.getResources().getIdentifier(
                "pixel_dialog_background", "drawable", activity.getPackageName()));
        dialog.getWindow().setLayout(Math.round(width * .90f), Math.round(height * .80f));
    }
    private static TextView text(Activity activity, String value, float size) {
        TextView view = new TextView(activity); view.setText(value); view.setTextSize(size); view.setTextColor(Color.WHITE);
        return view;
    }
    private static int dp(Activity activity, int value) { return Math.round(value * activity.getResources().getDisplayMetrics().density); }
    private static void download(Activity activity, Object update) throws ReflectiveOperationException {
        Method method = activity.getClass().getDeclaredMethod("downloadSelectedUpdate", update.getClass());
        method.setAccessible(true); method.invoke(activity, update);
    }
    private static void failed(Activity activity, Exception error) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        Throwable cause = error;
        if (error instanceof InvocationTargetException) cause = ((InvocationTargetException) error).getTargetException();
        ErrorExplainer.show(activity, "APK download unavailable", String.valueOf(cause));
    }
}
