package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Connect maintained Java release choices to the recovered Kotlin update model. */
public final class ReleaseApkBridge {
    private static final String APK = "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$ApkAsset";
    private ReleaseApkBridge() {}
    public static void record(Object update, JSONObject release) {
        List<ReleaseApkCatalog.Entry> entries = new ArrayList<>();
        JSONArray assets = release.optJSONArray("assets");
        if (assets != null) for (int i = 0; i < assets.length(); i++) {
            JSONObject asset = assets.optJSONObject(i);
            if (asset == null) continue;
            ReleaseApkCatalog.add(entries, asset.optString("name"), asset.optString("browser_download_url"),
                    asset.optLong("size"), asset.optString("digest"));
        }
        try {
            update.getClass().getMethod("setAvailableApks", List.class).invoke(update, ReleaseApkCatalog.snapshot(entries));
        } catch (ReflectiveOperationException error) { throw new IllegalStateException("Could not retain the release APK list", error); }
    }
    @SuppressWarnings("unchecked")
    public static List<ReleaseApkCatalog.Entry> choices(Object update) throws ReflectiveOperationException {
        List<ReleaseApkCatalog.Entry> entries = (List<ReleaseApkCatalog.Entry>) update.getClass().getMethod("getAvailableApks").invoke(update);
        return entries == null ? Collections.emptyList() : entries;
    }
    public static Object selected(Object update, ReleaseApkCatalog.Entry entry) throws ReflectiveOperationException {
        if (!entry.available()) throw new IllegalArgumentException("This APK's download link is unavailable");
        Class<?> type = Class.forName(APK);
        Constructor<?> constructor = type.getConstructor(String.class, String.class, long.class, String.class);
        Object apk = constructor.newInstance(entry.name, entry.url, entry.bytes, entry.sha256);
        return update.getClass().getMethod("copy", String.class, String.class, String.class, String.class, type)
                .invoke(update, value(update, "getVersion"), value(update, "getName"),
                        value(update, "getBodyMarkdown"), value(update, "getReleaseUrl"), apk);
    }
    private static Object value(Object update, String getter) throws ReflectiveOperationException {
        return update.getClass().getMethod(getter).invoke(update);
    }
}
