package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.lang.reflect.Method;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

public final class LibraryOrder {
    private static final String SORT_KEY = "library_game_sort";
    private LibraryOrder() {}

    public static String mode(Context context) {
        String saved = context.getSharedPreferences("library", Context.MODE_PRIVATE)
                .getString(SORT_KEY, "Alphanumerical");
        return "Recent".equals(saved) ? "Recent" : "Alphanumerical";
    }

    public static void setMode(Context context, String selected) {
        context.getSharedPreferences("library", Context.MODE_PRIVATE).edit()
                .putString(SORT_KEY, "Recent".equals(selected) ? "Recent" : "Alphanumerical").apply();
    }

    public static List<?> sortedGames(Context context, List<?> entries) {
        GamePlaytime.sync(context);
        if (!"Recent".equals(mode(context))) return sorted(entries, "getDisplayName");
        List<?> result = sorted(entries, "getDisplayName");
        try {
            Method id = null;
            for (Object entry : result) {
                id = entry.getClass().getDeclaredMethod("getId");
                id.setAccessible(true);
                break;
            }
            if (id == null) return result;
            Method getter = id;
            Collections.sort((List<Object>) result, (left, right) -> {
                try {
                    long a = GamePlaytime.lastLaunch(context, (String) getter.invoke(left));
                    long b = GamePlaytime.lastLaunch(context, (String) getter.invoke(right));
                    return Long.compare(b, a);
                } catch (ReflectiveOperationException error) {
                    throw new IllegalArgumentException("Cannot read game IDs", error);
                }
            });
            return result;
        } catch (ReflectiveOperationException error) {
            throw new IllegalArgumentException("Cannot read game IDs", error);
        }
    }

    public static List<?> sorted(List<?> entries, String nameGetter) {
        List<NamedEntry> names = new ArrayList<>();
        try {
            for (Object entry : entries) {
                Method getter = entry.getClass().getDeclaredMethod(nameGetter);
                getter.setAccessible(true);
                String name = (String) getter.invoke(entry);
                String gameId = "";
                if ("getDisplayName".equals(nameGetter)) try {
                    Method id = entry.getClass().getDeclaredMethod("getId");
                    id.setAccessible(true);
                    gameId = (String) id.invoke(entry);
                } catch (NoSuchMethodException ignored) { }
                names.add(new NamedEntry(entry, key(gameSortName(gameId, name))));
            }
        } catch (ReflectiveOperationException exception) {
            throw new IllegalArgumentException("Cannot read library names", exception);
        }
        Collections.sort(names, (left, right) -> compare(left.name, right.name));
        List<Object> result = new ArrayList<>();
        for (NamedEntry entry : names) result.add(entry.value);
        return result;
    }

    private static String gameSortName(String id, String name) {
        if ("wizardry_proving_grounds_nes".equals(id)) return "Wizardry 1";
        if ("wizardry_knight_of_diamonds_nes".equals(id)) return "Wizardry 2";
        if ("wizardry_legacy_of_llylgamyn_nes".equals(id)) return "Wizardry 3";
        if ("dragon_warrior_i_ii".equals(id)) return "Dragon Quest 1 and 2";
        if ("dragon_warrior_iii".equals(id)) return "Dragon Quest 3";
        if ("dragon_quest_iv".equals(id)) return "Dragon Quest 4";
        if ("dragon_quest_v_ps2".equals(id)) return "Dragon Quest 5";
        if ("jak_precursor_legacy_ps2".equals(id)) return "Jak and Daxter 1";
        if ("jak_ii_ps2".equals(id)) return "Jak and Daxter 2";
        if ("jak_3_ps2".equals(id)) return "Jak and Daxter 3";
        if ("jak_lost_frontier_ps2".equals(id)) return "Jak and Daxter 4";
        return name;
    }

    public static int compareGames(String leftId, String leftName, String rightId, String rightName) {
        return compare(key(gameSortName(leftId, leftName)), key(gameSortName(rightId, rightName)));
    }

    private static String key(String name) {
        return Normalizer.normalize(cardName(name), Normalizer.Form.NFD)
                .replaceAll("\\p{M}+", "").toLowerCase(Locale.ROOT);
    }

    public static String cardName(String name) {
        if (name.startsWith("Pokémon ")) return name.substring(8);
        if (name.startsWith("Pokemon ")) return name.substring(8);
        return name;
    }

    private static int compare(String left, String right) {
        int a = 0, b = 0;
        while (a < left.length() && b < right.length()) {
            char x = left.charAt(a), y = right.charAt(b);
            if (x >= '0' && x <= '9' && y >= '0' && y <= '9') {
                int endA = a, endB = b;
                while (endA < left.length() && left.charAt(endA) >= '0'
                        && left.charAt(endA) <= '9') endA++;
                while (endB < right.length() && right.charAt(endB) >= '0'
                        && right.charAt(endB) <= '9') endB++;
                while (a < endA - 1 && left.charAt(a) == '0') a++;
                while (b < endB - 1 && right.charAt(b) == '0') b++;
                int length = Integer.compare(endA - a, endB - b);
                if (length != 0) return length;
                while (a < endA) {
                    int digit = Character.compare(left.charAt(a++), right.charAt(b++));
                    if (digit != 0) return digit;
                }
            } else {
                if (x != y) return Character.compare(x, y);
                a++;
                b++;
            }
        }
        return Integer.compare(left.length() - a, right.length() - b);
    }

    private static final class NamedEntry {
        final Object value;
        final String name;

        NamedEntry(Object value, String name) {
            this.value = value;
            this.name = name;
        }
    }
}
