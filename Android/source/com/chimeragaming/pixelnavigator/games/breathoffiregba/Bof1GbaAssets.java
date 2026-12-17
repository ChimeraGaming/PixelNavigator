package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import android.content.Context;
import java.io.InputStream;
import java.util.Locale;

/** The complete small cartridge map package ships inside the app. */
public final class Bof1GbaAssets {
    private static Boolean available;
    public static synchronized boolean hasBundled(Context context) {
        if(available!=null)return available;
        try {
            for(int i=0;i<13;i++) {
                String name=i<9?String.format(Locale.ROOT,"maps/bank_%02d.bin",i)
                        :i==9?"maps/catalog.json":i==10?"maps/sectors.bin":i==11?"sprites/templates.bin":"battle/enemies.json";
                try(InputStream stream=context.getAssets().open("games/breath_of_fire_gba/"+name)) {
                    if(stream.read()==-1){available=false;return false;}
                }
            }
            available=true;
        }catch(Exception absent){available=false;}
        return available;
    }
}
