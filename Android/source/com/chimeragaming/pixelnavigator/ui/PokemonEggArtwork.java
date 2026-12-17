package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.IOException;
import java.io.InputStream;

/** Load each game's own Egg artwork. */
public final class PokemonEggArtwork {
    private static volatile Bitmap mariomon;
    private PokemonEggArtwork() {}

    public static Bitmap load(Context context,String game) {
        if(context!=null&&"pokemon_monomyth".equals(game))return MonomythPartyMenu.icon(context,405,0,true);
        if(context==null||!"mariomon".equals(game))return null;
        Bitmap original=mariomon;
        if(original!=null&&!original.isRecycled())return original;
        synchronized(PokemonEggArtwork.class){
            original=mariomon;
            if(original!=null&&!original.isRecycled())return original;
            try(InputStream input=PokemonBundleInput.open(context.getAssets(),"games/mariomon/hud/egg.png")){
                BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;
                mariomon=BitmapFactory.decodeStream(input,null,options);
            }catch(IOException missing){return null;}
            return mariomon;
        }
    }
}
