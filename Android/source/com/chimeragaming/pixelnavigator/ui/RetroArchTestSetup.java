package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.UriPermission;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import android.view.View;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Experimental setup, enabled only by the explicit RetroArch test version name. */
public final class RetroArchTestSetup {
    private static final int ACCESS = Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;
    private static final ExecutorService WORK = Executors.newSingleThreadExecutor();
    private static final WeakHashMap<Activity, State> STATES = new WeakHashMap<>();
    private static final String PENDING = "retroarch_test_pending_mode";
    private static final String TARGET = "retroarch_test_pending_package";
    private static final class State {
        String lastStep = "", target = "", profile = "", mode = "";
        boolean busy, reporting;
    }
    private static final class SetupError extends IOException {
        final String code;
        SetupError(String code, String message) { super(message); this.code = code; }
    }
    private RetroArchTestSetup() {}

    private static SharedPreferences settings(Context context) {
        return context.getSharedPreferences("pixelnavigator_settings", Context.MODE_PRIVATE);
    }
    public static boolean isTest(Context context) {
        try { return context.getPackageManager().getPackageInfo(context.getPackageName(), 0)
                .versionName.endsWith("-retroarch-test"); }
        catch (Exception ignored) { return false; }
    }
    private static State state(Activity activity) {
        State value = STATES.get(activity);
        if (value == null) { value = new State(); STATES.put(activity, value); }
        return value;
    }
    public static void prepareLaunch(Activity activity, Bundle saved) {
        if (!isTest(activity) || saved != null || activity.getIntent().hasExtra("companion_game")) return;
        activity.getIntent().putExtra("retroarch_setup_step", "ENABLE");
        settings(activity).edit().putBoolean("retroarch_network_verified", false)
                .remove(PENDING).remove(TARGET).apply();
    }
    public static void drawTest(View view, Canvas canvas) {
        if (!isTest(view.getContext())) return;
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(Color.rgb(255, 210, 96));
        paint.setTypeface(Typeface.DEFAULT_BOLD);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(Math.min(view.getWidth(), view.getHeight()) * 0.055f);
        paint.setShadowLayer(3, 0, 2, Color.BLACK);
        canvas.drawText("TEST", view.getWidth() * 0.5f, view.getHeight() * 0.10f, paint);
    }
    public static void entered(Activity activity, Object step) {
        if (!isTest(activity)) return;
        State state = state(activity);
        String name = String.valueOf(step);
        boolean explain = name.equals("ENABLE") && !state.lastStep.equals(name);
        state.lastStep = name;
        if (!explain || state.reporting) return;
        activity.getWindow().getDecorView().post(() -> {
            if (activity.isFinishing() || activity.isDestroyed()) return;
            showDialog(activity, "TEST: RetroArch setup", introduction(), null, null);
        });
    }
    public static String introduction() {
        return "This build tests automatic RetroArch configuration without root. Setup runs again each time you launch PixelNavigator.\n\n"
                + "YES: Find your existing retroarch.cfg and enable live map tracking, keeping your other settings.\n\n"
                + "NO: Create or reuse pixelnavigator.cfg inside the RetroArch folder automatically.\n\n"
                + "Android may ask you to allow folder access once. Choose RetroArch in the picker's side menu and allow its folder.\n\n"
                + "After saving, restart RetroArch and verify the connection. If an error appears, screenshot the error popup and send it back to the developer.\n\n"
                + "Tap OK, then choose the red X for No or the green check for Yes.";
    }
    public static boolean choice(Activity activity, Object step, String target, boolean existing) {
        if (!isTest(activity) || !"ENABLE".equals(String.valueOf(step))) return false;
        State state = state(activity);
        if (state.busy || state.reporting) return true;
        state.target = target == null ? "" : target;
        state.mode = existing ? "YES" : "NO";
        state.profile = "";
        if (state.target.isEmpty()) {
            report(activity, state, "RA_NOT_FOUND", "RetroArch was not detected. Install or enable RetroArch, then reopen setup.", false);
            return true;
        }
        if (activity.getPackageManager().resolveContentProvider(state.target + ".documents", 0) == null) {
            report(activity, state, "RA_PROVIDER_NOT_FOUND", "This RetroArch installation does not expose its configuration folder to Android. Check that the supported RetroArch build is installed.", false);
            return true;
        }
        state.busy = true;
        WORK.execute(() -> {
            try {
                Uri grant = savedGrant(activity, state.target, existing);
                if (grant == null) {
                    activity.runOnUiThread(() -> { state.busy = false; picker(activity, state, true); });
                } else configure(activity, state, grant, existing);
            } catch (Exception error) { failed(activity, state, error); }
        });
        return true;
    }
    private static Uri savedGrant(Context context, String target, boolean existing) {
        Uri file = null;
        for (UriPermission permission : context.getContentResolver().getPersistedUriPermissions()) {
            if (!permission.isReadPermission() || !permission.isWritePermission()) continue;
            Uri uri = permission.getUri();
            try {
                if (folder(uri)) {
                    RetroArchConfigAccess.validateFolder(uri, target);
                    return uri;
                }
                if ((target + ".documents").equals(uri.getAuthority())) {
                    String name = basename(DocumentsContract.getDocumentId(uri));
                    if (existing ? name.equals("retroarch.cfg") : name.equals("pixelnavigator.cfg")) file = uri;
                }
            } catch (Exception ignored) { }
        }
        return file;
    }
    private static boolean folder(Uri uri) {
        return DocumentsContract.isTreeUri(uri) && uri.getPathSegments().size() == 2;
    }
    private static String basename(String path) { return path.substring(path.lastIndexOf('/') + 1); }
    private static void picker(Activity activity, State state, boolean tree) {
        try {
            settings(activity).edit().putString(PENDING, state.mode).putString(TARGET, state.target).apply();
            field(activity, "pendingRetroArchConfigPackage").set(activity, state.target);
            Intent intent = new Intent(tree ? Intent.ACTION_OPEN_DOCUMENT_TREE : Intent.ACTION_OPEN_DOCUMENT);
            if (!tree) { intent.setType("*/*"); intent.addCategory(Intent.CATEGORY_OPENABLE); }
            intent.addFlags(ACCESS | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION | Intent.FLAG_GRANT_PREFIX_URI_PERMISSION);
            intent.putExtra(DocumentsContract.EXTRA_INITIAL_URI, DocumentsContract.buildDocumentUri(
                    state.target + ".documents", "/data/user/0/" + state.target));
            Object launcher = field(activity, "retroArchConfigCreator").get(activity);
            Class.forName("androidx.activity.result.ActivityResultLauncher").getMethod("launch", Object.class)
                    .invoke(launcher, intent);
        } catch (Exception error) {
            settings(activity).edit().remove(PENDING).remove(TARGET).apply();
            failed(activity, state, new SetupError("RA_PICKER_FAILED", "Android could not open the RetroArch folder picker: " + message(error)));
        }
    }
    public static boolean selection(Activity activity, Object result) {
        if (!isTest(activity)) return false;
        SharedPreferences prefs = settings(activity);
        String mode = prefs.getString(PENDING, "");
        if (mode.isEmpty()) return false;
        State state = state(activity);
        state.mode = mode;
        state.target = prefs.getString(TARGET, "");
        prefs.edit().remove(PENDING).remove(TARGET).apply();
        try {
            field(activity, "pendingRetroArchConfigPackage").set(activity, null);
            Intent data = (Intent) result.getClass().getMethod("getData").invoke(result);
            int code = (Integer) result.getClass().getMethod("getResultCode").invoke(result);
            Uri uri = data == null ? null : data.getData();
            if (code != Activity.RESULT_OK || uri == null) {
                throw new SetupError("RA_ACCESS_CANCELLED", "Folder or file access was cancelled. No configuration was changed. Choose Yes or No to try again.");
            }
            state.busy = true;
            WORK.execute(() -> {
                try {
                    activity.getContentResolver().takePersistableUriPermission(uri, ACCESS);
                    configure(activity, state, uri, mode.equals("YES"));
                } catch (Exception error) { failed(activity, state, error); }
            });
        } catch (Exception error) { failed(activity, state, error); }
        return true;
    }
    static Uri discoverExisting(ContentResolver resolver, Uri tree) throws IOException {
        String root = DocumentsContract.getTreeDocumentId(tree);
        Uri found = findChild(resolver, tree, root, "retroarch.cfg", false);
        if (found != null) return found;
        Uri files = findChild(resolver, tree, root, "files", true);
        if (files != null) {
            found = findChild(resolver, tree, DocumentsContract.getDocumentId(files), "retroarch.cfg", false);
            if (found != null) return found;
        }
        throw new SetupError("RA_CFG_NOT_FOUND", "No retroarch.cfg was found in the authorized RetroArch folder or its files subfolder. If you use a different profile, choose its configuration file. If you have no existing profile, choose No.");
    }
    private static Uri findChild(ContentResolver resolver, Uri tree, String parent, String name, boolean directory) throws IOException {
        Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, parent);
        try (Cursor cursor = resolver.query(children, new String[] {Document.COLUMN_DOCUMENT_ID,
                Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE}, null, null, null)) {
            if (cursor == null) throw new SetupError("RA_FOLDER_UNREADABLE", "RetroArch did not allow its configuration folder to be read.");
            Uri found = null;
            while (cursor.moveToNext()) {
                if (!name.equals(cursor.getString(1)) || directory != Document.MIME_TYPE_DIR.equals(cursor.getString(2))) continue;
                if (found != null) throw new SetupError("RA_CFG_AMBIGUOUS", "More than one configuration has the same filename. Choose the intended file.");
                found = DocumentsContract.buildDocumentUriUsingTree(tree, cursor.getString(0));
            }
            return found;
        }
    }
    private static void configure(Activity activity, State state, Uri selection, boolean existing) throws Exception {
        ContentResolver resolver = activity.getContentResolver();
        Uri file = selection;
        if (folder(selection)) {
            RetroArchConfigAccess.validateFolder(selection, state.target);
            state.profile = DocumentsContract.getTreeDocumentId(selection);
            file = existing ? discoverExisting(resolver, selection)
                    : RetroArchConfigAccess.prepareFolder(resolver, selection, state.target);
        }
        state.profile = DocumentsContract.getDocumentId(file);
        String name = basename(state.profile);
        if (!name.equals("retroarch.cfg") && !name.equals("pixelnavigator.cfg")) {
            throw new SetupError("RA_CFG_FILENAME", "Choose retroarch.cfg or pixelnavigator.cfg. This test build cannot launch other profile filenames.");
        }
        if (!existing && !name.equals("pixelnavigator.cfg")) {
            throw new SetupError("RA_WRONG_PROFILE", "No-profile setup needs the RetroArch folder so it can create pixelnavigator.cfg.");
        }
        saveVerified(activity, file, state.target, existing);
        activity.runOnUiThread(() -> {
            state.busy = false;
            if (activity.isFinishing() || activity.isDestroyed()) return;
            try { call(activity, "completeRetroArchConfiguration", String.class, state.target); }
            catch (Exception error) { failed(activity, state, error); }
        });
    }
    static void saveVerified(Context context, Uri file, String target, boolean existing) throws Exception {
        ContentResolver resolver = context.getContentResolver();
        byte[] original = read(resolver, file);
        if (existing && original.length == 0) throw new SetupError("RA_CFG_EMPTY", "The selected existing configuration is empty. No settings were changed.");
        String key = "retroarch_managed_config_uri.v2." + target;
        SharedPreferences prefs = settings(context);
        boolean had = prefs.contains(key);
        String old = prefs.getString(key, "");
        if (original.length > 0) {
            File directory = new File(context.getFilesDir(), "retroarch-test-backups");
            if (!directory.isDirectory() && !directory.mkdirs()) throw new SetupError("RA_BACKUP_FAILED", "Could not create a backup before changing your profile.");
            File backup = File.createTempFile("profile-", ".cfg", directory);
            try (FileOutputStream out = new FileOutputStream(backup)) { out.write(original); out.getFD().sync(); }
        }
        try {
            Object result = RetroArchConfigAccess.writeSelection(context, file, target);
            if (!(result instanceof String)) {
                Class.forName("kotlin.ResultKt").getMethod("throwOnFailure", Object.class).invoke(null, result);
                throw new SetupError("RA_CFG_WRITE_FAILED", "RetroArch did not return a saved configuration path.");
            }
            byte[] saved = RetroArchTestConfigPolicy.normalize(read(resolver, file));
            RetroArchTestConfigPolicy.verify(original, saved);
            write(resolver, file, saved);
            if (!Arrays.equals(saved, read(resolver, file))) throw new SetupError("RA_CFG_READBACK_FAILED", "Saved configuration did not match its readback.");
        } catch (Exception error) {
            String restoration = "Original configuration restored.";
            try {
                write(resolver, file, original);
                if (!Arrays.equals(original, read(resolver, file))) throw new IOException("Readback mismatch");
            } catch (Exception restore) { restoration = "Restoring the original failed: " + message(restore) + ". A backup was retained inside PixelNavigator."; }
            SharedPreferences.Editor editor = prefs.edit();
            if (had) editor.putString(key, old); else editor.remove(key);
            if (!editor.commit()) restoration += " Previous profile selection could not be restored.";
            throw new SetupError("RA_CFG_WRITE_FAILED", message(error) + "\n" + restoration);
        }
    }
    private static byte[] read(ContentResolver resolver, Uri uri) throws IOException {
        try (InputStream in = resolver.openInputStream(uri); ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            if (in == null) throw new IOException("Configuration could not be opened for reading");
            byte[] buffer = new byte[8192]; int length;
            while ((length = in.read(buffer)) != -1) {
                if (out.size() + length > 8 * 1024 * 1024) throw new IOException("Configuration exceeds the 8 MB test limit");
                out.write(buffer, 0, length);
            }
            return out.toByteArray();
        }
    }
    private static void write(ContentResolver resolver, Uri file, byte[] bytes) throws IOException {
        try (OutputStream out = resolver.openOutputStream(file, "wt")) {
            if (out == null) throw new IOException("Configuration could not be opened for writing");
            out.write(bytes);
        }
    }
    private static Field field(Activity activity, String name) throws ReflectiveOperationException {
        Field field = activity.getClass().getDeclaredField(name); field.setAccessible(true); return field;
    }
    private static void call(Activity activity, String name, Class<?> type, Object value) throws Exception {
        Method method = activity.getClass().getDeclaredMethod(name, type); method.setAccessible(true); method.invoke(activity, value);
    }
    private static String message(Throwable error) {
        while (error instanceof InvocationTargetException && ((InvocationTargetException) error).getTargetException() != null) error = ((InvocationTargetException) error).getTargetException();
        return error.getClass().getSimpleName() + ": " + String.valueOf(error.getMessage());
    }
    private static void failed(Activity activity, State state, Exception error) {
        activity.runOnUiThread(() -> {
            state.busy = false;
            String code = error instanceof SetupError ? ((SetupError) error).code
                    : error instanceof SecurityException ? "RA_ACCESS_DENIED" : "RA_SETUP_FAILED";
            report(activity, state, code, message(error), state.mode.equals("YES"));
        });
    }
    public static void verificationFailed(Activity activity, String reason) {
        if (!isTest(activity)) return;
        if (!state(activity).lastStep.equals("VERIFY")) return;
        report(activity, state(activity), "RA_CONNECTION_FAILED", reason
                + "\nRestart RetroArch after saving the configuration and try verification again.", false);
    }
    public static boolean holdVerification(Activity activity) {
        return isTest(activity) && state(activity).lastStep.equals("ENABLE");
    }
    public static void verified(Activity activity) {
        if (isTest(activity)) state(activity).lastStep = "";
    }
    private static void report(Activity activity, State state, String code, String reason, boolean chooseFile) {
        if (activity.isFinishing() || activity.isDestroyed() || state.reporting) return;
        state.reporting = true;
        String version = "0.4.2-retroarch-test";
        String details = "Please screenshot this popup and report it back to the developer. Scroll down if needed to include the details.\n\n"
                + "Error: " + code + "\n" + reason + "\n\nBuild: " + version
                + "\nDevice: " + Build.MANUFACTURER + " " + Build.MODEL + "\nAndroid API: " + Build.VERSION.SDK_INT
                + "\nChoice: " + state.mode + "\nRetroArch: " + state.target
                + "\nProfile: " + (state.profile.isEmpty() ? "Not located" : state.profile)
                + "\nAccess: Android document permission. No root requested.";
        Runnable recovery = chooseFile ? () -> picker(activity, state, false)
                : state.mode.equals("NO") && !state.target.isEmpty()
                        && !code.equals("RA_PROVIDER_NOT_FOUND") ? () -> picker(activity, state, true) : null;
        AlertDialog dialog = showDialog(activity, "TEST: setup error", details, recovery,
                chooseFile ? "Choose config" : "Allow folder");
        dialog.setOnDismissListener(ignored -> state.reporting = false);
    }
    private static AlertDialog showDialog(Activity activity, String title, String text, Runnable recovery, String recoveryLabel) {
        ScrollView scroll = new ScrollView(activity);
        TextView body = new TextView(activity);
        int padding = Math.round(20 * activity.getResources().getDisplayMetrics().density);
        body.setPadding(padding, padding / 2, padding, padding / 2);
        body.setTextColor(Color.WHITE); body.setTextSize(16); body.setText(text); body.setTextIsSelectable(true);
        scroll.addView(body);
        android.text.SpannableString heading = new android.text.SpannableString(title);
        heading.setSpan(new android.text.style.ForegroundColorSpan(Color.WHITE), 0, heading.length(), 0);
        AlertDialog.Builder builder = new AlertDialog.Builder(activity).setTitle(heading).setView(scroll)
                .setPositiveButton("CLOSE", (dialog, which) -> dialog.dismiss());
        if (recovery != null) builder.setNeutralButton(recoveryLabel, (dialog, which) -> recovery.run());
        AlertDialog dialog = builder.create();
        dialog.setCanceledOnTouchOutside(false); dialog.setCancelable(false); dialog.show();
        PopupTheme.apply(dialog);
        int width = activity.getWindow().getDecorView().getWidth();
        int height = activity.getWindow().getDecorView().getHeight();
        if (width > 0 && height > 0) dialog.getWindow().setLayout(Math.round(width * 0.90f), Math.round(height * 0.88f));
        return dialog;
    }
}
