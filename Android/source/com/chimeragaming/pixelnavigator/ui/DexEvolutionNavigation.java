package com.chimeragaming.pixelnavigator.ui;

import android.view.View;
import android.util.Log;
import java.lang.reflect.Method;

/** Evolution portraits open the exact catalog entry used to render that stage. */
public final class DexEvolutionNavigation {
    private DexEvolutionNavigation(){}
    public static void bind(View portrait,Object dex,Object entry){
        try{
            Method show=dex.getClass().getDeclaredMethod("showDetail",entry.getClass());show.setAccessible(true);
            String name=(String)entry.getClass().getMethod("getName").invoke(entry);
            portrait.setContentDescription("Open "+name+" in National Dex");
            portrait.setOnClickListener(view->{
                try{show.invoke(dex,entry);}catch(ReflectiveOperationException unavailable){Log.w("DexEvolutionNavigation","Could not open evolution entry",unavailable);}
            });
        }catch(ReflectiveOperationException unavailable){Log.w("DexEvolutionNavigation","Could not bind evolution portrait",unavailable);}
    }
}
