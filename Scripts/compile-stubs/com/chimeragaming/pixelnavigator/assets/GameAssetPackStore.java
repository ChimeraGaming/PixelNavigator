package com.chimeragaming.pixelnavigator.assets;

import android.content.Context;
import java.io.InputStream;

public final class GameAssetPackStore {
    public static GameAssetPackStore INSTANCE;
    public java.io.File installDirectory(Context context, GameAssetPack pack) { return null; }
    public boolean isInstalled(Context context, GameAssetPack pack) { return false; }
    public InputStream open(Context context, GameAssetPack pack, String relativePath, String bundledFallback) { return null; }
}
