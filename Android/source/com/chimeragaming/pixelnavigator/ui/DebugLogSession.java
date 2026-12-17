package com.chimeragaming.pixelnavigator.ui;

import java.time.Instant;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

final class DebugLogSession {
    private static final int ACTION_LIMIT = 10_000;
    private static final int TECHNICAL_LIMIT = 48_000;
    private static final String TRUNCATED = "[Earlier entries omitted. Showing the latest events.]\n";
    private static final DateTimeFormatter FILE_TIME = DateTimeFormatter.ofPattern(
            "uuuu-MM-dd_HHmmss_SSS'Z'", Locale.ROOT).withZone(ZoneOffset.UTC);

    final long started;
    final boolean live;
    final String device;
    final String actions;
    final String technical;

    DebugLogSession(long started, boolean live, String device, String actions, String technical) {
        this.started = started;
        this.live = live;
        this.device = device;
        this.actions = actions;
        this.technical = technical;
    }

    static DebugLogSession start(long now, String device) {
        return new DebugLogSession(now, true, device, line(now, "Started debug logging"), "");
    }

    DebugLogSession record(long now, String action, String detail) {
        if (!live) return this;
        return new DebugLogSession(started, true, device,
                append(actions, now, action, ACTION_LIMIT),
                append(technical, now, detail, TECHNICAL_LIMIT));
    }

    DebugLogSession end(long now) {
        if (!live) return this;
        DebugLogSession ended = record(now, "Ended debug logging", "Debug logging ended");
        return new DebugLogSession(started, false, device, ended.actions, ended.technical);
    }

    String text() {
        return "Starting Debug Log\nStarted " + Instant.ofEpochMilli(started)
                + "\n\nDevice Info\n" + device
                + "\n\nPlayer Actions\n" + entries(actions)
                + "\nTechnical Info Dump\n" + entries(technical);
    }

    String fileName() {
        return "PixelNavigator-debug-" + FILE_TIME.format(Instant.ofEpochMilli(started)) + ".txt";
    }

    private static String entries(String text) {
        return text.isEmpty() ? "No events recorded.\n" : text;
    }

    private static String append(String text, long now, String event, int limit) {
        if (event == null) return text;
        String next = text + line(now, event);
        if (next.length() <= limit) return next;
        int cutoff = next.indexOf('\n', next.length() - limit + TRUNCATED.length() - 1);
        while (next.startsWith("    ", cutoff + 1)) cutoff = next.indexOf('\n', cutoff + 1);
        return TRUNCATED + next.substring(cutoff + 1);
    }

    private static String line(long now, String event) {
        return Instant.ofEpochMilli(now) + "  " + event + "\n";
    }
}
