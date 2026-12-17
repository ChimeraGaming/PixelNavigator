package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import com.chimeragaming.pixelnavigator.games.dragonquarter.DragonQuarterTrackingView;
import java.lang.reflect.Field;

/** Removes unused footer panels from the Dragon Quarter companion screen. */
public final class DragonQuarterHud {
    private DragonQuarterHud() {}

    private static Object field(View view, String name) throws ReflectiveOperationException {
        Field field=view.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.get(view);
    }

    public static void coverEmptyFooter(Canvas canvas, View view) {
        try {
            if(!(field(view,"telemetrySource") instanceof DragonQuarterTrackingView))return;
            Object layout=field(view,"layout");
            if((Boolean)layout.getClass().getMethod("getWide").invoke(layout))return;
            RectF hub=(RectF)layout.getClass().getMethod("getHub").invoke(layout);
            float scale=(Float)field(view,"artScale");
            float left=(Float)field(view,"artLeft")+(hub.right+4)*scale;
            float top=(Float)field(view,"artTop")+(hub.top-8)*scale;
            Paint paint=new Paint();
            paint.setColor(Color.rgb(2,7,17));
            canvas.drawRect(left,top,view.getWidth(),view.getHeight(),paint);
        }catch(ReflectiveOperationException error){
            throw new IllegalStateException("Dragon Quarter footer unavailable",error);
        }
    }
}
