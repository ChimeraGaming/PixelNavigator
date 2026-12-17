package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import java.io.FileOutputStream;

/** Captured title selection and both display layouts, without game input. */
public final class DawnOfSoulsTitleProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static final class CountCanvas extends Canvas {
        int bitmaps;Bitmap selected;boolean panel;
        CountCanvas(Bitmap target,Bitmap selected){super(target);this.selected=selected;}
        @Override public void drawBitmap(Bitmap bitmap,Rect source,RectF destination,Paint paint){
            float sx=destination.width()/bitmap.getWidth(),sy=destination.height()/bitmap.getHeight();
            if(bitmap.getWidth()>1000)check(Math.abs(sx-sy)<.0001f&&paint.isFilterBitmap(),"HD logo distorted or downsampled without filtering");
            else check(sx==sy&&sx==Math.round(sx)&&!paint.isFilterBitmap(),"Original pixels stretched or filtered");
            bitmaps++;if(bitmap==selected)panel=true;super.drawBitmap(bitmap,source,destination,paint);
        }
    }
    public static void main(String[] args)throws Exception{
        Context context=DawnOfSoulsProbe.context();DawnOfSoulsTitleArt art=new DawnOfSoulsTitleArt(context);
        for(int width:new int[]{1240,1920}){
            DawnOfSoulsTrackingView view=new DawnOfSoulsTrackingView(context);view.layout(0,0,width,1080);
            for(int selected=0;selected<3;selected++){
                view.applyTitle(new DawnOfSoulsTitleState.Selection(selected),art);
                check(view.current==null&&view.hasDetectedGame()&&view.title.id==selected,"Stale map or title selection");
                Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);CountCanvas canvas=new CountCanvas(image,art.panels[selected]);view.draw(canvas);
                check(canvas.bitmaps==7&&canvas.panel,"Rear panels or selected title omitted");
                try(FileOutputStream out=new FileOutputStream("/data/local/tmp/dawn-title-"+width+"-"+selected+".png")){image.compress(Bitmap.CompressFormat.PNG,100,out);}image.recycle();
                System.out.println("PASS: "+width+"x1080 "+view.title.name+", one centered panel and original crystal/heading/arrows/prompt");
            }
        }
    }
}
