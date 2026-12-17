package com.chimeragaming.pixelnavigator.games.dragonwarrior;
import android.app.Application;
import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import java.io.*;
import java.lang.reflect.*;
import java.util.Arrays;

/** Production title composition on both Thor sizes, preserving native panel pixels. */
public final class DragonWarriorTitleProbe {
    static final String ROOT="/data/local/tmp/pn-dw-title";
    static int checks;
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    static Context context(String apk)throws Exception{
        Class<?> activity=Class.forName("android.app.ActivityThread");Constructor<?> ctor=activity.getDeclaredConstructor();ctor.setAccessible(true);Object thread=ctor.newInstance();
        Context base=((Context)activity.getMethod("getSystemContext").invoke(thread)).createPackageContext("com.chimeragaming.pixelnavigator",3);
        Field op=base.getClass().getDeclaredField("mOpPackageName");op.setAccessible(true);op.set(base,"com.android.shell");
        Application application=new Application();Method attach=Application.class.getDeclaredMethod("attach",Context.class);attach.setAccessible(true);attach.invoke(application,base);
        Field initial=activity.getDeclaredField("mInitialApplication");initial.setAccessible(true);initial.set(thread,application);
        Field current=activity.getDeclaredField("sCurrentActivityThread");current.setAccessible(true);current.set(null,thread);
        AssetManager assets=AssetManager.class.getDeclaredConstructor().newInstance();
        check(((Number)AssetManager.class.getMethod("addAssetPath",String.class).invoke(assets,apk)).intValue()!=0,"Candidate assets unavailable");
        return new ContextWrapper(base){
            public AssetManager getAssets(){return assets;}
            public Context getApplicationContext(){return this;}
            File dir(String name){File file=new File(ROOT,name);if(!file.isDirectory()&&!file.mkdirs())throw new IllegalStateException("Cannot create fixture directory");return file;}
            public File getFilesDir(){return dir("files");}
            public File getCacheDir(){return dir("cache");}
            public File getExternalFilesDir(String name){return dir("external");}
        };
    }


    static Bitmap menu(Context context,int part)throws Exception{
        try(InputStream input=context.getAssets().open("games/dragon_warrior_i_ii/menu/select-"+part+".png")){
            BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;return BitmapFactory.decodeStream(input,null,options);
        }
    }
    static Bitmap render(DragonWarriorTitleArt artwork,int width,int height,int part,Bitmap menu){
        Bitmap result=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(result);canvas.drawColor(Color.rgb(2,7,17));artwork.draw(canvas,width,height,part,menu);return result;
    }
    static void png(Bitmap image,String name)throws Exception{
        try(FileOutputStream out=new FileOutputStream(ROOT+"/"+name)){image.compress(Bitmap.CompressFormat.PNG,100,out);}
    }
    public static void main(String[] args)throws Exception{
        Looper.prepareMainLooper();Context context=context(args[0]);DragonWarriorTitleArt artwork=new DragonWarriorTitleArt(context);
        Bitmap[] menus={menu(context,1),menu(context,2)};
        for(int[] size:new int[][]{{1920,1080},{1240,1080}}){
            int width=size[0],height=size[1];float scale=Math.min(width/160f,height/144f),left=(width-160*scale)/2,top=(height-144*scale)/2;
            Bitmap first=null,second=null;
            for(int part=1;part<=2;part++){
                Bitmap image=render(artwork,width,height,part,menus[part-1]);
                Bitmap nativeImage=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);Canvas canvas=new Canvas(nativeImage);canvas.drawColor(Color.rgb(2,7,17));Paint paint=new Paint();paint.setFilterBitmap(false);
                canvas.drawBitmap(menus[part-1],null,new RectF(left,top,left+160*scale,top+144*scale),paint);
                int start=(int)(top+96*scale),rows=height-start;int[] expected=new int[width*rows],actual=new int[expected.length];
                nativeImage.getPixels(expected,0,width,0,start,width,rows);image.getPixels(actual,0,width,0,start,width,rows);
                check(Arrays.equals(expected,actual),"Native panel/cursor pixels changed for "+part+" at "+width);
                png(image,"title-"+part+"-"+width+".png");nativeImage.recycle();if(part==1)first=image;else second=image;
            }
            int[] a=new int[width*height],b=new int[a.length];first.getPixels(a,0,width,0,0,width,height);second.getPixels(b,0,width,0,0,width,height);
            int changes=0;for(int y=0;y<(int)(top+96*scale);y++)for(int x=0;x<width;x++)if(a[y*width+x]!=b[y*width+x])changes++;
            check(changes>1000,"Selected title logo did not switch");
            Bitmap back=render(artwork,width,height,1,menus[0]);back.getPixels(b,0,width,0,0,width,height);check(Arrays.equals(a,b),"Switching back to I reused the wrong title");
            first.recycle();second.recycle();back.recycle();System.out.println("PASS both title logos, exact native panel/cursors, and I/II/I switching at "+width+"x"+height);
        }
        System.out.println("PASS "+checks+" title composition checks");System.exit(0);
    }
}
