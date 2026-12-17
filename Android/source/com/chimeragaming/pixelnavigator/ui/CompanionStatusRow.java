package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;

/** Draw the shared header within separate text bounds on either display. */
public final class CompanionStatusRow {
    private CompanionStatusRow() {}

    public static RectF[] bounds(RectF row,float scale,boolean location,boolean items){
        float padding=14*scale,gap=8*scale,width=row.width();
        float title=row.left+width*.32f,status=row.left+width*.52f,map=row.left+width*.80f;
        return new RectF[]{
            new RectF(row.left+padding,row.top,title-gap,row.bottom),
            new RectF(title+gap,row.top,location?status-gap:items?map-gap:row.right-padding,row.bottom),
            new RectF(status+gap,row.top,items?map-gap:row.right-padding,row.bottom),
            new RectF(map+gap,row.top,row.right-padding,row.bottom)
        };
    }

    public static String fit(Paint paint,String value,float width,float size){
        if(value==null||value.length()==0||width<=0)return "";
        paint.setTextSize(size);
        float measured=paint.measureText(value);
        if(measured<=width)return value;
        paint.setTextSize(Math.max(size*.72f,size*width/measured));
        if(paint.measureText(value)<=width)return value;
        float available=width-paint.measureText("...");
        if(available<=0)return "";
        int count=paint.breakText(value,true,available,null);
        if(count>0&&Character.isHighSurrogate(value.charAt(count-1)))count--;
        return value.substring(0,count).trim()+"...";
    }

    private static void text(Canvas canvas,Paint paint,RectF bounds,String value,float size,Paint.Align align){
        paint.setTextAlign(align);
        String visible=fit(paint,value,bounds.width(),size);
        if(visible.length()==0)return;
        Paint.FontMetrics metrics=paint.getFontMetrics();
        float baseline=bounds.centerY()-(metrics.ascent+metrics.descent)/2;
        int saved=canvas.save();canvas.clipRect(bounds);
        canvas.drawText(visible,align==Paint.Align.LEFT?bounds.left:align==Paint.Align.RIGHT?bounds.right:bounds.centerX(),baseline,paint);
        canvas.restoreToCount(saved);
    }

    public static void draw(Canvas canvas,RectF row,Paint paint,String title,String status,String location,String items,boolean wide,float scale){
        if(row.width()<=0||row.height()<=0)return;
        RectF[] parts=bounds(row,scale,location!=null&&!location.isEmpty(),items!=null&&!items.isEmpty());
        paint.setStyle(Paint.Style.FILL);paint.setTypeface(Typeface.DEFAULT_BOLD);paint.setColor(Color.WHITE);
        text(canvas,paint,parts[0],title,(wide?23:20)*scale,Paint.Align.LEFT);
        paint.setTypeface(Typeface.DEFAULT);paint.setColor("Live".equals(status)?Color.rgb(79,205,108):Color.rgb(240,171,45));
        float radius=4*scale;
        canvas.drawCircle(parts[1].left+radius,parts[1].centerY(),radius,paint);
        RectF state=new RectF(parts[1]);state.left+=18*scale;
        text(canvas,paint,state,status,(wide?18:16)*scale,Paint.Align.LEFT);
        paint.setColor(Color.rgb(204,204,204));
        text(canvas,paint,parts[2],location,(wide?18:16)*scale,Paint.Align.CENTER);
        text(canvas,paint,parts[3],items,(wide?18:16)*scale,Paint.Align.RIGHT);
        paint.setTextAlign(Paint.Align.LEFT);
    }
}
