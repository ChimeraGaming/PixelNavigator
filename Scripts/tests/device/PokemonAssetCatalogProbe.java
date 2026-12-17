import android.content.Context;
import android.content.res.AssetManager;
import android.os.Looper;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.Map;
import org.json.JSONObject;

/** Packaged catalog load regression. No views, emulator inputs or memory clients. */
public final class PokemonAssetCatalogProbe {
    public static void main(String[] args) throws Exception {
        Looper.prepareMainLooper();
        Class<?> activity = Class.forName("android.app.ActivityThread");
        Constructor<?> ctor = activity.getDeclaredConstructor();
        ctor.setAccessible(true);
        Object thread = ctor.newInstance();
        Context system = (Context) activity.getMethod("getSystemContext").invoke(thread);
        Context context = system.createPackageContext("com.chimeragaming.pixelnavigator", 3);
        AssetManager assets = context.getAssets();
        Class<?> bundles = Class.forName("com.chimeragaming.pixelnavigator.ui.PokemonBundleInput");
        for (String path : new String[]{
            "games/pokemon_clover/battle_dex/wild_encounters.json",
            "games/pokemon_clover/battle_dex/map_items.json",
            "games/pokemon_clover/battle_dex/map_objects.json"
        }) {
            try (InputStream input = (InputStream) bundles.getMethod("open", AssetManager.class, String.class).invoke(null, assets, path)) {
                ByteArrayOutputStream output = new ByteArrayOutputStream();
                byte[] buffer = new byte[4096];
                for (int n; (n = input.read(buffer)) != -1;) output.write(buffer, 0, n);
                JSONObject json = new JSONObject(new String(output.toByteArray(), "UTF-8"));
                if (json.length() == 0) throw new AssertionError("Empty original catalog: " + path);
                System.out.println("Archive catalog opened: " + path + " (" + output.size() + " bytes)");
            }
        }
        String[][] groups = {
            {"pokemonclover", "CloverEncounterCatalog", "CloverMapItemCatalog", "CloverMapObjectCatalog"},
            {"pokemoncrown", "CrownEncounterCatalog", "CrownMapItemCatalog", "CrownMapObjectCatalog"},
            {"pokemonunbound", "UnboundEncounterCatalog", "UnboundMapItemCatalog", "UnboundMapObjectCatalog"},
            {"pokemonodyssey", "OdysseyEncounterCatalog", "OdysseyMapItemCatalog", "OdysseyMapObjectCatalog"},
            {"pokemonsoulgold", "SoulGoldEncounterCatalog", "SoulGoldMapItemCatalog", "SoulGoldMapObjectCatalog"}
        };
        int checked = 0;
        for (String[] group : groups) for (int i = 1; i < group.length; i++) {
            Class<?> type = Class.forName("com.chimeragaming.pixelnavigator.games." + group[0] + "." + group[i]);
            Object catalog = type.getConstructor(Context.class).newInstance(context);
            Field field = type.getDeclaredField("maps");
            field.setAccessible(true);
            Object maps = field.get(catalog);
            int count = maps instanceof JSONObject ? ((JSONObject) maps).length() : ((Map<?, ?>) maps).size();
            if (count == 0) throw new AssertionError("Empty maps in " + group[i]);
            checked++;
            System.out.println(group[i] + ": " + count + " populated maps");
        }
        System.out.println("Passed " + checked + " production catalog constructors using packaged assets");
        System.exit(0);
    }
}
