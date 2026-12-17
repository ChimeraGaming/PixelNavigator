package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite;
import java.util.ArrayList;
import java.util.List;

/** Keeps a single drawable player while the scene reader recovers from battle. */
public final class TreJohtoPlayerRender {
    private TreJohtoPlayerRender() {}

    public static List<GbaMapSprite> preferNativeFrame(List<GbaMapSprite> sprites,
                                                        Bitmap nativeFrame) {
        if (sprites == null || sprites.isEmpty()) return sprites;
        ArrayList<GbaMapSprite> kept = null;
        for (int i = 0; i < sprites.size(); i++) {
            GbaMapSprite sprite = sprites.get(i);
            boolean omit = sprite != null && sprite.isPlayer()
                    && (nativeFrame != null || sprite.getBitmap() == null);
            if (omit && kept == null) {
                kept = new ArrayList<>(sprites.size());
                kept.addAll(sprites.subList(0, i));
            } else if (!omit && kept != null) {
                kept.add(sprite);
            }
        }
        return kept == null ? sprites : kept;
    }
}
