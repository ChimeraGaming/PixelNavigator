import android.content.Context;
import android.graphics.*;
import android.os.Looper;
import android.view.View;
import java.lang.reflect.*;
import java.io.*;
import com.chimeragaming.pixelnavigator.ui.CastlevaniaPlayerMarker;
public class MarkerProbe {
 static Bitmap sprite(Context context,String game,String character)throws Exception {
  try(InputStream in=context.getAssets().open("games/"+game+"/sprites/"+character+"_idle.png")){return BitmapFactory.decodeStream(in);}
 }
 static Bitmap expected(Bitmap source,int width,int height,float x,float y,float scale,boolean left,boolean inverted) {
  Bitmap image=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);
  float w=source.getWidth()*scale,h=source.getHeight()*scale;
  Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);paint.setFilterBitmap(false);
  canvas.translate(x,y-h/2);canvas.scale(left?-1:1,inverted?-1:1);
  canvas.drawBitmap(source,null,new RectF(-w/2,-h/2,w/2,h/2),paint);return image;
 }
 static void assertOriginal(Bitmap actual,Bitmap source,float x,float y,float scale,boolean left,boolean inverted) {
  Bitmap wanted=expected(source,actual.getWidth(),actual.getHeight(),x,y,scale,left,inverted);int pixels=0;
  for(int row=0;row<actual.getHeight();row++)for(int column=0;column<actual.getWidth();column++) {
   int color=wanted.getPixel(column,row);
   if(Color.alpha(color)==255){pixels++;if(actual.getPixel(column,row)!=color)throw new AssertionError("Original sprite mismatch at "+column+","+row+" scale "+scale);}
  }
  wanted.recycle();
  if(pixels<20)throw new AssertionError("Sprite is missing or too small: "+pixels);
 }
 public static void main(String[] args)throws Exception {
  Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
  Class<?> thread=Class.forName("android.app.ActivityThread");Constructor<?> ctor=thread.getDeclaredConstructor();ctor.setAccessible(true);Object system=ctor.newInstance();
  Context context=((Context)thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_INCLUDE_CODE|Context.CONTEXT_IGNORE_SECURITY);
  View view=new View(context);
  String harmony="castlevania_harmony_of_dissonance";
  for(String character:new String[]{"juste","simon","maxim"}) {
   Bitmap source=sprite(context,harmony,character);
   for(float scale:new float[]{1,2})for(boolean left:new boolean[]{false,true})for(boolean inverted:new boolean[]{false,true}) {
    Bitmap image=Bitmap.createBitmap(512,512,Bitmap.Config.ARGB_8888);
    CastlevaniaPlayerMarker.draw(new Canvas(image),view,harmony,character,256,400,scale,left,inverted);
    assertOriginal(image,source,256,400,scale,left,inverted);
   }
   System.out.println(character+": original pixels, two zoom levels, both horizontal and vertical native directions passed");
  }
  Bitmap nathan=sprite(context,"castlevania_circle_of_the_moon","nathan");
  Field direction=Class.forName("com.chimeragaming.pixelnavigator.games.castlevaniacotm.CotmCoordinates").getDeclaredField("left");direction.setAccessible(true);
  for(float scale:new float[]{4,8})for(boolean left:new boolean[]{false,true}) {
   direction.setBoolean(null,left);Bitmap image=Bitmap.createBitmap(512,512,Bitmap.Config.ARGB_8888);
   CastlevaniaPlayerMarker.drawNathan(new Canvas(image),view,256,400,scale);
   assertOriginal(image,nathan,256,400,scale/4,left,false);
  }
  System.out.println("Nathan: original pixels, quarter-sheet scale and both movement directions passed");
  Bitmap first=Bitmap.createBitmap(512,512,Bitmap.Config.ARGB_8888),second=Bitmap.createBitmap(512,512,Bitmap.Config.ARGB_8888);
  CastlevaniaPlayerMarker.draw(new Canvas(first),view,harmony,"juste",256,400,2,false,false);
  Thread.sleep(100);
  CastlevaniaPlayerMarker.draw(new Canvas(second),view,harmony,"juste",256,400,2,false,false);
  int changed=0;
  for(int row=0;row<512;row++)for(int column=0;column<512;column++)if((column<228||column>284||row<328||row>400)&&first.getPixel(column,row)!=second.getPixel(column,row))changed++;
  if(changed<10)throw new AssertionError("Locator pulse did not animate independently of memory polling");
  System.out.println("Player locator pulse changed "+changed+" pixels without reading memory");
 }
}
