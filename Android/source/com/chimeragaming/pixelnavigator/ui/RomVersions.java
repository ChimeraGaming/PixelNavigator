package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.util.Log;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

public final class RomVersions {
    private static final String ROMS = "pixelnavigator_roms";
    private static final String PREFS = "pixelnavigator_rom_versions";
    private static final List<Download> downloads = new ArrayList<>();
    private static volatile Map<String, List<Version>> catalog;

    private static final class Version {
        final String id, label, url, fileName;
        Version(JSONObject value) throws Exception {
            id = value.getString("id");
            label = value.getString("label");
            url = value.getString("url");
            fileName = value.getString("fileName");
        }
    }

    private static final class Download {
        final WeakReference<Object> game;
        final Version version;
        Download(Object game, Version version) {
            this.game = new WeakReference<>(game);
            this.version = version;
        }
    }

    private static synchronized Version download(Object game, boolean remove) {
        Version result = null;
        java.util.Iterator<Download> entries = downloads.iterator();
        while (entries.hasNext()) {
            Download entry = entries.next();
            Object profile = entry.game.get();
            if (profile == game) result = entry.version;
            if (profile == null || (profile == game && remove)) entries.remove();
        }
        return result;
    }

    private static String value(Object game, String method) {
        try { return (String) game.getClass().getMethod(method).invoke(game); }
        catch (Exception exception) { throw new IllegalStateException(exception); }
    }

    private static synchronized List<Version> versions(Context context, Object game) {
        if (catalog == null) {
            Map<String, List<Version>> loaded = new HashMap<>();
            try (InputStream input = context.getAssets().open("rom_versions.json")) {
                ByteArrayOutputStream bytes = new ByteArrayOutputStream();
                byte[] buffer = new byte[4096];
                int count;
                while ((count = input.read(buffer)) != -1) bytes.write(buffer, 0, count);
                JSONObject root = new JSONObject(new String(bytes.toByteArray(), "UTF-8"));
                java.util.Iterator<String> keys = root.keys();
                while (keys.hasNext()) {
                    String key = keys.next();
                    JSONArray entries = root.getJSONArray(key);
                    List<Version> list = new ArrayList<>();
                    for (int i = 0; i < entries.length(); i++) list.add(new Version(entries.getJSONObject(i)));
                    loaded.put(key, list);
                }
            } catch (Exception exception) {
                Log.e("RomVersions", "Could not read ROM versions", exception);
            }
            catalog = loaded;
        }
        List<Version> result = catalog.get(value(game, "getId"));
        return result == null ? Collections.emptyList() : result;
    }

    // Each download gets its own profile so another selection cannot change an active transfer.
    private static Object downloadProfile(Object game, Version version) throws Exception {
        Object[] fields = new Object[12];
        for (int i = 0; i < fields.length; i++) fields[i] = game.getClass()
                .getMethod("component" + (i + 1)).invoke(game);
        fields[2] = fields[2] + " (" + version.label + ")";
        for (Method method : game.getClass().getMethods()) {
            if (method.getName().equals("copy") && method.getParameterTypes().length == fields.length) {
                Object copy = method.invoke(game, fields);
                synchronized (RomVersions.class) { downloads.add(new Download(copy, version)); }
                return copy;
            }
        }
        throw new IllegalStateException("Game profile copy unavailable");
    }

    public static String downloadUrl(Object game) {
        Version version = download(game, false);
        return version == null ? null : version.url;
    }

    public static String downloadFileName(Object game) {
        Version version = download(game, false);
        return version == null ? null : version.fileName;
    }

    public static boolean chooseDownload(Activity activity, Object game) {
        List<Version> available = versions(activity, game);
        if (available.size() < 2) return false;
        rememberSelection(activity, game, available);
        String[] labels = new String[available.size()];
        for (int i = 0; i < labels.length; i++) labels[i] = available.get(i).label;
        PopupTheme.show(dialog(activity, "Download " + value(game, "getDisplayName"), labels, -2, (dialog, index) -> {
                    try { call(activity, "downloadRom", downloadProfile(game, available.get(index))); }
                    catch (Exception exception) { failure(activity, exception); }
                }));
        return true;
    }

    public static void downloaded(Context context, Object game, String path) {
        Version version = download(game, true);
        if (version == null) return;
        String id = value(game, "getId");
        SharedPreferences roms = context.getSharedPreferences(ROMS, 0);
        context.getSharedPreferences(PREFS, 0).edit()
                .putString(id + "." + version.id + ".path", path)
                .putString(id + "." + version.id + ".sha256", roms.getString(id + ".sha256", null))
                .apply();
    }

    private static boolean readable(Context context, String path) {
        if (path == null || path.isEmpty()) return false;
        if (!path.startsWith("content://")) return new File(path).isFile();
        try (android.os.ParcelFileDescriptor descriptor = context.getContentResolver()
                .openFileDescriptor(Uri.parse(path), "r")) { return descriptor != null; }
        catch (Exception exception) { return false; }
    }

    // Prefer an explicit selection over folder matching, which can find either language first.
    public static String selectedPath(Context context, Object game) {
        String path = context.getSharedPreferences(ROMS, 0).getString(value(game, "getId"), null);
        return readable(context, path) ? path : null;
    }

    private static String key(Object game, Version version) {
        return value(game, "getId") + "." + version.id;
    }

    private static void rememberSelection(Context context, Object game, List<Version> available) {
        String id = value(game, "getId");
        SharedPreferences roms = context.getSharedPreferences(ROMS, 0);
        String path = roms.getString(id, null);
        if (!readable(context, path)) return;
        String name = roms.getString(id + ".source_name", new File(path).getName());
        for (Version version : available) if (version.fileName.equalsIgnoreCase(name)) {
            context.getSharedPreferences(PREFS, 0).edit()
                    .putString(key(game, version) + ".path", path)
                    .putString(key(game, version) + ".sha256", roms.getString(id + ".sha256", null)).apply();
        }
    }

    private static Map<Version, String> installed(Context context, Object game, List<Version> available) {
        Map<Version, String> paths = new HashMap<>();
        rememberSelection(context, game, available);
        SharedPreferences prefs = context.getSharedPreferences(PREFS, 0);
        String saved = context.getSharedPreferences(ROMS, 0).getString(value(game, "getId"), null);
        for (Version version : available) {
            String path = prefs.getString(key(game, version) + ".path", null);
            if (readable(context, path)) paths.put(version, path);
            else if (readable(context, saved) && new File(saved).getName().equalsIgnoreCase(version.fileName))
                paths.put(version, saved);
        }
        for (Uri tree : RootRomDirectory.searchFolders(context, value(game, "getSystemId"))) {
            try {
                Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree,
                        DocumentsContract.getTreeDocumentId(tree));
                try (Cursor cursor = context.getContentResolver().query(children,
                        new String[] { DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                                DocumentsContract.Document.COLUMN_DISPLAY_NAME }, null, null, null)) {
                    while (cursor != null && cursor.moveToNext()) {
                        String document = cursor.getString(0);
                        int colon = document.indexOf(':');
                        if (colon < 0) continue;
                        String volume = document.substring(0, colon);
                        String path = ("primary".equalsIgnoreCase(volume) ? "/storage/emulated/0/"
                                : "/storage/" + volume + "/") + document.substring(colon + 1);
                        for (Version version : available) if (version.fileName.equalsIgnoreCase(cursor.getString(1))
                                && !paths.containsKey(version) && readable(context, path)) paths.put(version, path);
                    }
                }
            } catch (Exception exception) { Log.w("RomVersions", "Could not scan ROM folder", exception); }
        }
        return paths;
    }

    private static void select(Context context, Object game, Version version, String path) {
        String id = value(game, "getId");
        SharedPreferences prefs = context.getSharedPreferences(PREFS, 0);
        String hash = prefs.getString(key(game, version) + ".sha256", null);
        SharedPreferences roms = context.getSharedPreferences(ROMS, 0);
        if (path.equals(roms.getString(id, null))) hash = roms.getString(id + ".sha256", hash);
        roms.edit().putString(id, path).putString(id + ".source_name", version.fileName)
                .putString(id + ".sha256", hash).apply();
    }

    public static boolean chooseLaunch(Activity activity, Object game, String continuation) {
        List<Version> available = versions(activity, game);
        if (available.size() < 2) return false;
        new Thread(() -> {
            Map<Version, String> paths = installed(activity, game, available);
            List<Version> choices = new ArrayList<>();
            for (Version version : available) if (paths.containsKey(version)) choices.add(version);
            activity.runOnUiThread(() -> {
                if (activity.isFinishing() || activity.isDestroyed()) return;
                if (choices.size() < 2) {
                    // Preserve a manually selected ROM even when its name differs from the catalog.
                    if (selectedPath(activity, game) == null && choices.size() == 1)
                        select(activity, game, choices.get(0), paths.get(choices.get(0)));
                    call(activity, continuation, game);
                    return;
                }
                String selected = selectedPath(activity, game);
                String[] labels = new String[choices.size()];
                int checked = -1;
                for (int i = 0; i < labels.length; i++) {
                    labels[i] = choices.get(i).label;
                    if (paths.get(choices.get(i)).equals(selected)) checked = i;
                }
                PopupTheme.show(dialog(activity, "Launch " + value(game, "getDisplayName"), labels, checked, (dialog, index) -> {
                            Version version = choices.get(index);
                            String path = paths.get(version);
                            if (!readable(activity, path)) {
                                Toast.makeText(activity, "This ROM is no longer available. Select or download it again.",
                                        Toast.LENGTH_LONG).show();
                                dialog.dismiss();
                                return;
                            }
                            select(activity, game, version, path);
                            dialog.dismiss();
                            call(activity, continuation, game);
                        }));
            });
        }, "rom-version-scan").start();
        return true;
    }

    private static AlertDialog dialog(Context context, String title, String[] labels, int checked,
            DialogInterface.OnClickListener listener) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context).setTitle(title)
                .setNegativeButton("Cancel", null);
        if (checked == -2) builder.setItems(labels, listener);
        else builder.setSingleChoiceItems(labels, checked, listener);
        return builder.create();
    }

    private static void call(Activity activity, String name, Object game) {
        try {
            Method method = activity.getClass().getDeclaredMethod(name, game.getClass());
            method.setAccessible(true);
            method.invoke(activity, game);
        } catch (Exception exception) { failure(activity, exception); }
    }

    private static void failure(Context context, Exception exception) {
        Log.e("RomVersions", "Could not select ROM version", exception);
        if (context instanceof Activity) {
            ErrorExplainer.show((Activity) context, "Could not select ROM version", String.valueOf(exception));
        } else {
            Toast.makeText(context, "Could not select this ROM version. Please try again.", Toast.LENGTH_LONG).show();
        }
    }
}
