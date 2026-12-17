package com.chimeragaming.pixelnavigator.games.megamanbn1;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import java.lang.reflect.Field;

/** Shared player marker choice for Battle Network 1 through 6. */
public final class MegaManBnMarkerStyle {
    private static final String KEY="mega_man_battle_network.marker_style";
    private MegaManBnMarkerStyle() {}

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("pixelnavigator_settings",Context.MODE_PRIVATE);
    }
    public static boolean dot(Context context) {
        return "dot".equals(preferences(context).getString(KEY,"player"));
    }
    public static void drawDot(Context context,Canvas canvas,Paint paint,float x,float y) {
        float density=context.getResources().getDisplayMetrics().density;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.BLACK);canvas.drawCircle(x,y,14*density,paint);
        paint.setColor(Color.WHITE);canvas.drawCircle(x,y,11*density,paint);
        paint.setColor(Color.rgb(255,67,178));canvas.drawCircle(x,y,8*density,paint);
        paint.setColor(Color.WHITE);canvas.drawCircle(x,y,3*density,paint);
    }
    public static void attach(Object hud,LinearLayout parent) {
        try {
            Field gameField=hud.getClass().getDeclaredField("game");gameField.setAccessible(true);
            Object game=gameField.get(hud);
            String id=(String)game.getClass().getMethod("getId").invoke(game);
            if(!id.equals("mega_man_battle_network") && !id.startsWith("mega_man_battle_network_"))return;
            Context context=parent.getContext();float density=context.getResources().getDisplayMetrics().density;
            LinearLayout row=new LinearLayout(context);row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(0,(int)(8*density),0,(int)(8*density));
            TextView label=new TextView(context);label.setText("Player marker");label.setTextSize(13);
            label.setTextColor(Color.rgb(224,230,235));row.addView(label);
            Spinner dropdown=new Spinner(context,Spinner.MODE_DROPDOWN);
            ArrayAdapter<String> adapter=new ArrayAdapter<String>(context,android.R.layout.simple_spinner_item,
                    new String[]{"Player sprite","Dot"}) {
                @Override public View getView(int position,View recycled,ViewGroup group) {
                    TextView text=(TextView)super.getView(position,recycled,group);
                    text.setTextColor(Color.rgb(224,230,235));text.setTextSize(16);return text;
                }
                @Override public View getDropDownView(int position,View recycled,ViewGroup group) {
                    TextView text=(TextView)super.getDropDownView(position,recycled,group);
                    text.setTextColor(Color.rgb(224,230,235));text.setTextSize(16);
                    text.setBackgroundColor(Color.rgb(2,7,17));text.setMinimumHeight((int)(48*density));return text;
                }
            };
            adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            dropdown.setAdapter(adapter);
            dropdown.setBackgroundTintList(ColorStateList.valueOf(Color.rgb(224,230,235)));
            dropdown.setPopupBackgroundDrawable(new ColorDrawable(Color.rgb(2,7,17)));
            dropdown.setSelection(dot(context)?1:0,false);
            dropdown.setMinimumHeight((int)(48*density));
            dropdown.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
                @Override public void onItemSelected(AdapterView<?> p,View view,int position,long markerId) {
                    String value=position==1?"dot":"player";
                    if(value.equals(preferences(context).getString(KEY,"player")))return;
                    preferences(context).edit().putString(KEY,value).apply();
                    try {
                        Field field=hud.getClass().getDeclaredField("telemetrySource");field.setAccessible(true);
                        Object source=field.get(hud);
                        if(source!=null)source.getClass().getMethod("onCompanionSettingsChanged").invoke(source);
                    }catch(ReflectiveOperationException ignored) {}
                }
                @Override public void onNothingSelected(AdapterView<?> p) {}
            });
            row.addView(dropdown,new LinearLayout.LayoutParams(-1,-2));parent.addView(row);
        }catch(ReflectiveOperationException failure) {
            throw new IllegalStateException("Battle Network marker setting could not be created",failure);
        }
    }
}
