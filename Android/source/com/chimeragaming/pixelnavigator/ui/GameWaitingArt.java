package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.Display;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.TextView;
import java.io.IOException;
import java.io.InputStream;

/** Fit supplied artwork around shared launch controls on either display. */
public final class GameWaitingArt {
    private static final String WARNING="Make sure AYN Dashboard is not showing on the bottom screen.";
    private final Bitmap artwork;
    private final Context context;
    private final int backgroundColor,foregroundColor;
    private final Paint paint=new Paint(Paint.FILTER_BITMAP_FLAG);
    private TextView readiness;
    private View tracker;
    private View.OnLayoutChangeListener listener;
    private String instruction="",original="";

    public GameWaitingArt(Context context,String assetPath,int backgroundColor,int foregroundColor){
        this.context=context;this.backgroundColor=backgroundColor;this.foregroundColor=foregroundColor;Bitmap loaded=null;
        if(assetPath!=null&&assetPath.startsWith("shared/")&&!assetPath.contains(".."))try(InputStream input=context.getAssets().open(assetPath)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPreferredConfig=Bitmap.Config.ARGB_8888;
            loaded=BitmapFactory.decodeStream(input,null,options);
        }catch(IOException missing){}
        artwork=loaded;
    }
    public boolean hasArtwork(){return artwork!=null;}
    private static boolean top(View view){
        Display display=view.getDisplay();
        if(display==null&&view.getContext() instanceof Activity)display=((Activity)view.getContext()).getWindowManager().getDefaultDisplay();
        if(display==null){WindowManager windows=(WindowManager)view.getContext().getSystemService(Context.WINDOW_SERVICE);if(windows!=null)display=windows.getDefaultDisplay();}
        return display==null||display.getDisplayId()==0;
    }
    private int dp(float value){return Math.round(value*context.getResources().getDisplayMetrics().density);}
    public void draw(Canvas canvas,View view){
        canvas.drawColor(backgroundColor);if(artwork==null||view.getWidth()<=0||view.getHeight()<=0)return;
        boolean upper=top(view);int textHeight=0;
        if(readiness!=null&&readiness.getVisibility()==View.VISIBLE&&readiness.length()>0){
            int minimum=instruction.isEmpty()?dp(44):dp(upper?80:56);textHeight=Math.max(readiness.getHeight(),minimum);
        }
        float[] area=fitBounds(view.getWidth(),view.getHeight(),artwork.getWidth(),artwork.getHeight(),context.getResources().getDisplayMetrics().density,upper,textHeight);
        if(area[2]>area[0]&&area[3]>area[1])canvas.drawBitmap(artwork,null,new RectF(area[0],area[1],area[2],area[3]),paint);
    }
    public void configureReadiness(View view,TextView message){
        if(artwork==null)return;
        if(readiness!=null&&listener!=null)readiness.removeOnLayoutChangeListener(listener);
        tracker=view;readiness=message;original=message.getText().toString();
        message.setBackgroundColor(Color.TRANSPARENT);message.setTextColor(foregroundColor);message.setTextSize(14);
        message.setGravity(Gravity.CENTER);message.setPadding(dp(16),dp(8),dp(16),dp(8));
        message.setLayoutParams(new FrameLayout.LayoutParams(-1,-2,Gravity.TOP|Gravity.CENTER_HORIZONTAL));
        listener=(v,l,t,r,b,ol,ot,or,ob)->refresh();message.addOnLayoutChangeListener(listener);refresh();
    }
    public void updateReadiness(String instruction){this.instruction=instruction==null?"":instruction;refresh();}
    private void refresh(){
        if(readiness==null||tracker==null)return;String text=readinessText(top(tracker),instruction);
        if(!readiness.getText().toString().equals(text))readiness.setText(text);
        readiness.setContentDescription(text.isEmpty()?original:text);tracker.invalidate();
    }
    static String readinessText(boolean top,String instruction){
        if(instruction==null||instruction.isEmpty())return top?WARNING:"";
        return top?WARNING+"\n"+instruction:instruction;
    }
    static float[] fitBounds(int width,int height,int imageWidth,int imageHeight,float density,boolean top,int textHeight){
        if(width<=0||height<=0||imageWidth<=0||imageHeight<=0||density<=0)return new float[]{0,0,0,0};
        float upper=Math.min(height,Math.max((top?44:8)*density,textHeight>0?textHeight+8*density:0));
        float lower=Math.min(Math.max(0,height-upper),70*density),available=Math.max(0,height-upper-lower);
        float scale=Math.min(width/(float)imageWidth,available/imageHeight),w=imageWidth*scale,h=imageHeight*scale;
        float left=(width-w)/2,above=upper+(available-h)/2;return new float[]{left,above,left+w,above+h};
    }
}
