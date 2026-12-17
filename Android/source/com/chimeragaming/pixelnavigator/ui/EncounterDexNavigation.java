package com.chimeragaming.pixelnavigator.ui;

import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Open the existing game's Dex detail using its native species identifier. */
public final class EncounterDexNavigation {
    private EncounterDexNavigation(){}
    public static boolean open(View tracker,int species){
        for(View view=tracker;view!=null;view=view.getParent() instanceof View?(View)view.getParent():null){
            if(!view.getClass().getName().equals("com.chimeragaming.pixelnavigator.ui.CompanionHudView"))continue;
            try{
                Field field=view.getClass().getDeclaredField("dexPage");field.setAccessible(true);Object dex=field.get(view);
                if(dex==null)return false;
                Field catalogField=dex.getClass().getDeclaredField("catalog");catalogField.setAccessible(true);Object catalog=catalogField.get(dex);
                if(catalog.getClass().getMethod("entryForSpeciesId",int.class).invoke(catalog,species)==null)return false;
                Class<?> tab=Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView$Tab");
                Method show=view.getClass().getDeclaredMethod("showTab",tab);show.setAccessible(true);show.invoke(view,tab.getField("DEX").get(null));
                dex.getClass().getMethod("showSpecies",int.class).invoke(dex,species);
                tracker.performClick();return true;
            }catch(ReflectiveOperationException unavailable){return false;}
        }
        return false;
    }
}
