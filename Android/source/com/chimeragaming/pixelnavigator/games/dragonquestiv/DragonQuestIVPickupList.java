package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.*;
import java.util.*;

/** Remaining native pickups, kept in map order with no reserved rows for collected items. */
final class DragonQuestIVPickupList extends ScrollView {
    final LinearLayout rows;
    final LinkedHashMap<Integer,TextView> entries=new LinkedHashMap<>();
    final HashMap<Integer,Integer> colors=new HashMap<>();
    String fieldKey="";int maxWidthPixels=Integer.MAX_VALUE;
    DragonQuestIVPickupList(Context context){
        super(context);setFillViewport(false);setClipToPadding(false);setOverScrollMode(OVER_SCROLL_IF_CONTENT_SCROLLS);setVerticalScrollBarEnabled(true);setContentDescription("Uncollected items");
        rows=new LinearLayout(context);rows.setOrientation(LinearLayout.VERTICAL);rows.setPadding(0,dp(3),0,dp(3));addView(rows,new ScrollView.LayoutParams(-1,-2));
        setBackground(null);setVisibility(GONE);
    }
    int dp(float value){return Math.round(value*getResources().getDisplayMetrics().density);}
    static int color(DragonQuestIVState.Pickup pickup){return pickup.kind==2?Color.rgb(255,208,55):pickup.kind==3?Color.rgb(255,139,62):Color.rgb(74,224,255);}
    void update(DragonQuestIVState.Snapshot snapshot){
        if(snapshot==null||!snapshot.hasPickups||!snapshot.hasFlags()){if(!entries.isEmpty()){entries.clear();colors.clear();rows.removeAllViews();fieldKey="";scrollTo(0,0);}if(getVisibility()!=GONE)setVisibility(GONE);return;}
        if(!fieldKey.equals(snapshot.fieldKey)){entries.clear();colors.clear();rows.removeAllViews();fieldKey=snapshot.fieldKey;scrollTo(0,0);}
        ArrayList<DragonQuestIVState.Pickup> remaining=new ArrayList<>();HashSet<Integer> keep=new HashSet<>();
        for(DragonQuestIVState.Pickup pickup:snapshot.pickups)if(!snapshot.isClaimed(pickup.flag)){remaining.add(pickup);keep.add(pickup.slot);}
        for(Iterator<Map.Entry<Integer,TextView>> it=entries.entrySet().iterator();it.hasNext();){Map.Entry<Integer,TextView> entry=it.next();if(!keep.contains(entry.getKey())){rows.removeView(entry.getValue());colors.remove(entry.getKey());it.remove();}}
        for(int index=0;index<remaining.size();index++){
            DragonQuestIVState.Pickup pickup=remaining.get(index);TextView row=entries.get(pickup.slot);
            if(row==null){
                row=new TextView(getContext());row.setTextSize(14);row.setTextColor(Color.rgb(229,239,246));row.setGravity(android.view.Gravity.CENTER_VERTICAL);row.setPadding(dp(12),dp(5),dp(12),dp(5));row.setTag(Integer.valueOf(pickup.slot));row.setMinHeight(dp(32));
                entries.put(pickup.slot,row);
            }
            String label=pickup.label();if(!label.contentEquals(row.getText()))row.setText(label);
            int tint=color(pickup);Integer old=colors.get(pickup.slot);if(!(old instanceof Integer)||((Integer)old).intValue()!=tint){GradientDrawable dot=new GradientDrawable();dot.setShape(GradientDrawable.OVAL);dot.setColor(tint);dot.setSize(dp(8),dp(8));row.setCompoundDrawablesWithIntrinsicBounds(dot,null,null,null);row.setCompoundDrawablePadding(dp(9));colors.put(pickup.slot,Integer.valueOf(tint));}
            if(rows.indexOfChild(row)!=index){if(row.getParent()==rows)rows.removeView(row);rows.addView(row,index,new LinearLayout.LayoutParams(-1,-2));}
        }
        int visibility=remaining.isEmpty()?GONE:VISIBLE;if(getVisibility()!=visibility)setVisibility(visibility);
    }
    @Override protected void onMeasure(int widthSpec,int heightSpec){
        int width=View.MeasureSpec.getSize(widthSpec);if(width>0&&width>maxWidthPixels)widthSpec=View.MeasureSpec.makeMeasureSpec(maxWidthPixels,View.MeasureSpec.getMode(widthSpec));
        int available=View.MeasureSpec.getSize(heightSpec);if(available>0)heightSpec=View.MeasureSpec.makeMeasureSpec(Math.max(dp(36),Math.round(available*.4f)),View.MeasureSpec.AT_MOST);
        super.onMeasure(widthSpec,heightSpec);
    }
}
