package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import android.content.Context;
import java.io.IOException;
import java.io.InputStream;

/** Read BOF3 maps from the installed map ZIPs, with an asset fallback for older builds. */
public final class Bof3MapPack {
    private static final String ROOT="games/breath_of_fire_iii/maps/";
    private static final String ASSETS="com.chimeragaming.pixelnavigator.assets.";
    private Bof3MapPack() {}

    public static InputStream open(Context context,String path)throws IOException {
        String relative=path.startsWith(ROOT)?path.substring(ROOT.length()):path.startsWith("maps/")?path.substring(5):path;
        String bundled=ROOT+relative;
        try { return context.getAssets().open(bundled); }
        catch(IOException missing) {
            try {
                Class<?> registry=Class.forName(ASSETS+"GameAssetPackRegistry");
                Class<?> store=Class.forName(ASSETS+"GameAssetPackStore");
                Class<?> packClass=Class.forName(ASSETS+"GameAssetPack");
                Object pack=registry.getMethod("find",Context.class,String.class)
                        .invoke(registry.getField("INSTANCE").get(null),context,"breath_of_fire_iii");
                if(pack==null)throw new IOException("Breath of Fire III map pack unavailable");
                InputStream input=(InputStream)store.getMethod("open",Context.class,packClass,String.class,String.class)
                        .invoke(store.getField("INSTANCE").get(null),context,pack,"maps/"+relative,bundled);
                if(input==null)throw new IOException("Breath of Fire III map missing: "+relative);
                return input;
            }catch(Exception failure){
                IOException error=new IOException("Breath of Fire III map unavailable: "+relative);
                error.initCause(failure);
                throw error;
            }
        }
    }
}
