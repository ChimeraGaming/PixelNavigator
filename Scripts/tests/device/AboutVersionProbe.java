import android.app.Activity;
import android.content.Context;
import android.graphics.*;
import android.hardware.display.DisplayManager;
import android.os.Looper;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;

/** Render version identification with each Thor display's actual resource context. */
public final class AboutVersionProbe {
    static final class ScreenActivity extends Activity {
        private final WindowManager manager;
        ScreenActivity(Context context,Display display){attachBaseContext(context.createDisplayContext(display));manager=(WindowManager)getBaseContext().getSystemService(Context.WINDOW_SERVICE);}
        public WindowManager getWindowManager(){return manager;}
    }
    public static void main(String[] args)throws Exception {
        Looper.prepare();Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread=Class.forName("android.app.ActivityThread");Object at=thread.getMethod("systemMain").invoke(null);
        Context app=((Context)thread.getMethod("getSystemContext").invoke(at)).createPackageContext("com.chimeragaming.pixelnavigator",Context.CONTEXT_IGNORE_SECURITY);
        DisplayManager displays=(DisplayManager)app.getSystemService(Context.DISPLAY_SERVICE);
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.ui.AboutPage");
        Constructor<?> constructor=type.getDeclaredConstructor(Activity.class,LinearLayout.class,String.class,View.class,View.class,View.OnClickListener.class);constructor.setAccessible(true);
        for(int id:new int[]{0,4}) {
            ScreenActivity activity=new ScreenActivity(app,displays.getDisplay(id));
            View view=(View)constructor.newInstance(activity,new LinearLayout(activity),"0.4.2-retroarch-test",new Button(activity),new Button(activity),(View.OnClickListener)v->{});
            int width=id==0?1920:1240,height=1080;
            view.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(height,View.MeasureSpec.EXACTLY));view.layout(0,0,width,height);
            Field field=type.getDeclaredField("card");field.setAccessible(true);LinearLayout card=(LinearLayout)field.get(view);
            TextView label=(TextView)card.getChildAt(0);
            if(!"0.4.2-retroarch-test".contentEquals(label.getText())||label.getLayout()==null||label.getLayout().getEllipsisCount(0)!=0||label.getLayout().getLineCount()!=1)throw new AssertionError("Test version label clipped on display "+id);
            if(card.getLeft()<0||card.getRight()>width||card.getBottom()>height)throw new AssertionError("About actions outside display "+id);
            Bitmap bitmap=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);view.draw(new Canvas(bitmap));
            try(OutputStream out=new FileOutputStream(new File(args[0],"about-"+width+".png"))){bitmap.compress(Bitmap.CompressFormat.PNG,100,out);}
            System.out.println("PASS: full test version and About actions fit display "+id+" ("+width+"x"+height+")");
        }
    }
}
