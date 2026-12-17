package com.chimeragaming.pixelnavigator.games.finalfantasyiv;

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
import android.widget.FrameLayout;
import android.widget.TextView;
import java.io.IOException;
import java.io.InputStream;

/** Supplied waiting artwork, fitted without cropping on either display. */
public final class FinalFantasyIVWaitingArt {
    final Bitmap artwork;
    private final Context context;
    private final Paint paint=new Paint(Paint.FILTER_BITMAP_FLAG);

    FinalFantasyIVWaitingArt(Context context){
        this.context=context;Bitmap loaded=null;
        try(InputStream input=context.getAssets().open("shared/final_fantasy_iv_advance/waiting.png")){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
            options.inPreferredConfig=Bitmap.Config.ARGB_8888;loaded=BitmapFactory.decodeStream(input,null,options);
        }catch(IOException missing){}
        artwork=loaded;
    }
    private static boolean top(View view){
        Display display=view.getDisplay();
        if(display==null&&view.getContext() instanceof Activity)display=((Activity)view.getContext()).getDisplay();
        return display==null||display.getDisplayId()==0;
    }
    private int dp(float value){return Math.round(value*context.getResources().getDisplayMetrics().density);}
    void draw(Canvas canvas,View view){
        canvas.drawColor(Color.BLACK);
        if(artwork==null)return;
        float upper=dp(top(view)?44:8),lower=dp(70);
        float available=Math.max(1,view.getHeight()-upper-lower);
        float scale=Math.min(view.getWidth()/(float)artwork.getWidth(),available/artwork.getHeight());
        float width=artwork.getWidth()*scale,height=artwork.getHeight()*scale;
        float left=(view.getWidth()-width)/2,above=upper+(available-height)/2;
        canvas.drawBitmap(artwork,null,new RectF(left,above,left+width,above+height),paint);
    }
    public static void configure(View tracker,TextView message){
        if(!(tracker instanceof FinalFantasyIVTrackingView))return;
        FinalFantasyIVTrackingView view=(FinalFantasyIVTrackingView)tracker;
        if(view.waitingArt.artwork==null)return;
        String original=message.getText().toString();
        String warning="Make sure AYN Dashboard is not showing on the bottom screen.";
        message.setContentDescription(original);message.setBackgroundColor(Color.TRANSPARENT);
        message.setTextSize(14);message.setPadding(16,8,16,8);
        FrameLayout.LayoutParams layout=new FrameLayout.LayoutParams(-1,-2,Gravity.TOP|Gravity.CENTER_HORIZONTAL);
        message.setLayoutParams(layout);
        Runnable update=()->{String text=top(view)?warning:"";if(!message.getText().toString().equals(text))message.setText(text);};
        update.run();message.addOnLayoutChangeListener((v,l,t,r,b,ol,ot,or,ob)->update.run());
    }
}
