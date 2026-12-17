package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Color;
import java.io.InputStream;

/** Original title artwork with the current choice given the center of the screen. */
final class DawnOfSoulsTitleArt {
    final Bitmap crystals,heading,prompt,left,right;
    final Bitmap[] panels=new Bitmap[3],hdLogos=new Bitmap[3];final Paint paint=new Paint();
    final Paint hdPaint=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG|Paint.DITHER_FLAG);
    DawnOfSoulsTitleArt(Context context)throws Exception{
        crystals=image(context,"crystals.png",240,160);heading=image(context,"heading.png",104,25);
        prompt=image(context,"prompt.png",232,24);left=image(context,"left.png",24,24);right=image(context,"right.png",24,24);
        for(int i=0;i<3;i++)panels[i]=image(context,"selection-"+i+".png",144,56);
        hdLogos[0]=hd(context,"final-fantasy-i-hd.png",1375,442);
        hdLogos[1]=hd(context,"final-fantasy-ii-hd.png",1375,471);
        hdLogos[2]=hd(context,"bestiary-supplied-hd.png",1501,551);
        paint.setFilterBitmap(false);
    }
    static Bitmap image(Context context,String name,int width,int height)throws Exception{
        try(InputStream input=context.getAssets().open("games/"+DawnOfSoulsAtlas.GAME+"/menu/"+name)){
            Bitmap image=BitmapFactory.decodeStream(input);
            if(image==null||image.getWidth()!=width||image.getHeight()!=height)throw new IllegalArgumentException("Invalid title art: "+name);
            return image;
        }
    }
    static Bitmap hd(Context context,String name,int width,int height)throws Exception{
        try(InputStream input=context.getAssets().open("dawn-of-souls-title-hd/"+name)){
            Bitmap image=BitmapFactory.decodeStream(input);
            if(image==null||image.getWidth()!=width||image.getHeight()!=height)throw new IllegalArgumentException("Invalid HD title: "+name);
            return image;
        }
    }
    void draw(Canvas canvas,int width,int height,int selected){
        float unit=Math.max(1,(float)Math.floor(Math.min(width/240f,height/160f))),origin=(width-240*unit)/2;
        float crystalScale=Math.max(1,(float)Math.ceil(Math.max(width/240f,height/160f)));
        draw(canvas,crystals,Math.round((width-240*crystalScale)/2),Math.round((height-160*crystalScale)/2),crystalScale);
        draw(canvas,heading,origin+4*unit,3*unit,unit);
        float panelUnit=Math.max(1,(float)Math.floor(Math.min(width*.72f/144,height*.5f/56)));
        float panelLeft=Math.round((width-144*panelUnit)/2),panelTop=Math.round((height-56*panelUnit)/2);
        draw(canvas,panels[selected],panelLeft,panelTop,panelUnit);
        {
            RectF inner=new RectF(panelLeft+10*panelUnit,panelTop+10*panelUnit,panelLeft+135*panelUnit,panelTop+47*panelUnit);
            paint.setColor(Color.WHITE);canvas.drawRect(inner,paint);
            Bitmap logo=hdLogos[selected];float fit=Math.min(inner.width()/logo.getWidth(),inner.height()/logo.getHeight());
            float logoWidth=logo.getWidth()*fit,logoHeight=logo.getHeight()*fit;
            canvas.drawBitmap(logo,null,new RectF(inner.centerX()-logoWidth/2,inner.centerY()-logoHeight/2,inner.centerX()+logoWidth/2,inner.centerY()+logoHeight/2),hdPaint);
        }
        draw(canvas,left,panelLeft-25*unit,(height-24*unit)/2,unit);
        draw(canvas,right,panelLeft+144*panelUnit+unit,(height-24*unit)/2,unit);
        draw(canvas,prompt,(width-232*unit)/2,height-28*unit,unit);
    }
    void draw(Canvas canvas,Bitmap image,float x,float y,float scale){
        canvas.drawBitmap(image,null,new RectF(x,y,x+image.getWidth()*scale,y+image.getHeight()*scale),paint);
    }
}
