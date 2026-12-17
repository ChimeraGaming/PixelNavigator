package com.chimeragaming.pixelnavigator.ui;
import android.app.Activity;import android.graphics.Color;import android.view.*;import android.widget.*;
public final class SetupPageClose {
 private SetupPageClose(){}
 public static void show(Activity activity,View content,Runnable exit){FrameLayout frame=new FrameLayout(activity);frame.addView(content,new FrameLayout.LayoutParams(-1,-1));add(activity,frame,exit);activity.setContentView(frame);}
 public static void add(Activity activity,FrameLayout frame,Runnable exit){float density=activity.getResources().getDisplayMetrics().density;TextView close=new TextView(activity);close.setTag("setup_page_close");close.setText("CLOSE");close.setTextSize(15);close.setTextColor(Color.WHITE);close.setGravity(Gravity.CENTER);close.setBackgroundColor(Color.TRANSPARENT);close.setContentDescription("Close setup");FrameLayout.LayoutParams size=new FrameLayout.LayoutParams(Math.round(92*density),Math.round(48*density),Gravity.TOP|Gravity.RIGHT);size.topMargin=Math.round(12*density);size.rightMargin=Math.round(16*density);frame.addView(close,size);close.setOnClickListener(v->exit.run());}
}
