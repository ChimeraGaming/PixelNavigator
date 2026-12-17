package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.widget.Toast;
import java.io.File;
import java.lang.reflect.Method;
import java.text.Normalizer;
import java.util.Locale;

public final class MissingRomPrompt {
    private MissingRomPrompt() {}

    public static boolean showIfMissing(Activity activity, Object game) {
        String id;
        try {
            id = (String) game.getClass().getMethod("getId").invoke(game);
        } catch (Exception unavailable) {
            return false;
        }
        String title;
        try {
            title = (String) game.getClass().getMethod("getDisplayName").invoke(game);
        } catch (Exception unavailable) {
            title = "Game";
        }
        try {
            String saved = activity.getSharedPreferences("pixelnavigator_roms", 0).getString(id, null);
            String sourceName = activity.getSharedPreferences("pixelnavigator_roms", 0)
                    .getString(id + ".source_name", null);
            if (readable(activity, saved) && (!"pokemon_water_blue".equals(id)
                    || matchesGameName(sourceName == null ? saved : sourceName, game))) return false;
            Class<?> folderType = Class.forName("com.chimeragaming.pixelnavigator.library.SystemRomFolderStore");
            Object folderStore = folderType.getField("INSTANCE").get(null);
            Object found = folderType.getMethod("find", Context.class, game.getClass())
                    .invoke(folderStore, activity, game);
            if (found != null && matchesGameName((String) found.getClass()
                    .getMethod("getName").invoke(found), game)) return false;
            String bundled = (String) game.getClass().getMethod("getRomPath").invoke(game);
            if (readable(activity, bundled)) return false;
        } catch (Exception unavailable) {
            // If the game cannot be located, offer the same ROM actions as the game card.
        }
        if (JakGameSupport.isGameId(id) && !hasDownload(game)) {
            PopupTheme.apply(new AlertDialog.Builder(activity)
                    .setTitle(title + " disc image not found")
                    .setMessage("Select the prepared PS2 CHD from your device.")
                    .setPositiveButton("Find disc image", (dialog, which) -> action(activity, game, "selectRom"))
                    .setNegativeButton("Cancel", null)
                    .show());
            return true;
        }
        PopupTheme.apply(new AlertDialog.Builder(activity)
                .setTitle(title + " ROM not found")
                .setMessage("Choose a ROM from your device or download " + title + ".")
                .setPositiveButton("Download", (dialog, which) -> action(activity, game, "prepareRomDownload"))
                .setNeutralButton("Find ROM", (dialog, which) -> action(activity, game, "selectRom"))
                .setNegativeButton("Cancel", null)
                .show());
        return true;
    }

    private static boolean hasDownload(Object game) {
        try {
            String link = (String) game.getClass().getMethod("getRomDownloadUrl").invoke(game);
            return link != null && !link.isEmpty();
        } catch (ReflectiveOperationException unavailable) {
            return false;
        }
    }

    private static String normalized(String name) {
        String ascii = Normalizer.normalize(name.toLowerCase(Locale.ROOT), Normalizer.Form.NFD)
                .replaceAll("\\p{M}+", "");
        return ascii.replaceAll("[^a-z0-9]", "");
    }

    private static String stem(String path) {
        if (path == null) return "";
        String name = new File(Uri.decode(path)).getName();
        int dot = name.lastIndexOf('.');
        return normalized(dot < 0 ? name : name.substring(0, dot));
    }

    private static boolean matchesGameName(String name, Object game) throws Exception {
        if (name == null) return false;
        String candidate = stem(name);
        String id = (String) game.getClass().getMethod("getId").invoke(game);
        if ("pokemon_water_blue".equals(id))
            return candidate.contains("waterblue") || candidate.contains("azulagua");
        String registered = stem((String) game.getClass().getMethod("getRomPath").invoke(game));
        if (registered.length() >= 5 && (candidate.equals(registered)
                || candidate.contains(registered))) return true;
        String key = id;
        for (String prefix : new String[] {"pokemon_", "castlevania_", "zelda_",
                "dragon_ball_z_", "kingdom_hearts_"}) {
            if (key.startsWith(prefix)) {
                key = key.substring(prefix.length());
                break;
            }
        }
        if (key.equals("odyssey") && (candidate.contains("odysseyii")
                || candidate.contains("odyssey2"))) return false;
        if (key.equals("legacy_of_goku") && (candidate.contains("gokuii")
                || candidate.contains("goku2"))) return false;
        if (key.equals("breath_of_fire_gba"))
            return (candidate.contains("breathoffire") || candidate.contains("bof1"))
                    && !candidate.contains("breathoffireiii") && !candidate.contains("breathoffireiv")
                    && !candidate.contains("dragonquarter");
        if (key.equals("breath_of_fire_iii"))
            return candidate.contains("breathoffireiii") || candidate.contains("breathoffire3")
                    || candidate.contains("bof3");
        if (key.equals("breath_of_fire_iv"))
            return candidate.contains("breathoffireiv") || candidate.contains("breathoffire4")
                    || candidate.contains("bof4");
        if (key.equals("heart_and_soul")) return candidate.contains("heartsoul");
        if (key.equals("dark_rising_1")) return candidate.contains("darkrising")
                && !candidate.contains("darkrising2");
        if (key.equals("odyssey_ii_demo")) return candidate.contains("odysseyii")
                || candidate.contains("odyssey2");
        if (key.equals("sunset_edition")) return candidate.contains("sunset");
        if (key.equals("metroid_classic_nes")) return candidate.contains("classicnes")
                || candidate.contains("nesclassic");
        if (key.equals("legacy_of_goku_ii")) return candidate.contains("legacyofgokuii")
                || candidate.contains("legacyofgoku2");
        return candidate.contains(normalized(key));
    }

    public static boolean rejectFolderMatch(String name, Object game) {
        try {
            return !matchesGameName(name, game);
        } catch (Exception unavailable) {
            return false;
        }
    }

    private static boolean readable(Context context, String path) {
        if (path == null || path.isEmpty()) return false;
        if (!path.startsWith("content://")) return new File(path).isFile();
        try (ParcelFileDescriptor file = context.getContentResolver()
                .openFileDescriptor(Uri.parse(path), "r")) {
            return file != null;
        } catch (Exception unavailable) {
            return false;
        }
    }

    private static void action(Activity activity, Object game, String name) {
        try {
            Method method = activity.getClass().getDeclaredMethod(name, game.getClass());
            method.setAccessible(true);
            method.invoke(activity, game);
        } catch (Exception unavailable) {
            Toast.makeText(activity, "Could not open the ROM action", Toast.LENGTH_LONG).show();
        }
    }
}
