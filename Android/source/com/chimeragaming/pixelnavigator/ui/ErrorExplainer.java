package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.Locale;

/** Presents a visible failure with its original detail and a useful next step. */
public final class ErrorExplainer {
    private ErrorExplainer() { }

    public static void show(Activity activity, String detail) {
        show(activity, null, detail);
    }

    public static void show(Activity activity, String action, String detail) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
        if (DebugLog.isLive()) {
            String category = diagnosticCategory((action == null ? "" : action + " ")
                    + (detail == null ? "" : detail));
            if (category != null) DebugLog.major("App error dialog: " + category);
        }
        AlertDialog dialog = createDialog(activity, action, detail);
        PopupTheme.show(dialog);
        if (dialog.getWindow() != null) {
            int width = activity.getWindow().getDecorView().getWidth();
            if (width > 0) dialog.getWindow().setLayout(Math.min(dp(activity, 520), Math.round(width * .86f)), -2);
        }
    }

    private static String diagnosticCategory(String detail) {
        String text = detail.toLowerCase(Locale.ROOT);
        if (has(text, "cancelled", "canceled")) return null;
        if (has(text, "signatures do not match", "install_failed_update_incompatible")) return "App signature mismatch";
        if (has(text, "no space", "enospc", "storage full", "insufficient storage")) return "Storage full";
        if (has(text, "sha256", "checksum", "hash mismatch", "size mismatch")) return "Download integrity check failed";
        if (has(text, "android_getaddrinfo", "unknownhost", "unable to resolve host")) return "Server address lookup failed";
        if (has(text, "timed out", "timeout", "failed to connect", "connection refused")) return "Connection failed";
        if (has(text, "http 401", "http 403", "access denied", "permission denied", "securityexception")) return "Access denied";
        if (has(text, "http 404", "http 410", "file not found", "not found on server")) return "File unavailable";
        if (has(text, "http 429", "rate limit")) return "Server rate limit";
        if (has(text, "http 5", "server error")) return "Server error";
        if (has(text, "rom not found", "missing rom", "rom import", "rom file")) return "Game file unavailable";
        if (has(text, "retroarch", "profile", "configuration")) return "RetroArch setup or launch failed";
        if (has(text, "zip", "archive", "corrupt")) return "Package could not be opened";
        return "Operation failed";
    }

    static AlertDialog createDialog(Activity activity, String action, String detail) {
        String error = detail == null || detail.trim().isEmpty() ? "Unknown error" : detail.trim();
        String heading = action == null || action.trim().isEmpty() ? error : action.trim() + "\n" + error;
        String explanation = explain((action == null ? "" : action + "\n") + error);
        ScrollView scroll = new ScrollView(activity);
        scroll.setVerticalScrollBarEnabled(true);
        scroll.setScrollbarFadingEnabled(false);
        LinearLayout content = new LinearLayout(activity);
        content.setOrientation(LinearLayout.VERTICAL);
        int gap = dp(activity, 16);
        content.setPadding(gap, gap, gap, gap);

        TextView title = label(activity, "ERROR", 20, Color.rgb(255, 151, 143));
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setGravity(Gravity.CENTER);
        content.addView(title);

        TextView raw = label(activity, heading, 15, Color.WHITE);
        raw.setTypeface(Typeface.MONOSPACE);
        raw.setTextIsSelectable(true);
        raw.setPadding(0, dp(activity, 12), 0, dp(activity, 12));
        content.addView(raw);

        View divider = new View(activity);
        divider.setBackgroundColor(Color.rgb(66, 101, 123));
        content.addView(divider, new LinearLayout.LayoutParams(-1, dp(activity, 1)));

        TextView question = label(activity, "What does this mean?", 17, Color.WHITE);
        question.setTypeface(Typeface.DEFAULT_BOLD);
        question.setGravity(Gravity.CENTER);
        question.setPadding(0, dp(activity, 16), 0, dp(activity, 12));
        content.addView(question);

        TextView answer = label(activity, explanation, 16, Color.rgb(215, 225, 234));
        answer.setPadding(0, 0, 0, dp(activity, 8));
        content.addView(answer);
        scroll.addView(content);

        return new AlertDialog.Builder(activity)
                .setView(scroll)
                .setPositiveButton("CLOSE", null)
                .create();
    }

    public static String explain(String detail) {
        String text = detail == null ? "" : detail.toLowerCase(Locale.ROOT);
        if (text.contains("retroarch") && has(text, "install_failed_update_incompatible", "signatures do not match", "conflicts with an existing package"))
            return "Android blocked the RetroArch update because the installed app and the downloaded APK do not match. Keep your saves and settings. Check the selected installation and use the supported Nightly build.";
        if (has(text, "retroarch setup needs a folder", "choose retroarch", "retroarch folder", "pixelnavigator.cfg", "configuration authorization was cancelled"))
            return "1. In the folder picker, open the top-left menu and choose RetroArch.\n\n"
                    + "2. Tap USE THIS FOLDER, then Allow. Do not choose ROMs or Downloads. PixelNavigator creates pixelnavigator.cfg automatically.\n\n"
                    + "If more than one RetroArch entry is shown, use CHANGE in setup to choose the intended Nightly installation and grant access to its folder. Existing folder permissions are retained.";
        if (has(text, "android_getaddrinfo", "unknownhost", "unable to resolve host", "no address associated with hostname"))
            return "The device cannot look up the server's address. This usually means Wi-Fi is disconnected or connected without internet. Check the connection, then retry. The request never reached the server.";
        if (has(text, "network is unreachable", "no internet", "not connected to the internet"))
            return "The device has no working internet connection. Reconnect Wi-Fi and try again.";
        if (has(text, "timed out", "timeout", "failed to connect", "connection refused", "connection reset"))
            return "The connection to the server did not complete. Check the device's internet connection and retry. If other sites work, the server may be temporarily unavailable.";
        if (has(text, "http 404", "http 410", "file not found", "not found on server"))
            return "The requested file is missing at its download address. The map link or published file may need updating.";
        if (has(text, "http 403", "http 401", "access denied", "permission denied", "securityexception"))
            return "Access was denied. Check the app's file permission or the server's access settings, depending on what you were trying to open.";
        if (has(text, "http 429", "rate limit"))
            return "The server is temporarily limiting requests. Wait a little, then retry.";
        if (has(text, "sha256", "checksum", "hash mismatch", "hosted pack mismatch", "size mismatch"))
            return "The downloaded file does not match the version the app expects. Retry the download. If it repeats, the published map package or app registry needs updating.";
        if (has(text, "zip", "unzip", "archive", "corrupt"))
            return "The downloaded package could not be opened. It may be incomplete or damaged. Retry the download.";
        if (has(text, "no space", "enospc", "storage full", "insufficient storage"))
            return "The device may be out of storage. Free some space and retry.";
        if (has(text, "rom not found", "missing rom", "rom import", "rom file"))
            return "The app could not find or read the selected game file. Check the ROM location and select the file again.";
        if (has(text, "retroarch", "profile", "configuration"))
            return "The app could not complete the emulator setup or launch. Check the selected RetroArch folder or profile, then retry.";
        if (has(text, "http 5", "server error"))
            return "The server reported a problem. Try again later.";
        return "The error text does not identify one clear cause. Try the action again. If it keeps happening, keep the exact error text so the problem can be traced.";
    }

    /** For existing error dialogs that must retain their Retry or recovery buttons. */
    public static String withMeaning(String detail) {
        String error = detail == null || detail.trim().isEmpty() ? "Unknown error" : detail.trim();
        return error + "\n\nWhat does this mean?\n" + explain(error);
    }

    private static boolean has(String text, String... needles) {
        for (String needle : needles) if (text.contains(needle)) return true;
        return false;
    }

    private static TextView label(Activity activity, String value, int size, int color) {
        TextView view = new TextView(activity);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        return view;
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
