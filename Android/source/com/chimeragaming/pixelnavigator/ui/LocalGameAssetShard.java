package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.io.*;
import java.lang.reflect.InvocationTargetException;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.UUID;

/** Copy a locally staged original shard into the normal verified download cache. */
public final class LocalGameAssetShard {
    private LocalGameAssetShard() {}
    public static boolean stage(Context context, Object pack, Object shard, File completed) throws IOException {
        if (context == null || pack == null || shard == null || completed == null) return false;
        String game = stringValue(pack, "getGameId");
        String version = stringValue(pack, "getInstallVersion");
        String name = stringValue(shard, "getName");
        String expectedHash = stringValue(shard, "getSha256");
        long expectedBytes = numberValue(shard, "getBytes");
        if (!game.matches("[a-z][a-z0-9_]{0,63}") || !version.matches("[A-Za-z0-9._-]{1,80}")
                || version.equals(".") || version.equals("..") || !name.matches("[A-Za-z0-9._-]+\\.zip")
                || !expectedHash.matches("[0-9a-f]{64}") || expectedBytes <= 0) {
            return false;
        }
        File cacheRoot = context.getCacheDir().getCanonicalFile();
        File expected = new File(cacheRoot, "game_asset_packs/" + game + "/" + version + "/" + name).getCanonicalFile();
        if (!expected.getPath().startsWith(cacheRoot.getPath() + File.separator)
                || !completed.getCanonicalFile().equals(expected)) throw new IOException("Local map shard cache path mismatch");
        if (matches(expected, expectedBytes, expectedHash)) return false;
        File external = context.getExternalFilesDir(null);
        if (external == null) return false;
        File imports = new File(external, "game_asset_pack_import").getCanonicalFile();
        File source = new File(imports, game + "/" + version + "/" + name).getCanonicalFile();
        if (!source.getPath().startsWith(imports.getPath() + File.separator)) throw new IOException("Unsafe local map shard path");
        if (!source.isFile()) return false;
        if (!matches(source, expectedBytes, expectedHash)) throw new IOException("Local map shard size or SHA256 mismatch");
        File directory = expected.getParentFile();
        if (!directory.isDirectory() && !directory.mkdirs() && !directory.isDirectory()) throw new IOException("Local map shard cache is unavailable");
        File temporary = new File(directory, name + ".local-import-" + UUID.randomUUID()).getCanonicalFile();
        if (!temporary.getParentFile().equals(directory)) throw new IOException("Unsafe local map shard temporary path");
        boolean activated = false;
        try {
            MessageDigest digest = digest();
            long copied = 0;
            byte[] block = new byte[65536];
            try (FileInputStream input = new FileInputStream(source); FileOutputStream output = new FileOutputStream(temporary)) {
                int count;
                while ((count = input.read(block)) != -1) {
                    copied += count;
                    if (copied > expectedBytes) throw new IOException("Local map shard changed while copying");
                    digest.update(block, 0, count);
                    output.write(block, 0, count);
                }
                output.getFD().sync();
            }
            if (copied != expectedBytes || !hex(digest.digest()).equals(expectedHash)) throw new IOException("Local map shard changed while copying");
            try { Files.move(temporary.toPath(), expected.toPath(), StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING); }
            catch (AtomicMoveNotSupportedException unavailable) { Files.move(temporary.toPath(), expected.toPath(), StandardCopyOption.REPLACE_EXISTING); }
            activated = true;
            return true;
        } finally { if (!activated && temporary.isFile()) temporary.delete(); }
    }
    private static Object value(Object owner, String method) throws IOException {
        try { return owner.getClass().getMethod(method).invoke(owner); }
        catch (ReflectiveOperationException failure) {
            Throwable cause = failure instanceof InvocationTargetException ? ((InvocationTargetException) failure).getCause() : failure;
            throw new IOException("Local map shard registry is unavailable", cause);
        }
    }
    private static String stringValue(Object owner, String method) throws IOException {
        Object result = value(owner, method);
        if (!(result instanceof String)) throw new IOException("Invalid local map shard registry text");
        return (String) result;
    }
    private static long numberValue(Object owner, String method) throws IOException {
        Object result = value(owner, method);
        if (!(result instanceof Number)) throw new IOException("Invalid local map shard registry size");
        return ((Number) result).longValue();
    }
    private static boolean matches(File file, long bytes, String hash) throws IOException {
        if (!file.isFile() || file.length() != bytes) return false;
        MessageDigest digest = digest(); byte[] block = new byte[65536];
        try (FileInputStream input = new FileInputStream(file)) {
            int count; while ((count = input.read(block)) != -1) digest.update(block, 0, count);
        }
        return hex(digest.digest()).equals(hash);
    }
    private static MessageDigest digest() throws IOException {
        try { return MessageDigest.getInstance("SHA-256"); }
        catch (NoSuchAlgorithmException failure) { throw new IOException("SHA256 is unavailable", failure); }
    }
    private static String hex(byte[] bytes) {
        char[] digits = "0123456789abcdef".toCharArray(); char[] result = new char[bytes.length * 2];
        for (int index = 0; index < bytes.length; index++) {
            int number = bytes[index] & 255; result[index * 2] = digits[number >>> 4]; result[index * 2 + 1] = digits[number & 15];
        }
        return new String(result);
    }
}
