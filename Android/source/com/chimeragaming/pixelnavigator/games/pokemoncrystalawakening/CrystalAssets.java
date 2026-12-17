package com.chimeragaming.pixelnavigator.games.pokemoncrystalawakening;

import android.content.Context;
import java.io.InputStream;

public final class CrystalAssets {
    public static boolean hasBundled(Context context) {
        try (InputStream stream=context.getAssets().open("games/pokemon_crystal_awakening/maps/runtime.json")) {
            return stream.read()!=-1;
        } catch(Exception absent) { return false; }
    }
    private CrystalAssets() {}
}
