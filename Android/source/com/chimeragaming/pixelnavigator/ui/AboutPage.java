package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import java.lang.reflect.Proxy;
import android.content.Intent;
import android.net.Uri;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;
import android.graphics.Color;
import android.graphics.Matrix;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class AboutPage extends FrameLayout {
    private final ImageView background;
    private final LinearLayout navigation;
    private final LinearLayout card;
    private final ImageView versionLabel;
    private final View secrets;
    private final ImageView coffee;
    private View faqPage;
    private final int imageWidth;
    private final int imageHeight;
    private int landscapeBottom;
    private float landscapeScale;

    public static void populate(Activity activity, LinearLayout body, String version,
            View updates, View github,
            View.OnClickListener secretsListener) {
        ViewGroup root = (ViewGroup) body.getParent().getParent();
        LinearLayout navigation = (LinearLayout) root.getChildAt(0);
        root.removeView(navigation);
        navigation.removeViewAt(0);
        navigation.removeViewAt(0);
        AboutPage page = new AboutPage(activity, navigation, version,
                updates, github, secretsListener);
        activity.setContentView(page);
    }

    private AboutPage(Activity activity, LinearLayout navigation, String version,
            View updates, View github,
            View.OnClickListener secretsListener) {
        super(activity);
        setBackgroundColor(Color.rgb(2, 7, 17));
        this.navigation = navigation;
        ShellHeader.styleNavigation(activity, navigation);
        background = new ImageView(activity) {
            @Override
            protected void onDraw(Canvas canvas) {
                if (landscapeBottom == 0) {
                    super.onDraw(canvas);
                    return;
                }
                float header = 105 * landscapeScale;
                float naturalHeight = imageHeight * landscapeScale;
                int saved = canvas.save();
                canvas.clipRect(0, 0, getWidth(), header);
                super.onDraw(canvas);
                canvas.restoreToCount(saved);
                saved = canvas.save();
                float offset = landscapeBottom - naturalHeight;
                canvas.clipRect(0, header + offset, getWidth(), landscapeBottom);
                canvas.translate(0, offset);
                super.onDraw(canvas);
                canvas.restoreToCount(saved);
            }
        };
        int resource = getResources().getIdentifier("about_background", "drawable",
                activity.getPackageName());
        background.setImageResource(resource);
        background.setScaleType(ImageView.ScaleType.MATRIX);
        background.setContentDescription("PixelNavigator night landscape");
        imageWidth = background.getDrawable().getIntrinsicWidth();
        imageHeight = background.getDrawable().getIntrinsicHeight();
        addView(background, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        addView(navigation, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(44), Gravity.TOP));

        card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(8), dp(8), dp(8), dp(8));
        card.setBackgroundColor(Color.TRANSPARENT);
        addView(card, new FrameLayout.LayoutParams(dp(380), ViewGroup.LayoutParams.WRAP_CONTENT));

        versionLabel = new ImageView(activity);
        versionLabel.setImageBitmap(pixelVersion("v" + version.split("-",2)[0]));
        versionLabel.setScaleType(ImageView.ScaleType.FIT_XY);
        versionLabel.setContentDescription("Version " + version);
        addView(versionLabel, new FrameLayout.LayoutParams(dp(70), dp(14)));
        if (version.contains("-")) {
            TextView buildVersion = new TextView(activity);
            buildVersion.setText(version);
            buildVersion.setTextSize(12);
            buildVersion.setTextColor(Color.WHITE);
            buildVersion.setGravity(Gravity.CENTER);
            card.addView(buildVersion, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        styleButton(updates, "Check Updates");
        updates.setContentDescription("Check Updates. Hold to include prereleases.");
        updates.setOnLongClickListener(view->{PrereleaseUpdateCheck.start(activity,version);return true;});
        styleButton(github, "GitHub");
        Button changelog = new Button(activity);
        styleButton(changelog, "Current Changelog");
        changelog.setOnClickListener(view -> showChangelog(activity, version));
        Button faq = new Button(activity);
        styleButton(faq, "FAQ");
        faq.setOnClickListener(view -> showFaqPage(activity));
        Button request = new Button(activity);
        styleButton(request, "Request a game");
        request.setOnClickListener(view -> activity.startActivity(new Intent(
                Intent.ACTION_VIEW, Uri.parse("https://github.com/ChimeraGaming/PixelNavigator/issues"))));
        for (View action : new View[] { updates, changelog, faq, github, request }) {
            card.addView(action, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(40)));
        }
        coffee = new ImageView(activity);
        boolean bottomDisplay = activity.getWindowManager().getDefaultDisplay().getDisplayId() != 0;
        coffee.setImageResource(getResources().getIdentifier(bottomDisplay ? "about_coffee_banner" : "about_coffee_top", "drawable",
                activity.getPackageName()));
        coffee.setScaleType(ImageView.ScaleType.FIT_CENTER);
        if (!bottomDisplay) {
            android.graphics.ColorMatrix tint = new android.graphics.ColorMatrix(new float[] {
                0, 0, 0, 0, 190,
                0, 0, 0, 0, 210,
                0, 0, 0, 0, 235,
                -0.333333f, -0.333333f, -0.333333f, 0, 255
            });
            coffee.setColorFilter(new android.graphics.ColorMatrixColorFilter(tint));
            coffee.setAlpha(0.70f);
        }
        coffee.setContentDescription("Buy me a coffee");
        coffee.setClickable(true);
        coffee.setFocusable(true);
        coffee.setOnClickListener(view -> activity.startActivity(new Intent(Intent.ACTION_VIEW,
                Uri.parse("https://buymeacoffee.com/chimeragaming"))));
        addView(coffee, new FrameLayout.LayoutParams(1, 1));
        secrets = new View(activity);
        secrets.setContentDescription("Open secrets");
        secrets.setClickable(true);
        secrets.setFocusable(true);
        secrets.setOnClickListener(secretsListener);
        addView(secrets, new FrameLayout.LayoutParams(dp(60), dp(80)));
    }

    private void showFaqPage(Activity activity) {
        if (faqPage != null) return;
        faqPage = FaqDialog.createPage(activity, this::hideFaqPage);
        faqPage.setFocusableInTouchMode(true);
        faqPage.setOnKeyListener((view, keyCode, event) -> {
            if (keyCode != KeyEvent.KEYCODE_BACK) return false;
            if (event.getAction() == KeyEvent.ACTION_UP) hideFaqPage();
            return true;
        });
        FrameLayout.LayoutParams position = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        position.topMargin = dp(44);
        addView(faqPage, position);
        navigation.bringToFront();
        faqPage.requestFocus();
    }

    private void hideFaqPage() {
        if (faqPage == null) return;
        removeView(faqPage);
        faqPage = null;
    }

    private void styleButton(View view, String label) {
        Button button = (Button) view;
        button.setText(label);
        button.setAllCaps(false);
        button.setTextSize(12);
        button.setTextColor(Color.argb(215, 190, 210, 235));
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setPadding(dp(6), 0, dp(6), 0);
        button.setBackgroundColor(Color.TRANSPARENT);
    }

    private static void showChangelog(Activity activity, String version) {
        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setTitle("Current Changelog")
                .setMessage("Loading the latest GitHub release...")
                .setPositiveButton("Close", null).create();
        dialog.show();
        PopupTheme.apply(dialog);
        new Thread(() -> {
            String notes;
            JSONObject fetchedRelease = null;
            HttpURLConnection connection = null;
            try {
                connection = (HttpURLConnection) new URL(
                        "https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases/latest")
                        .openConnection();
                connection.setConnectTimeout(10000);
                connection.setReadTimeout(10000);
                connection.setRequestProperty("Accept", "application/vnd.github+json");
                connection.setRequestProperty("User-Agent", "PixelNavigator");
                int response = connection.getResponseCode();
                if (response == 404) {
                    notes = "No published GitHub release is available.";
                } else if (response != 200) {
                    notes = "Could not load the latest GitHub release. Please try again.";
                } else {
                    try (InputStream input = connection.getInputStream();
                            ByteArrayOutputStream output = new ByteArrayOutputStream()) {
                        byte[] buffer = new byte[4096];
                        int count;
                        while ((count = input.read(buffer)) != -1) output.write(buffer, 0, count);
                        JSONObject release = new JSONObject(output.toString("UTF-8"));
                        fetchedRelease = release;
                        String tag = release.optString("tag_name");
                        String name = release.optString("name", tag).trim();
                        if (name.isEmpty()) name = tag;
                        String body = release.optString("body", "").trim();
                        notes = name + (name.equals(tag) ? "" : " (" + tag + ")")
                                + "\n\n" + (body.isEmpty()
                                ? "This release has no changelog notes." : body);
                    }
                }
            } catch (Exception exception) {
                notes = String.valueOf(exception);
            } finally {
                if (connection != null) connection.disconnect();
            }
            final String message = notes;
            final JSONObject release = fetchedRelease;
            activity.runOnUiThread(() -> {
                if (!activity.isFinishing() && !activity.isDestroyed() && dialog.isShowing()) {
                    if (release == null) {
                        if (message.startsWith("Could not") || message.contains("Exception")) {
                            dialog.dismiss();
                            ErrorExplainer.show(activity, "Could not load the latest GitHub release", message);
                        } else {
                            dialog.setMessage(message);
                        }
                    } else {
                        try {
                            showReleasePage(activity, release);
                            dialog.dismiss();
                        } catch (Exception exception) {
                            dialog.dismiss();
                            ErrorExplainer.show(activity, "Could not open the release changelog", String.valueOf(exception));
                        }
                    }
                }
            });
        }, "CurrentChangelog").start();
    }
    private static void showReleasePage(Activity activity, JSONObject release) throws Exception {
        String tag = release.optString("tag_name");
        String name = release.optString("name", tag);
        String body = release.optString("body", "");
        String url = release.optString("html_url",
                "https://github.com/ChimeraGaming/PixelNavigator/releases");
        Class<?> updateType = Class.forName(
                "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$Result$UpdateAvailable");
        Class<?> apkType = Class.forName(
                "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$ApkAsset");
        Object update = updateType.getConstructor(String.class, String.class, String.class,
                String.class, apkType).newInstance(tag, name, body, url, null);
        Class<?> functionType = Class.forName("kotlin.jvm.functions.Function0");
        Object openRelease = Proxy.newProxyInstance(functionType.getClassLoader(),
                new Class<?>[] { functionType }, (proxy, method, arguments) -> {
                    if (method.getName().equals("invoke")) {
                        activity.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
                        return Class.forName("kotlin.Unit").getField("INSTANCE").get(null);
                    }
                    if (method.getName().equals("hashCode")) return System.identityHashCode(proxy);
                    if (method.getName().equals("equals")) return proxy == arguments[0];
                    return "OpenRelease";
                });
        Class<?> dialogType = Class.forName(
                "com.chimeragaming.pixelnavigator.updates.ReleaseChangelogDialog");
        Dialog page = (Dialog) dialogType.getConstructor(Context.class, updateType,
                functionType, functionType).newInstance(activity, update, openRelease, openRelease);
        page.show();
        replaceReleaseHeading(page.getWindow().getDecorView(),
                "PixelNavigator " + tag + " is available.", "PixelNavigator " + tag + " changelog");
    }

    private static void replaceReleaseHeading(View view, String oldText, String newText) {
        if (view instanceof TextView && ((TextView) view).getText().toString().equals(oldText)) {
            ((TextView) view).setText(newText);
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int index = 0; index < group.getChildCount(); index++) {
                replaceReleaseHeading(group.getChildAt(index), oldText, newText);
            }
        }
    }
    public static Bitmap pixelVersion(String value) {
        String[] glyphs = {
            "01110100011001110101110011000101110",
            "00100011000010000100001000010001110",
            "01110100010000100010001000100011111",
            "11110000010000101110000010000111110",
            "00010001100101010010111110001000010",
            "11111100001000011110000010000111110",
            "01110100001000011110100011000101110",
            "11111000010001000100010000100001000",
            "01110100011000101110100011000101110",
            "01110100011000101111000010000101110"
        };
        int cell = 3;
        Bitmap bitmap = Bitmap.createBitmap(value.length() * 6 * cell, 7 * cell,
                Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmap);
        Paint paint = new Paint();
        paint.setColor(Color.WHITE);
        paint.setAntiAlias(false);
        for (int index = 0; index < value.length(); index++) {
            char character = value.charAt(index);
            String glyph = character >= '0' && character <= '9' ? glyphs[character - '0']
                    : character == 'v' ? "00000000001000110001100010101000100"
                    : "00000000000000000000000000000000100";
            for (int row = 0; row < 7; row++) {
                for (int column = 0; column < 5; column++) {
                    if (glyph.charAt(row * 5 + column) == '1') {
                        int x = (index * 6 + column) * cell;
                        canvas.drawRect(x, row * cell, x + cell, (row + 1) * cell, paint);
                    }
                }
            }
        }
        return bitmap;
    }
    public static int settingsLabelWidth(Context context) {
        float density = context.getResources().getDisplayMetrics().density;
        Paint paint = new Paint();
        paint.setTextSize(14 * context.getResources().getDisplayMetrics().scaledDensity);
        int preferred = Math.round(paint.measureText("Pickup Items & TMs") + 24 * density);
        int available = context.getResources().getDisplayMetrics().widthPixels / 2
                - Math.round(100 * density);
        return Math.max(0, Math.min(preferred, available));
    }
    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int height = MeasureSpec.getSize(heightSpec);
        float scale = Math.min((float) width / imageWidth, (float) height / imageHeight);
        int artworkWidth = Math.round(imageWidth * scale);
        int artworkHeight = Math.round(imageHeight * scale);
        int artworkLeft = (width - artworkWidth) / 2;
        Matrix matrix = new Matrix();
        matrix.setScale(scale, scale);
        matrix.postTranslate(artworkLeft, 0);
        background.setImageMatrix(matrix);

        FrameLayout.LayoutParams versionPosition = (FrameLayout.LayoutParams) versionLabel.getLayoutParams();
        versionPosition.leftMargin = artworkLeft + Math.round(435 * scale);
        versionPosition.topMargin = Math.round(48 * scale);
        versionPosition.width = Math.round(108 * scale);
        versionPosition.height = Math.round(21 * scale);

        FrameLayout.LayoutParams nav = (FrameLayout.LayoutParams) navigation.getLayoutParams();
        boolean bottomHeader = ((Activity) getContext()).getWindowManager().getDefaultDisplay().getDisplayId() == 4;
        nav.leftMargin = artworkLeft + Math.round(554 * scale);
        nav.rightMargin = width - artworkLeft - artworkWidth + dp(bottomHeader ? 28 : 10);
        nav.topMargin = bottomHeader ? Math.round(4 * scale) : dp(4);
        nav.width = Math.max(0, width - nav.leftMargin - nav.rightMargin);
        nav.height = bottomHeader ? Math.round(80 * scale) : dp(40);

        FrameLayout.LayoutParams content = (FrameLayout.LayoutParams) card.getLayoutParams();
        content.width = Math.min(dp(440), Math.round(artworkWidth * 0.43f));
        content.leftMargin = artworkLeft + Math.round(artworkWidth * 0.30f);
        content.topMargin = Math.round(artworkHeight * 0.16f);
        card.setPadding(dp(8), 0, dp(8), 0);
        for (int index = 0; index < card.getChildCount(); index++) {
            card.getChildAt(index).getLayoutParams().height = Math.min(dp(40), Math.round(80 * scale));
        }
        boolean bottom = ((Activity) getContext()).getWindowManager()
                .getDefaultDisplay().getDisplayId() != 0;
        coffee.setVisibility(View.VISIBLE);
        FrameLayout.LayoutParams banner = (FrameLayout.LayoutParams) coffee.getLayoutParams();
        int gap = height - artworkHeight;
        banner.height = Math.min(Math.round(height * 0.16f), Math.max(0, gap - dp(24)));
        banner.width = width;
        banner.leftMargin = (width - banner.width) / 2;
        banner.topMargin = height - banner.height - dp(12);
        coffee.setScaleType(ImageView.ScaleType.FIT_CENTER);
        coffee.setBackgroundColor(bottom ? Color.rgb(255, 221, 0) : Color.TRANSPARENT);
        if (!bottom) {
            banner.width = dp(100);
            banner.height = Math.round(banner.width * 106f / 200f);
            banner.leftMargin = content.leftMargin + (content.width - banner.width) / 2;
            banner.topMargin = Math.round(artworkHeight * 0.635f) - banner.height / 2;
        }
        landscapeBottom = bottom ? banner.topMargin : 0;
        landscapeScale = scale;
        background.invalidate();
        FrameLayout.LayoutParams target = (FrameLayout.LayoutParams) secrets.getLayoutParams();
        target.width = Math.round(imageWidth * 0.085f * scale);
        target.height = Math.round(imageHeight * 0.20f * scale);
        target.leftMargin = artworkLeft + Math.round(imageWidth * 0.135f * scale);
        target.topMargin = Math.round(imageHeight * 0.59f * scale);
        if (bottom) {
            int offset = landscapeBottom - artworkHeight;
            target.topMargin += offset;
            content.topMargin += offset;
        }
        super.onMeasure(widthSpec, heightSpec);
    }
}
