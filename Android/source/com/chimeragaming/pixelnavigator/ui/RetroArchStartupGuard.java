package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import java.io.File;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

/** Protects a live RetroArch game from an automatic companion activity restore. */
public final class RetroArchStartupGuard {
    public static final int LAUNCH = 0;
    public static final int ATTACH = 1;
    public static final int DIFFERENT_GAME = 2;

    private static final int PORT = 55355;
    private static final int TIMEOUT_MS = 180;

    private RetroArchStartupGuard() { }

    /** Only use this for an activity intent replay, never for an explicit Library Launch tap. */
    public static int automaticLaunchAction(Activity activity, String requestedRomPath) {
        // A fresh UDP reply proves a game is running even on Android versions that hide
        // other apps from ActivityManager's task/process lists.
        FutureTask<String> probe = new FutureTask<>(RetroArchStartupGuard::status);
        Thread worker = new Thread(probe, "RetroArch startup status");
        worker.setDaemon(true);
        worker.start();
        String status;
        try {
            status = probe.get(TIMEOUT_MS + 80L, TimeUnit.MILLISECONDS);
        } catch (Exception unavailable) {
            probe.cancel(true);
            status = null;
        }
        if (status != null) return actionForStatus(requestedRomPath, status);
        // If the socket is unavailable, a live task or process may still hold unsaved play.
        return hasRunningRetroArchTask(activity) ? ATTACH : LAUNCH;
    }

    /** Pure decision function, also used by the focused startup guard test. */
    public static int actionForStatus(String requestedRomPath, String status) {
        if (status == null || !status.startsWith("GET_STATUS ")) return ATTACH;
        String state = status.substring("GET_STATUS ".length()).trim();
        if (state.equals("MENU") || state.equals("STOPPED")) return LAUNCH;
        if (!state.startsWith("PLAYING ") && !state.startsWith("PAUSED ")) return ATTACH;
        String content = state.substring(state.indexOf(' ') + 1).trim();
        int separator = content.indexOf(',');
        if (separator < 0) return ATTACH;
        String activeTitle = content.substring(separator + 1).trim();
        String requestedTitle = romTitle(requestedRomPath);
        if (requestedTitle.isEmpty() || activeTitle.isEmpty()) return ATTACH;
        return activeTitle.equalsIgnoreCase(requestedTitle) ? ATTACH : DIFFERENT_GAME;
    }

    private static String romTitle(String path) {
        if (path == null || path.trim().isEmpty()) return "";
        String name = new File(path).getName();
        int extension = name.lastIndexOf('.');
        return extension > 0 ? name.substring(0, extension) : name;
    }

    private static boolean hasRunningRetroArchTask(Activity activity) {
        ActivityManager manager = (ActivityManager) activity.getSystemService(Context.ACTIVITY_SERVICE);
        if (manager == null) return false;
        try {
            List<ActivityManager.RunningTaskInfo> tasks = manager.getRunningTasks(30);
            if (tasks != null) {
                for (ActivityManager.RunningTaskInfo task : tasks) {
                    if (!task.isRunning || task.numRunning < 1) continue;
                    ComponentName top = task.topActivity;
                    ComponentName base = task.baseActivity;
                    if ((top != null && isRetroArch(top.getPackageName()))
                            || (base != null && isRetroArch(base.getPackageName()))) return true;
                }
            }
        } catch (RuntimeException ignored) { }
        try {
            List<ActivityManager.RunningAppProcessInfo> processes = manager.getRunningAppProcesses();
            if (processes != null) {
                for (ActivityManager.RunningAppProcessInfo process : processes) {
                    if (isRetroArch(process.processName)) return true;
                }
            }
        } catch (RuntimeException ignored) { }
        return false;
    }

    private static boolean isRetroArch(String packageName) {
        return "com.retroarch".equals(packageName)
                || "com.retroarch.aarch64".equals(packageName)
                || "com.retroarch.ra32".equals(packageName);
    }

    private static String status() {
        try (DatagramSocket socket = new DatagramSocket()) {
            socket.setSoTimeout(TIMEOUT_MS);
            byte[] command = "GET_STATUS".getBytes(StandardCharsets.US_ASCII);
            socket.send(new DatagramPacket(command, command.length,
                    InetAddress.getByName("127.0.0.1"), PORT));
            byte[] bytes = new byte[512];
            DatagramPacket reply = new DatagramPacket(bytes, bytes.length);
            socket.receive(reply);
            return new String(reply.getData(), reply.getOffset(), reply.getLength(),
                    StandardCharsets.US_ASCII).trim();
        } catch (Exception ignored) {
            return null;
        }
    }
}
