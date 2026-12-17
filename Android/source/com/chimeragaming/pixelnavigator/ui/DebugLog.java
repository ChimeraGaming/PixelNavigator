package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.app.ApplicationExitInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.Point;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.os.Bundle;
import android.util.AtomicFile;
import android.util.Log;
import android.view.Display;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** Records opt-in app events for a user-exported diagnostic log. */
public final class DebugLog {
    private static final String TAG = "PixelNavigatorDebugLog";
    private static final int FORMAT = 2;
    private static final int MAX_ENTRY = 2800;
    private static final int MAX_SECTION_BYTES = 160_000;
    private static final Executor DISK = Executors.newSingleThreadExecutor();
    private static final Object FILE_LOCK = new Object();
    private static AtomicFile file;
    private static volatile DebugLogSession latest;
    private static boolean writeQueued;

    private DebugLog() {}

    public static synchronized void initialize(Activity activity) {
        if (file != null) return;
        File root = activity.getNoBackupFilesDir();
        file = new AtomicFile(new File(root, "latest-debug-log-v2"));
        try (DataInputStream in = new DataInputStream(file.openRead())) {
            if (in.readInt() != FORMAT) throw new IOException("Unknown diagnostic format");
            latest = new DebugLogSession(in.readLong(), in.readBoolean(), readSection(in),
                    readSection(in), readSection(in));
        } catch (FileNotFoundException empty) {
            restoreLegacy(root);
        } catch (IOException unreadable) {
            Log.w(TAG, "Could not restore the latest debug log");
        }

        activity.getApplication().registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityCreated(Activity screen, Bundle state) {
                lifecycle(screen, state == null ? "created" : "recreated");
            }
            @Override public void onActivityStarted(Activity screen) {}
            @Override public void onActivityResumed(Activity screen) { lifecycle(screen, "resumed"); }
            @Override public void onActivityPaused(Activity screen) { lifecycle(screen, "paused"); }
            @Override public void onActivityStopped(Activity screen) {}
            @Override public void onActivitySaveInstanceState(Activity screen, Bundle state) {}
            @Override public void onActivityDestroyed(Activity screen) { lifecycle(screen, "destroyed"); }
        });

        Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
        if (previous != null) {
            Thread.setDefaultUncaughtExceptionHandler((thread, error) -> {
                try {
                    if (isLive()) {
                        report("PixelNavigator crashed", error);
                        writeLatest();
                    }
                } catch (RuntimeException | OutOfMemoryError unavailable) {
                    // Always forward to Android's existing crash handler.
                } finally {
                    previous.uncaughtException(thread, error);
                }
            });
        }

        if (isLive()) {
            if (Build.VERSION.SDK_INT >= 30) recordPreviousExit(activity);
            record("App process restarted during a live debug session");
        }
    }

    private static void restoreLegacy(File root) {
        AtomicFile legacy = new AtomicFile(new File(root, "latest-debug-log"));
        try (DataInputStream in = new DataInputStream(legacy.openRead())) {
            latest = new DebugLogSession(in.readLong(), in.readBoolean(),
                    "This log started before device snapshots were available.", "", in.readUTF());
        } catch (FileNotFoundException empty) {
            // No session has been captured yet.
        } catch (IOException unreadable) {
            Log.w(TAG, "Could not restore the previous debug log");
        }
    }

    private static void recordPreviousExit(Activity activity) {
        try {
            ActivityManager manager = activity.getSystemService(ActivityManager.class);
            if (manager == null) return;
            for (ApplicationExitInfo exit : manager.getHistoricalProcessExitReasons(activity.getPackageName(), 0, 4)) {
                if (exit.getTimestamp() < latest.started) continue;
                String reason;
                switch (exit.getReason()) {
                    case ApplicationExitInfo.REASON_ANR: reason = "App stopped responding"; break;
                    case ApplicationExitInfo.REASON_CRASH_NATIVE: reason = "PixelNavigator native crash"; break;
                    default: continue;
                }
                // Do not add an already reported exit again if the process restarts twice.
                String detail = reason + " (Android exit status " + exit.getStatus() + ")";
                synchronized (DebugLog.class) {
                    if (!isLive() || latest.technical.contains(java.time.Instant.ofEpochMilli(exit.getTimestamp())
                            + "  " + detail)) continue;
                    update(latest.record(exit.getTimestamp(), "Error: " + reason, detail));
                }
            }
        } catch (RuntimeException unavailable) {
            record("Previous process exit status unavailable");
        }
    }

    static DebugLogSession latest() { return latest; }

    public static boolean isLive() {
        DebugLogSession session = latest;
        return session != null && session.live;
    }

    static synchronized void start(Activity activity) {
        initialize(activity);
        if (isLive()) return;
        update(DebugLogSession.start(System.currentTimeMillis(), deviceInfo(activity)));
        snapshot(activity, "Start");
    }

    static synchronized void end(Activity activity) {
        if (!isLive()) return;
        snapshot(activity, "End");
        update(latest.end(System.currentTimeMillis()));
    }

    private static void snapshot(Activity activity, String label) {
        record(label + " snapshot: " + displaySummary(activity));
        try {
            RetroArchSetupFlow.debugSnapshot(activity);
        } catch (RuntimeException unavailable) {
            record("RetroArch snapshot unavailable: " + errorType(unavailable));
        }
    }

    private static String deviceInfo(Activity activity) {
        String version = "unavailable";
        try {
            PackageInfo info = activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0);
            long code = Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode;
            version = deviceLabel(info.versionName) + " (build " + code + ")";
        } catch (PackageManager.NameNotFoundException unavailable) {
            Log.w(TAG, "Could not read app version for the debug log");
        }
        StringBuilder info = new StringBuilder("PixelNavigator ").append(version)
                .append("\nAndroid ").append(deviceLabel(Build.VERSION.RELEASE))
                .append(" (SDK ").append(Build.VERSION.SDK_INT).append(")")
                .append("\nDevice ").append(deviceLabel(Build.MANUFACTURER)).append(' ')
                .append(deviceLabel(Build.MODEL))
                .append("\nABI ").append(Build.SUPPORTED_ABIS.length == 0 ? "unknown" : deviceLabel(Build.SUPPORTED_ABIS[0]))
                .append("\n").append(displaySummary(activity));
        DisplayManager displays = activity.getSystemService(DisplayManager.class);
        if (displays != null) for (Display display : displays.getDisplays()) {
            Point size = new Point();
            display.getRealSize(size);
            info.append("\nDisplay ").append(display.getDisplayId()).append(' ')
                    .append(size.x).append('x').append(size.y);
        }
        return info.toString();
    }

    private static String displaySummary(Activity activity) {
        Display display = activity.getWindowManager().getDefaultDisplay();
        android.util.DisplayMetrics metrics = activity.getResources().getDisplayMetrics();
        return "Display " + display.getDisplayId() + ", window " + metrics.widthPixels + "x"
                + metrics.heightPixels + ", density " + metrics.densityDpi + " dpi";
    }

    private static String deviceLabel(String label) {
        if (label == null) return "unknown";
        return label.substring(0, Math.min(label.length(), 72)).replaceAll("[^A-Za-z0-9._ +()-]", "_");
    }

    // Use fixed event text and known app metadata. Never pass raw replies, paths, or errors.
    public static void record(String event) { add(null, event); }

    public static void action(String event) { add(event, null); }

    public static void major(String event) { add("Error: " + event, event); }

    public static void failure(String component, Throwable error) {
        if (!isLive()) return;
        report(component + " failed", error);
    }

    private static void report(String summary, Throwable error) {
        StringBuilder detail = new StringBuilder(summary);
        int depth = 0;
        for (Throwable cause = error; cause != null && depth < 3; cause = cause.getCause(), depth++) {
            detail.append(depth == 0 ? ": " : " | caused by ").append(errorType(cause));
            int frames = 0;
            for (StackTraceElement frame : cause.getStackTrace()) {
                if (!frame.getClassName().startsWith("com.chimeragaming.pixelnavigator.")) continue;
                detail.append("\n    at ").append(frame.getClassName()).append('.').append(frame.getMethodName());
                if (frame.getLineNumber() >= 0) detail.append(':').append(frame.getLineNumber());
                if (++frames >= 6 || detail.length() >= MAX_ENTRY - 200) break;
            }
        }
        add("Error: " + summary, detail.toString());
    }

    private static String errorType(Throwable error) {
        String type = error.getClass().getName();
        return type.startsWith("java.") || type.startsWith("android.")
                || type.startsWith("com.chimeragaming.pixelnavigator.") ? type : "external exception";
    }

    public static void screen(Activity activity, Object page) {
        if (isLive() && page instanceof Enum<?>) {
            record("Screen " + ((Enum<?>) page).name() + ", " + displaySummary(activity));
        }
    }

    private static void lifecycle(Activity activity, String event) {
        if (isLive()) record("Activity " + activity.getClass().getSimpleName() + " " + event
                + ", " + displaySummary(activity));
    }

    public static void gameEvent(String event, String gameId) {
        if (isLive()) record(event + " [" + gameId(gameId) + "]");
    }

    public static void gameAction(String event, String gameId) {
        if (isLive()) action(event + " [" + gameId(gameId) + "]");
    }

    public static void gameLaunch(Object profile) {
        if (isLive()) gameAction("Requested game launch", profileId(profile));
    }

    public static void gameTarget(Object profile, int display) {
        if (isLive()) gameEvent("Emulator launch requested on display " + display, profileId(profile));
    }

    public static void gameLaunchResult(Object profile, boolean accepted) {
        if (!isLive()) return;
        String id = profileId(profile);
        if (accepted) gameEvent("Emulator accepted launch", id);
        else major("Emulator could not launch game [" + gameId(id) + "]");
    }

    private static String profileId(Object profile) {
        try {
            return profile == null ? null : (String) profile.getClass().getMethod("getId").invoke(profile);
        } catch (ReflectiveOperationException | ClassCastException unavailable) {
            return null;
        }
    }

    private static String gameId(String value) {
        return value != null && value.matches("[a-z][a-z0-9_]{0,90}") ? value : "unknown game";
    }

    private static void add(String action, String detail) {
        if (!isLive()) return;
        synchronized (DebugLog.class) {
            if (isLive()) update(latest.record(System.currentTimeMillis(), cap(action), cap(detail)));
        }
    }

    private static String cap(String text) {
        if (text == null || text.length() <= MAX_ENTRY) return text;
        int end = Character.isHighSurrogate(text.charAt(MAX_ENTRY - 1)) ? MAX_ENTRY - 1 : MAX_ENTRY;
        return text.substring(0, end) + " [truncated]";
    }

    private static void update(DebugLogSession session) {
        latest = session;
        if (writeQueued) return;
        writeQueued = true;
        DISK.execute(() -> {
            synchronized (DebugLog.class) { writeQueued = false; }
            writeLatest();
        });
    }

    private static void writeLatest() {
        synchronized (FILE_LOCK) {
            DebugLogSession session = latest;
            if (session == null) return;
            FileOutputStream stream = null;
            try {
                stream = file.startWrite();
                DataOutputStream out = new DataOutputStream(stream);
                out.writeInt(FORMAT);
                out.writeLong(session.started);
                out.writeBoolean(session.live);
                writeSection(out, session.device);
                writeSection(out, session.actions);
                writeSection(out, session.technical);
                out.flush();
                file.finishWrite(stream);
            } catch (IOException failed) {
                if (stream != null) file.failWrite(stream);
                Log.w(TAG, "Could not store the latest debug log");
            }
        }
    }

    private static String readSection(DataInputStream in) throws IOException {
        int length = in.readInt();
        if (length < 0 || length > MAX_SECTION_BYTES) throw new IOException("Invalid diagnostic section");
        byte[] bytes = new byte[length];
        in.readFully(bytes);
        return new String(bytes, StandardCharsets.UTF_8);
    }

    private static void writeSection(DataOutputStream out, String text) throws IOException {
        byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
        out.writeInt(bytes.length);
        out.write(bytes);
    }
}
