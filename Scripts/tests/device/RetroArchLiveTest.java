package com.chimeragaming.pixelnavigator.livetest;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;

/** Run only on request. Uses the installed main app and real RetroArch provider. */
public final class RetroArchLiveTest extends Instrumentation {
    private static final String PACKAGE = "com.retroarch";
    private static final String KEY = "retroarch_managed_config_uri.v2." + PACKAGE;
    private static final String ROOT = "/data/user/0/" + PACKAGE;
    private static final String FILE = ROOT + "/pixelnavigator.cfg";
    private SharedPreferences preferences;
    private ContentResolver resolver;
    private Activity activity;
    private String originalUri;
    private byte[] originalBytes;
    private Uri tree, renamed;

    public void onCreate(Bundle arguments) { super.onCreate(arguments); start(); }
    private void phase(String value) {
        Bundle status = new Bundle(); status.putString("phase", value); sendStatus(0, status);
    }
    private static void check(boolean pass, String message) {
        if (!pass) throw new AssertionError(message);
    }
    private byte[] read(Uri uri) throws IOException {
        try (InputStream in = resolver.openInputStream(uri); ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            if (in == null) throw new IOException("No input stream: " + uri);
            byte[] buffer = new byte[4096]; int count;
            while ((count = in.read(buffer)) >= 0) out.write(buffer, 0, count);
            return out.toByteArray();
        }
    }
    private Uri document(String id) { return DocumentsContract.buildDocumentUriUsingTree(tree, id); }
    private Set<String> names() {
        Set<String> result = new TreeSet<>();
        Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, ROOT);
        try (Cursor cursor = resolver.query(children, new String[] {Document.COLUMN_DISPLAY_NAME}, null, null, null)) {
            check(cursor != null, "Directory query failed");
            while (cursor.moveToNext()) result.add(cursor.getString(0));
        }
        return result;
    }
    private void generate() throws Exception {
        Method method = activity.getClass().getDeclaredMethod("configureGeneratedRetroArchProfile", String.class);
        method.setAccessible(true);
        runOnMainSync(() -> { try { method.invoke(activity, PACKAGE); }
            catch (Exception error) { throw new RuntimeException(error); } });
    }
    private void validate() throws Exception {
        String saved = preferences.getString(KEY, "");
        check(!saved.isEmpty(), "Configuration URI not saved");
        check(DocumentsContract.getDocumentId(Uri.parse(saved)).equals(FILE), "Wrong configuration location: " + saved);
        String text = new String(read(Uri.parse(saved)), "UTF-8");
        check(text.contains("network_cmd_enable = \"true\""), "Network commands not enabled");
        check(text.contains("network_cmd_port = \"55355\""), "Wrong tracking port");
        check(text.contains("config_save_on_exit = \"true\""), "RetroArch autosave not enabled");
    }
    public void onStart() {
        Bundle result = new Bundle();
        try {
            Context context = getTargetContext(); resolver = context.getContentResolver();
            preferences = context.getSharedPreferences("pixelnavigator_settings", 0);
            originalUri = preferences.getString(KEY, "");
            check(!originalUri.isEmpty(), "No existing configuration to preserve");
            originalBytes = read(Uri.parse(originalUri));
            try (OutputStream backup = new FileOutputStream(new File(context.getCacheDir(), "retroarch-live-config-backup.cfg"))) {
                backup.write(originalBytes);
            }
            for (UriPermission grant : resolver.getPersistedUriPermissions()) {
                if ((PACKAGE + ".documents").equals(grant.getUri().getAuthority())) {
                    int flags = (grant.isReadPermission() ? 1 : 0) | (grant.isWritePermission() ? 2 : 0);
                    resolver.releasePersistableUriPermission(grant.getUri(), flags);
                }
            }
            preferences.edit().remove(KEY).commit();
            Intent launch = new Intent().setClassName(context.getPackageName(), context.getPackageName() + ".MainActivity")
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity = startActivitySync(launch);
            Class<?> step = Class.forName(context.getPackageName() + ".MainActivity$RetroArchLinkStep");
            Method show = activity.getClass().getDeclaredMethod("showRetroArchNetworkSetup", step);
            show.setAccessible(true); Object profile = step.getField("ENABLE").get(null);
            runOnMainSync(() -> { try { show.invoke(activity, profile); }
                catch (Exception error) { throw new RuntimeException(error); } });
            phase("READY: choose No, then authorize the RetroArch folder");
            long deadline = System.currentTimeMillis() + 300000;
            while (preferences.getString(KEY, "").isEmpty()) {
                check(System.currentTimeMillis() < deadline, "Folder authorization timed out");
                Thread.sleep(100);
            }
            for (UriPermission grant : resolver.getPersistedUriPermissions()) {
                if ((PACKAGE + ".documents").equals(grant.getUri().getAuthority())
                        && DocumentsContract.isTreeUri(grant.getUri())
                        && grant.getUri().getPathSegments().size() == 2) tree = grant.getUri();
            }
            check(tree != null, "Folder grant not persisted");
            check(DocumentsContract.getTreeDocumentId(tree).equals(ROOT), "Wrong folder selected");
            validate();
            check(Arrays.equals(originalBytes, read(document(DocumentsContract.getDocumentId(Uri.parse(originalUri))))),
                    "Original selected profile changed");
            Set<String> before = names();
            byte[] defaultBefore = before.contains("retroarch.cfg") ? read(document(ROOT + "/retroarch.cfg")) : null;
            byte[] exactBefore = read(document(FILE));
            renamed = DocumentsContract.renameDocument(resolver, document(FILE),
                    "pixelnavigator.cfg.live-test-backup-" + System.currentTimeMillis());
            check(renamed != null && !names().contains("pixelnavigator.cfg"), "Configuration backup rename failed");
            preferences.edit().remove(KEY).commit();
            generate(); validate();
            check(names().contains("pixelnavigator.cfg"), "Automatic file creation failed");
            Set<String> created = names();
            generate(); generate(); validate();
            check(created.equals(names()), "Repeated setup created duplicate files");
            if (defaultBefore != null) check(Arrays.equals(defaultBefore, read(document(ROOT + "/retroarch.cfg"))),
                    "Default profile modified");
            check(DocumentsContract.deleteDocument(resolver, document(FILE)), "Temporary generated file removal failed");
            Uri restored = DocumentsContract.renameDocument(resolver, renamed, "pixelnavigator.cfg");
            check(restored != null, "Original managed file restore failed"); renamed = null;
            check(Arrays.equals(exactBefore, read(restored)), "Restored file bytes changed");
            check(before.equals(names()), "Folder contents changed after test cleanup");
            phase("PASS: real folder picker, persisted access, automatic file creation in RetroArch, exact filename, network settings, repeated setup without duplicates, original profiles preserved");
            result.putString("result", "PASS");
        } catch (Throwable error) {
            result.putString("result", "FAIL: " + error); error.printStackTrace();
        } finally {
            try {
                if (renamed != null) {
                    if (names().contains("pixelnavigator.cfg")) DocumentsContract.deleteDocument(resolver, document(FILE));
                    DocumentsContract.renameDocument(resolver, renamed, "pixelnavigator.cfg");
                }
                if (originalUri != null) {
                    Uri original = Uri.parse(originalUri);
                    String restored = tree == null ? originalUri : document(DocumentsContract.getDocumentId(original)).toString();
                    preferences.edit().putString(KEY, restored).commit();
                }
            } catch (Exception restoreError) { result.putString("restoreError", restoreError.toString()); }
            finish(result.getString("result", "FAIL").equals("PASS") ? Activity.RESULT_OK : Activity.RESULT_CANCELED, result);
        }
    }
}
