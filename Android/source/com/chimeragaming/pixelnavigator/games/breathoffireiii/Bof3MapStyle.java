package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.content.res.ColorStateList;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import java.lang.reflect.Field;

public final class Bof3MapStyle {
    private static final String KEY = "game.breath_of_fire_iii.map_style";
    private Bof3MapStyle() {}

    public static boolean rendering(Context context) {
        return "rendering".equals(preferences(context).getString(KEY, "collision"));
    }

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("pixelnavigator_settings", Context.MODE_PRIVATE);
    }

    public static void attach(Object hud, LinearLayout parent) {
        try {
            Field gameField = hud.getClass().getDeclaredField("game");
            gameField.setAccessible(true);
            Object game = gameField.get(hud);
            if (!"breath_of_fire_iii".equals(game.getClass().getMethod("getId").invoke(game))) return;
            Context context = parent.getContext();
            float density = context.getResources().getDisplayMetrics().density;
            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(0, (int)(8 * density), 0, (int)(8 * density));
            TextView label = new TextView(context);
            label.setText("Map Style");
            label.setTextSize(13);
            label.setTextColor(Color.rgb(224, 230, 235));
            row.addView(label);
            Spinner dropdown = new Spinner(context, Spinner.MODE_DROPDOWN);
            ArrayAdapter<String> adapter = new ArrayAdapter<String>(context,
                    android.R.layout.simple_spinner_item,
                    new String[]{"Collision Map", "3D Rendering Map"}) {
                public View getView(int position, View recycled, ViewGroup group) {
                    TextView text = (TextView)super.getView(position, recycled, group);
                    text.setTextColor(Color.rgb(224, 230, 235));
                    text.setTextSize(16);
                    return text;
                }
                public View getDropDownView(int position, View recycled, ViewGroup group) {
                    TextView text = (TextView)super.getDropDownView(position, recycled, group);
                    text.setTextColor(Color.rgb(224, 230, 235));
                    text.setBackgroundColor(Color.rgb(2, 7, 17));
                    text.setTextSize(16);
                    text.setMinimumHeight((int)(48 * density));
                    return text;
                }
            };
            adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            dropdown.setAdapter(adapter);
            dropdown.setBackgroundTintList(ColorStateList.valueOf(Color.rgb(224, 230, 235)));
            dropdown.setPopupBackgroundDrawable(new ColorDrawable(Color.rgb(2, 7, 17)));
            dropdown.setSelection(rendering(context) ? 1 : 0, false);
            dropdown.setMinimumHeight((int)(48 * density));
            dropdown.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
                public void onItemSelected(AdapterView<?> p, View view, int position, long id) {
                    String value = position == 1 ? "rendering" : "collision";
                    if (value.equals(preferences(context).getString(KEY, "collision"))) return;
                    preferences(context).edit().putString(KEY, value).apply();
                    try {
                        Field sourceField = hud.getClass().getDeclaredField("telemetrySource");
                        sourceField.setAccessible(true);
                        Object source = sourceField.get(hud);
                        if (source != null) source.getClass().getMethod("onCompanionSettingsChanged").invoke(source);
                    } catch (ReflectiveOperationException ignored) { }
                }
                public void onNothingSelected(AdapterView<?> p) { }
            });
            row.addView(dropdown, new LinearLayout.LayoutParams(-1, -2));
            parent.addView(row);
        } catch (ReflectiveOperationException failure) {
            throw new IllegalStateException("BOF3 map settings could not be created", failure);
        }
    }
}
