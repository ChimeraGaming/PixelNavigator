package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.UriPermission;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import android.util.Log;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.List;

public final class RetroArchConfigAccess {
    private static final String FILE_NAME = "pixelnavigator.cfg";
    private static final int ACCESS = Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;

    private RetroArchConfigAccess() {}

    public static void explainFolderSelection(Activity activity, String targetPackage) {
        PopupTheme.apply(new AlertDialog.Builder(activity)
                .setTitle("Choose RetroArch's folder")
                .setMessage("Before opening RetroArch, PixelNavigator needs folder access to create its profile. Android may reopen your last location, such as ROMs. Tap the menu at the top left, choose RetroArch, then tap USE THIS FOLDER and Allow. Do not choose your ROMs folder. After saving the profile, PixelNavigator will prompt you to open RetroArch for verification.")
                .setNegativeButton("CANCEL", (dialog, which) -> {
                    DebugLog.action("Declined to open the RetroArch folder picker");
                    DebugLog.record("setup folder=picker_declined");
                })
                .setPositiveButton("OPEN FOLDER PICKER", (dialog, which) -> {
                    DebugLog.action("Opened the RetroArch folder picker");
                    openFolderPicker(activity, targetPackage);
                })
                .show());
    }

    private static void openFolderPicker(Activity activity, String targetPackage) {
        try {
            Field pending = activity.getClass().getDeclaredField("pendingRetroArchConfigPackage");
            pending.setAccessible(true);
            pending.set(activity, targetPackage);
            launchFolderPicker(activity, targetPackage);
            DebugLog.record("setup folder=picker_opened");
        } catch (Exception error) {
            DebugLog.major("RetroArch folder picker could not open");
            DebugLog.record("setup folder=picker_failed");
            try {
                Field pending = activity.getClass().getDeclaredField("pendingRetroArchConfigPackage");
                pending.setAccessible(true);
                pending.set(activity, null);
            } catch (Exception ignored) { }
            ErrorExplainer.show(activity, "RetroArch folder unavailable", String.valueOf(error));
        }
    }

    static void launchFolderPicker(Activity activity, String targetPackage) throws ReflectiveOperationException {
        Field picker = activity.getClass().getDeclaredField("retroArchConfigCreator");
        picker.setAccessible(true);
        Object launcher = picker.get(activity);
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
        String root = "/data/user/0/" + targetPackage;
        Uri tree = DocumentsContract.buildTreeDocumentUri(targetPackage + ".documents", root);
        intent.putExtra(DocumentsContract.EXTRA_INITIAL_URI, DocumentsContract.buildDocumentUriUsingTree(tree, root));
        intent.addFlags(ACCESS | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION | Intent.FLAG_GRANT_PREFIX_URI_PERMISSION);
        Class.forName("androidx.activity.result.ActivityResultLauncher")
                .getMethod("launch", Object.class).invoke(launcher, intent);
    }

    private static void logProvider(Uri uri, boolean tree, boolean reused) {
        if (!DebugLog.isLive()) return;
        String provider = "com.android.externalstorage.documents".equals(uri.getAuthority()) ? "external_storage" : "retroarch";
        DebugLog.record("setup folder=" + (reused ? "reused" : "selected") + " provider=" + provider
                + " document=" + (tree ? "folder" : "file"));
    }

    // A saved folder grant also permits recreating a deleted managed configuration.
    public static boolean automatic(Context context, String targetPackage) {
        for (UriPermission permission : context.getContentResolver().getPersistedUriPermissions()) {
            if (!permission.isReadPermission() || !permission.isWritePermission()) continue;
            Uri uri = permission.getUri();
            try {
                RetroArchSetupFlow.validateProvider(context, uri, targetPackage);
                boolean tree = isFolderSelection(uri);
                if (tree) {
                    validateFolder(uri, targetPackage);
                    uri = prepareFolder(context.getContentResolver(), uri, targetPackage);
                } else {
                    if (!isManagedFile(uri, targetPackage)) continue;
                }
                if (write(context, uri, targetPackage) instanceof String) {
                    logProvider(uri, tree, true);
                    DebugLog.record("setup folder=persisted_read_write_grant_used");
                    return true;
                }
            } catch (Exception error) {
                Log.d("RetroArchConfigAccess", "Saved configuration access unavailable", error);
            }
        }
        DebugLog.record("setup folder=no_usable_saved_grant");
        return false;
    }

    public static Object writeSelection(Context context, Uri selection, String targetPackage) {
        try {
            RetroArchSetupFlow.validateProvider(context, selection, targetPackage);
            Uri file = selection;
            boolean tree = isFolderSelection(selection);
            if (tree) {
                validateFolder(selection, targetPackage);
                context.getContentResolver().takePersistableUriPermission(selection, ACCESS);
                DebugLog.record("setup folder=read_write_grant_saved");
                file = prepareFolder(context.getContentResolver(), selection, targetPackage);
            }
            logProvider(selection, tree, false);
            Object result = write(context, file, targetPackage);
            DebugLog.record(result instanceof String ? "setup folder=profile_write_succeeded" : "setup folder=profile_write_failed");
            return result;
        } catch (Exception error) {
            Throwable cause = error instanceof InvocationTargetException
                    ? ((InvocationTargetException) error).getTargetException() : error;
            DebugLog.record(cause instanceof SecurityException ? "setup folder=selection_permission_denied"
                    : "setup folder=selection_failed");
            try {
                return Class.forName("kotlin.ResultKt").getMethod("createFailure", Throwable.class)
                        .invoke(null, cause);
            } catch (ReflectiveOperationException missingResult) {
                throw new IllegalStateException("RetroArch configuration could not be saved", cause);
            }
        }
    }

    static String debugGrantSummary(Context context, String pkg, String saved, List<UriPermission> grants) {
        if (grants == null) return " persisted_grant=unknown saved_config_grant=unknown";
        Uri savedUri = saved.isEmpty() ? null : Uri.parse(saved);
        int packageAccess = 0;
        int savedAccess = 0;
        for (UriPermission permission : grants) {
            Uri uri = permission.getUri();
            try {
                if (!RetroArchSetupFlow.isAllowedProvider(context, uri, pkg)) continue;
                boolean folder = isFolderSelection(uri);
                if (folder && !isTargetFolder(uri, pkg)) continue;
                boolean coversSaved = savedUri != null && (uri.equals(savedUri)
                        || folder && coversSavedDocument(uri, savedUri));
                if (!folder && !coversSaved && !isManagedFile(uri, pkg)) continue;
                int access = (permission.isReadPermission() ? 1 : 0) | (permission.isWritePermission() ? 2 : 0);
                if (access == 3) access = 4;
                packageAccess |= access;
                if (coversSaved) savedAccess |= access;
            } catch (RuntimeException invalid) {
                // A stale or malformed permission cannot establish grant coverage.
            }
        }
        return " persisted_grant=" + accessSummary(packageAccess)
                + " saved_config_grant=" + accessSummary(savedAccess);
    }

    private static boolean coversSavedDocument(Uri folder, Uri saved) {
        return folder.getAuthority().equals(saved.getAuthority()) && DocumentsContract.isTreeUri(saved)
                && DocumentsContract.getTreeDocumentId(folder).equals(DocumentsContract.getTreeDocumentId(saved));
    }

    private static String accessSummary(int access) {
        if ((access & 4) != 0) return "read_write";
        switch (access) {
            case 1: return "read_only";
            case 2: return "write_only";
            case 3: return "separate_read_write";
            default: return "none";
        }
    }

    private static boolean isManagedFile(Uri uri, String targetPackage) {
        if (!(targetPackage + ".documents").equals(uri.getAuthority())) return false;
        String id = DocumentsContract.getDocumentId(uri);
        return id.substring(id.lastIndexOf('/') + 1).startsWith("pixelnavigator");
    }

    private static boolean isFolderSelection(Uri uri) {
        return DocumentsContract.isTreeUri(uri) && uri.getPathSegments().size() == 2;
    }

    static void validateFolder(Uri tree, String targetPackage) throws IOException {
        if (!isTargetFolder(tree, targetPackage)) {
            DebugLog.record("setup folder=outside_selected_retroarch");
            throw new IOException("Choose the RetroArch folder from RetroArch on the left side of the picker");
        }
    }

    private static boolean isTargetFolder(Uri tree, String targetPackage) {
        String id = DocumentsContract.getTreeDocumentId(tree);
        String authority = tree.getAuthority();
        boolean retroArch = (targetPackage + ".documents").equals(authority)
                && (inside(id, "/data/user/0/" + targetPackage)
                || inside(id, "/data/data/" + targetPackage)
                || inside(id, "/storage/emulated/0/Android/data/" + targetPackage));
        int separator = id.indexOf(':');
        boolean external = "com.android.externalstorage.documents".equals(authority)
                && separator > 0
                && inside(id.substring(separator + 1), "Android/data/" + targetPackage);
        return retroArch || external;
    }

    private static boolean inside(String path, String root) {
        for (String component : path.split("/")) {
            if ("..".equals(component) || ".".equals(component)) return false;
        }
        return path.equals(root) || path.startsWith(root + "/");
    }

    static Uri prepareFolder(ContentResolver resolver, Uri tree, String targetPackage)
            throws IOException {
        validateFolder(tree, targetPackage);
        String parentId = DocumentsContract.getTreeDocumentId(tree);
        Uri parent = DocumentsContract.buildDocumentUriUsingTree(tree, parentId);
        try (Cursor folder = resolver.query(parent,
                new String[] { Document.COLUMN_MIME_TYPE }, null, null, null)) {
            if (folder == null || !folder.moveToFirst()
                    || !Document.MIME_TYPE_DIR.equals(folder.getString(0))) {
                throw new IOException("Choose a writable RetroArch folder");
            }
        }
        Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, parentId);
        try (Cursor cursor = resolver.query(children, new String[] { Document.COLUMN_DOCUMENT_ID,
                Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE }, null, null, null)) {
            if (cursor == null) throw new IOException("RetroArch did not allow its folder to be read");
            while (cursor.moveToNext()) {
                if (!FILE_NAME.equals(cursor.getString(1))) continue;
                if (Document.MIME_TYPE_DIR.equals(cursor.getString(2))) {
                    throw new IOException("pixelnavigator.cfg is a folder instead of a configuration file");
                }
                return DocumentsContract.buildDocumentUriUsingTree(tree, cursor.getString(0));
            }
        }
        Uri created = DocumentsContract.createDocument(resolver, parent,
                "application/octet-stream", FILE_NAME);
        if (created == null) throw new IOException("RetroArch did not allow the configuration file to be created");
        try (Cursor file = resolver.query(created, new String[] { Document.COLUMN_DISPLAY_NAME },
                null, null, null)) {
            if (file == null || !file.moveToFirst() || !FILE_NAME.equals(file.getString(0))) {
                throw new IOException("RetroArch could not create pixelnavigator.cfg with the required filename");
            }
        }
        return DocumentsContract.buildDocumentUriUsingTree(tree, DocumentsContract.getDocumentId(created));
    }

    private static Object write(Context context, Uri file, String targetPackage)
            throws ReflectiveOperationException {
        Class<?> type = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchManagedConfig");
        return type.getMethod("authorizeAndWrite-BWLJW6A", Context.class, Uri.class,
                boolean.class, String.class).invoke(type.getField("INSTANCE").get(null),
                context, file, true, targetPackage);
    }
}
