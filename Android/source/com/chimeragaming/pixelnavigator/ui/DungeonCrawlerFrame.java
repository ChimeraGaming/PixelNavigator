package com.chimeragaming.pixelnavigator.ui;
import android.content.Context;import android.graphics.*;import android.graphics.drawable.Drawable;import java.io.InputStream;

/** Resizes the supplied original frame while preserving its corners. */
public final class DungeonCrawlerFrame extends Drawable {
 final Bitmap bitmap;final Paint paint=new Paint();final float density;
 public DungeonCrawlerFrame(Context context){density=context.getResources().getDisplayMetrics().density;Bitmap image=null;try(InputStream in=context.getAssets().open("shared/might_and_magic_nes/battledex_frame.png")){BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;image=BitmapFactory.decodeStream(in,null,options);}catch(Exception ignored){}bitmap=image;}
 @Override public void draw(Canvas canvas){Rect b=getBounds();canvas.drawColor(Color.BLACK);if(bitmap==null)return;int source=140,corner=Math.min(140,Math.min(Math.round(70*density),Math.min(b.width(),b.height())/4));int[] sx={0,source,bitmap.getWidth()-source,bitmap.getWidth()},sy={0,source,bitmap.getHeight()-source,bitmap.getHeight()},dx={b.left,b.left+corner,b.right-corner,b.right},dy={b.top,b.top+corner,b.bottom-corner,b.bottom};for(int y=0;y<3;y++)for(int x=0;x<3;x++)canvas.drawBitmap(bitmap,new Rect(sx[x],sy[y],sx[x+1],sy[y+1]),new Rect(dx[x],dy[y],dx[x+1],dy[y+1]),paint);}
 @Override public void setAlpha(int alpha){paint.setAlpha(alpha);}@Override public void setColorFilter(ColorFilter filter){paint.setColorFilter(filter);}@Override public int getOpacity(){return PixelFormat.TRANSLUCENT;}
}
