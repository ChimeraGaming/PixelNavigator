package com.chimeragaming.pixelnavigator.ui;

import java.net.URI;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/** APK choices in release order, with each file's own download metadata. */
public final class ReleaseApkCatalog {
    public static final class Entry {
        public final String name, url, sha256;
        public final long bytes;
        private Entry(String name, String url, long bytes, String sha256) {
            this.name = name; this.url = url; this.bytes = Math.max(0, bytes); this.sha256 = sha256;
        }
        public boolean available() {
            try {
                URI uri = new URI(url);
                return "https".equalsIgnoreCase(uri.getScheme()) && uri.getHost() != null;
            } catch (Exception ignored) { return false; }
        }
        public String detail() {
            if (!available()) return "Download unavailable";
            return bytes == 0 ? "Size unavailable" : String.format(Locale.US, "%.1f MB", bytes / 1048576.0);
        }
    }
    private ReleaseApkCatalog() {}
    public static void add(List<Entry> entries, String name, String url, long bytes, String digest) {
        if (name == null || !name.toLowerCase(Locale.ROOT).endsWith(".apk")) return;
        String sha = null;
        if (digest != null && digest.matches("(?i)sha256:[a-f0-9]{64}")) sha = digest.substring(7).toLowerCase(Locale.ROOT);
        entries.add(new Entry(name, url == null ? "" : url, bytes, sha));
    }
    public static List<Entry> snapshot(List<Entry> entries) {
        return Collections.unmodifiableList(new ArrayList<>(entries));
    }
    public static boolean requiresChoice(List<Entry> entries) { return entries.size() > 1; }
    public static Entry select(List<Entry> entries, int index) {
        Entry entry = entries.get(index);
        if (!entry.available()) throw new IllegalArgumentException("This APK has no usable download link: " + entry.name);
        return entry;
    }
}
