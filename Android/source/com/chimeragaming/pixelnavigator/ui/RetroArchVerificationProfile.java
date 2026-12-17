package com.chimeragaming.pixelnavigator.ui;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.UriPermission;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** A temporary verification configuration in a folder belonging to the selected RetroArch. */
final class RetroArchVerificationProfile implements AutoCloseable {
    private static final int MAX_PROFILE_BYTES = 2 * 1024 * 1024;
    private static final String EXTERNAL_STORAGE = "com.android.externalstorage.documents";
    private static final String PRIMARY = "primary:";
    private static final String PRIMARY_PATH = "/storage/emulated/0/";
    private static final int READ_WRITE = Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;
    private static final String[] DOCUMENT_COLUMNS = {
            Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE
    };

    private final ContentResolver resolver;
    private final Uri document;
    private final String documentId;
    private final String name;
    private final String path;
    private boolean deleted;

    private RetroArchVerificationProfile(ContentResolver resolver, Uri document, String documentId,
            String name, String path) {
        this.resolver = resolver;
        this.document = document;
        this.documentId = documentId;
        this.name = name;
        this.path = path;
    }

    static RetroArchVerificationProfile create(Context context, String targetPackage, Uri managedUri,
            String managedPath, int port) throws IOException {
        if (port < 1 || port > 65535) throw new IOException("Invalid verification port");
        if (managedUri == null || managedPath == null) throw new IOException("Managed profile unavailable");
        ContentResolver resolver = context.getContentResolver();
        RetroArchVerificationProfile profile = null;
        try {
            String sourceId = validateSource(context, targetPackage, managedUri);
            if (!managedPath.equals(pathForId(managedUri.getAuthority(), sourceId))) {
                throw new IOException("Managed profile path mismatch");
            }
            Uri tree = verificationFolder(context, targetPackage, managedUri);
            String rootId = DocumentsContract.getTreeDocumentId(tree);
            String parentId = rootId;
            Uri sourceListing = managedUri;
            if (DocumentsContract.isTreeUri(managedUri)) {
                parentId = sourceId.substring(0, sourceId.lastIndexOf('/'));
                if (!parentId.equals(rootId) && !parentId.startsWith(rootId + "/")) {
                    throw new IOException("Managed profile is outside the saved RetroArch folder");
                }
                sourceListing = DocumentsContract.buildChildDocumentsUriUsingTree(tree, parentId);
            }
            requireListedFile(resolver, sourceListing, sourceId, sourceId.substring(sourceId.lastIndexOf('/') + 1));
            String authority = tree.getAuthority();

            byte[] clone = withVerificationSettings(read(resolver, managedUri), port);

            String uniqueStem = "pixelnavigator-verify-" + UUID.randomUUID();
            String requested = uniqueStem + ".cfg";
            Uri parent = DocumentsContract.buildDocumentUriUsingTree(tree, parentId);
            Uri created = DocumentsContract.createDocument(resolver, parent, "application/octet-stream", requested);
            if (created == null || !authority.equals(created.getAuthority())) {
                throw new IOException("Provider did not create the requested verification profile");
            }
            String createdId = DocumentsContract.getDocumentId(created);
            int createdSlash = createdId.lastIndexOf('/');
            String actualName = createdId.substring(createdSlash + 1);
            if (createdSlash < 1 || !parentId.equals(createdId.substring(0, createdSlash))
                    || !actualName.matches(Pattern.quote(uniqueStem) + "(?: \\([0-9]+\\))?\\.cfg(?: \\([0-9]+\\))?")) {
                throw new IOException("Provider returned an unexpected verification profile path");
            }
            Uri document = DocumentsContract.buildDocumentUriUsingTree(tree, createdId);
            profile = new RetroArchVerificationProfile(resolver, document, createdId, actualName,
                    pathForId(authority, createdId));
            requireListedFile(resolver, document, createdId, actualName);
            try (OutputStream out = resolver.openOutputStream(document, "wt")) {
                if (out == null) throw new IOException("Verification profile could not be opened for writing");
                out.write(clone);
            }
            if (!Arrays.equals(clone, read(resolver, document))) {
                throw new IOException("Verification profile did not save correctly");
            }
            return profile;
        } catch (IOException | RuntimeException failure) {
            if (profile != null) {
                try { profile.close(); }
                catch (IOException cleanup) { failure.addSuppressed(cleanup); }
            }
            if (failure instanceof IOException) throw (IOException) failure;
            throw new IOException("Verification profile is unavailable", failure);
        }
    }

    String path() {
        return path;
    }

    @Override public synchronized void close() throws IOException {
        if (deleted) return;
        try {
            requireListedFile(resolver, document, documentId, name);
            if (!DocumentsContract.deleteDocument(resolver, document)) {
                throw new IOException("Provider did not remove the verification profile");
            }
            deleted = true;
        } catch (RuntimeException unavailable) {
            throw new IOException("Verification profile could not be removed", unavailable);
        }
    }

    static boolean hasVerificationFolder(Context context, String targetPackage, Uri managedUri) {
        try {
            validateSource(context, targetPackage, managedUri);
            verificationFolder(context, targetPackage, managedUri);
            return true;
        } catch (IOException | RuntimeException unavailable) {
            return false;
        }
    }

    static void persistVerificationFolder(Context context, String targetPackage, Uri tree) throws IOException {
        try {
            validateVerificationFolder(context, targetPackage, tree);
            context.getContentResolver().takePersistableUriPermission(tree, READ_WRITE);
        } catch (RuntimeException unavailable) {
            throw new IOException("RetroArch folder access could not be saved", unavailable);
        }
    }

    private static String validateSource(Context context, String targetPackage, Uri managedUri) throws IOException {
        if (managedUri == null || !DocumentsContract.isDocumentUri(context, managedUri)
                || !RetroArchSetupFlow.isAllowedProvider(context, managedUri, targetPackage)) {
            throw new IOException("Managed profile provider is unavailable");
        }
        String sourceId = DocumentsContract.getDocumentId(managedUri);
        pathForId(managedUri.getAuthority(), sourceId);
        int slash = sourceId.lastIndexOf('/');
        if (slash < 1) throw new IOException("Managed profile path is unsupported");
        String name = sourceId.substring(slash + 1);
        if (!"retroarch.cfg".equals(name) && !(name.startsWith("pixelnavigator") && name.endsWith(".cfg"))) {
            throw new IOException("Managed profile filename is unsupported");
        }
        return sourceId;
    }

    private static Uri verificationFolder(Context context, String targetPackage, Uri managedUri) throws IOException {
        boolean treeBacked = DocumentsContract.isTreeUri(managedUri);
        Uri sourceTree = treeBacked ? DocumentsContract.buildTreeDocumentUri(managedUri.getAuthority(),
                DocumentsContract.getTreeDocumentId(managedUri)) : null;
        Uri external = null;
        for (UriPermission grant : context.getContentResolver().getPersistedUriPermissions()) {
            if (!grant.isReadPermission() || !grant.isWritePermission()) continue;
            Uri tree = grant.getUri();
            if (treeBacked && !sourceTree.equals(tree)) continue;
            try {
                validateVerificationFolder(context, targetPackage, tree);
            } catch (IOException | RuntimeException unavailable) {
                continue;
            }
            if (treeBacked || (targetPackage + ".documents").equals(tree.getAuthority())) return tree;
            if (external == null) external = tree;
        }
        if (external != null) return external;
        throw new IOException("No matching persisted read/write RetroArch folder grant");
    }

    private static void validateVerificationFolder(Context context, String targetPackage, Uri tree) throws IOException {
        if (tree == null || !DocumentsContract.isTreeUri(tree) || tree.getPathSegments().size() != 2
                || !RetroArchSetupFlow.isAllowedProvider(context, tree, targetPackage)) {
            throw new IOException("Choose a folder belonging to the selected RetroArch installation");
        }
        RetroArchConfigAccess.validateFolder(tree, targetPackage);
        pathForId(tree.getAuthority(), DocumentsContract.getTreeDocumentId(tree));
    }

    private static String pathForId(String authority, String id) throws IOException {
        if (EXTERNAL_STORAGE.equals(authority)) {
            if (!id.regionMatches(true, 0, PRIMARY, 0, PRIMARY.length())) {
                throw new IOException("Verification requires a path on primary storage");
            }
            return PRIMARY_PATH + id.substring(PRIMARY.length());
        }
        if (!id.startsWith("/")) throw new IOException("RetroArch provider did not expose a file path");
        return id;
    }

    private static void requireListedFile(ContentResolver resolver, Uri listing, String id, String name)
            throws IOException {
        try (Cursor files = resolver.query(listing, DOCUMENT_COLUMNS, null, null, null)) {
            if (files != null) while (files.moveToNext()) {
                String mimeType = files.getString(2);
                if (id.equals(files.getString(0)) && name.equals(files.getString(1))
                        && mimeType != null && !Document.MIME_TYPE_DIR.equals(mimeType)) return;
            }
        }
        throw new IOException("Provider did not confirm the verification profile filename");
    }

    private static byte[] read(ContentResolver resolver, Uri document) throws IOException {
        try (InputStream in = resolver.openInputStream(document);
                ByteArrayOutputStream bytes = new ByteArrayOutputStream()) {
            if (in == null) throw new IOException("RetroArch profile could not be opened for reading");
            byte[] buffer = new byte[8192];
            for (int count; (count = in.read(buffer)) != -1; ) {
                if (count > MAX_PROFILE_BYTES - bytes.size()) throw new IOException("RetroArch profile is too large");
                bytes.write(buffer, 0, count);
            }
            return bytes.toByteArray();
        }
    }

    private static byte[] withVerificationSettings(byte[] original, int port) throws IOException {
        // Treat the source as bytes so encoding and line endings of all other settings are preserved.
        String config = new String(original, StandardCharsets.ISO_8859_1);
        config = setValue(config, "network_cmd_port", Integer.toString(port));
        config = setValue(config, "config_save_on_exit", "false");
        // RetroArch renamed the setting and can migrate the old value over the new one.
        config = disableQuitConfirmation(config, "quit_press_twice");
        config = disableQuitConfirmation(config, "confirm_quit");
        return config.getBytes(StandardCharsets.ISO_8859_1);
    }

    private static String disableQuitConfirmation(String config, String key) {
        Matcher matches = setting(config, key);
        if (matches.find()) return matches.replaceAll("$1\"false\"");
        String newline = config.contains("\r\n") ? "\r\n" : "\n";
        return config + (config.endsWith("\n") ? "" : newline) + key + " = \"false\"" + newline;
    }

    private static String setValue(String config, String key, String value) throws IOException {
        Matcher matches = setting(config, key);
        if (!matches.find()) throw new IOException("Managed profile lacks a required verification setting");
        return matches.replaceAll("$1\"" + value + "\"");
    }

    private static Matcher setting(String config, String key) {
        return Pattern.compile("(?m)(^[ \t]*" + key + "[ \t]*=[ \t]*)(\"[^\"\r\n]*\"|[^ \t#\r\n]+)")
                .matcher(config);
    }
}
