package com.chimeragaming.pixelnavigator.ui;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.*;

/** Copies native account settings between owned launch profiles, preserving all other settings. */
public final class RetroAchievementsPolicy {
    public static final String[] KEYS = {"cheevos_enable", "cheevos_username", "cheevos_token",
            "cheevos_password", "cheevos_hardcore_mode_enable"};
    private RetroAchievementsPolicy() {}
    public static String value(String text, String key) {
        Matcher m = Pattern.compile("(?m)^\\s*" + Pattern.quote(key)
                + "\\s*=\\s*(?:\"([^\"\\r\\n]*)\"|([^#\\s\\r\\n]+))[^\\r\\n]*$").matcher(text);
        String result = "";
        while (m.find()) result = m.group(1) != null ? m.group(1) : m.group(2);
        return result;
    }
    public static boolean enabled(String text) { return "true".equalsIgnoreCase(value(text, KEYS[0])); }
    public static boolean account(String text) {
        return !value(text, KEYS[1]).trim().isEmpty()
                && (!value(text, KEYS[2]).isEmpty() || !value(text, KEYS[3]).isEmpty());
    }
    public static boolean token(String text) { return !value(text, KEYS[2]).isEmpty(); }
    public static String fingerprint(String text) throws IOException {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            for (String key : KEYS) { digest.update(key.getBytes(StandardCharsets.UTF_8));
                digest.update((byte)0); digest.update(value(text, key).getBytes(StandardCharsets.UTF_8)); digest.update((byte)0); }
            StringBuilder result = new StringBuilder();
            for (byte b : digest.digest()) result.append(String.format(Locale.ROOT, "%02x", b & 255));
            return result.toString();
        } catch (Exception failed) { throw new IOException("Account status could not be checked"); }
    }
    public static String copy(String destination, String source) throws IOException {
        for (String key : KEYS) {
            String v = value(source, key);
            if (key.equals("cheevos_enable") && v.isEmpty()) v = "false";
            if (key.equals("cheevos_hardcore_mode_enable") && v.isEmpty()) continue;
            destination = Dq4RendererPolicy.set(destination, key, v);
        }
        return destination;
    }
    public static String enable(String source) throws IOException {
        return Dq4RendererPolicy.set(source, "cheevos_enable", "true");
    }
    public static void synchronize(Dq4RendererPolicy.Store store, List<String> names,
            String source) throws IOException {
        LinkedHashMap<String, byte[]> before = new LinkedHashMap<>(), after = new LinkedHashMap<>();
        for (String name : names) {
            byte[] bytes = store.read(name);
            if (bytes == null) continue;
            before.put(name, bytes);
            after.put(name, Dq4RendererPolicy.bytes(copy(Dq4RendererPolicy.text(bytes), source)));
        }
        List<String> attempted = new ArrayList<>();
        try {
            for (String name : before.keySet()) {
                if (!Arrays.equals(store.read(name), before.get(name)))
                    throw new IOException("RetroArch saved its profile during setup. Try again.");
                if (!Arrays.equals(before.get(name), after.get(name))) {
                    attempted.add(name); store.write(name, after.get(name));
                }
                if (!Arrays.equals(store.read(name), after.get(name)))
                    throw new IOException("RetroAchievements settings could not be saved");
            }
        } catch (Exception cause) {
            IOException failure = cause instanceof IOException ? (IOException)cause
                    : new IOException("RetroAchievements profile access failed");
            Collections.reverse(attempted);
            for (String name : attempted) try { store.write(name, before.get(name)); }
                catch (Exception rollback) { failure.addSuppressed(rollback); }
            throw failure;
        }
    }
}
