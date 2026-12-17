package com.chimeragaming.pixelnavigator.games.dragonwarrior;

import android.content.Context;
import android.graphics.*;
import java.io.IOException;
import java.io.InputStream;

/** Supplied title logos above the original live selection panel. */
final class DragonWarriorTitleArt {
    private static final float LOGO_SCALE=143f/403f;
    private final Logo[] logos=new Logo[2];
    private final Paint paint=new Paint();
    DragonWarriorTitleArt(Context context)throws IOException{
        paint.setFilterBitmap(false);paint.setAntiAlias(false);
        logos[0]=load(context,"shared/dragon_warrior/title_logo_1.png",7,58);
        logos[1]=load(context,"shared/dragon_warrior/title_logo_2.png",8,66);
    }
    private static Logo load(Context context,String path,int anchorX,int anchorY)throws IOException{
        Bitmap original;
        try(InputStream input=context.getAssets().open(path)){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
            original=BitmapFactory.decodeStream(input,null,options);
        }
        if(original==null)throw new IOException("Title logo unavailable");
        int width=original.getWidth(),height=original.getHeight(),background=original.getPixel(0,0);
        int[] pixels=new int[width*height];original.getPixels(pixels,0,width,0,0,width,height);
        int left=width,top=height,right=0,bottom=0;
        for(int y=0;y<height;y++)for(int x=0;x<width;x++){
            int at=y*width+x;
            if(pixels[at]==background||(pixels[at]>>>24)==0)pixels[at]=0;
            else{left=Math.min(left,x);top=Math.min(top,y);right=Math.max(right,x+1);bottom=Math.max(bottom,y+1);}
        }
        if(left>=right||top>=bottom){original.recycle();throw new IOException("Title logo is empty");}
        Bitmap logo=Bitmap.createBitmap(pixels,top*width+left,width,right-left,bottom-top,Bitmap.Config.ARGB_8888);
        original.recycle();return new Logo(logo,anchorX-left,anchorY-top);
    }
    void draw(Canvas canvas,int width,int height,int part,Bitmap menu){
        float scale=Math.min(width/160f,height/144f),left=(width-160*scale)/2,top=(height-144*scale)/2;
        paint.setStyle(Paint.Style.FILL);paint.setColor(Color.rgb(248,248,248));paint.setAlpha(255);paint.setColorFilter(null);
        canvas.drawRect(left,top,left+160*scale,top+144*scale,paint);
        // Keep native sampling alignment for every selection-panel pixel and cursor.
        canvas.save();canvas.clipRect(left,top+96*scale,left+160*scale,top+144*scale);
        canvas.drawBitmap(menu,null,new RectF(left,top,left+160*scale,top+144*scale),paint);canvas.restore();
        Logo logo=logos[part==2?1:0];float pixelScale=LOGO_SCALE*scale;
        float x=left+8.5f*scale-logo.anchorX*pixelScale,y=top+28*scale-logo.anchorY*pixelScale;
        canvas.drawBitmap(logo.image,null,new RectF(x,y,x+logo.image.getWidth()*pixelScale,y+logo.image.getHeight()*pixelScale),paint);
    }
    private static final class Logo{
        final Bitmap image;final int anchorX,anchorY;
        Logo(Bitmap image,int anchorX,int anchorY){this.image=image;this.anchorX=anchorX;this.anchorY=anchorY;}
    }
}
