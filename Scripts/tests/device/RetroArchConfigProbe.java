import android.content.*;
import android.content.pm.ProviderInfo;
import android.database.*;
import android.net.Uri;
import android.os.*;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import android.provider.DocumentsProvider;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.Files;
import java.util.*;
import com.chimeragaming.pixelnavigator.ui.RetroArchConfigAccess;

/** Exercise setup with a local DocumentsProvider; never modify live RetroArch files or settings. */
public final class RetroArchConfigProbe {
    static final String PACKAGE = "com.retroarch";
    static final String ROOT = "/data/user/0/" + PACKAGE;
    static final String AUTHORITY = PACKAGE + ".documents";
    static final Uri TREE = DocumentsContract.buildTreeDocumentUri(AUTHORITY, ROOT);
    static final List<Object> grants = new ArrayList<>();
    static boolean grantAllowed = true;

    static void check(boolean pass, String message) { if (!pass) throw new AssertionError(message); }
    static final class Provider extends DocumentsProvider {
        final File root;
        int created;
        boolean denyWrite, denyCreate, nullList;
        Provider(File root) { this.root = root; }
        public boolean onCreate() { return true; }
        public Cursor queryRoots(String[] projection) { return new MatrixCursor(new String[] {"root_id"}); }
        public boolean isChildDocument(String parent, String child) { return child.startsWith(parent + "/"); }
        File file(String id) throws FileNotFoundException {
            if (!id.equals(ROOT) && !id.startsWith(ROOT + "/")) throw new FileNotFoundException(id);
            return id.equals(ROOT) ? root : new File(root, id.substring(ROOT.length() + 1));
        }
        void add(MatrixCursor cursor, String id) throws FileNotFoundException {
            File file = file(id);
            if (!file.exists()) throw new FileNotFoundException(id);
            MatrixCursor.RowBuilder row = cursor.newRow();
            for (String column : cursor.getColumnNames()) {
                Object value = column.equals(Document.COLUMN_DOCUMENT_ID) ? id
                        : column.equals(Document.COLUMN_DISPLAY_NAME) ? file.getName()
                        : column.equals(Document.COLUMN_MIME_TYPE) ? (file.isDirectory()
                        ? Document.MIME_TYPE_DIR : "application/octet-stream") : null;
                row.add(value);
            }
        }
        public Cursor queryDocument(String id, String[] projection) throws FileNotFoundException {
            MatrixCursor cursor = new MatrixCursor(projection); add(cursor, id); return cursor;
        }
        public Cursor queryChildDocuments(String id, String[] projection, String order) throws FileNotFoundException {
            if (nullList) return null;
            MatrixCursor cursor = new MatrixCursor(projection);
            for (File child : file(id).listFiles()) add(cursor, id + "/" + child.getName());
            return cursor;
        }
        public String createDocument(String parent, String mime, String name) throws FileNotFoundException {
            if (denyCreate) throw new FileNotFoundException("Creation denied");
            File file = new File(file(parent), name);
            try { check(file.createNewFile(), "Duplicate creation"); }
            catch (IOException error) { throw new FileNotFoundException(error.toString()); }
            created++; return parent + "/" + name;
        }
        public ParcelFileDescriptor openDocument(String id, String mode, CancellationSignal signal) throws FileNotFoundException {
            if (denyWrite && mode.contains("w")) throw new FileNotFoundException("Write denied");
            return ParcelFileDescriptor.open(file(id), ParcelFileDescriptor.parseMode(mode));
        }
    }
    static final class MemoryContext extends ContextWrapper {
        final ContentResolver resolver;
        final Map<String, Map<String, Object>> stores = new HashMap<>();
        MemoryContext(Context base, ContentResolver resolver) { super(base); this.resolver = resolver; }
        public ContentResolver getContentResolver() { return resolver; }
        public SharedPreferences getSharedPreferences(String name, int mode) {
            Map<String, Object> data = stores.computeIfAbsent(name, key -> new HashMap<>());
            return (SharedPreferences) Proxy.newProxyInstance(getClass().getClassLoader(),
                    new Class<?>[] { SharedPreferences.class }, (proxy, method, args) -> {
                        if (method.getName().equals("edit")) return Proxy.newProxyInstance(getClass().getClassLoader(),
                                new Class<?>[] { SharedPreferences.Editor.class }, (editor, edit, values) -> {
                                    if (edit.getName().startsWith("put")) { data.put((String) values[0], values[1]); return editor; }
                                    return edit.getName().equals("commit") ? true : null;
                                });
                        if (method.getName().startsWith("get")) return data.getOrDefault(args[0], args[1]);
                        return null;
                    });
        }
    }
    static void fakeGrants() throws Exception {
        Class<?> manager = Class.forName("android.app.UriGrantsManager");
        Field service = manager.getDeclaredField("IUriGrantsManagerSingleton"); service.setAccessible(true);
        Object singleton = service.get(null);
        Field instance = Class.forName("android.util.Singleton").getDeclaredField("mInstance"); instance.setAccessible(true);
        Class<?> api = Class.forName("android.app.IUriGrantsManager");
        instance.set(singleton, Proxy.newProxyInstance(api.getClassLoader(), new Class<?>[] {api}, (proxy, method, args) -> {
            if (method.getName().equals("getUriPermissions")) return Class.forName("android.content.pm.ParceledListSlice")
                    .getConstructor(List.class).newInstance(new ArrayList<>(grants));
            if (method.getName().equals("takePersistableUriPermission")) {
                if (!grantAllowed) throw new SecurityException("Folder permission denied");
                if (grants.isEmpty()) {
                    Constructor<?> ctor = UriPermission.class.getDeclaredConstructor(Uri.class, int.class, long.class);
                    ctor.setAccessible(true); grants.add(ctor.newInstance(args[0], 3, 0L));
                }
                return null;
            }
            throw new UnsupportedOperationException(method.getName());
        }));
    }
    static String path(MemoryContext context) throws Exception {
        Class<?> config = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchManagedConfig");
        return (String) config.getMethod("path", Context.class, String.class)
                .invoke(config.getField("INSTANCE").get(null), context, PACKAGE);
    }
    static void failed(Object result, String message) { check(!(result instanceof String), message); }
    public static void main(String[] args) throws Exception {
        Thread.setDefaultUncaughtExceptionHandler((thread, error) -> {
            error.printStackTrace(); System.exit(1);
        });
        Looper.prepare();
        Class<?> thread = Class.forName("android.app.ActivityThread");
        Object system = thread.getMethod("systemMain").invoke(null);
        Context base = ((Context) thread.getMethod("getSystemContext").invoke(system)).createPackageContext("com.android.shell", 0);
        fakeGrants();
        File directory = new File(args[0]); directory.mkdirs();
        Provider provider = new Provider(directory);
        ProviderInfo info = new ProviderInfo(); info.authority = AUTHORITY; info.exported = true;
        info.grantUriPermissions = true; info.readPermission = info.writePermission = "android.permission.MANAGE_DOCUMENTS";
        provider.attachInfo(base, info);
        MemoryContext context = new MemoryContext(base, ContentResolver.wrap(provider));
        check(!RetroArchConfigAccess.automatic(context, PACKAGE), "Fresh install silently claimed access");
        File defaultConfig = new File(directory, "retroarch.cfg");
        Files.write(defaultConfig.toPath(), "video_driver = \"vulkan\"\n".getBytes("UTF-8"));
        Object result = RetroArchConfigAccess.writeSelection(context, TREE, PACKAGE);
        check(result.equals(ROOT + "/pixelnavigator.cfg"), "Creation failed: " + result);
        check(path(context).equals(result), "Launcher path not retained");
        File managed = new File(directory, "pixelnavigator.cfg");
        String text = new String(Files.readAllBytes(managed.toPath()), "UTF-8");
        check(text.contains("network_cmd_enable = \"true\"") && text.contains("network_cmd_port = \"55355\""), "Tracking settings missing");
        check(text.contains("config_save_on_exit = \"true\""), "RetroArch autosave disabled");
        Files.write(managed.toPath(), ("video_shader_enable = \"true\"\nnetwork_cmd_enable = \"false\"\n" + text).getBytes("UTF-8"));
        check(RetroArchConfigAccess.automatic(context, PACKAGE), "Folder grant not reused");
        text = new String(Files.readAllBytes(managed.toPath()), "UTF-8");
        check(text.contains("video_shader_enable = \"true\""), "Unmanaged settings overwritten");
        check(!text.contains("network_cmd_enable = \"false\""), "Tracking settings stale");
        check(provider.created == 1 && directory.list().length == 2, "Duplicate files created");
        check(new String(Files.readAllBytes(defaultConfig.toPath()), "UTF-8").equals("video_driver = \"vulkan\"\n"), "Default profile changed");
        check(managed.delete(), "Fixture deletion failed");
        check(RetroArchConfigAccess.automatic(context, PACKAGE) && provider.created == 2, "Deleted config not recreated");
        MemoryContext empty = new MemoryContext(base, context.resolver);
        Uri wrong = DocumentsContract.buildTreeDocumentUri("com.retroarch.aarch64.documents", ROOT);
        failed(RetroArchConfigAccess.writeSelection(empty, wrong, PACKAGE), "Wrong package accepted");
        check(path(empty) == null, "Invalid selection marked configured");
        Uri roms = DocumentsContract.buildTreeDocumentUri("com.android.externalstorage.documents", "primary:ROMs");
        failed(RetroArchConfigAccess.writeSelection(empty, roms, PACKAGE), "ROM directory accepted");
        grantAllowed = false;
        failed(RetroArchConfigAccess.writeSelection(empty, TREE, PACKAGE), "Denied permission accepted");
        grantAllowed = true;
        provider.denyWrite = true;
        failed(RetroArchConfigAccess.writeSelection(empty, TREE, PACKAGE), "Failed write accepted");
        check(path(empty) == null, "Write failure marked configured");
        check(!RetroArchConfigAccess.automatic(empty, PACKAGE), "Failed automatic write claimed success");
        provider.denyWrite = false;
        Uri existing = DocumentsContract.buildDocumentUri(AUTHORITY, ROOT + "/retroarch.cfg");
        check(RetroArchConfigAccess.writeSelection(empty, existing, PACKAGE) instanceof String, "Existing profile file selection broken");
        managed.delete(); provider.denyCreate = true;
        failed(RetroArchConfigAccess.writeSelection(context, TREE, PACKAGE), "Creation failure accepted");
        provider.denyCreate = false; provider.nullList = true;
        failed(RetroArchConfigAccess.writeSelection(context, TREE, PACKAGE), "Unreadable directory accepted");
        System.out.println("PASS: fresh authorization, exact filename, automatic creation and reuse, no duplicates, deleted-file recreation, launcher path, tracking settings, RetroArch autosave, preserved defaults and user settings, existing-profile compatibility, wrong-folder and wrong-package rejection, permission/create/read/write failure handling");
    }
}
