package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.widget.*;

/** Keep search separate from the index and use the available screen width. */
public final class PokemonDexLayout {
    private static int dp(View view,int value){return Math.round(value*view.getResources().getDisplayMetrics().density);}
    public static void card(View view){
        FrameLayout card=(FrameLayout)view;
        LinearLayout row=(LinearLayout)card.getChildAt(0);
        card.setMinimumHeight(dp(card,80));
        card.setPadding(dp(card,10),dp(card,8),dp(card,10),dp(card,8));
        GradientDrawable background=new GradientDrawable();
        background.setColor(Color.rgb(8,17,27));background.setCornerRadius(dp(card,6));
        background.setStroke(dp(card,1),Color.rgb(40,57,69));card.setBackground(background);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setLayoutParams(new FrameLayout.LayoutParams(-1,dp(card,64)));
        View badge=row.getChildAt(0);
        LinearLayout.LayoutParams badgeSize=new LinearLayout.LayoutParams(dp(card,18),dp(card,18));
        badgeSize.rightMargin=dp(card,8);badge.setLayoutParams(badgeSize);
        ImageView sprite=(ImageView)row.getChildAt(1);
        sprite.setLayoutParams(new LinearLayout.LayoutParams(dp(card,56),dp(card,56)));
        LinearLayout labels=(LinearLayout)row.getChildAt(2);
        LinearLayout.LayoutParams labelSize=new LinearLayout.LayoutParams(0,-2,1);
        labelSize.leftMargin=dp(card,10);labels.setLayoutParams(labelSize);
        TextView number=(TextView)labels.getChildAt(0),name=(TextView)labels.getChildAt(1);
        number.setTextSize(11);number.setTextColor(Color.rgb(150,170,183));
        name.setTextSize(16);name.setTypeface(null,Typeface.BOLD);name.setTextColor(Color.WHITE);
        name.setSingleLine(true);name.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout types=(LinearLayout)labels.getChildAt(2);
        types.setPadding(0,dp(card,4),0,0);
        for(int i=0;i<types.getChildCount();i++){
            View type=types.getChildAt(i);
            if(type instanceof TextView){((TextView)type).setTextSize(9);((TextView)type).setSingleLine(true);}
        }
        card.setDefaultFocusHighlightEnabled(false);
    }
    public static void install(GridView grid){
        grid.addOnLayoutChangeListener(new GridGeometry(grid));
    }
    private static final class GridGeometry implements View.OnLayoutChangeListener,Runnable {
        private final GridView grid;
        private final Handler handler=new Handler(Looper.getMainLooper());
        private boolean pending;
        GridGeometry(GridView grid){this.grid=grid;}
        @Override public void onLayoutChange(View view,int left,int top,int right,int bottom,int oldLeft,int oldTop,int oldRight,int oldBottom){
            if(right<=left||bottom<=top||pending)return;
            pending=true;
            // Grid geometry changes during layout can discard the first set of rows.
            handler.post(this);
        }
        @Override public void run(){
            pending=false;
            if(grid.getWidth()<=0||grid.getHeight()<=0)return;
            if(grid.getEmptyView()==null&&grid.getParent() instanceof LinearLayout){
                LinearLayout parent=(LinearLayout)grid.getParent();
                TextView empty=new TextView(grid.getContext());
                empty.setText(grid.getAdapter()!=null&&grid.getAdapter().getCount()>0?"No Pokémon match this search.":"Pokédex data is unavailable for this game.");
                empty.setTextColor(Color.rgb(150,170,183));empty.setTextSize(16);
                empty.setGravity(Gravity.CENTER);empty.setPadding(dp(grid,16),dp(grid,16),dp(grid,16),dp(grid,16));
                parent.addView(empty,new LinearLayout.LayoutParams((LinearLayout.LayoutParams)grid.getLayoutParams()));
                grid.setEmptyView(empty);
            }
            float density=grid.getResources().getDisplayMetrics().density;
            int columns=Math.max(1,Math.min(3,(int)(grid.getWidth()/(240*density))));
            int horizontal=Math.round(10*density),vertical=Math.round(8*density);
            boolean changed=grid.getNumColumns()!=columns||grid.getHorizontalSpacing()!=horizontal||grid.getVerticalSpacing()!=vertical;
            if(grid.getNumColumns()!=columns)grid.setNumColumns(columns);
            if(grid.getHorizontalSpacing()!=horizontal)grid.setHorizontalSpacing(horizontal);
            if(grid.getVerticalSpacing()!=vertical)grid.setVerticalSpacing(vertical);
            grid.setClipToPadding(false);
            if(changed||grid.getChildCount()==0)grid.requestLayout();
        }
    }
}
