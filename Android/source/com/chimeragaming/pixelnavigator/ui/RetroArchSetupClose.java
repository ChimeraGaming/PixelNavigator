package com.chimeragaming.pixelnavigator.ui;
import android.app.Activity;import android.graphics.Color;import android.view.*;import android.widget.*;
public final class RetroArchSetupClose{
 private RetroArchSetupClose(){}
 public static void attach(Activity activity,View overlay){
  if(!(overlay.getParent() instanceof FrameLayout))return;FrameLayout parent=(FrameLayout)overlay.getParent();View old=parent.findViewWithTag("retroarch_setup_close");if(old!=null&&old.getParent()==parent)parent.removeView(old);
  TextView close=new TextView(activity);close.setTag("retroarch_setup_close");close.setText("CLOSE");close.setTextSize(15);close.setTextColor(Color.WHITE);close.setGravity(Gravity.CENTER);close.setBackgroundColor(Color.TRANSPARENT);close.setContentDescription("Close RetroArch linking setup");
  float density=activity.getResources().getDisplayMetrics().density;FrameLayout.LayoutParams size=new FrameLayout.LayoutParams(Math.round(92*density),Math.round(48*density),Gravity.TOP|Gravity.RIGHT);size.setMargins(0,Math.round(12*density),Math.round(16*density),0);parent.addView(close,size);
  overlay.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener(){public void onViewAttachedToWindow(View v){}public void onViewDetachedFromWindow(View v){if(close.getParent()==parent)parent.removeView(close);v.removeOnAttachStateChangeListener(this);}});
  RetroArchSetupFlow.attach(activity,overlay);
  close.setOnClickListener(v->{RetroArchSetupFlow.close(activity);if(overlay.getParent() instanceof android.view.ViewGroup)((android.view.ViewGroup)overlay.getParent()).removeView(overlay);try{java.lang.reflect.Field field=activity.getClass().getDeclaredField("networkSetupCard");field.setAccessible(true);if(field.get(activity)==overlay)field.set(activity,null);}catch(Exception ignored){}});
 }
}
