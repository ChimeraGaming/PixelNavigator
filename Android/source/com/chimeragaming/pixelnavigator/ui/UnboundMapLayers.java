package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.util.Log;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;

public final class UnboundMapLayers {
    private UnboundMapLayers() {}

    /** Apply native upper tiles to both bundled and previously downloaded maps. */
    public static Bitmap apply(Context context, String path, Bitmap map) {
        if (map == null || path == null || !path.endsWith(".png")) return map;
        String layerPath = path.substring(0, path.length() - 4) + ".layers.png";
        try (InputStream input = context.getAssets().open(layerPath)) {
            Bitmap layer = BitmapFactory.decodeStream(input);
            if (layer == null) return map;
            try {
                if (layer.getWidth() != map.getWidth() || layer.getHeight() != map.getHeight()) return map;
                Bitmap result = map.copy(Bitmap.Config.ARGB_8888, true);
                new Canvas(result).drawBitmap(layer, 0, 0, null);
                map.recycle();
                return result;
            } finally { layer.recycle(); }
        } catch (FileNotFoundException error) {
            return map;
        } catch (IOException error) {
            Log.w("UnboundMapLayers", "Unable to read original upper tiles", error);
            return map;
        }
    }
}
