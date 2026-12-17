package com.chimeragaming.pixelnavigator.ui;

import java.time.DateTimeException;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Rules shared by setup and its offline checks. */
public final class RetroArchSetupPolicy {
    public static final int FAILURE_LIMIT = 3;
    public static final long MIN_BUILD_TIMESTAMP = 1780272000L; // June 1, 2026 UTC
    private static final long EARLIEST_BUILD_TIMESTAMP = 1577836800L; // January 1, 2020 UTC
    private static final Pattern DATE_SUFFIX = Pattern.compile("\\(([0-9]{4}-[0-9]{2}-[0-9]{2})\\)\\s*$");
    private static final Pattern VERSION = Pattern.compile("(?:^|[^0-9])([0-9]+)\\.([0-9]+)(?:\\.([0-9]+))?");
    private RetroArchSetupPolicy() { }
    public static int[] version(String text) {
        if (text == null) return null;
        Matcher match = VERSION.matcher(text);
        if (!match.find()) return null;
        try { return new int[]{Integer.parseInt(match.group(1)), Integer.parseInt(match.group(2)),
                match.group(3) == null ? 0 : Integer.parseInt(match.group(3))}; }
        catch (NumberFormatException invalid) { return null; }
    }
    public static boolean supportedVersion(String text) {
        int[] value = version(text);
        if (value == null) return false;
        int[] minimum = {1, 22, 2};
        for (int i = 0; i < 3; i++) {
            if (value[i] != minimum[i]) return value[i] > minimum[i];
        }
        return true;
    }
    public static long buildTimestamp(String versionName, long versionCode, long now) {
        // Libretro's non-Play Android builds use Unix seconds in versionCode.
        if (versionCode >= EARLIEST_BUILD_TIMESTAMP && versionCode <= now + 86400) return versionCode;
        if (versionName != null) {
            Matcher suffix = DATE_SUFFIX.matcher(versionName);
            if (suffix.find()) {
                try {
                    long date = LocalDate.parse(suffix.group(1)).atStartOfDay().toEpochSecond(ZoneOffset.UTC);
                    if (date >= EARLIEST_BUILD_TIMESTAMP && date <= now + 86400) return date;
                } catch (DateTimeException invalid) { }
            }
        }
        return 0;
    }

    public static String buildDate(long timestamp) {
        return Instant.ofEpochSecond(timestamp).atOffset(ZoneOffset.UTC).toLocalDate().toString();
    }

    public static boolean eligibleBuild(String versionName, long buildTimestamp) {
        return (version(versionName) == null || supportedVersion(versionName))
                && (buildTimestamp == 0 || buildTimestamp >= MIN_BUILD_TIMESTAMP);
    }

    public static boolean sameVersion(String installed, String reply) {
        int[] a = version(installed), b = version(reply);
        if (a == null || b == null) return a == null && b != null;
        return a[0] == b[0] && a[1] == b[1] && a[2] == b[2];
    }
    public static final class Failure {
        public final int count, promptedAt;
        public final String attempt;
        public final boolean prompt;
        private Failure(int count, int promptedAt, String attempt, boolean prompt) {
            this.count = count; this.promptedAt = promptedAt; this.attempt = attempt; this.prompt = prompt;
        }
    }
    public static Failure fail(int count, int promptedAt, String previousAttempt,
            String attempt, boolean cancelled) {
        if (cancelled || attempt == null || attempt.equals(previousAttempt))
            return new Failure(count, promptedAt, previousAttempt, false);
        int next = count + 1;
        boolean prompt = next - promptedAt >= FAILURE_LIMIT;
        return new Failure(next, prompt ? next : promptedAt, attempt, prompt);
    }
}
