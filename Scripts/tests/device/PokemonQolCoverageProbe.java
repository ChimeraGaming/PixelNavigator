import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;

/** Read-only checks against each installed game catalog and the actual Dex views. */
public final class PokemonQolCoverageProbe {
    private static void findPortraits(View root, List<ImageView> portraits) {
        if (root instanceof ImageView && root.getContentDescription() != null
                && root.getContentDescription().toString().startsWith("Open ")) portraits.add((ImageView)root);
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup)root;
            for (int i = 0; i < group.getChildCount(); i++) findPortraits(group.getChildAt(i), portraits);
        }
    }

    private static String header(View root) {
        if (root instanceof TextView) {
            String value = ((TextView)root).getText().toString();
            if (value.startsWith("#")) return value;
        }
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup)root;
            for (int i = 0; i < group.getChildCount(); i++) {
                String value = header(group.getChildAt(i));
                if (value != null) return value;
            }
        }
        return null;
    }

    public static void main(String[] args) throws Exception {
        Context context = DexLayoutProbe.context();
        Class<?> registry = Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
        Class<?> function = Class.forName("kotlin.jvm.functions.Function0");
        Object callback = Proxy.newProxyInstance(function.getClassLoader(), new Class[]{function},
                (object, call, params) -> Class.forName("kotlin.Unit").getField("INSTANCE").get(null));
        for (String id : args[0].split(",")) {
            Object profile = registry.getMethod("find", String.class).invoke(registry.getField("INSTANCE").get(null), id);
            if (profile == null) throw new AssertionError(id + " has no registered profile");
            View tracker = new View(context);
            View hud = (View)Class.forName("com.chimeragaming.pixelnavigator.ui.CompanionHudView")
                    .getConstructor(Context.class, profile.getClass(), View.class, function)
                    .newInstance(context, profile, tracker, callback);
            View dex = (View)DexLayoutProbe.get(hud, "dexPage");
            Object catalog = DexLayoutProbe.get(dex, "catalog");
            List<?> entries = (List<?>)catalog.getClass().getMethod("getEntries").invoke(catalog);
            if (entries.isEmpty()) throw new AssertionError(id + " has no Dex entries");
            if (args.length > 1 && !args[1].isEmpty()) {
                Method lookup = catalog.getClass().getMethod("entryForSpeciesId", int.class);
                List<Integer> missing = new ArrayList<>();
                int tested = 0;
                for (String token : args[1].split(",")) {
                    int number = Integer.parseInt(token);
                    if (lookup.invoke(catalog, number) == null) missing.add(number);
                    tested++;
                }
                System.out.println("ENCOUNTERS\t" + id + "\ttested=" + tested
                        + "\tmissing=" + missing.size() + "\tids=" + missing);
            }
            Method speciesId = entries.get(0).getClass().getMethod("getSpeciesId");
            Method showSpecies = dex.getClass().getMethod("showSpecies", int.class);
            int firstId = ((Number)speciesId.invoke(entries.get(0))).intValue();
            boolean encounterOpen = (Boolean)Class.forName("com.chimeragaming.pixelnavigator.ui.EncounterDexNavigation")
                    .getMethod("open", View.class, int.class).invoke(null, tracker, firstId);
            if (!encounterOpen || !"DEX".equals(String.valueOf(DexLayoutProbe.get(hud, "activeTab")))
                    || header(dex) == null) throw new AssertionError(id + " encounter sprite cannot open its Dex entry");
            String before = null, after = null;
            int inspected = 0;
            for (Object entry : entries) {
                if (inspected++ >= 12) break;
                int number = ((Number)speciesId.invoke(entry)).intValue();
                showSpecies.invoke(dex, number);
                before = header(dex);
                List<ImageView> portraits = new ArrayList<>();
                findPortraits(dex, portraits);
                if (inspected == 1) {
                    List<?> evolutions = (List<?>)entry.getClass().getMethod("getEvolutions").invoke(entry);
                    List<?> lines = (List<?>)catalog.getClass().getMethod("evolutionLines", entry.getClass()).invoke(catalog, entry);
                    boolean authored = (Boolean)entry.getClass().getMethod("getHasAuthoredEvolutions").invoke(entry);
                    System.out.println("SAMPLE\t" + id + "\t" + before + "\tevolutions=" + evolutions.size()
                            + "\tlines=" + lines.size() + "\tportraits=" + portraits.size()
                            + "\tauthored=" + authored);
                    if (portraits.isEmpty()) break;
                }
                for (ImageView portrait : portraits) {
                    String target = portrait.getContentDescription().toString();
                    target = target.substring("Open ".length(), target.length() - " in National Dex".length());
                    if (before != null && before.endsWith("  " + target)) continue;
                    if (portrait.getVisibility() != View.VISIBLE) continue;
                    if (!portrait.performClick()) throw new AssertionError(id + " evolution portrait did not accept a tap");
                    after = header(dex);
                    if (after == null || after.equals(before) || !after.endsWith("  " + target))
                        throw new AssertionError(id + " evolution tap selected " + after + " instead of " + target);
                    break;
                }
                if (after != null && !after.equals(before)) break;
            }
            if (after == null || after.equals(before)) throw new AssertionError(id + " has no verified evolution portrait");
            System.out.println("PASS\t" + id + "\tentries=" + entries.size() + "\tencounterDex=" + firstId
                    + "\tevolution=" + before + " -> " + after);
            ((ExecutorService)DexLayoutProbe.get(dex, "caughtExecutor")).shutdownNow();
            ((AutoCloseable)catalog).close();
        }
        System.exit(0);
    }
}
