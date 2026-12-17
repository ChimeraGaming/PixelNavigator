package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/** Version-specific Unbound text, independent of the device's system language. */
public final class UnboundNames {
    private static volatile boolean french;
    private static JSONObject species = new JSONObject(), dex = new JSONObject(), abilities = new JSONObject();
    private static boolean loaded;
    private static String selection;
    private static List<?> sourceEntries, frenchEntries;
    private static final String ROMS = "pixelnavigator_roms";

    private UnboundNames() {}

    private static boolean unbound(Object game) {
        try { return "pokemon_unbound".equals(game.getClass().getMethod("getId").invoke(game)); }
        catch (Exception error) { return false; }
    }

    public static synchronized void initialize(Context context, Object game) {
        if (game != null && !unbound(game)) return;
        if (!loaded) {
            try (InputStream input = context.getAssets().open("games/pokemon_unbound/localization/fr.json")) {
                ByteArrayOutputStream output = new ByteArrayOutputStream();
                byte[] buffer = new byte[8192];
                int count;
                while ((count = input.read(buffer)) != -1) output.write(buffer, 0, count);
                JSONObject data = new JSONObject(output.toString("UTF-8"));
                species = data.getJSONObject("species");
                dex = data.getJSONObject("dex");
                abilities = data.getJSONObject("abilities");
                loaded = true;
            } catch (Exception error) { Log.w("UnboundNames", "Unable to load French game text", error); }
        }
        SharedPreferences roms = context.getSharedPreferences(ROMS, 0);
        String selected = roms.getString("pokemon_unbound.source_name", "") + "|" +
                roms.getString("pokemon_unbound.sha256", "");
        if (!selected.equals(selection)) {
            selection = selected;
            String name = roms.getString("pokemon_unbound.source_name", "");
            french = name.toLowerCase(java.util.Locale.ROOT).contains("french") ||
                    (name.isEmpty() && context.getSharedPreferences("pixelnavigator_rom_versions", 0)
                            .getBoolean("pokemon_unbound.running_french", false));
        }
    }

    public static void refresh(Context context, Object memory) {
        try {
            byte[] bytes = (byte[]) memory.getClass().getMethod("read", long.class, int.class)
                    .invoke(memory, 0x0966A997L, 11);
            if (bytes == null || bytes.length != 11) return;
            byte[] pokemon = new byte[18];
            System.arraycopy(bytes, 0, pokemon, 8, 10);
            String first = GbaPokemonText.nickname(pokemon);
            if (!"Bulbasaur".equals(first) && !"Bulbizarre".equals(first)) return;
            boolean value = "Bulbizarre".equals(first);
            french = value;
            SharedPreferences prefs = context.getSharedPreferences("pixelnavigator_rom_versions", 0);
            if (prefs.getBoolean("pokemon_unbound.running_french", false) != value)
                prefs.edit().putBoolean("pokemon_unbound.running_french", value).apply();
        } catch (Exception error) { Log.w("UnboundNames", "Unable to identify running ROM text", error); }
    }

    public static String language(Object game) { return unbound(game) ? (french ? "fr" : "en") : ""; }

    public static String speciesName(int id, String fallback) {
        return french ? species.optString(Integer.toString(id), fallback) : fallback;
    }

    public static String partyName(Object pokemon, String fallback) {
        try {
            String name = (String) pokemon.getClass().getMethod("getNickname").invoke(pokemon);
            if (name != null && !name.isEmpty()) return name;
        } catch (Exception error) { Log.w("UnboundNames", "Unable to read party name", error); }
        return fallback;
    }

    private static String normalized(String name) {
        StringBuilder key = new StringBuilder();
        for (char character : name.toLowerCase(java.util.Locale.ROOT).toCharArray())
            if (Character.isLetterOrDigit(character)) key.append(character);
        return key.toString();
    }

    public static synchronized List<?> entries(Context context, Object game, List<?> originals) {
        if (!unbound(game) || !french) return originals;
        if (sourceEntries == originals && frenchEntries != null) return frenchEntries;
        try {
            List<Object> result = new ArrayList<>(originals.size());
            if (!originals.isEmpty()) {
                Class<?> type = originals.get(0).getClass();
                Method[] components = new Method[14];
                for (int i = 0; i < components.length; i++) components[i] = type.getMethod("component" + (i + 1));
                Method copy = null;
                for (Method method : type.getMethods()) if (method.getName().equals("copy") && method.getParameterTypes().length == 14) copy = method;
                if (copy == null) throw new NoSuchMethodException("National Dex entry copy");
                Map<String,Object> targets = new HashMap<>();
                Map<String,Object> numberedTargets = new HashMap<>();
                for (Object original : originals) {
                    String name = normalized((String) components[2].invoke(original));
                    targets.put(name, original);
                    numberedTargets.put(components[0].invoke(original) + "|" + name, original);
                }
                for (Object original : originals) {
                    Object[] values = new Object[14];
                    for (int i = 0; i < values.length; i++) values[i] = components[i].invoke(original);
                    values[2] = species.optString(String.valueOf(values[1]), (String) values[2]);
                    JSONObject nativeEntry = dex.optJSONObject(String.valueOf(values[0]));
                    if (nativeEntry != null) {
                        values[5] = nativeEntry.optString("category", (String) values[5]);
                        values[8] = nativeEntry.optString("description", (String) values[8]);
                    }
                    List<String> translatedAbilities = new ArrayList<>();
                    for (Object ability : (List<?>) values[9]) {
                        String name = (String) ability;
                        translatedAbilities.add(abilities.optString(name, name));
                    }
                    values[9] = Collections.unmodifiableList(translatedAbilities);
                    List<Object> translatedEvolutions = new ArrayList<>();
                    for (Object evolution : (List<?>) values[11]) {
                        Class<?> evolutionType = evolution.getClass();
                        String name = (String) evolutionType.getMethod("getName").invoke(evolution);
                        Object originalNumber = evolutionType.getMethod("getNumber").invoke(evolution);
                        Object target = numberedTargets.get(originalNumber + "|" + normalized(name));
                        if (target == null) target = targets.get(normalized(name));
                        if (target == null) {
                            translatedEvolutions.add(evolution);
                            continue;
                        }
                        int number = ((Number) components[0].invoke(target)).intValue();
                        String nativeName = species.optString(String.valueOf(components[1].invoke(target)), name);
                        Object method = evolutionType.getMethod("getMethod").invoke(evolution);
                        Object parameter = evolutionType.getMethod("getParameter").invoke(evolution);
                        Object translated = evolutionType.getMethod("copy", int.class, String.class, String.class, String.class)
                                .invoke(evolution, number, nativeName, method, parameter);
                        evolutionType.getField("targetSpeciesId").setInt(translated, ((Number) components[1].invoke(target)).intValue());
                        translatedEvolutions.add(translated);
                    }
                    values[11] = Collections.unmodifiableList(translatedEvolutions);
                    Object entry = copy.invoke(original, values);
                    result.add(entry);
                }
            }
            sourceEntries = originals;
            frenchEntries = Collections.unmodifiableList(result);
            return frenchEntries;
        } catch (Exception error) {
            Log.w("UnboundNames", "Unable to apply French Dex text", error);
            return originals;
        }
    }

    public static String dexText(Context context, Object game, String text) {
        if (!unbound(game) || !french) return text;
        String[] english = {"National Dex", "Search by name or number", "GRASS", "FIRE", "WATER", "ELECTRIC", "ICE", "FIGHTING", "GROUND", "FLYING", "PSYCHIC", "BUG", "ROCK", "GHOST", "DARK", "STEEL", "FAIRY", "Height", "Weight", "Category", "Abilities", "Base Stats", "Evolution", "Evolutions", "Description", "BASE STATS", "EVOLUTION", "WHERE TO FIND", "HP", "Attack", "Defense", "Sp. Attack", "Sp. Defense", "Speed", "< NATIONAL DEX", "SHINY VARIANT", "NORMAL VARIANT"};
        String[] translated = {"Pokédex National", "Rechercher par nom ou numéro", "PLANTE", "FEU", "EAU", "ÉLECTRIK", "GLACE", "COMBAT", "SOL", "VOL", "PSY", "INSECTE", "ROCHE", "SPECTRE", "TÉNÈBRES", "ACIER", "FÉE", "Taille", "Poids", "Catégorie", "Talents", "Statistiques de base", "Évolution", "Évolutions", "Description", "STATISTIQUES DE BASE", "ÉVOLUTION", "OÙ LE TROUVER", "PV", "Attaque", "Défense", "Attaque Sp.", "Défense Sp.", "Vitesse", "< POKÉDEX NATIONAL", "FORME CHROMATIQUE", "FORME NORMALE"};
        for (int i = 0; i < english.length; i++) if (english[i].equals(text)) return translated[i];
        return text;
    }
}
