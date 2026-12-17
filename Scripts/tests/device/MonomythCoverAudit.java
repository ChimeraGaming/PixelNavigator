package com.chimeragaming.pixelnavigator.themeaudit;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.view.View;
import android.widget.ImageView;
import java.io.*;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.Locale;
import org.json.*;

/** Draw the actual shipped cover view for visual inspection; no replacement artwork. */
public final class MonomythCoverAudit {
    private static String assetHash(Context context,String path)throws Exception {
        MessageDigest digest=MessageDigest.getInstance("SHA-256");try(InputStream in=context.getAssets().open(path)){byte[] buffer=new byte[8192];int n;while((n=in.read(buffer))!=-1)digest.update(buffer,0,n);}StringBuilder result=new StringBuilder();for(byte b:digest.digest())result.append(String.format(Locale.ROOT,"%02x",b&255));return result.toString();
    }
    /** Call on the UI thread using the target application's Context and loader. */
    public static JSONObject run(Context context,ClassLoader loader,File output)throws Exception {
        output.mkdirs();Class<?> type=loader.loadClass("com.chimeragaming.pixelnavigator.ui.GameCoverView");Method wrap=type.getMethod("wrap",Context.class,View.class,String.class,String.class);View view=(View)wrap.invoke(null,context,new ImageView(context),"pokemon_monomyth","Pokémon Monomyth");JSONArray cases=new JSONArray();
        for(int side:new int[]{64,155,310}) {
            view.measure(View.MeasureSpec.makeMeasureSpec(side,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(side,View.MeasureSpec.EXACTLY));view.layout(0,0,side,side);Bitmap picture=Bitmap.createBitmap(side,side,Bitmap.Config.ARGB_8888);view.draw(new Canvas(picture));File file=new File(output,"monomyth-gba-cover-"+side+".png");try(FileOutputStream out=new FileOutputStream(file)){if(!picture.compress(Bitmap.CompressFormat.PNG,100,out))throw new IOException("Could not save original cover preview");}cases.put(new JSONObject().put("side",side).put("file",file.getAbsolutePath()).put("productionView",view.getClass().getName()));picture.recycle();
        }
        return new JSONObject().put("sourceArtworkSha256",assetHash(context,"shared/gba_box_art/pokemon_monomyth.jpg")).put("originalGbaSleeveSha256",assetHash(context,"shared/gba_box_sleeve_reference.png")).put("draws",cases).put("gameWrites",0);
    }
}
