import android.app.AlertDialog;
import android.content.*;
import android.content.res.AssetManager;
import android.graphics.*;
import android.os.Looper;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;

public class RomVersionsProbe {
    static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
    static Object invoke(Class<?> type, String name, Class<?>[] signature, Object... args) throws Exception {
        Method method = type.getDeclaredMethod(name, signature);
        method.setAccessible(true);
        return method.invoke(null, args);
    }
    static class MemoryContext extends ContextWrapper {
        final Map<String, Map<String, Object>> stores = new HashMap<>();
        final AssetManager assets;
        MemoryContext(Context base, AssetManager assets) { super(base); this.assets = assets; }
        @Override public AssetManager getAssets() { return assets; }
        @Override public Object getSystemService(String name) {
            return name.equals("autofill") ? null : super.getSystemService(name);
        }
        @Override public SharedPreferences getSharedPreferences(String name, int mode) {
            Map<String, Object> data = stores.computeIfAbsent(name, key -> new HashMap<>());
            return (SharedPreferences) Proxy.newProxyInstance(getClass().getClassLoader(),
                    new Class<?>[] { SharedPreferences.class }, (proxy, method, args) -> {
                        if (method.getName().equals("edit")) {
                            return Proxy.newProxyInstance(getClass().getClassLoader(),
                                    new Class<?>[] { SharedPreferences.Editor.class }, (editor, edit, values) -> {
                                        if (edit.getName().startsWith("put")) {
                                            if (values[1] == null) data.remove(values[0]);
                                            else data.put((String) values[0], values[1]);
                                            return editor;
                                        }
                                        if (edit.getName().equals("remove")) { data.remove(values[0]); return editor; }
                                        if (edit.getName().equals("clear")) { data.clear(); return editor; }
                                        return edit.getName().equals("commit") ? true : null;
                                    });
                        }
                        if (method.getName().equals("getAll")) return new HashMap<>(data);
                        if (method.getName().equals("contains")) return data.containsKey(args[0]);
                        if (method.getName().startsWith("get")) return data.getOrDefault(args[0], args[1]);
                        return null;
                    });
        }
    }
    static void textBounds(View view, int width, int height, Set<String> seen) {
        if (view instanceof TextView && view.getVisibility() == View.VISIBLE) {
            TextView text = (TextView) view;
            String label = text.getText().toString();
            if (Arrays.asList("English", "French", "Cancel").contains(label)) {
                check(text.getWidth() > 0 && text.getHeight() > 0, "Missing text bounds: " + label);
                check(text.getLayout() != null && text.getLayout().getEllipsisCount(0) == 0,
                        "Clipped label: " + label);
                seen.add(label);
            }
        }
        if (view instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) view).getChildCount(); i++)
            textBounds(((ViewGroup) view).getChildAt(i), width, height, seen);
    }
    public static void main(String[] args) throws Exception {
        Looper.prepare();
        Typeface.class.getMethod("loadPreinstalledSystemFontMap").invoke(null);
        Class<?> thread = Class.forName("android.app.ActivityThread");
        Constructor<?> ctor = thread.getDeclaredConstructor(); ctor.setAccessible(true);
        Object system = ctor.newInstance();
        Context base = ((Context) thread.getMethod("getSystemContext").invoke(system))
                .createPackageContext("com.android.shell", 0);
        Field opPackage = base.getClass().getDeclaredField("mOpPackageName"); opPackage.setAccessible(true);
        opPackage.set(base, "com.android.shell");
        android.app.Application application = new android.app.Application();
        Method attach = android.app.Application.class.getDeclaredMethod("attach", Context.class);
        attach.setAccessible(true); attach.invoke(application, new ContextWrapper(base) {
            @Override public Context getApplicationContext() { return this; }
        });
        Field initial = thread.getDeclaredField("mInitialApplication"); initial.setAccessible(true);
        initial.set(system, application);
        Field current = thread.getDeclaredField("sCurrentActivityThread"); current.setAccessible(true);
        current.set(null, system);
        Context shellContext = ((Context) thread.getMethod("getSystemContext").invoke(system))
                .createPackageContext("com.android.shell", 0);
        for (Context testContext : new Context[] { base, shellContext }) {
            Field attribution = testContext.getClass().getDeclaredField("mAttributionSource");
            attribution.setAccessible(true);
            attribution.set(testContext, new AttributionSource.Builder(2000).setPackageName("com.android.shell").build());
        }
        Field systemContext = thread.getDeclaredField("mSystemContext"); systemContext.setAccessible(true);
        systemContext.set(system, shellContext);
        Method activityService = android.app.ActivityManager.class.getDeclaredMethod("getService");
        activityService.setAccessible(true);
        Object manager = activityService.invoke(null);
        Method externalProvider = manager.getClass().getMethod("getContentProviderExternal",
                String.class, int.class, android.os.IBinder.class, String.class);
        externalProvider.setAccessible(true);
        Object provider = externalProvider.invoke(manager, "settings", 0, new android.os.Binder(), "rom-version-probe");
        Field providerField = provider.getClass().getField("provider");
        for (Class<?> settings : new Class<?>[] { android.provider.Settings.Global.class,
                android.provider.Settings.System.class, android.provider.Settings.Secure.class,
                Class.forName("android.provider.Settings$Config") }) {
            Field cacheField = settings.getDeclaredField("sNameValueCache"); cacheField.setAccessible(true);
            Object cache = cacheField.get(null);
            Field holderField = cache.getClass().getDeclaredField("mProviderHolder"); holderField.setAccessible(true);
            Object holder = holderField.get(cache);
            Field contentProvider = holder.getClass().getDeclaredField("mContentProvider"); contentProvider.setAccessible(true);
            contentProvider.set(holder, providerField.get(provider));
        }
        Field namespaces = Class.forName("android.provider.DeviceConfig").getDeclaredField("sNamespaces");
        namespaces.setAccessible(true);
        ((Map) namespaces.get(null)).put("widget", new android.util.Pair<>(null, 1));
        ((Map) namespaces.get(null)).put("widget__listview", new android.util.Pair<>(null, 1));
        for (Class<?> type : new Class<?>[] { Class.forName("android.provider.DeviceConfig"), AbsListView.class }) {
            for (Field field : type.getDeclaredFields()) {
                if (field.getType() == String.class && Modifier.isStatic(field.getModifiers())) {
                    field.setAccessible(true);
                    ((Map) namespaces.get(null)).put(field.get(null), new android.util.Pair<>(null, 1));
                }
            }
        }
        base.setTheme(base.getApplicationInfo().theme);
        AssetManager assets = AssetManager.class.getConstructor().newInstance();
        AssetManager.class.getMethod("addAssetPath", String.class).invoke(assets, args[0]);
        MemoryContext context = new MemoryContext(base, assets);
        Class<?> helper = Class.forName("com.chimeragaming.pixelnavigator.ui.RomVersions");
        Class<?> registry = Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
        Object instance = registry.getField("INSTANCE").get(null);
        Object game = registry.getMethod("find", String.class).invoke(instance, "pokemon_unbound");
        List<?> versions = (List<?>) invoke(helper, "versions", new Class<?>[] { Context.class, Object.class }, context, game);
        check(versions.size() == 2, "Unbound versions missing");
        Object english = invoke(helper, "downloadProfile", new Class<?>[] { Object.class, versions.get(0).getClass() }, game, versions.get(0));
        Object french = invoke(helper, "downloadProfile", new Class<?>[] { Object.class, versions.get(1).getClass() }, game, versions.get(1));
        Object french2 = invoke(helper, "downloadProfile", new Class<?>[] { Object.class, versions.get(1).getClass() }, game, versions.get(1));
        check(game.getClass().getMethod("getRomDownloadFileName").invoke(english).equals("Pokemon Unbound (v2.1.1.1).gba"), "English filename changed");
        check(game.getClass().getMethod("getRomDownloadFileName").invoke(french).equals("Pokemon Unbound (French).gba"), "French filename collision");
        check(game.getClass().getMethod("getRomDownloadUrl").invoke(french).toString().contains("hxIjCL5S#"), "French URL missing");
        check(game.getClass().getMethod("getId").invoke(french).equals("pokemon_unbound"), "Tracker identity changed");
        File en = new File("/data/local/tmp/Pokemon Unbound (v2.1.1.1).gba");
        File fr = new File("/data/local/tmp/Pokemon Unbound (French).gba");
        try {
            try (FileOutputStream out = new FileOutputStream(en)) { out.write(1); }
            try (FileOutputStream out = new FileOutputStream(fr)) { out.write(2); }
            SharedPreferences roms = context.getSharedPreferences("pixelnavigator_roms", 0);
            roms.edit().putString("pokemon_unbound", en.getPath()).putString("pokemon_unbound.source_name", en.getName())
                    .putString("pokemon_unbound.sha256", "english-hash").apply();
            invoke(helper, "rememberSelection", new Class<?>[] { Context.class, Object.class, List.class }, context, game, versions);
            roms.edit().putString("pokemon_unbound", fr.getPath()).putString("pokemon_unbound.source_name", fr.getName())
                    .putString("pokemon_unbound.sha256", "french-hash").apply();
            invoke(helper, "downloaded", new Class<?>[] { Context.class, Object.class, String.class }, context, french, fr.getPath());
            check(invoke(helper, "downloadUrl", new Class<?>[] { Object.class }, french2) != null,
                    "Completing one transfer cleared another equal profile");
            Map<?, ?> paths = (Map<?, ?>) invoke(helper, "installed", new Class<?>[] { Context.class, Object.class, List.class }, context, game, versions);
            check(paths.size() == 2, "Both installed versions not retained");
            Class<?> store = Class.forName("com.chimeragaming.pixelnavigator.library.GameRomStore");
            Object romStore = store.getField("INSTANCE").get(null);
            Method path = store.getMethod("path", Context.class, game.getClass());
            check(path.invoke(romStore, context, game).equals(fr.getPath()), "French launch resolved English");
            invoke(helper, "select", new Class<?>[] { Context.class, Object.class, versions.get(0).getClass(), String.class }, context, game, versions.get(0), en.getPath());
            check(path.invoke(romStore, context, game).equals(en.getPath()), "English switch not remembered");
            check(roms.getString("pokemon_unbound.sha256", "").equals("english-hash"), "Version hash mixed");
            invoke(helper, "select", new Class<?>[] { Context.class, Object.class, versions.get(0).getClass(), String.class }, context, game, versions.get(1), fr.getPath());
            check(roms.getString("pokemon_unbound.sha256", "").equals("french-hash"), "French hash lost");
            fr.delete();
            check(invoke(helper, "selectedPath", new Class<?>[] { Context.class, Object.class }, context, game) == null, "Deleted ROM still selected");
            paths = (Map<?, ?>) invoke(helper, "installed", new Class<?>[] { Context.class, Object.class, List.class }, context, game, versions);
            check(paths.size() == 1, "Deleted ROM still offered");
            Object single = registry.getMethod("find", String.class).invoke(instance, "pokemon_clover");
            check(((List<?>) invoke(helper, "versions", new Class<?>[] { Context.class, Object.class }, context, single)).isEmpty(), "Single-version game changed");
            System.out.println("PASS: independent downloads, filenames, tracker identity, English migration, French selection, both installed versions, metadata switching, deleted-file handling and single-version fallback");
        } finally { en.delete(); fr.delete(); }
        for (int width : new int[] { 1240, 1920 }) for (boolean launch : new boolean[] { false, true }) {
            Context themed = new ContextThemeWrapper(context, android.R.style.Theme_Material_Dialog_Alert);
            AlertDialog dialog = (AlertDialog) invoke(helper, "dialog", new Class<?>[] { Context.class, String.class, String[].class, int.class, DialogInterface.OnClickListener.class },
                    themed, (launch ? "Launch " : "Download ") + "Pokémon Unbound", new String[] { "English", "French" }, launch ? 1 : -2, null);
            dialog.create();
            View root = dialog.getWindow().getDecorView();
            int dialogWidth = Math.min(width - 80, 700);
            root.measure(View.MeasureSpec.makeMeasureSpec(dialogWidth, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(900, View.MeasureSpec.AT_MOST));
            root.layout(0, 0, dialogWidth, root.getMeasuredHeight());
            root.forceLayout();
            root.measure(View.MeasureSpec.makeMeasureSpec(dialogWidth, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(900, View.MeasureSpec.AT_MOST));
            root.layout(0, 0, dialogWidth, root.getMeasuredHeight());
            root.jumpDrawablesToCurrentState();
            Set<String> seen = new HashSet<>(); textBounds(root, dialogWidth, root.getHeight(), seen);
            check(seen.size() == 3, "Dialog labels absent: " + seen);
            check(root.getHeight() < 1080 && dialog.getListView().getChildCount() == 2, "Dialog overflow");
            Bitmap image = Bitmap.createBitmap(width, 1080, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(image); canvas.drawColor(Color.rgb(2, 7, 17));
            canvas.translate((width - dialogWidth) / 2, (1080 - root.getHeight()) / 2); root.draw(canvas);
            try (FileOutputStream out = new FileOutputStream("/data/local/tmp/rom-versions-" + (launch ? "launch" : "download") + "-" + width + ".png")) {
                image.compress(Bitmap.CompressFormat.PNG, 100, out);
            }
            image.recycle();
            System.out.println("PASS: " + (launch ? "Launch" : "Download") + " dialog at " + width + "x1080, visible labels, scrolling bounds and selection controls");
        }
    }
}
