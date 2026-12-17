package com.chimeragaming.pixelnavigator.ui;

import android.app.AppOpsManager;
import android.app.usage.UsageEvents;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;

import java.util.Locale;

public final class GamePlaytime {
    private static final String PREFS = "game_playtime";
    private static final String CURRENT = "current_game";
    private static final String CURSOR = "event_cursor";
    private static final String ACTIVE = "retroarch_active";
    private static final String BOOT_WALL = "boot_wall_time";
    private static final String TOTAL = "total.";
    private static final String RECENT = "recent.";
    private static final String LAUNCHES = "launches.";
    private static final long CLOCK_SKEW_MILLIS = 120000;

    private GamePlaytime() {}

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static boolean retroArch(String packageName) {
        return "com.retroarch".equals(packageName)
                || "com.retroarch.aarch64".equals(packageName)
                || "com.retroarch.ra32".equals(packageName);
    }

    static boolean usageAccess(Context context) {
        AppOpsManager ops = (AppOpsManager) context.getSystemService(Context.APP_OPS_SERVICE);
        return ops != null && ops.checkOpNoThrow("android:get_usage_stats",
                android.os.Process.myUid(), context.getPackageName()) == AppOpsManager.MODE_ALLOWED;
    }

    public static synchronized void launched(Context context, String gameId) {
        sync(context);
        long now = System.currentTimeMillis();
        long bootWall = now - SystemClock.elapsedRealtime();
        SharedPreferences store = prefs(context);
        boolean alreadyActive = store.getBoolean(ACTIVE, false);
        long launches = store.getLong(LAUNCHES + gameId, 0);
        store.edit().putLong(RECENT + gameId, now)
                .putLong(LAUNCHES + gameId, launches + 1)
                .putString(CURRENT, gameId).putLong(CURSOR, now)
                .putBoolean(ACTIVE, alreadyActive).putLong(BOOT_WALL, bootWall).apply();
    }

    public static synchronized void sync(Context context) {
        SharedPreferences store = prefs(context);
        String gameId = store.getString(CURRENT, null);
        long cursor = store.getLong(CURSOR, 0);
        if (gameId == null || cursor <= 0 || !usageAccess(context)) return;

        long now = System.currentTimeMillis();
        long bootWall = now - SystemClock.elapsedRealtime();
        long previousBootWall = store.getLong(BOOT_WALL, bootWall);
        if (interruptedSession(now, cursor, bootWall, previousBootWall)) {
            store.edit().remove(CURRENT).remove(CURSOR).remove(ACTIVE)
                    .putLong(BOOT_WALL, bootWall).apply();
            return;
        }
        UsageStatsManager usage = (UsageStatsManager) context.getSystemService(Context.USAGE_STATS_SERVICE);
        if (usage == null) return;
        UsageEvents events = usage.queryEvents(cursor, now + 1);
        if (events == null) return;

        boolean active = store.getBoolean(ACTIVE, false);
        boolean ended = false;
        long last = cursor;
        long addition = 0;
        UsageEvents.Event event = new UsageEvents.Event();
        while (events.hasNextEvent() && events.getNextEvent(event)) {
            if (!retroArch(event.getPackageName())) continue;
            int type = event.getEventType();
            if (type != UsageEvents.Event.ACTIVITY_RESUMED
                    && type != UsageEvents.Event.ACTIVITY_PAUSED
                    && type != UsageEvents.Event.ACTIVITY_STOPPED) continue;
            if (type == UsageEvents.Event.ACTIVITY_STOPPED && active) continue;
            long at = event.getTimeStamp();
            if (at < last || at > now) continue;
            if (active) addition += at - last;
            last = at;
            if (type == UsageEvents.Event.ACTIVITY_RESUMED) active = true;
            else active = false;
            if (type == UsageEvents.Event.ACTIVITY_STOPPED) {
                ended = true;
                break;
            }
        }
        if (active) addition += now - last;
        SharedPreferences.Editor edit = store.edit()
                .putLong(TOTAL + gameId, store.getLong(TOTAL + gameId, 0) + addition)
                .putLong(CURSOR, now).putBoolean(ACTIVE, active)
                .putLong(BOOT_WALL, bootWall);
        if (ended) edit.remove(CURRENT).remove(CURSOR).remove(ACTIVE);
        edit.apply();
    }

    static boolean interruptedSession(long now, long cursor, long bootWall,
            long previousBootWall) {
        return now < cursor || cursor < bootWall
                || Math.abs(bootWall - previousBootWall) > CLOCK_SKEW_MILLIS;
    }

    public static long lastLaunch(Context context, String gameId) {
        return prefs(context).getLong(RECENT + gameId, 0);
    }

    public static long launchCount(Context context, String gameId) {
        return Math.max(0, prefs(context).getLong(LAUNCHES + gameId, 0));
    }

    public static long total(Context context, String gameId) {
        return Math.max(0, prefs(context).getLong(TOTAL + gameId, 0));
    }

    // Elapsed-time units: 365 days per year and one twelfth of a year per month.
    public static String longDuration(long millis) {
        long minutes = Math.max(0, millis / 60000);
        long years = minutes / 525600;
        minutes %= 525600;
        long months = minutes / 43800;
        minutes %= 43800;
        long days = minutes / 1440;
        minutes %= 1440;
        long hours = minutes / 60;
        minutes %= 60;
        return String.format(Locale.ROOT, "%04d:%02d:%02d:%02d:%02d",
                years, months, days, hours, minutes);
    }

    public static String readableDuration(long millis) {
        long minutes = Math.max(0, millis / 60000);
        long years = minutes / 525600;
        minutes %= 525600;
        long months = minutes / 43800;
        minutes %= 43800;
        long days = minutes / 1440;
        minutes %= 1440;
        long hours = minutes / 60;
        minutes %= 60;
        StringBuilder result = new StringBuilder();
        appendUnit(result, years, "Year");
        appendUnit(result, months, "Month");
        appendUnit(result, days, "Day");
        appendUnit(result, hours, "Hour");
        appendUnit(result, minutes, "Minute");
        return result.length() == 0 ? "0 Minutes" : result.toString();
    }

    public static String compactDuration(long millis) {
        long minutes = Math.max(0, millis / 60000);
        long years = minutes / 525600;
        minutes %= 525600;
        long months = minutes / 43800;
        minutes %= 43800;
        long days = minutes / 1440;
        minutes %= 1440;
        long hours = minutes / 60;
        minutes %= 60;
        StringBuilder result = new StringBuilder();
        appendCompactUnit(result, years, "y");
        appendCompactUnit(result, months, "mo");
        appendCompactUnit(result, days, "d");
        appendCompactUnit(result, hours, "h");
        appendCompactUnit(result, minutes, "m");
        return result.length() == 0 ? "0m" : result.toString();
    }

    private static void appendCompactUnit(StringBuilder result, long amount, String unit) {
        if (amount == 0) return;
        if (result.length() > 0) result.append(' ');
        result.append(amount).append(unit);
    }

    private static void appendUnit(StringBuilder result, long amount, String unit) {
        if (amount == 0) return;
        if (result.length() > 0) result.append(' ');
        result.append(amount).append(' ').append(unit);
        if (amount != 1) result.append('s');
    }

    public static String cardSubtitle(Context context, String gameId, String version) {
        if (!usageAccess(context)) return version == null ? "" : version;
        long millis = prefs(context).getLong(TOTAL + gameId, 0);
        long minutes = millis / 60000;
        String played = minutes < 60 ? minutes + "m"
                : String.format(Locale.ROOT, "%dh %02dm", minutes / 60, minutes % 60);
        if (version == null || version.isEmpty()) return played + " played";
        return played + " played | " + version;
    }

    public static String menuLabel(Context context, String gameId) {
        if (!usageAccess(context)) return "Playtime: enable Usage Access";
        return "Playtime: " + cardSubtitle(context, gameId, null);
    }
}
