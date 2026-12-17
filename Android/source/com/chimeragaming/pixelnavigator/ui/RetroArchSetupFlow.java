package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.ActivityOptions;
import android.app.AlertDialog;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.UriPermission;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import java.io.File;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Keeps a setup attempt attached to its chosen installation and configuration. */
/*
 * Contents
 * [01] Setup state and installation identity
 * [02] Diagnostics and target selection
 * [03] Configuration and provider validation
 * [04] Verification state and profiles
 * [05] Verification session
 * [06] Recovery and installer return
 */
/* [01] Setup state and installation identity */
public final class RetroArchSetupFlow {
    private static final String PREFS = "pixelnavigator_retroarch_setup";
    private static final String SETTINGS = "pixelnavigator_settings";
    private static final String VERIFICATION_FOLDER_REQUEST = "verification_folder_request";
    private static final String[] KNOWN_PACKAGES = {"com.retroarch", "com.retroarch.aarch64", "com.retroarch.ra32"};
    private static final ExecutorService WORK = Executors.newSingleThreadExecutor();
    private static final WeakHashMap<Activity, State> STATES = new WeakHashMap<>();
    private static final class State {
        volatile long generation;
        volatile boolean busy;
        boolean recoveryVisible;
    }
    private static final class Target {
        final String pkg, label, version, identity;
        final long buildTimestamp;
        Target(Context context, String pkg) throws Exception {
            PackageInfo info = context.getPackageManager().getPackageInfo(pkg, 0);
            if (info.applicationInfo == null || !info.applicationInfo.enabled) throw new IOException("RetroArch is disabled.");
            if (info.applicationInfo.uid / 100000 != android.os.Process.myUid() / 100000)
                throw new IOException("RetroArch and PixelNavigator must be in the same Android profile.");
            this.pkg = pkg;
            label = String.valueOf(context.getPackageManager().getApplicationLabel(info.applicationInfo));
            version = info.versionName == null ? "Unknown version" : info.versionName;
            long code = versionCode(info);
            buildTimestamp = RetroArchSetupPolicy.buildTimestamp(version, code, System.currentTimeMillis() / 1000);
            identity = pkg + "|" + info.applicationInfo.uid + "|" + code + "|" + info.lastUpdateTime;
        }
        String description() { return label + " " + version; }
        String buildDescription() {
            return buildTimestamp == 0 ? "Build date unavailable" : "Built " + RetroArchSetupPolicy.buildDate(buildTimestamp);
        }
    }
    private RetroArchSetupFlow() { }
    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE); }
    private static SharedPreferences settings(Context c) { return c.getSharedPreferences(SETTINGS, Context.MODE_PRIVATE); }
    private static State state(Activity a) { State s = STATES.get(a); if (s == null) { s = new State(); STATES.put(a, s); } return s; }
    private static boolean test(Context c) { return RetroArchTestSetup.isTest(c); }
    private static long versionCode(PackageInfo info) { return Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode; }
    private static Object singleton(String name) throws Exception { Class<?> c = Class.forName(name); return c.getField("INSTANCE").get(null); }
    private static Object launcher() throws Exception { return singleton("com.chimeragaming.pixelnavigator.emulation.RetroArchLauncher"); }
    private static Object managed() throws Exception { return singleton("com.chimeragaming.pixelnavigator.emulation.RetroArchManagedConfig"); }
    private static Object call(Object o, String name, Class<?>[] types, Object... args) throws Exception {
        Method m = o.getClass().getDeclaredMethod(name, types); m.setAccessible(true); return m.invoke(o, args);
    }
    private static String selected(Activity a) {
        String pinned = prefs(a).getString("target", "");
        if (!pinned.isEmpty()) return pinned;
        try { return (String)call(launcher(), "selectedPackage", new Class<?>[]{Activity.class, String.class}, a, "game_boy"); }
        catch (Exception unavailable) { return settings(a).getString("retroarch_package", ""); }
    }
    private static String configUri(Context c, String pkg) { return settings(c).getString("retroarch_managed_config_uri.v2." + pkg, ""); }
    private static String binding(Context c, Target t) { return t.identity + "|" + configUri(c, t.pkg); }
    private static String hash(String s) {
        try { byte[] digest = MessageDigest.getInstance("SHA-256").digest(s.getBytes(StandardCharsets.UTF_8)); StringBuilder b = new StringBuilder(); for (byte v : digest) b.append(String.format(java.util.Locale.ROOT, "%02x", v & 255)); return b.toString(); }
        catch (Exception impossible) { throw new IllegalStateException(impossible); }
    }
    private static Target target(Context c, String pkg) { try { return pkg == null || pkg.isEmpty() ? null : new Target(c, pkg); } catch (Exception missing) { return null; } }
    private static List<Target> targets(Activity a) {
        List<Target> result = new ArrayList<>(); Set<String> seen = new HashSet<>();
        try {
            for (Object item : (List<?>)call(launcher(), "targets", new Class<?>[]{Activity.class}, a)) {
                String pkg = (String)call(item, "getPackageName", new Class<?>[0]);
                Target t = target(a, pkg); if (t != null && seen.add(t.identity)) result.add(t);
            }
        } catch (Exception unavailable) { }
        result.sort(Comparator.comparingLong((Target t) -> t.buildTimestamp).reversed());
        return result;
    }
    private static boolean hasSetupFolder(Activity a, Target t) {
        return a.getPackageManager().resolveContentProvider(t.pkg + ".documents", 0) != null;
    }
    private static Target preferredTarget(Activity a, List<Target> targets) {
        Target newest = null;
        for (Target candidate : targets) {
            if (candidate.buildTimestamp < RetroArchSetupPolicy.MIN_BUILD_TIMESTAMP
                    || !RetroArchSetupPolicy.supportedVersion(candidate.version) || !hasSetupFolder(a, candidate)) continue;
            if (newest == null) newest = candidate;
            else if (newest.buildTimestamp == candidate.buildTimestamp) return null;
            else break;
        }
        return newest;
    }
    private static void select(Activity a, Target t) throws Exception {
        call(launcher(), "select", new Class<?>[]{Activity.class, String.class}, a, t.pkg);
        String old = prefs(a).getString("identity", "");
        prefs(a).edit().putString("target", t.pkg).putString("identity", t.identity).apply();
        if (!old.equals(t.identity)) settings(a).edit().putBoolean("retroarch_network_verified", false).apply();
    }
    /* [02] Diagnostics and target selection */
    private static String diagnosticPackage(String pkg) {
        if (pkg == null || pkg.isEmpty() || "N/A".equals(pkg)) return "none";
        for (String known : KNOWN_PACKAGES) if (known.equals(pkg)) return known;
        return "other";
    }

    private static String diagnosticVersion(String rawVersion) {
        int[] version = RetroArchSetupPolicy.version(rawVersion);
        return version == null ? "unknown" : version[0] + "." + version[1] + "." + version[2];
    }

    private static String diagnosticBuildDate(long timestamp) {
        return timestamp == 0 ? "unknown" : RetroArchSetupPolicy.buildDate(timestamp);
    }

    private static String diagnosticStep(String step) {
        switch (step) {
            case "VERSION_CHECK": return "version_check";
            case "ENABLE": return "enable";
            case "VERIFY": return "verify";
            default: return "none";
        }
    }

    private static void logTarget(Target t) {
        if (!DebugLog.isLive()) return;
        DebugLog.record("setup target=" + diagnosticPackage(t.pkg) + " version=" + diagnosticVersion(t.version)
                + " build_date=" + diagnosticBuildDate(t.buildTimestamp));
    }

    public static void debugSnapshot(Activity a) {
        if (!DebugLog.isLive()) return;
        try {
            SharedPreferences setup = prefs(a);
            SharedPreferences app = settings(a);
            String selectedPackage = selected(a);
            String configuredPackage = app.getString("retroarch_package", "");
            Target configured = target(a, configuredPackage);
            String verified = setup.getString("verified", "");
            String verificationBinding = "absent";
            if (!verified.isEmpty()) {
                verificationBinding = configured != null && !configUri(a, configuredPackage).isEmpty()
                        && verified.equals(binding(a, configured)) ? "matches" : "stale";
            }
            DebugLog.record("retroarch snapshot selected=" + diagnosticPackage(selectedPackage)
                    + " configured=" + diagnosticPackage(configuredPackage)
                    + " pending=" + setup.getBoolean("pending", false)
                    + " step=" + diagnosticStep(setup.getString("step", ""))
                    + " closed=" + setup.getBoolean("closed", false)
                    + " verified_flag=" + app.getBoolean("retroarch_network_verified", false)
                    + " verification_binding=" + verificationBinding);

            // The launcher also enumerates other emulators. Keep this snapshot scoped to RetroArch.
            List<UriPermission> grants = null;
            try { grants = a.getContentResolver().getPersistedUriPermissions(); }
            catch (RuntimeException inaccessible) { DebugLog.record("retroarch snapshot grants=unavailable"); }
            for (String pkg : KNOWN_PACKAGES) {
                try {
                    logCandidate(a, pkg, pkg.equals(selectedPackage), pkg.equals(configuredPackage),
                            setup.getString("confirmed_nightly", ""), grants);
                } catch (PackageManager.NameNotFoundException unavailable) {
                    if (pkg.equals(selectedPackage) || pkg.equals(configuredPackage)) {
                        DebugLog.record("retroarch candidate=" + diagnosticPackage(pkg) + " installed=false");
                    }
                } catch (RuntimeException inaccessible) {
                    DebugLog.record("retroarch candidate=" + diagnosticPackage(pkg) + " snapshot=unavailable");
                }
            }
        } catch (RuntimeException inaccessible) {
            DebugLog.record("retroarch snapshot state=unavailable");
        }
    }

    private static void logCandidate(Activity a, String pkg, boolean selected, boolean configured,
            String confirmedIdentity, List<UriPermission> grants) throws PackageManager.NameNotFoundException {
        PackageManager manager = a.getPackageManager();
        PackageInfo info = manager.getPackageInfo(pkg, 0);
        long build = RetroArchSetupPolicy.buildTimestamp(info.versionName, versionCode(info), System.currentTimeMillis() / 1000);
        boolean enabled = info.applicationInfo != null && info.applicationInfo.enabled;
        boolean sameProfile = info.applicationInfo != null && info.applicationInfo.uid / 100000 == android.os.Process.myUid() / 100000;
        ProviderInfo provider = manager.resolveContentProvider(pkg + ".documents", 0);
        String providerState = provider == null ? "missing" : pkg.equals(provider.packageName) ? "available" : "wrong_owner";
        Target target = target(a, pkg);
        String saved = configUri(a, pkg);
        DebugLog.record("retroarch candidate=" + diagnosticPackage(pkg) + " selected=" + selected + " configured=" + configured
                + " version=" + diagnosticVersion(info.versionName) + " build_date=" + diagnosticBuildDate(build)
                + " enabled=" + enabled + " same_profile=" + sameProfile + " provider=" + providerState
                + " eligible_build=" + RetroArchSetupPolicy.eligibleBuild(info.versionName, build)
                + " nightly_confirmed=" + (target != null && target.identity.equals(confirmedIdentity))
                + " saved_config=" + (!saved.isEmpty())
                + RetroArchConfigAccess.debugGrantSummary(a, pkg, saved, grants));
    }

    private static void pin(Activity a, Target t, String confirmation) throws Exception {
        select(a, t);
        prefs(a).edit().putString("confirmed_nightly", t.identity).putString("confirmation", confirmation)
                .putBoolean("pending", true).putString("step", "ENABLE").apply();
        settings(a).edit().putBoolean("retroarch_network_verified", false).apply();
    }
    private static void step(Activity a, String name) {
        try { Class<?> type = Class.forName("com.chimeragaming.pixelnavigator.MainActivity$RetroArchLinkStep");
            call(a, "showRetroArchNetworkSetup", new Class<?>[]{type}, type.getField(name).get(null)); }
        catch (Exception failed) { ErrorExplainer.show(a, "RetroArch setup", "Close setup and reopen the RetroArch link to continue."); }
    }
    public static boolean entered(Activity a, Object step) {
        if (test(a)) return false;
        String name = String.valueOf(step);
        if (DebugLog.isLive()) DebugLog.record("setup step=" + diagnosticStep(name));
        if ("VERSION_CHECK".equals(name)) prefs(a).edit().putBoolean("closed", false).apply();
        Target t = target(a, selected(a));
        if ("VERSION_CHECK".equals(name) && prefs(a).getBoolean("pending", false) && t != null
                && t.identity.equals(prefs(a).getString("confirmed_nightly", ""))) {
            String saved = prefs(a).getString("step", "ENABLE");
            if ("ENABLE".equals(saved) || "VERIFY".equals(saved)) { a.getWindow().getDecorView().post(() -> step(a, saved)); return true; }
        }
        if (("ENABLE".equals(name) || "VERIFY".equals(name)) && t != null) {
            try { select(a, t); prefs(a).edit().putBoolean("pending", true).putString("step", name).apply(); }
            catch (Exception ignored) { }
        }
        return false;
    }
    public static boolean choice(Activity a, Object step, String ignoredPackage, boolean yes) {
        if (test(a) || !"VERSION_CHECK".equals(String.valueOf(step))) return false;
        closeWork(a);
        prefs(a).edit().putBoolean("pending", false).putBoolean("closed", false).apply();
        DebugLog.action(yes ? "Confirmed that RetroArch is installed" : "Indicated that RetroArch is not installed");
        if (!yes) return false;
        List<Target> choices = targets(a);
        if (DebugLog.isLive()) DebugLog.record("setup visible_retroarch_candidates=" + choices.size());
        if (choices.isEmpty()) { nightlyRequired(a, "RetroArch Nightly was not detected. Install Nightly before granting its folder access."); return true; }
        Target preferred = preferredTarget(a, choices);
        if (preferred != null) choose(a, preferred);
        else if (choices.size() == 1) choose(a, choices.get(0));
        else chooseDialog(a, choices, "Choose RetroArch Nightly");
        return true;
    }
    private static void choose(Activity a, Target t) {
        logTarget(t);
        if (RetroArchSetupPolicy.version(t.version) != null && !RetroArchSetupPolicy.supportedVersion(t.version)) {
            DebugLog.record("setup target_selection=unsupported_version");
            nightlyRequired(a, t.description() + " does not meet the required version. Use RetroArch Nightly 1.22.2 or newer."); return;
        }
        if (t.buildTimestamp != 0 && t.buildTimestamp < RetroArchSetupPolicy.MIN_BUILD_TIMESTAMP) {
            DebugLog.record("setup target_selection=build_too_old");
            nightlyRequired(a, t.description() + " was built on " + RetroArchSetupPolicy.buildDate(t.buildTimestamp)
                    + ". Install a RetroArch Nightly built June 1, 2026 or later.");
            return;
        }
        if (!hasSetupFolder(a, t)) {
            DebugLog.record("setup target_selection=folder_provider_missing");
            nightlyRequired(a, t.description() + " does not expose the folder access required by setup. Choose the supported Nightly build."); return;
        }
        try { pin(a, t, "user"); DebugLog.record("setup target_selection=accepted"); step(a, "ENABLE"); }
        catch (Exception error) { message(a, "RetroArch unavailable", "The selected installation could not be selected. Reopen setup and try again."); }
    }
    private static void chooseDialog(Activity a, List<Target> choices, String title) {
        CharSequence[] labels = new CharSequence[choices.size()];
        for (int i = 0; i < choices.size(); i++) {
            Target candidate = choices.get(i);
            labels[i] = candidate.description() + "\n" + candidate.buildDescription() + "\n" + candidate.pkg;
        }
        AlertDialog dialog = new AlertDialog.Builder(a).setTitle(title)
                .setItems(labels, (d, which) -> {
                    DebugLog.action("Selected a RetroArch installation");
                    choose(a, choices.get(which));
                })
                .setNeutralButton("DOWNLOAD NIGHTLY", (d, which) -> download(a))
                .setNegativeButton("CLOSE", (d, which) -> closeAndRemove(a)).create();
        show(dialog);
    }
    private static void nightlyRequired(Activity a, String detail) {
        AlertDialog d = new AlertDialog.Builder(a).setTitle("RetroArch Nightly required").setMessage(detail
                + "\n\nHaving RetroArch installed does not confirm that it is Nightly. The download option remains available.")
                .setPositiveButton("DOWNLOAD NIGHTLY", (v, w) -> download(a))
                .setNeutralButton("CHOOSE RETROARCH", (v, w) -> changeTarget(a))
                .setNegativeButton("CLOSE", (v, w) -> closeAndRemove(a)).create(); show(d);
    }
    private static void changeTarget(Activity a) {
        DebugLog.action("Opened the RetroArch installation picker");
        chooseDialog(a, targets(a), "Choose RetroArch Nightly");
    }

    private static void download(Activity a) {
        DebugLog.action("Requested the RetroArch Nightly download");
        closeWork(a); prefs(a).edit().putBoolean("pending", false).apply();
        try { call(a, "prepareRetroArchNightlyDownload", new Class<?>[0]); }
        catch (Exception failed) { message(a, "Nightly download", "Close setup and reopen it to retry the Nightly download."); }
    }
    public static void attach(Activity a, View overlay) {
        if (test(a) || !(overlay.getParent() instanceof FrameLayout)) return;
        Target t = target(a, selected(a)); if (t == null) return;
        TextView label = new TextView(a); label.setText(t.description() + "   CHANGE"); label.setTextSize(12);
        label.setTextColor(Color.rgb(16, 194, 237)); label.setGravity(android.view.Gravity.CENTER);
        label.setContentDescription("Selected RetroArch. Tap to change installation.");
        FrameLayout parent = (FrameLayout)overlay.getParent();
        FrameLayout.LayoutParams size = new FrameLayout.LayoutParams(-2, dp(a, 48), android.view.Gravity.TOP | android.view.Gravity.CENTER_HORIZONTAL);
        size.topMargin = dp(a, 64); parent.addView(label, size);
        label.setOnClickListener(v -> { closeWork(a); prefs(a).edit().putBoolean("pending", false).apply(); chooseDialog(a, targets(a), "Choose RetroArch Nightly"); });
        overlay.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            public void onViewAttachedToWindow(View view) { }
            public void onViewDetachedFromWindow(View view) { if (label.getParent() == parent) parent.removeView(label); view.removeOnAttachStateChangeListener(this); }
        });
    }
    /* [03] Configuration and provider validation */
    public static void beginConfiguration(Activity a, String pkg) {
        if (test(a)) return;
        Target t = target(a, pkg); if (t == null) return;
        DebugLog.record("setup configuration=started");
        prefs(a).edit().putString("attempt.folder", UUID.randomUUID().toString()).apply();
        try { select(a, t); } catch (Exception ignored) { }
    }
    public static void configurationSaved(Activity a, String pkg) {
        if (test(a)) return;
        Target t = target(a, pkg); if (t == null) return;
        try { select(a, t); } catch (Exception ignored) { return; }
        DebugLog.record("setup configuration=saved");
        prefs(a).edit().putString("profile", configUri(a, pkg)).putBoolean("pending", true).putString("step", "VERIFY").apply();
        settings(a).edit().putBoolean("retroarch_network_verified", false).apply();
        clearFailures(a, t, "folder");
    }
    public static void withoutRoot(Activity a) {
        if (test(a)) { step(a, "ENABLE"); return; }
        AlertDialog d = new AlertDialog.Builder(a).setTitle("Create a PixelNavigator profile?")
                .setMessage("Root is not needed for a separate PixelNavigator profile. Grant access to the selected RetroArch folder and PixelNavigator will create pixelnavigator.cfg.")
                .setPositiveButton("CREATE PROFILE", (v, w) -> {
                    DebugLog.action("Chose to create a PixelNavigator profile");
                    generated(a);
                })
                .setNegativeButton("CLOSE", (v, w) -> closeAndRemove(a)).create(); show(d);
    }
    private static void generated(Activity a) {
        Target t = target(a, selected(a));
        if (t == null) { nightlyRequired(a, "The selected RetroArch is no longer installed."); return; }
        try { select(a, t); call(a, "configureGeneratedRetroArchProfile", new Class<?>[]{String.class}, t.pkg); }
        catch (Exception error) { folderFailure(a, "The PixelNavigator profile could not be created.", t.pkg); }
    }
    private enum ProviderCheck { ALLOWED, MISSING_AUTHORITY, OTHER_PROFILE, WRONG_OWNER, WRONG_PROVIDER }

    private static ProviderCheck checkProvider(Context c, Uri uri, String pkg) {
        String authority = uri.getAuthority();
        if (authority == null) return ProviderCheck.MISSING_AUTHORITY;
        if (authority.contains("@")) return ProviderCheck.OTHER_PROFILE;
        if (authority.equals(pkg + ".documents")) {
            ProviderInfo owner = c.getPackageManager().resolveContentProvider(authority, 0);
            if (owner == null || !pkg.equals(owner.packageName)) return ProviderCheck.WRONG_OWNER;
        } else if (!authority.equals("com.android.externalstorage.documents")) {
            return ProviderCheck.WRONG_PROVIDER;
        }
        return ProviderCheck.ALLOWED;
    }

    static boolean isAllowedProvider(Context c, Uri uri, String pkg) {
        return checkProvider(c, uri, pkg) == ProviderCheck.ALLOWED;
    }

    public static void validateProvider(Context c, Uri uri, String pkg) throws IOException {
        ProviderCheck check = checkProvider(c, uri, pkg);
        if (check != ProviderCheck.ALLOWED && DebugLog.isLive()) {
            DebugLog.record("setup folder_provider=" + check.name().toLowerCase(java.util.Locale.ROOT));
        }
        switch (check) {
            case MISSING_AUTHORITY: throw new IOException("Choose the selected RetroArch folder.");
            case OTHER_PROFILE: throw new IOException("Choose RetroArch in the same Android profile as PixelNavigator.");
            case WRONG_OWNER: throw new IOException("This folder does not belong to the selected RetroArch. Use CHANGE in setup to select the correct installation.");
            case WRONG_PROVIDER: throw new IOException("This folder belongs to a different provider. Choose the selected RetroArch folder, or use CHANGE to select another RetroArch.");
            default: return;
        }
    }
    public static boolean folderFailure(Activity a, String detail, String pkg) {
        if (test(a)) return false;
        if (detail != null && detail.toLowerCase(java.util.Locale.ROOT).contains("cancel")) {
            DebugLog.action("Cancelled RetroArch folder authorization");
            DebugLog.record("setup folder=cancelled");
            return true;
        }
        DebugLog.major("RetroArch folder access failed");
        DebugLog.record("setup folder=failed");
        return failure(a, "folder", detail, target(a, pkg));
    }
    private static String failureKey(Target t, String stage) { return "fail." + hash(t.identity) + "." + stage; }
    private static void clearFailures(Context c, Target t, String stage) {
        String key = failureKey(t, stage); prefs(c).edit().remove(key + ".count").remove(key + ".prompt").remove(key + ".attempt").apply();
    }
    private static boolean failure(Activity a, String stage, String detail, Target t) {
        if (t == null) return false;
        SharedPreferences p = prefs(a); String key = failureKey(t, stage);
        String attempt = p.getString("attempt." + stage, "");
        if (attempt.isEmpty()) attempt = UUID.randomUUID().toString();
        RetroArchSetupPolicy.Failure f = RetroArchSetupPolicy.fail(p.getInt(key + ".count", 0), p.getInt(key + ".prompt", 0),
                p.getString(key + ".attempt", ""), attempt, false);
        p.edit().putInt(key + ".count", f.count).putInt(key + ".prompt", f.promptedAt).putString(key + ".attempt", f.attempt).apply();
        if (!f.prompt) return false;
        DebugLog.record("folder".equals(stage) ? "setup recovery=folder_retries" : "setup recovery=verification_retries");
        Set<String> tried = new HashSet<>(p.getStringSet("tried", new HashSet<>())); tried.add(t.identity); p.edit().putStringSet("tried", tried).apply();
        State s = state(a); if (s.recoveryVisible) return true; s.recoveryVisible = true;
        List<Target> alternatives = new ArrayList<>();
        for (Target candidate : targets(a)) if (!tried.contains(candidate.identity)
                && RetroArchSetupPolicy.eligibleBuild(candidate.version, candidate.buildTimestamp)
                && hasSetupFolder(a, candidate)) alternatives.add(candidate);
        String text = "PixelNavigator could not finish linking " + t.description() + " after three attempts. The wrong installation or profile may be selected.\n\n"
                + ("folder".equals(stage) ? "Check the folder permission for this RetroArch." : "Use Quit RetroArch before retrying so it can load the saved profile.");
        AlertDialog dialog = new AlertDialog.Builder(a).setTitle("Setup keeps repeating").setMessage(text)
                .setPositiveButton(alternatives.isEmpty() ? "DOWNLOAD NIGHTLY" : "TRY ANOTHER RETROARCH", (d, w) -> {
                    if (alternatives.isEmpty()) download(a);
                    else {
                        DebugLog.action("Chose to try another RetroArch installation");
                        chooseDialog(a, alternatives, "Choose another RetroArch Nightly");
                    }
                })
                .setNeutralButton("RETRY THIS RETROARCH", (d, w) -> {
                    if ("folder".equals(stage)) {
                        DebugLog.action("Retried RetroArch profile setup");
                        generated(a);
                    } else retry(a);
                })
                .setNegativeButton("CLOSE", (d, w) -> closeAndRemove(a)).create();
        dialog.setOnDismissListener(d -> s.recoveryVisible = false); show(dialog); return true;
    }
    /* [04] Verification state and profiles */
    public static boolean isVerified(Context c) {
        if (!settings(c).getBoolean("retroarch_network_verified", false)) return false;
        String pkg = settings(c).getString("retroarch_package", ""); Target t = target(c, pkg);
        if (t == null || configUri(c, pkg).isEmpty()) return false;
        String token = prefs(c).getString("verified", "");
        if (token.isEmpty()) { // Preserve an existing completed link until the user relinks or changes installation.
            prefs(c).edit().putString("verified", binding(c, t)).apply(); return true;
        }
        return token.equals(binding(c, t));
    }
    public static void verified(Activity a) {
        if (test(a)) return;
        Target t = target(a, selected(a)); if (t == null || configUri(a, t.pkg).isEmpty()) return;
        DebugLog.record("setup verification=completed");
        prefs(a).edit().putString("verified", binding(a, t)).putBoolean("pending", false).remove("tried").apply();
        clearFailures(a, t, "folder"); clearFailures(a, t, "verify");
    }
    private static void closeWork(Activity a) {
        State s = state(a); s.generation++; s.busy = false;
        prefs(a).edit().remove(VERIFICATION_FOLDER_REQUEST).apply();
    }
    public static void close(Activity a) {
        if (test(a)) return;
        DebugLog.action("Closed RetroArch setup");
        DebugLog.record("setup flow=closed");
        closeWork(a); prefs(a).edit().putBoolean("pending", false).putBoolean("closed", true).apply();
        try { Field pending = a.getClass().getDeclaredField("pendingRetroArchConfigPackage"); pending.setAccessible(true); pending.set(a, null); } catch (Exception ignored) { }
        try { Field f = a.getClass().getDeclaredField("waitingForRetroArchDetectionAccess"); f.setAccessible(true); f.setBoolean(a, false); } catch (Exception ignored) { }
    }
    public static boolean consumeClosedResult(Activity a) { return !test(a) && prefs(a).getBoolean("closed", false); }
    private static boolean current(Activity a, State s, long generation, Target t) {
        if (s.generation != generation || a.isFinishing() || a.isDestroyed()) return false;
        Target now = target(a, selected(a)); return now != null && now.identity.equals(t.identity);
    }
    private static String profilePath(Activity a, Target t) throws Exception {
        String value = (String)call(managed(), "path", new Class<?>[]{Context.class, String.class}, a, t.pkg);
        if (value == null || value.isEmpty()) {
            DebugLog.record("setup verification_profile=missing_launch_path");
            throw new IOException("Grant access to this RetroArch folder before verification.");
        }
        return value;
    }
    private static void saveProfile(Activity a, Target t) throws Exception {
        validateProvider(a, Uri.parse(configUri(a, t.pkg)), t.pkg);
        Object result = call(managed(), "write-0E7RQCE", new Class<?>[]{Context.class, boolean.class, String.class}, a, true, t.pkg);
        if (result != null && result.getClass().getName().equals("kotlin.Result$Failure")) {
            DebugLog.record("setup verification_profile=write_failed");
            Field error = result.getClass().getDeclaredField("exception"); error.setAccessible(true);
            Throwable cause = (Throwable)error.get(result); throw new IOException(cause == null ? "The profile could not be saved." : cause.getMessage());
        }
    }

    private static void requestVerificationFolder(Activity a, Target t, String detail) {
        AlertDialog dialog = new AlertDialog.Builder(a)
                .setTitle("Allow RetroArch folder access")
                .setMessage(detail + "\n\nChoose RetroArch in the folder picker and tap Use This Folder. PixelNavigator will verify the connection and return here automatically.")
                .setPositiveButton("OPEN FOLDER PICKER", (d, w) -> {
                    DebugLog.action("Opened the RetroArch verification folder picker");
                    prefs(a).edit().putString(VERIFICATION_FOLDER_REQUEST, binding(a, t)).apply();
                    try {
                        RetroArchConfigAccess.launchFolderPicker(a, t.pkg);
                    } catch (ReflectiveOperationException | RuntimeException unavailable) {
                        prefs(a).edit().remove(VERIFICATION_FOLDER_REQUEST).apply();
                        DebugLog.major("RetroArch verification folder picker could not open");
                        message(a, "RetroArch folder unavailable", "Reopen verification and try again.");
                    }
                })
                .setNegativeButton("CANCEL", null).create();
        show(dialog);
    }

    public static boolean verificationFolderResult(Activity a, int resultCode, Intent data) {
        SharedPreferences setup = prefs(a);
        String request = setup.getString(VERIFICATION_FOLDER_REQUEST, "");
        if (request.isEmpty()) return false;
        setup.edit().remove(VERIFICATION_FOLDER_REQUEST).apply();
        Target t = target(a, selected(a));
        if (t == null || !request.equals(binding(a, t)) || setup.getBoolean("closed", false)) return true;
        if (resultCode != Activity.RESULT_OK || data == null || data.getData() == null) {
            DebugLog.action("Cancelled RetroArch verification folder access");
            return true;
        }
        int access = Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;
        try {
            if ((data.getFlags() & access) != access) throw new IOException("Missing folder permissions");
            RetroArchVerificationProfile.persistVerificationFolder(a, t.pkg, data.getData());
            if (!RetroArchVerificationProfile.hasVerificationFolder(a, t.pkg, Uri.parse(configUri(a, t.pkg)))) {
                throw new IOException("No usable folder grant");
            }
        } catch (IOException | RuntimeException denied) {
            DebugLog.record("setup verification_folder=unavailable");
            requestVerificationFolder(a, t, "PixelNavigator needs read and write access to the selected RetroArch folder.");
            return true;
        }
        DebugLog.record("setup verification_folder=granted");
        a.getWindow().getDecorView().post(() -> {
            Target current = target(a, selected(a));
            if (current != null && request.equals(binding(a, current)) && !setup.getBoolean("closed", false)) {
                openVerification(a, setup.getInt("verify_display", 0));
            }
        });
        return true;
    }

    /* [05] Verification session */
    public static boolean openVerification(Activity a, int display) {
        if (test(a)) return false;
        State s = state(a); if (s.busy) return true;
        Target t = target(a, selected(a));
        if (t == null) {
            DebugLog.record("setup verification=target_unavailable");
            nightlyRequired(a, "The selected RetroArch was not detected.");
            return true;
        }
        logTarget(t);
        if (!t.identity.equals(prefs(a).getString("confirmed_nightly", ""))) {
            DebugLog.record("setup verification=target_unconfirmed");
            prefs(a).edit().putBoolean("pending", false).apply(); step(a, "VERSION_CHECK"); return true;
        }
        prefs(a).edit().putString("attempt.folder", UUID.randomUUID().toString()).apply();
        final String managedPath;
        final Uri profile = Uri.parse(configUri(a, t.pkg));
        try {
            select(a, t);
            managedPath = profilePath(a, t);
            if (!RetroArchVerificationProfile.hasVerificationFolder(a, t.pkg, profile)) {
                DebugLog.record("setup verification_folder=required");
                prefs(a).edit().putInt("verify_display", display).apply();
                requestVerificationFolder(a, t, "Folder access lets PixelNavigator run a temporary verification session with your existing profile.");
                return true;
            }
            saveProfile(a, t);
            clearFailures(a, t, "folder");
            DebugLog.record("setup verification=profile_saved");
        } catch (Exception error) {
            DebugLog.major("RetroArch profile could not be saved");
            DebugLog.record("setup verification=profile_unavailable");
            step(a, "ENABLE");
            String detail = "The selected RetroArch profile could not be saved. Check its folder access.";
            if (!failure(a, "folder", detail, t)) message(a, "RetroArch folder access", detail); return true;
        }
        settings(a).edit().putString("emulator_launch_display", String.valueOf(display)).apply();
        prefs(a).edit().putInt("verify_display", display).putString("step", "VERIFY").putString("attempt.verify", UUID.randomUUID().toString()).apply();
        final long generation = ++s.generation; s.busy = true;
        busy(a);
        DebugLog.record("setup verification=started");
        WORK.execute(() -> prepareVerification(a, s, generation, t, display, profile, managedPath));
        return true;
    }

    private static void prepareVerification(Activity a, State s, long generation, Target target,
            int display, Uri profile, String managedPath) {
        try {
            RetroArchSetupConnection standard = new RetroArchSetupConnection();
            if (standard.alreadyRunning(() -> !current(a, s, generation, target))) {
                DebugLog.record("setup verification=existing_responder");
                a.runOnUiThread(() -> finishFailure(a, s, generation, target,
                        "RetroArch is already answering on the tracking connection. Use Quit RetroArch in the running sessions, then retry the selected Nightly. Folder access is already saved."));
                return;
            }
            if (!current(a, s, generation, target)) return;

            int port;
            RetroArchVerificationProfile temporary;
            try {
                port = RetroArchSetupConnection.availableVerificationPort();
                temporary = RetroArchVerificationProfile.create(a, target.pkg, profile, managedPath, port);
            } catch (IOException unavailable) {
                DebugLog.record("setup verification_profile=temporary_unavailable");
                a.runOnUiThread(() -> finishFailure(a, s, generation, target,
                        "PixelNavigator could not open a temporary verification profile. Check the RetroArch folder access and try again."));
                return;
            }
            RetroArchSetupConnection isolated = new RetroArchSetupConnection(
                    java.net.InetAddress.getByAddress(new byte[] {127, 0, 0, 1}), port);
            DebugLog.record("setup verification_session=temporary");
            a.runOnUiThread(() -> launchVerification(a, s, generation, target, display, isolated,
                    temporary.path(), temporary));
        } catch (Exception unavailable) {
            DebugLog.record("setup verification=prelaunch_probe_failed");
            a.runOnUiThread(() -> finishFailure(a, s, generation, target,
                    "The local RetroArch connection could not be checked. Retry verification."));
        }
    }

    private static void launchVerification(Activity a, State s, long generation, Target target,
            int display, RetroArchSetupConnection connection, String path,
            RetroArchVerificationProfile temporary) {
        if (!current(a, s, generation, target)) {
            WORK.execute(() -> closeVerificationProfile(temporary));
            return;
        }
        try {
            Intent intent = new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(target.pkg,
                    "com.retroarch.browser.retroactivity.RetroActivityFuture"));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            intent.putExtra("CONFIGFILE", path);
            a.startActivity(intent, ActivityOptions.makeBasic().setLaunchDisplayId(display).toBundle());
            DebugLog.record("setup verification=retroarch_launch_requested");
            WORK.execute(() -> verifySession(a, s, generation, target, connection, temporary));
        } catch (Exception launchFailed) {
            WORK.execute(() -> closeVerificationProfile(temporary));
            DebugLog.record("setup verification=retroarch_launch_failed");
            finishFailure(a, s, generation, target,
                    "The selected RetroArch could not be opened. Choose its Nightly installation or retry.");
        }
    }

    private static void verifySession(Activity a, State s, long generation, Target target,
            RetroArchSetupConnection connection, RetroArchVerificationProfile temporary) {
        RetroArchSetupConnection.Verification result;
        try {
            result = connection.verifySession(target.version, () -> !current(a, s, generation, target));
        } catch (Exception unavailable) {
            closeVerificationProfile(temporary);
            a.runOnUiThread(() -> finishFailure(a, s, generation, target,
                    "The RetroArch connection could not be checked. Quit RetroArch and retry."));
            return;
        }
        if (result.error != null) {
            closeVerificationProfile(temporary);
            a.runOnUiThread(() -> finishFailure(a, s, generation, target, result.error));
            return;
        }
        a.runOnUiThread(() -> {
            if (!current(a, s, generation, target)) {
                WORK.execute(() -> closeVerificationProfile(temporary));
                return;
            }
            try {
                call(a, "acceptVerifiedRetroArchNetwork", new Class<?>[0]);
                PermissionsSetup.refresh(a);
            } catch (Exception failed) {
                WORK.execute(() -> closeVerificationProfile(temporary));
                DebugLog.record("setup verification=completion_failed");
                finishFailure(a, s, generation, target,
                        "The connection passed, but setup could not finish. Retry verification.");
                return;
            }
            WORK.execute(() -> {
                try {
                    boolean quit = result.contentless
                            && connection.quitVerifiedContentless(target.version,
                                    () -> !current(a, s, generation, target));
                    if (quit) DebugLog.record("setup verification_return=temporary_session_exit_requested");
                    else logVerificationExitFailure();
                } catch (IOException unavailable) {
                    logVerificationExitFailure();
                } finally {
                    closeVerificationProfile(temporary);
                    a.runOnUiThread(() -> { if (current(a, s, generation, target)) s.busy = false; });
                }
            });
        });
    }

    private static void logVerificationExitFailure() {
        DebugLog.major("RetroArch verified, but the automatic return could not be requested");
        DebugLog.record("setup verification_return=temporary_session_exit_unavailable");
    }

    private static void closeVerificationProfile(RetroArchVerificationProfile profile) {
        if (profile == null) return;
        try { profile.close(); }
        catch (IOException unavailable) { DebugLog.record("setup verification_profile=temporary_cleanup_unavailable"); }
    }
    private static void finishFailure(Activity a, State s, long generation, Target t, String reason) {
        if (!current(a, s, generation, t)) return;
        DebugLog.major("RetroArch verification failed");
        DebugLog.record("setup verification=failed");
        s.busy = false; step(a, "VERIFY"); bringBack(a);
        if (failure(a, "verify", reason, t)) return;
        AlertDialog d = new AlertDialog.Builder(a).setTitle("RetroArch connection not verified").setMessage(reason)
                .setPositiveButton("RETRY", (v, w) -> retry(a))
                .setNeutralButton("CHANGE RETROARCH", (v, w) -> changeTarget(a))
                .setNegativeButton("CLOSE", (v, w) -> closeAndRemove(a)).create(); show(d);
    }
    /* [06] Recovery and installer return */
    private static void retry(Activity a) {
        DebugLog.action("Retried RetroArch verification");
        openVerification(a, prefs(a).getInt("verify_display", settings(a).getString("emulator_launch_display", "0").equals("0") ? 0 : 4));
    }
    private static void bringBack(Activity a) {
        try { android.app.ActivityManager m = (android.app.ActivityManager)a.getSystemService(Context.ACTIVITY_SERVICE); m.moveTaskToFront(a.getTaskId(), 0); }
        catch (Exception ignored) { }
    }
    private static void closeAndRemove(Activity a) { close(a); removeOverlay(a); PermissionsSetup.refresh(a); }
    private static void removeOverlay(Activity a) {
        try { Field f = a.getClass().getDeclaredField("networkSetupCard"); f.setAccessible(true); View old = (View)f.get(a);
            if (old != null && old.getParent() instanceof ViewGroup) ((ViewGroup)old.getParent()).removeView(old); f.set(a, null); }
        catch (Exception ignored) { }
    }
    private static void busy(Activity a) {
        removeOverlay(a);
        FrameLayout frame = new FrameLayout(a); frame.setBackgroundColor(Color.rgb(2, 7, 17));
        android.widget.ImageView art = new android.widget.ImageView(a);
        int id = a.getResources().getIdentifier("retroarch_setup_background", "drawable", a.getPackageName());
        if (id != 0) { android.graphics.Bitmap b = android.graphics.BitmapFactory.decodeResource(a.getResources(), id);
            if (b != null) art.setImageBitmap(android.graphics.Bitmap.createBitmap(b, 5, 5, b.getWidth() - 10, b.getHeight() - 10)); }
        art.setScaleType(android.widget.ImageView.ScaleType.FIT_XY); frame.addView(art, new FrameLayout.LayoutParams(-1, -1));
        TextView text = new TextView(a); text.setText("Checking the selected RetroArch...\n\nFolder access is saved."); text.setTextColor(Color.WHITE); text.setTextSize(18); text.setGravity(android.view.Gravity.CENTER);
        frame.addView(text, new FrameLayout.LayoutParams(-1, -1));
        SetupPageClose.add(a, frame, () -> closeAndRemove(a));
        try { Field f = a.getClass().getDeclaredField("networkSetupCard"); f.setAccessible(true); f.set(a, frame); }
        catch (Exception ignored) { }
        a.addContentView(frame, new ViewGroup.LayoutParams(-1, -1));
    }
    private static String certificate(PackageInfo info) {
        if (info.signatures == null || info.signatures.length == 0) return "";
        return hash(android.util.Base64.encodeToString(info.signatures[0].toByteArray(), android.util.Base64.NO_WRAP));
    }
    public static void nightlyDownloaded(Activity a, File file) {
        if (test(a) || file == null) return;
        PackageInfo info = a.getPackageManager().getPackageArchiveInfo(file.getAbsolutePath(), PackageManager.GET_SIGNATURES);
        if (info == null || !"com.retroarch".equals(info.packageName)) return;
        prefs(a).edit().putString("install_package", info.packageName).putLong("install_version", versionCode(info))
                .putString("install_certificate", certificate(info)).apply();
    }
    public static boolean installerReturned(Activity a) {
        if (test(a)) return false;
        SharedPreferences p = prefs(a); boolean closed = p.getBoolean("closed", false); String pkg = p.getString("install_package", ""); boolean matches = false;
        try {
            PackageInfo installed = a.getPackageManager().getPackageInfo(pkg, PackageManager.GET_SIGNATURES);
            String expected = p.getString("install_certificate", "");
            long code = versionCode(installed);
            long build = RetroArchSetupPolicy.buildTimestamp(installed.versionName, code, System.currentTimeMillis() / 1000);
            matches = !expected.isEmpty() && code == p.getLong("install_version", -1)
                    && expected.equals(certificate(installed)) && RetroArchSetupPolicy.supportedVersion(installed.versionName)
                    && RetroArchSetupPolicy.eligibleBuild(installed.versionName, build);
        } catch (Exception ignored) { }
        try { Field f = a.getClass().getDeclaredField("pendingUpdateFile"); f.setAccessible(true); File file = (File)f.get(a);
            call(singleton("com.chimeragaming.pixelnavigator.updates.AppUpdateInstaller"), "delete", new Class<?>[]{File.class}, file); f.set(a, null); }
        catch (Exception ignored) { }
        p.edit().remove("install_package").remove("install_version").remove("install_certificate").putBoolean("pending", false).apply();
        if (closed) return true;
        if (matches) {
            try { pin(a, new Target(a, pkg), "official_download"); step(a, "ENABLE"); }
            catch (Exception invalid) { step(a, "VERSION_CHECK"); }
        } else {
            step(a, "VERSION_CHECK");
            message(a, "Nightly installation not confirmed", "Installation may have been cancelled or blocked. Retry the Nightly download, or select Yes if you installed a supported Nightly elsewhere. Folder permissions already granted are retained.");
        }
        return true;
    }
    private static int dp(Context c, int value) { return Math.round(value * c.getResources().getDisplayMetrics().density); }
    private static void message(Activity a, String title, String text) {
        AlertDialog dialog = new AlertDialog.Builder(a).setTitle(title).setMessage(text).setNegativeButton("CLOSE", (d, w) -> { }).create(); show(dialog);
    }
    private static void show(AlertDialog dialog) {
        dialog.show(); PopupTheme.apply(dialog);
        for (int which : new int[]{AlertDialog.BUTTON_POSITIVE, AlertDialog.BUTTON_NEUTRAL, AlertDialog.BUTTON_NEGATIVE}) {
            android.widget.Button button = dialog.getButton(which);
            if (button != null) { button.setBackgroundColor(Color.TRANSPARENT); button.setTextColor(which == AlertDialog.BUTTON_NEGATIVE ? Color.WHITE : Color.rgb(16, 194, 237)); }
        }
        android.view.Window window = dialog.getWindow();
        if (window != null) { int w = dialog.getContext().getResources().getDisplayMetrics().widthPixels; window.setLayout(Math.min(Math.round(w * .92f), dp(dialog.getContext(), 680)), ViewGroup.LayoutParams.WRAP_CONTENT); }
    }
}
