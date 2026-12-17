package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.content.res.AssetManager;
import com.chimeragaming.pixelnavigator.assets.GameAssetPack;
import com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry;
import com.chimeragaming.pixelnavigator.assets.GameAssetPackStore;
import java.io.IOException;
import java.io.InputStream;

/** Read bundled assets first, then the installed package for game-specific files. */
public final class GameAssetOpener {
    private static volatile Context context;

    private GameAssetOpener() {}

    public static void initialize(Context activity) {
        Context application = activity.getApplicationContext();
        context = application == null ? activity : application;
    }

    public static InputStream open(AssetManager assets, String path) throws IOException {
        try {
            return assets.open(path);
        } catch (IOException missing) {
            if (!path.startsWith("games/")) throw missing;
            int separator = path.indexOf('/', 6);
            if (separator < 0) throw missing;
            Context installedContext = context;
            if (installedContext == null) throw missing;
            String gameId = path.substring(6, separator);
            GameAssetPack pack = GameAssetPackRegistry.INSTANCE.find(installedContext, gameId);
            if (pack == null) throw missing;
            InputStream installed = GameAssetPackStore.INSTANCE.open(
                    installedContext, pack, path.substring(separator + 1), null);
            if (installed == null) throw missing;
            return installed;
        }
    }
}
