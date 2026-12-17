import android.content.*;
import android.graphics.*;
import android.os.Looper;
import java.io.*;
import java.nio.file.*;
import org.json.*;
import com.chimeragaming.pixelnavigator.games.breathoffireiv.*;

/** Check usable native scenery throughout the arena catalog. */
public final class Bof4ArenaProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);
        Context context=((Context)thread.getMethod("getSystemContext").invoke(at)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        JSONArray arenas=Bof4MapAssets.json(context,"battle/catalog.json").getJSONArray("arenas");
        check(arenas.length()==163,"Incomplete native arena catalog");int count=0;JSONArray results=new JSONArray(),failures=new JSONArray();
        for(int i=0;i<arenas.length();i++) {
            String file=arenas.getJSONObject(i).getString("file");Bitmap image=Bof4MapAssets.image(context,file);check(image!=null,"Missing "+file);
            for(int[] size:new int[][]{{1920,1080},{1240,1080},{1675,997},{1232,966}}) {
                Rect crop=Bof4MapAssets.arenaCrop(image,size[0]/(float)size[1]);int black=0,total=0,transparent=0;
                check(crop.left>=0&&crop.top>=0&&crop.right<=image.getWidth()&&crop.bottom<=image.getHeight(),"Out of bounds "+file);
                for(int y=crop.top;y<crop.bottom;y+=2)for(int x=crop.left;x<crop.right;x+=2){int pixel=image.getPixel(x,y);total++;if(Color.alpha(pixel)<240)transparent++;if((pixel&0xffffff)==0)black++;}
                JSONObject result=new JSONObject().put("file",file).put("width",size[0]).put("height",size[1]).put("crop",crop.toString()).put("black",black).put("transparent",transparent).put("samples",total);
                // Effect-only stages have small authored regions. Reject
                // degenerate crops while allowing their native pixel size.
                if(crop.width()<32||crop.height()<32||black>total*.02||transparent>total*.02)failures.put(result);results.put(result);count++;
                if(file.equals("battle/arena_007.png")) {
                    Bitmap preview=Bitmap.createBitmap(size[0],size[1],Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(preview);
                    canvas.drawBitmap(image,crop,new Rect(0,0,size[0],size[1]),null);
                    try(OutputStream out=new FileOutputStream(args[0]+"/arena-cave-"+size[0]+".png")){preview.compress(Bitmap.CompressFormat.PNG,100,out);}preview.recycle();
                }
            }
            image.recycle();
            if((i+1)%25==0)System.out.println("Checked arenas "+(i+1)+"/163; unusable crops "+failures.length());
        }
        Files.write(Paths.get(args[0],"arena-report.json"),new JSONObject().put("crops",count).put("failures",failures).put("results",results).toString().getBytes("UTF-8"));
        if(failures.length()!=0){System.out.println("FAIL: Unusable arena regions: "+failures);System.exit(1);}
        System.out.println("PASS: "+count+" native arena crops across all 163 arenas and four Thor/panel dimensions; dense visible scenery coverage.");
    }
}
