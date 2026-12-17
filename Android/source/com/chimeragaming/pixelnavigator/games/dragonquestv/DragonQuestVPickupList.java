package com.chimeragaming.pixelnavigator.games.dragonquestv;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.*;
import java.util.*;

/** Remaining native pickups in registration order, with collected rows removed. */
final class DragonQuestVPickupList extends ScrollView {
 final LinearLayout rows;final LinkedHashMap<Integer,TextView> entries=new LinkedHashMap<>();String fieldKey="";int maxWidthPixels=Integer.MAX_VALUE;
 DragonQuestVPickupList(Context context){super(context);setFillViewport(false);setClipToPadding(false);setOverScrollMode(OVER_SCROLL_IF_CONTENT_SCROLLS);setContentDescription("Uncollected items");rows=new LinearLayout(context);rows.setOrientation(LinearLayout.VERTICAL);rows.setPadding(0,dp(3),0,dp(3));addView(rows,new ScrollView.LayoutParams(-1,-2));setBackground(null);setVisibility(GONE);}
 int dp(float n){return Math.round(n*getResources().getDisplayMetrics().density);}
 void update(String field,List<DragonQuestVAtlas.Pickup> pickups){
  if(!fieldKey.equals(field)){entries.clear();rows.removeAllViews();fieldKey=field;scrollTo(0,0);}
  Set<Integer> keep=new HashSet<>();for(DragonQuestVAtlas.Pickup pickup:pickups)keep.add(pickup.flag);
  for(Iterator<Map.Entry<Integer,TextView>> it=entries.entrySet().iterator();it.hasNext();){Map.Entry<Integer,TextView> entry=it.next();if(!keep.contains(entry.getKey())){rows.removeView(entry.getValue());it.remove();}}
  for(int i=0;i<pickups.size();i++){
   DragonQuestVAtlas.Pickup pickup=pickups.get(i);TextView row=entries.get(pickup.flag);
   if(row==null){row=new TextView(getContext());row.setTextSize(14);row.setTextColor(Color.rgb(229,239,246));row.setGravity(android.view.Gravity.CENTER_VERTICAL);row.setPadding(dp(12),dp(5),dp(12),dp(5));row.setMinHeight(dp(32));GradientDrawable dot=new GradientDrawable();dot.setShape(GradientDrawable.OVAL);dot.setColor(pickup.color);dot.setSize(dp(8),dp(8));row.setCompoundDrawablesWithIntrinsicBounds(dot,null,null,null);row.setCompoundDrawablePadding(dp(9));entries.put(pickup.flag,row);}
   if(!pickup.label.contentEquals(row.getText()))row.setText(pickup.label);android.graphics.drawable.Drawable icon=row.getCompoundDrawables()[0];if(icon instanceof GradientDrawable)((GradientDrawable)icon).setColor(pickup.color);if(rows.indexOfChild(row)!=i){if(row.getParent()==rows)rows.removeView(row);rows.addView(row,i,new LinearLayout.LayoutParams(-1,-2));}
  }
  int visibility=pickups.isEmpty()?GONE:VISIBLE;if(getVisibility()!=visibility)setVisibility(visibility);
 }
 @Override protected void onMeasure(int widthSpec,int heightSpec){int width=View.MeasureSpec.getSize(widthSpec);if(width>maxWidthPixels)widthSpec=View.MeasureSpec.makeMeasureSpec(maxWidthPixels,View.MeasureSpec.getMode(widthSpec));int height=View.MeasureSpec.getSize(heightSpec);if(height>0)heightSpec=View.MeasureSpec.makeMeasureSpec(Math.max(dp(36),Math.round(height*.4f)),View.MeasureSpec.AT_MOST);super.onMeasure(widthSpec,heightSpec);}
}
