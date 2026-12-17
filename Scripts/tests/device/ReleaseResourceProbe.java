import android.content.res.*;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.os.Looper;
import android.util.DisplayMetrics;
import java.nio.file.*;
import java.nio.file.Path;
import java.util.*;
import org.json.*;

/** Compare packaged resource IDs and visible artwork across a release cleanup. */
public final class ReleaseResourceProbe {
 static int checks;
 static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
 static Resources resources(String path)throws Exception{
  AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();
  int cookie=(Integer)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,path);
  check(cookie!=0,"APK resources open");DisplayMetrics metrics=new DisplayMetrics();metrics.setToDefaults();
  Configuration config=new Configuration(Resources.getSystem().getConfiguration());config.densityDpi=160;
  return new Resources(assets,metrics,config);
 }
 static int id(Resources r,String type,String name){return r.getIdentifier(name,type,"com.chimeragaming.pixelnavigator");}
 static Bitmap sheet(Resources r,int width)throws Exception{
  String[] names={"mipmap/ic_launcher","mipmap/ic_launcher_round","drawable/app_icon_splash","drawable/pixelnavigator_splash_icon","drawable/game_pokemon_elysium_part_a","drawable/game_pokemon_elysium_part_b"};
  Bitmap image=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(image);canvas.drawColor(Color.rgb(2,7,17));
  for(int i=0;i<names.length;i++){
   String[] parts=names[i].split("/");int resource=id(r,parts[0],parts[1]);check(resource!=0,"Visible resource exists: "+names[i]);Drawable drawable=r.getDrawable(resource,null);
   int cell=width/3,x=(i%3)*cell,y=(i/3)*540;float scale=Math.min((cell-32f)/Math.max(1,drawable.getIntrinsicWidth()),508f/Math.max(1,drawable.getIntrinsicHeight()));
   int w=Math.round(drawable.getIntrinsicWidth()*scale),h=Math.round(drawable.getIntrinsicHeight()*scale);int left=x+(cell-w)/2,top=y+(540-h)/2;drawable.setBounds(left,top,left+w,top+h);drawable.draw(canvas);
  }
  return image;
 }
 static void same(Bitmap a,Bitmap b,String message){
  check(a.getWidth()==b.getWidth()&&a.getHeight()==b.getHeight(),message+" dimensions");int[] one=new int[a.getWidth()],two=new int[b.getWidth()];
  for(int y=0;y<a.getHeight();y++){a.getPixels(one,0,one.length,0,y,one.length,1);b.getPixels(two,0,two.length,0,y,two.length,1);check(Arrays.equals(one,two),message+" row "+y);}
 }
 static Bitmap icon(Resources r,String name){Bitmap image=Bitmap.createBitmap(256,256,Bitmap.Config.ARGB_8888);Drawable d=r.getDrawable(id(r,"drawable",name),null);d.setBounds(0,0,256,256);d.draw(new Canvas(image));return image;}
 static void save(Bitmap bitmap,Path path)throws Exception{try(java.io.OutputStream stream=Files.newOutputStream(path)){check(bitmap.compress(Bitmap.CompressFormat.PNG,100,stream),"PNG proof saved");}}
 public static void main(String[] args)throws Exception{
  Looper.prepare();Resources before=resources(args[0]),after=resources(args[1]);Path output=Paths.get(args[2]);JSONArray ids=new JSONArray(new String(Files.readAllBytes(output.resolve("public-ids.json")),"UTF-8"));
  for(int i=0;i<ids.length();i++){JSONObject r=ids.getJSONObject(i);int expected=(int)Long.parseLong(r.getString("id").substring(2),16);String name=r.getString("name"),type=r.getString("type");check(id(before,type,name)==expected,"Original public ID "+type+"/"+name);check(id(after,type,name)==expected,"Preserved public ID "+type+"/"+name);}
  for(int width:new int[]{1920,1240}){Bitmap a=sheet(before,width),b=sheet(after,width);same(a,b,"Visible launcher/splash/cover pixels at "+width);save(a,output.resolve("before-"+width+".png"));save(b,output.resolve("after-"+width+".png"));a.recycle();b.recycle();}
  for(String name:new String[]{"app_icon","pixelnavigator_circle_icon","pixelnavigator_launcher_icon"}){Bitmap a=icon(after,name),b=icon(after,"app_icon_splash");same(a,b,"Unused legacy ID remains valid alias: "+name);a.recycle();b.recycle();}
  JSONObject report=new JSONObject().put("passed",true).put("checks",checks).put("publicResourceIds",ids.length()).put("visiblePixelsCompared",(1920+1240)*1080).put("scope","Packaged Android resource IDs plus exact launcher, splash and Elysium cover rendering at both Thor sizes; unused legacy IDs resolve to the active icon");Files.write(output.resolve("resource-proof.json"),report.toString(2).getBytes("UTF-8"));System.out.println("PASS "+checks+" resource checks, "+ids.length()+" public IDs, exact visible pixels on both screen sizes");System.exit(0);
 }
}
