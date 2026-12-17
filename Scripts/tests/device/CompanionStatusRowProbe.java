import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Collections;

/** Check the actual shared header without an activity or emulator inputs. */
public final class CompanionStatusRowProbe {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception{
        Context context=DexLayoutProbe.context();
        Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry"),function=Class.forName("kotlin.jvm.functions.Function0");
        Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"pokemon_hyper_emerald");
        String title=(String)profile.getClass().getMethod("getDisplayName").invoke(profile);
        Object callback=Proxy.newProxyInstance(function.getClassLoader(),new Class[]{function},(object,call,params)->Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
        View hud=(View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView").getConstructor(Context.class,profile.getClass(),View.class,function).newInstance(context,profile,new View(context),callback);
        Class<?> telemetry=Class.forName("com.chimeragaming.pixelnavigator.ui.HudTelemetry"),rowType=Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionStatusRow");
        Method draw=DexLayoutProbe.method(hud.getClass(),"drawStatus",Canvas.class,telemetry);
        Method fit=rowType.getMethod("fit",Paint.class,String.class,float.class,float.class);
        String[][] cases={{"Live","Map 43:1  X 46 Y 13","4 Field · 1 Hidden"},{"Waiting for game RAM. Enable Network Commands","",""},{"Battle","Squirtle","1 Enemy"}};
        for(int width:new int[]{1920,1240}){
            hud.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1080,View.MeasureSpec.EXACTLY));
            hud.layout(0,0,width,1080);
            Object geometry=DexLayoutProbe.get(hud,"layout");
            RectF art=(RectF)geometry.getClass().getMethod("getStatus").invoke(geometry);
            RectF bounds=(RectF)DexLayoutProbe.method(hud.getClass(),"artRect",RectF.class).invoke(hud,art);
            float scale=((Number)DexLayoutProbe.get(hud,"artScale")).floatValue();
            boolean wide=(Boolean)geometry.getClass().getMethod("getWide").invoke(geometry);
            check(bounds.width()>0&&bounds.height()>0,"Measured header at "+width);
            for(int index=0;index<cases.length;index++){
                String[] values=cases[index];
                RectF[] parts=(RectF[])rowType.getMethod("bounds",RectF.class,float.class,boolean.class,boolean.class).invoke(null,bounds,scale,!values[1].isEmpty(),!values[2].isEmpty());
                check(parts[0].right<parts[1].left,"Title and status are separate at "+width);
                if(!values[1].isEmpty())check(parts[1].right<parts[2].left,"Status and location are separate at "+width);
                if(!values[2].isEmpty())check(parts[2].right<parts[3].left,"Location and count are separate at "+width);
                String[] text={title,values[0],values[1],values[2]};
                Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
                for(int part=0;part<4;part++){
                    if(text[part].isEmpty())continue;
                    paint.setTypeface(part==0?Typeface.DEFAULT_BOLD:Typeface.DEFAULT);
                    float size=(part==0?(wide?23:20):(wide?18:16))*scale;
                    float room=parts[part].width()-(part==1?18*scale:0);
                    String visible=(String)fit.invoke(null,paint,text[part],room,size);
                    check(!visible.isEmpty(),"Required text remains visible at "+width+" part "+part);
                    check(paint.measureText(visible)<=room+.5f,"Text fits assigned bounds at "+width+" part "+part);
                    System.out.println(width+" case "+index+" part "+part+": "+visible+" width="+paint.measureText(visible)+" room="+room);
                }
                Object data=telemetry.getConstructor(String.class,String.class,String.class,boolean[].class,java.util.List.class).newInstance(values[0],values[1],values[2],new boolean[0],Collections.emptyList());
                Bitmap frame=Bitmap.createBitmap(width,1080,Bitmap.Config.ARGB_8888);
                Canvas canvas=new Canvas(frame);canvas.drawColor(android.graphics.Color.rgb(2,7,17));
                draw.invoke(hud,canvas,data);
                Bitmap strip=Bitmap.createBitmap(frame,(int)bounds.left,(int)bounds.top,(int)Math.ceil(bounds.width()),(int)Math.ceil(bounds.height()));
                try(FileOutputStream output=new FileOutputStream(args[0]+"/header-"+width+"-"+index+".png")){strip.compress(Bitmap.CompressFormat.PNG,100,output);}
                strip.recycle();frame.recycle();
            }
        }
        System.out.println("PASS: actual Hyper Emerald HUD drawStatus and separated title/status/location/count at both display widths.");
        System.exit(0);
    }
}
