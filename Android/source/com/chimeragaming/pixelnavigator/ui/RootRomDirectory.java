package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.UriPermission;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.graphics.Color;
import android.view.Gravity;
import android.text.TextUtils;
import android.widget.LinearLayout;
import android.widget.ImageView;
import java.util.List;
import java.util.ArrayList;
import java.util.Collections;
import android.widget.TextView;
import android.widget.Toast;
import android.widget.Button;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;

public final class RootRomDirectory {
    private static final String PREFS = "pixelnavigator_system_rom_folders";
    private static final int MAX_FOLDERS = 5;
    private static final ThreadLocal<Uri> searchTree = new ThreadLocal<>();

    public static void addRow(Activity activity, LinearLayout body) {
        float density = activity.getResources().getDisplayMetrics().density;
        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setPadding(Math.round(10 * density), Math.round(2 * density),
                Math.round(10 * density), Math.round(2 * density));
        LinearLayout heading = new LinearLayout(activity);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = label(activity, "Root Roms", 14, Color.WHITE);
        heading.addView(title, new LinearLayout.LayoutParams(-2, -2));
        Button change = new Button(activity);
        change.setText("CHANGE");
        change.setTextColor(Color.rgb(80, 160, 255));
        change.setBackgroundColor(Color.TRANSPARENT);
        change.setOnClickListener(view -> pick(activity));
        heading.addView(change, new LinearLayout.LayoutParams(
                Math.round(110 * density), Math.round(42 * density)));
        row.addView(heading);
        String root = activity.getSharedPreferences(PREFS, 0).getString("root_rom_directory", null);
        TextView path = label(activity, root == null ? "Select a folder to autofill system directories"
                : displayPath(Uri.parse(root)), 12, Color.rgb(150, 156, 166));
        path.setText(" | " + path.getText());
        path.setMaxLines(1);
        path.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        heading.addView(path, 1, new LinearLayout.LayoutParams(0, -2, 1));
        heading.setMinimumHeight(Math.round(44 * density));
        body.addView(row);
        if (root == null) {
            change.setText("LINK");
        } else {
            Uri rootUri = Uri.parse(root);
            if (!hasRootGrant(activity, rootUri)) {
                showReconnect(activity, path, change);
            } else {
                new Thread(() -> {
                    boolean available = rootExists(activity, rootUri);
                    if (!available) activity.runOnUiThread(() -> {
                        if (!activity.isFinishing() && !activity.isDestroyed())
                            showReconnect(activity, path, change);
                    });
                }, "CheckRootRomDirectory").start();
            }
        }
    }

    private static boolean hasRootGrant(Activity activity, Uri root) {
        for (UriPermission permission : activity.getContentResolver().getPersistedUriPermissions()) {
            if (root.equals(permission.getUri()) && permission.isReadPermission()) return true;
        }
        return false;
    }

    private static boolean rootExists(Activity activity, Uri root) {
        try {
            Uri document = DocumentsContract.buildDocumentUriUsingTree(root,
                    DocumentsContract.getTreeDocumentId(root));
            try (Cursor cursor = activity.getContentResolver().query(document,
                    new String[] {DocumentsContract.Document.COLUMN_DOCUMENT_ID}, null, null, null)) {
                return cursor != null && cursor.moveToFirst();
            }
        } catch (Exception ignored) {
            return false;
        }
    }

    private static void showReconnect(Activity activity, TextView path, Button change) {
        path.setText(" |  ROM Library access lost. Reconnect to restore your folders.");
        path.setTextColor(Color.rgb(255, 185, 105));
        change.setText("RECONNECT");
        change.setOnClickListener(view -> pick(activity,
                DocumentsContract.buildTreeDocumentUri(
                        "com.android.externalstorage.documents", "primary:"), false));
    }

    public static void compactRow(LinearLayout row) {
        float density = row.getResources().getDisplayMetrics().density;
        LinearLayout heading = (LinearLayout) row.getChildAt(0);
        LinearLayout oldPath = (LinearLayout) row.getChildAt(1);
        TextView path = (TextView) oldPath.getChildAt(1);
        oldPath.removeView(path);
        row.removeView(oldPath);
        if (row.getChildCount() > 1) row.removeViewAt(1);
        TextView title = (TextView) heading.getChildAt(0);
        if ("GB + GBC".contentEquals(title.getText())) title.setText("GB/C");
        title.setLayoutParams(new LinearLayout.LayoutParams(Math.round(76 * density), -2));
        path.setText("|  " + path.getText());
        heading.addView(path, 1, new LinearLayout.LayoutParams(0, -2, 1));
        String name = title.getText().toString();
        String resource = "GB/C".equals(name) ? "system_game_boy"
                : "GBA".equals(name) ? "system_gba"
                : "PS1".equals(name) ? "system_ps1"
                : "NES".equals(name) ? "system_nes" : "system_ps2";
        ImageView icon = new ImageView(row.getContext());
        icon.setImageResource(row.getResources().getIdentifier(resource, "drawable",
                row.getContext().getPackageName()));
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        LinearLayout.LayoutParams iconPosition = new LinearLayout.LayoutParams(
                Math.round(32 * density), Math.round(32 * density));
        iconPosition.setMarginEnd(Math.round(10 * density));
        heading.addView(icon, 0, iconPosition);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        heading.setMinimumHeight(Math.round(44 * density));
        row.setPadding(Math.round(10 * density), Math.round(2 * density),
                Math.round(10 * density), Math.round(2 * density));
    }

    public static void addSystemFolders(Activity activity, Object system, LinearLayout row) {
        String systemId;
        try {
            systemId = (String) system.getClass().getMethod("getId").invoke(system);
        } catch (Exception exception) { return; }
        SharedPreferences prefs = activity.getSharedPreferences(PREFS, 0);
        String primary = prefs.getString(systemId, null);
        int count = primary == null ? 0 : 1;
        int insertAt = row.getChildCount();
        if ("game_boy".equals(systemId) && primary != null
                && primary.equals(prefs.getString("root_auto_game_boy", null))) {
            String gbc = prefs.getString("root_gbc_directory", null);
            if (gbc != null && !gbc.equals(primary)) {
                count++;
                LinearLayout line = new LinearLayout(activity);
                line.setGravity(Gravity.CENTER_VERTICAL);
                line.addView(label(activity, "GBC  |  ", 12, Color.rgb(150, 156, 166)));
                TextView path = label(activity, displayPath(Uri.parse(gbc)), 12,
                        Color.rgb(150, 156, 166));
                path.setSingleLine(true);
                path.setEllipsize(TextUtils.TruncateAt.MIDDLE);
                line.addView(path, new LinearLayout.LayoutParams(0, -2, 1));
                row.addView(line, insertAt++);
            }
        }
        for (int slot = 2; slot <= MAX_FOLDERS; slot++) {
            String saved = prefs.getString(extraKey(systemId, slot), null);
            if (saved == null) continue;
            count++;
            final int folderSlot = slot;
            LinearLayout line = new LinearLayout(activity);
            line.setGravity(Gravity.CENTER_VERTICAL);
            TextView number = label(activity, count + "  |  ", 12, Color.rgb(150, 156, 166));
            line.addView(number);
            TextView path = label(activity, displayPath(Uri.parse(saved)), 12,
                    Color.rgb(150, 156, 166));
            path.setSingleLine(true);
            path.setEllipsize(TextUtils.TruncateAt.MIDDLE);
            line.addView(path, new LinearLayout.LayoutParams(0, -2, 1));
            TextView change = action(activity, "CHANGE");
            change.setOnClickListener(view -> pickExtra(activity, systemId, folderSlot));
            line.addView(change);
            TextView remove = action(activity, "REMOVE");
            remove.setOnClickListener(view -> {
                prefs.edit().remove(extraKey(systemId, folderSlot)).apply();
                refreshSettings(activity);
            });
            line.addView(remove);
            row.addView(line, insertAt++);
        }
        if (count < MAX_FOLDERS) {
            int freeSlot = 2;
            while (freeSlot <= MAX_FOLDERS && prefs.contains(extraKey(systemId, freeSlot))) freeSlot++;
            if (freeSlot <= MAX_FOLDERS) {
                final int folderSlot = freeSlot;
                TextView add = action(activity, "+ ADD FOLDER");
                add.setGravity(Gravity.CENTER_VERTICAL);
                add.setOnClickListener(view -> pickExtra(activity, systemId, folderSlot));
                row.addView(add, insertAt);
            }
        }
    }

    private static TextView action(Activity activity, String text) {
        TextView action = label(activity, text, 12, Color.rgb(80, 160, 255));
        action.setPadding(Math.round(9 * activity.getResources().getDisplayMetrics().density),
                0, Math.round(9 * activity.getResources().getDisplayMetrics().density), 0);
        action.setMinHeight(Math.round(32 * activity.getResources().getDisplayMetrics().density));
        action.setGravity(Gravity.CENTER);
        return action;
    }

    private static String extraKey(String systemId, int slot) {
        return systemId + "_extra_" + slot;
    }
    public static List<?> orderedSystems(List<?> systems) {
        List<Object> ordered = new ArrayList<>(systems);
        Collections.sort(ordered, (left, right) -> Integer.compare(systemOrder(left), systemOrder(right)));
        return ordered;
    }

    private static int systemOrder(Object system) {
        try {
            String id = (String) system.getClass().getMethod("getId").invoke(system);
            if ("game_boy".equals(id)) return 0;
            if ("game_boy_advance".equals(id)) return 1;
            if ("playstation".equals(id)) return 2;
            if ("playstation_2".equals(id)) return 3;
            if ("nes".equals(id)) return 4;
        } catch (Exception exception) { }
        return 5;
    }
    private static TextView label(Context context, String value, int size, int color) {
        TextView label = new TextView(context);
        label.setText(value);
        label.setTextSize(size);
        label.setTextColor(color);
        return label;
    }

    private static void pick(Activity activity) {
        pick(activity, null, false);
    }

    public static void pickForSetup(Activity activity, Uri initial) {
        pick(activity, initial, true);
    }

    private static void pick(Activity activity, Uri initial, boolean setup) {
        SharedPreferences prefs = activity.getSharedPreferences(PREFS, 0);
        try {
            Field field = activity.getClass().getDeclaredField("systemFolderPicker");
            field.setAccessible(true);
            Object launcher = field.get(activity);
            Class<?> launcherType = Class.forName("androidx.activity.result.ActivityResultLauncher");
            prefs.edit().putBoolean("root_picker_pending", true)
                    .putBoolean("rom_setup_picker_pending", setup).apply();
            String root = prefs.getString("root_rom_directory", null);
            Uri start = initial != null ? initial : setup
                    ? DocumentsContract.buildTreeDocumentUri(
                            "com.android.externalstorage.documents", "primary:")
                    : root == null ? null : Uri.parse(root);
            launcherType.getMethod("launch", Object.class).invoke(launcher,
                    start);
        } catch (Exception exception) {
            prefs.edit().remove("root_picker_pending").remove("rom_setup_picker_pending").apply();
            Toast.makeText(activity, "Could not open the folder picker.", Toast.LENGTH_LONG).show();
            if (setup) RomLibrarySetup.showMissing(activity);
        }
    }

    private static void pickExtra(Activity activity, String systemId, int slot) {
        SharedPreferences prefs = activity.getSharedPreferences(PREFS, 0);
        try {
            Field field = activity.getClass().getDeclaredField("systemFolderPicker");
            field.setAccessible(true);
            Object launcher = field.get(activity);
            Class<?> launcherType = Class.forName("androidx.activity.result.ActivityResultLauncher");
            String saved = prefs.getString(extraKey(systemId, slot), null);
            if (saved == null) saved = prefs.getString(systemId, null);
            prefs.edit().putString("extra_picker_system", systemId)
                    .putInt("extra_picker_slot", slot).apply();
            launcherType.getMethod("launch", Object.class).invoke(launcher,
                    saved == null ? null : Uri.parse(saved));
        } catch (Exception exception) {
            prefs.edit().remove("extra_picker_system").remove("extra_picker_slot").apply();
            Toast.makeText(activity, "Could not open the folder picker.", Toast.LENGTH_LONG).show();
        }
    }

    public static boolean handleResult(Activity activity, Uri root) {
        SharedPreferences prefs = activity.getSharedPreferences(PREFS, 0);
        String extraSystem = prefs.getString("extra_picker_system", null);
        if (extraSystem != null) {
            int slot = prefs.getInt("extra_picker_slot", 0);
            prefs.edit().remove("extra_picker_system").remove("extra_picker_slot").apply();
            if (root == null) return true;
            try {
                activity.getContentResolver().takePersistableUriPermission(root, 3);
                for (Uri existing : searchFolders(activity, extraSystem)) {
                    if (existing.equals(root)) {
                        Toast.makeText(activity, "Folder already added.", Toast.LENGTH_LONG).show();
                        return true;
                    }
                }
                if (slot < 2 || slot > MAX_FOLDERS) return true;
                prefs.edit().putString(extraKey(extraSystem, slot), root.toString()).apply();
                refreshSettings(activity);
            } catch (Exception exception) {
                Toast.makeText(activity, "Could not add this ROM folder.", Toast.LENGTH_LONG).show();
            }
            return true;
        }
        if (!prefs.getBoolean("root_picker_pending", false)) return false;
        boolean setup = prefs.getBoolean("rom_setup_picker_pending", false);
        prefs.edit().remove("root_picker_pending").remove("rom_setup_picker_pending").apply();
        if (root == null) {
            if (setup) RomLibrarySetup.showMissing(activity);
            return true;
        }
        new Thread(() -> {
            String message;
            boolean matched = false;
            try {
                activity.getContentResolver().takePersistableUriPermission(root, 3);
                Map<String, Uri> folders = new LinkedHashMap<>();
                String rootId = DocumentsContract.getTreeDocumentId(root);
                Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(root, rootId);
                try (Cursor cursor = activity.getContentResolver().query(children,
                        new String[] { DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                                DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                                DocumentsContract.Document.COLUMN_MIME_TYPE }, null, null, null)) {
                    if (cursor == null) throw new IllegalStateException("Folder unavailable");
                    while (cursor.moveToNext()) {
                        if (!DocumentsContract.Document.MIME_TYPE_DIR.equals(cursor.getString(2))) continue;
                        String name = cursor.getString(1).toLowerCase(Locale.ROOT)
                                .replaceAll("[^a-z0-9]", "");
                        Uri folder = root.buildUpon().appendPath("document").appendPath(cursor.getString(0)).build();
                        folders.put(name, folder);
                    }
                }
                SharedPreferences.Editor editor = prefs.edit().putString("root_rom_directory", root.toString());
                StringBuilder found = new StringBuilder();
                assign(editor, folders, "playstation", "PS1", found, "ps1", "psx", "playstation");
                assign(editor, folders, "playstation_2", "PS2", found, "ps2", "playstation2");
                assign(editor, folders, "nes", "NES", found, "nes", "famicom", "fc", "nintendoentertainmentsystem", "nintendoentertainmentsystemfamicom", "nintendonintendoentertainmentsystem");
                Uri gb = choose(folders, "gb", "gameboy");
                Uri gbc = choose(folders, "gbc", "gameboycolor");
                Uri combined = choose(folders, "gbgbc", "gameboygameboycolor");
                if (combined != null) { gb = combined; gbc = combined; }
                if (gb != null || gbc != null) {
                    Uri primary = gb != null ? gb : gbc;
                    editor.putString("game_boy", primary.toString());
                    editor.putString("root_auto_game_boy", primary.toString());
                    editor.remove("root_gbc_directory");
                    if (gbc != null) editor.putString("root_gbc_directory", gbc.toString());
                    if (gb != null) append(found, "GB");
                    if (gbc != null) append(found, "GBC");
                }
                assign(editor, folders, "game_boy_advance", "GBA", found, "gba", "gameboyadvance");
                editor.apply();
                matched = found.length() > 0;
                message = found.length() == 0 ? "No matching system folders found. Existing directories were kept."
                        : "Autofilled: " + found + ". Unmatched system directories were kept.";
            } catch (Exception exception) {
                message = "Could not read this ROM folder. Existing directories were kept.";
            }
            final String result = message;
            final boolean linked = matched;
            activity.runOnUiThread(() -> {
                if (activity.isFinishing() || activity.isDestroyed()) return;
                if (setup) RomLibrarySetup.selectionFinished(activity, linked);
                else refreshSettings(activity);
                Toast.makeText(activity, result, Toast.LENGTH_LONG).show();
            });
        }, "RootRomDirectory").start();
        return true;
    }

    private static void refreshSettings(Activity activity) {
        try {
            Class<?> page = Class.forName("com.chimeragaming.pixelnavigator.MainActivity$Page");
            Method refresh = activity.getClass().getDeclaredMethod("showShell", page);
            refresh.setAccessible(true);
            refresh.invoke(activity, page.getField("SETTINGS").get(null));
        } catch (Exception exception) { }
    }

    private static Uri choose(Map<String, Uri> folders, String... names) {
        for (String name : names) if (folders.containsKey(name)) return folders.get(name);
        return null;
    }

    private static void assign(SharedPreferences.Editor editor, Map<String, Uri> folders,
            String key, String title, StringBuilder found, String... names) {
        Uri folder = choose(folders, names);
        if (folder == null) return;
        editor.putString(key, folder.toString());
        append(found, title);
    }

    private static void append(StringBuilder found, String title) {
        if (found.length() > 0) found.append(", ");
        found.append(title);
    }

    public static String documentId(Uri uri) {
        try { return DocumentsContract.getDocumentId(uri); }
        catch (IllegalArgumentException exception) { return DocumentsContract.getTreeDocumentId(uri); }
    }

    private static String displayPath(Uri uri) {
        try {
            String id = DocumentsContract.getTreeDocumentId(uri);
            return id.startsWith("primary:") ? "/storage/emulated/0/" + id.substring(8) : id;
        } catch (Exception exception) { return uri.toString(); }
    }

    public static Uri searchUri(Context context, String systemId) {
        Uri override = searchTree.get();
        if (override != null) return override;
        String saved = context.getSharedPreferences(PREFS, 0).getString(systemId, null);
        return saved == null ? null : Uri.parse(saved);
    }

    public static List<Uri> searchFolders(Context context, String systemId) {
        SharedPreferences prefs = context.getSharedPreferences(PREFS, 0);
        List<Uri> folders = new ArrayList<>();
        String primary = prefs.getString(systemId, null);
        if (primary != null) folders.add(Uri.parse(primary));
        for (int slot = 2; slot <= MAX_FOLDERS; slot++) {
            String saved = prefs.getString(extraKey(systemId, slot), null);
            if (saved != null) {
                Uri uri = Uri.parse(saved);
                if (!folders.contains(uri)) folders.add(uri);
            }
        }
        if ("game_boy".equals(systemId) && primary != null
                && primary.equals(prefs.getString("root_auto_game_boy", null))) {
            String gbc = prefs.getString("root_gbc_directory", null);
            if (gbc != null) {
                Uri uri = Uri.parse(gbc);
                if (!folders.contains(uri)) folders.add(uri);
            }
        }
        return folders;
    }

    public static Object find(Object store, Context context, Object game) {
        try {
            Method single = store.getClass().getMethod("findSingle", Context.class, game.getClass());
            String system = (String) game.getClass().getMethod("getSystemId").invoke(game);
            for (Uri folder : searchFolders(context, system)) {
                searchTree.set(folder);
                try {
                    Object result = single.invoke(store, context, game);
                    if (result != null) return result;
                } catch (Exception exception) { }
            }
            return null;
        } catch (Exception exception) {
            return null;
        } finally {
            searchTree.remove();
        }
    }
}
