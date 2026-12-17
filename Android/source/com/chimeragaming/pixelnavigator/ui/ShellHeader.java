package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

public final class ShellHeader extends FrameLayout {
    private final ImageView artwork;
    private final ImageView version;
    private final LinearLayout navigation;
    private final int sourceWidth;
    private final LinearLayout controls;
    private final View divider;
    private final View content;
    private View cardSizeLabel;
    private View cardSizeButton;
    private View autoLabel;
    private View autoSwitch;
    private View retroArchLink;
    private View themePicker;
    private View libraryTab;
    private final boolean bottomDisplay;
    private boolean displayRefreshScheduled;
    private boolean familyMode;

    public static void apply(Activity activity, LinearLayout root, String versionName, Object page) {
        applyPageBackground(root);
        if ("ABOUT".equals(page.toString())) return;
        LinearLayout navigation = (LinearLayout) root.getChildAt(0);
        root.removeView(navigation);
        root.removeViewAt(0);
        navigation.removeViewAt(0);
        if (!"SYSTEMS".equals(page.toString())) navigation.removeViewAt(0);
        root.setPadding(0, 0, 0, 0);
        View content = root.getChildAt(0);
        int padding = Math.round(10 * activity.getResources().getDisplayMetrics().density);
        int topPadding = displayId(activity) == 4 && "SYSTEMS".equals(page.toString())
                ? Math.round(28 * activity.getResources().getDisplayMetrics().density) : 0;
        content.setPadding(padding, topPadding, padding,
                "SECRETS".equals(page.toString()) ? 0 : padding);
        root.addView(new ShellHeader(activity, navigation, versionName,
                !"SYSTEMS".equals(page.toString()), content), 0,
                new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.WRAP_CONTENT));
        root.post(() -> hideGameCountLabels(activity, root));
    }

    private ShellHeader(Activity activity, LinearLayout navigation, String versionName,
            boolean showCardSize, View content) {
        super(activity);
        this.navigation = navigation;
        this.content = content;
        bottomDisplay = displayId(activity) == 4;
        boolean compactListClean = !bottomDisplay && themeIndex(activity) == 4;
        setTag("pixelnavigator_shell_header");
        setBackgroundColor(Color.rgb(2, 7, 17));
        controls = new LinearLayout(activity);
        controls.setGravity(android.view.Gravity.CENTER_VERTICAL);
        if (navigation.getChildCount() > 4) {
            View link = navigation.getChildAt(0);
            navigation.removeView(link);
            if (bottomDisplay) {
                LinearLayout links = new LinearLayout(activity);
                links.setGravity(android.view.Gravity.CENTER_VERTICAL);
                links.addView(link, new LinearLayout.LayoutParams(0, -1, 3));
                links.addView(RetroAchievementsLink.headerBadge(activity), new LinearLayout.LayoutParams(0, -1, 1));
                retroArchLink = links;
            } else {
                ViewGroup.LayoutParams linkSize = link.getLayoutParams();
                linkSize.width = dp(activity, compactListClean ? 74 : 95);
                link.setLayoutParams(linkSize);
                controls.addView(link);
                controls.addView(RetroAchievementsLink.headerBadge(activity),
                        new LinearLayout.LayoutParams(dp(activity, compactListClean ? 26 : 30), -1));
            }
            View library = navigation.getChildAt(0);
            navigation.removeView(library);
            controls.addView(library);
            if (library instanceof ViewGroup && ((ViewGroup) library).getChildCount() >= 2) {
                cardSizeLabel = ((ViewGroup) library).getChildAt(0);
                cardSizeButton = ((ViewGroup) library).getChildAt(1);
                if (!bottomDisplay) {
                    ViewGroup.LayoutParams buttonSize = cardSizeButton.getLayoutParams();
                    buttonSize.width = dp(activity, 44);
                    cardSizeButton.setLayoutParams(buttonSize);
                    cardSizeButton.setPadding(dp(activity, 4), 0, dp(activity, 4), 0);
                }
                cardSizeLabel.setVisibility(showCardSize ? VISIBLE : GONE);
                cardSizeButton.setVisibility(showCardSize ? VISIBLE : GONE);
                if (((ViewGroup) library).getChildCount() >= 4) {
                    autoLabel = ((ViewGroup) library).getChildAt(2);
                    autoSwitch = ((ViewGroup) library).getChildAt(3);
                    autoLabel.setVisibility(showCardSize ? VISIBLE : GONE);
                    autoSwitch.setVisibility(showCardSize ? VISIBLE : GONE);
                }
            }
        }
        if (!showCardSize) {
            LinearLayout theme = new LinearLayout(activity);
            theme.setGravity(android.view.Gravity.CENTER_VERTICAL);
            int themePadding = dp(activity, compactListClean ? 4 : 8);
            theme.setPadding(themePadding, 0, themePadding, 0);
            theme.setContentDescription("Choose library theme");
            TextView label = new TextView(activity);
            label.setText("Theme:");
            label.setTextColor(Color.WHITE);
            label.setTextSize(bottomDisplay ? 11 : 14);
            theme.addView(label);
            TextView choice = new TextView(activity);
            choice.setText(themeName(activity) + " \u25be");
            choice.setTextColor(Color.rgb(80, 160, 255));
            choice.setTextSize(bottomDisplay ? 11 : 14);
            choice.setSingleLine(true);
            choice.setPadding(dp(activity, 6), 0, 0, 0);
            theme.addView(choice);
            theme.setOnClickListener(view -> {
                DarkDropdown.show(activity, theme, new String[] {"Systems", "Families", "Clean", "List", "List Clean"},
                        themeIndex(activity), selected -> {
                        String[] themes = {"systems", "families", "clean", "list", "list_clean"};
                        SharedPreferences.Editor editor = activity.getSharedPreferences("pixelnavigator_settings", 0).edit()
                                .putString("library_theme", themes[selected]);
                        if (selected == 2 || selected == 4) editor.putBoolean("hide_game_count", true);
                        editor.apply();
                        try {
                            java.lang.reflect.Method refresh = activity.getClass()
                                    .getDeclaredMethod("refreshVisibleLibrary");
                            refresh.setAccessible(true);
                            refresh.invoke(activity);
                        } catch (ReflectiveOperationException error) {
                            ErrorExplainer.show(activity, "Could not change theme", String.valueOf(error));
                        }
                });
            });
            themePicker = theme;
            controls.addView(theme, new LinearLayout.LayoutParams(-2, -1));
            if (listTheme(activity) && autoLabel != null && autoSwitch != null) {
                ((ViewGroup) autoLabel.getParent()).removeView(autoLabel);
                ((ViewGroup) autoSwitch.getParent()).removeView(autoSwitch);
                autoLabel.setVisibility(VISIBLE);
                autoSwitch.setVisibility(VISIBLE);
                if (autoLabel instanceof TextView) {
                    ((TextView) autoLabel).setTextSize(bottomDisplay ? 11 : 14);
                    ((TextView) autoLabel).setGravity(android.view.Gravity.CENTER_VERTICAL);
                }
                autoSwitch.setContentDescription("Auto launch games");
                controls.addView(autoLabel, new LinearLayout.LayoutParams(-2, -1));
                controls.addView(autoSwitch, new LinearLayout.LayoutParams(dp(activity, compactListClean ? 44 : 48), -1));
            }
        }
        for (int index = 0; index < navigation.getChildCount(); index++) {
            View child = navigation.getChildAt(index);
            if (child instanceof TextView && "Systems".contentEquals(((TextView) child).getText())) {
                libraryTab = child;
                ((TextView) child).setText(libraryTitle(activity));
            }
        }
        styleNavigation(activity, navigation);
        if (bottomDisplay && themePicker != null && libraryTab != null && !listTheme(activity)) {
            controls.removeView(themePicker);
            navigation.addView(themePicker, navigation.indexOfChild(libraryTab),
                    new LinearLayout.LayoutParams(-2, -1));
            libraryTab.setVisibility(GONE);
        }
        addView(controls, new LayoutParams(-2, -2));
        divider = new View(activity);
        divider.setBackgroundColor(Color.rgb(163, 193, 230));
        addView(divider, new LayoutParams(-1, 1));
        int resource = getResources().getIdentifier("about_background", "drawable", activity.getPackageName());
        Bitmap original = BitmapFactory.decodeResource(getResources(), resource);
        sourceWidth = original.getWidth();
        Bitmap strip = Bitmap.createBitmap(original, 0, 0, sourceWidth, 90);
        artwork = new ImageView(activity);
        artwork.setImageBitmap(strip);
        artwork.setScaleType(ImageView.ScaleType.MATRIX);
        artwork.setContentDescription("PixelNavigator");
        addView(artwork, new LayoutParams(-1, -1));
        version = new ImageView(activity);
        version.setImageBitmap(AboutPage.pixelVersion("v" + versionName));
        version.setScaleType(ImageView.ScaleType.FIT_XY);
        version.setContentDescription("Version " + versionName);
        addView(version, new LayoutParams(1, 1));
        if (retroArchLink != null) addView(retroArchLink, new LayoutParams(-2, -2));
        controls.bringToFront();
        addView(navigation, new LayoutParams(-1, -2));
    }

    public static void applyBackground(Activity activity, View view) {
        applyPageBackground(view);
    }

    private static void applyPageBackground(View view) {
        android.graphics.drawable.Drawable background = view.getBackground();
        if (background instanceof android.graphics.drawable.ColorDrawable
                && ((android.graphics.drawable.ColorDrawable) background).getColor() == Color.BLACK) {
            view.setBackgroundColor(Color.rgb(2, 7, 17));
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int index = 0; index < group.getChildCount(); index++) {
                applyPageBackground(group.getChildAt(index));
            }
        }
    }
    public static void bindGameTap(Activity activity, View card, Object game, boolean canLaunch) {
        card.setOnClickListener(view -> {
            boolean oneTap = activity.getSharedPreferences("pixelnavigator_settings", 0)
                    .getBoolean("quick_launch", true);
            if (!oneTap || !canLaunch) {
                view.performLongClick();
                return;
            }
            try {
                java.lang.reflect.Method launch = activity.getClass()
                        .getDeclaredMethod("launchGame", game.getClass());
                launch.setAccessible(true);
                launch.invoke(activity, game);
            } catch (ReflectiveOperationException exception) {
                android.widget.Toast.makeText(activity, "Could not open this game", 1).show();
            }
        });
    }
    private static int displayId(Context context) {
        if (context instanceof Activity) {
            return ((Activity) context).getWindowManager().getDefaultDisplay().getDisplayId();
        }
        return 0;
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    public static boolean familiesTheme(Context context) {
        String theme = context.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("library_theme", "systems");
        return "families".equals(theme) || "clean".equals(theme)
                || "list".equals(theme) || "list_clean".equals(theme);
    }

    public static boolean cleanTheme(Context context) {
        String theme = context.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("library_theme", "systems");
        return "clean".equals(theme) || "list_clean".equals(theme);
    }

    public static boolean listTheme(Context context) {
        String theme = context.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("library_theme", "systems");
        return "list".equals(theme) || "list_clean".equals(theme);
    }

    private static int themeIndex(Context context) {
        String theme = context.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("library_theme", "systems");
        if ("list_clean".equals(theme)) return 4;
        if ("list".equals(theme)) return 3;
        if ("clean".equals(theme)) return 2;
        return "families".equals(theme) ? 1 : 0;
    }

    private static String themeName(Context context) {
        return new String[] {"Systems", "Families", "Clean", "List", "List Clean"}[themeIndex(context)];
    }

    private static String libraryTitle(Context context) {
        return listTheme(context) ? "GAMES" : familiesTheme(context) ? "GAME FAMILIES" : "Systems";
    }

    public static boolean hideGameCounts(Context context) {
        return cleanTheme(context) || context.getSharedPreferences("pixelnavigator_settings", 0)
                .getBoolean("hide_game_count", false);
    }

    private static void hideGameCountLabels(Activity activity, View view) {
        if (!hideGameCounts(activity)) return;
        if (view instanceof TextView) {
            String value = ((TextView) view).getText().toString().trim();
            if (value.matches("(?i)([0-9]+|X|No) games?")) view.setVisibility(GONE);
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int index = 0; index < group.getChildCount(); index++)
                hideGameCountLabels(activity, group.getChildAt(index));
        }
    }

    public static void styleNavigation(Activity activity, LinearLayout navigation) {
        boolean bottom = displayId(activity) == 4;
        for (int index = 0; index < navigation.getChildCount(); index++) {
            View child = navigation.getChildAt(index);
            if (!(child instanceof TextView)) continue;
            TextView tab = (TextView) child;
            if ("Systems".contentEquals(tab.getText()) || "GAME FAMILIES".contentEquals(tab.getText()) || "GAMES".contentEquals(tab.getText()))
                tab.setText(libraryTitle(activity));
            tab.setTextSize(bottom ? 11 : 14);
            tab.setSingleLine(true);
            tab.setAllCaps(true);
            tab.setMinWidth(0);
            tab.setMinimumWidth(0);
            tab.setPadding(dp(activity, 8), 0, dp(activity, 8), 0);
        }
    }

    public static String cardWidth(Context context) {
        int display = displayId(context);
        SharedPreferences prefs = context.getSharedPreferences("pixelnavigator_settings", 0);
        String key = isFamilyMode(context) ? "family_width_display_" : "card_width_display_";
        String fallback = isFamilyMode(context) ? "3x" : display == 0 ? "6x" : "2x";
        return prefs.getString(key + display, fallback);
    }

    public static int familyColumns(Context context) {
        int display = displayId(context);
        String value = context.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("family_width_display_" + display, "3x").replace("x", "");
        int columns;
        try { columns = Integer.parseInt(value); }
        catch (NumberFormatException unavailable) { columns = 3; }
        return Math.max(1, Math.min(6, columns));
    }

    private static ShellHeader current(Context context) {
        if (!(context instanceof Activity)) return null;
        View header = ((Activity) context).getWindow().getDecorView()
                .findViewWithTag("pixelnavigator_shell_header");
        return header instanceof ShellHeader ? (ShellHeader) header : null;
    }

    private static boolean isFamilyMode(Context context) {
        ShellHeader header = current(context);
        return header != null && header.familyMode;
    }

    public static void showGameCardControl(Activity activity, boolean family) {
        View header = activity.getWindow().getDecorView().findViewWithTag("pixelnavigator_shell_header");
        if (!(header instanceof ShellHeader)) return;
        ShellHeader shell = (ShellHeader) header;
        shell.familyMode = family;
        if (shell.themePicker != null) shell.themePicker.setVisibility(GONE);
        if (shell.libraryTab != null) shell.libraryTab.setVisibility(VISIBLE);
        shell.setLibraryScroll(activity, true);
        if (shell.cardSizeLabel != null) shell.cardSizeLabel.setVisibility(VISIBLE);
        if (shell.cardSizeButton != null) {
            shell.cardSizeButton.setVisibility(VISIBLE);
            if (shell.cardSizeButton instanceof android.widget.TextView)
                ((android.widget.TextView) shell.cardSizeButton).setText(cardWidth(activity) + "  \u25be");
        }
        if (shell.autoLabel != null) shell.autoLabel.setVisibility(VISIBLE);
        if (shell.autoSwitch != null) shell.autoSwitch.setVisibility(VISIBLE);
        if (shell.bottomDisplay) {
            shell.content.setPadding(shell.content.getPaddingLeft(), 0,
                    shell.content.getPaddingRight(), shell.content.getPaddingBottom());
            if (family && shell.content instanceof ScrollView)
                ((ScrollView) shell.content).setVerticalScrollBarEnabled(false);
        }
        shell.requestLayout();
        shell.post(() -> hideGameCountLabels(activity, activity.getWindow().getDecorView()));
    }

    public static void showFamiliesHubControl(Activity activity) {
        ShellHeader shell = current(activity);
        if (shell == null) return;
        shell.familyMode = false;
        shell.setLibraryScroll(activity, false);
        if (shell.themePicker != null) shell.themePicker.setVisibility(VISIBLE);
        if (shell.bottomDisplay && shell.libraryTab != null) shell.libraryTab.setVisibility(GONE);
        if (shell.cardSizeLabel != null) shell.cardSizeLabel.setVisibility(GONE);
        if (shell.cardSizeButton != null) shell.cardSizeButton.setVisibility(GONE);
        if (shell.autoLabel != null) shell.autoLabel.setVisibility(listTheme(activity) ? VISIBLE : GONE);
        if (shell.autoSwitch != null) shell.autoSwitch.setVisibility(listTheme(activity) ? VISIBLE : GONE);
        if (shell.bottomDisplay) shell.content.setPadding(shell.content.getPaddingLeft(), 0,
                shell.content.getPaddingRight(), shell.content.getPaddingBottom());
        shell.requestLayout();
    }

    private void setLibraryScroll(Activity activity, boolean enabled) {
        if (!(content instanceof FrameLayout)) return;
        FrameLayout container = (FrameLayout) content;
        if (container.getChildCount() != 1) return;
        View child = container.getChildAt(0);
        if (enabled && child instanceof LinearLayout) {
            container.removeView(child);
            ScrollView scroll = new ScrollView(activity);
            scroll.setFillViewport(true);
            scroll.addView(child);
            container.addView(scroll, new FrameLayout.LayoutParams(-1, -1));
        } else if (!enabled && child instanceof ScrollView) {
            ScrollView scroll = (ScrollView) child;
            View body = scroll.getChildAt(0);
            if (body == null) return;
            scroll.removeView(body);
            container.removeView(scroll);
            container.addView(body, new FrameLayout.LayoutParams(-1, -1));
        }
    }

    public static void saveCardWidth(Context context, String value) {
        String key = isFamilyMode(context) ? "family_width_display_" : "card_width_display_";
        context.getSharedPreferences("pixelnavigator_settings", 0).edit()
                .putString(key + displayId(context), value).apply();
    }
    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        if (!displayRefreshScheduled && (displayId(getContext()) == 4) != bottomDisplay) {
            displayRefreshScheduled = true;
            post(() -> {
                Activity activity = (Activity) getContext();
                if (!activity.isFinishing() && (displayId(activity) == 4) != bottomDisplay)
                    activity.recreate();
            });
        }
        int width = MeasureSpec.getSize(widthSpec);
        float scale = (float) width / sourceWidth;
        float density = getResources().getDisplayMetrics().density;
        int height = Math.round(105 * scale);
        Matrix matrix = new Matrix();
        matrix.setScale(scale, scale);
        artwork.setImageMatrix(matrix);
        LayoutParams number = (LayoutParams) version.getLayoutParams();
        number.width = Math.round(108 * scale);
        number.height = Math.round(21 * scale);
        number.leftMargin = Math.round(435 * scale);
        number.topMargin = Math.round(48 * scale);
        controls.measure(MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED),
                MeasureSpec.makeMeasureSpec(Math.round(40 * density), MeasureSpec.EXACTLY));
        navigation.measure(MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED),
                MeasureSpec.makeMeasureSpec(Math.round(40 * density), MeasureSpec.EXACTLY));
        int start = Math.round(554 * scale);
        int navigationStart = start;
        if (bottomDisplay && retroArchLink != null) {
            LayoutParams link = (LayoutParams) retroArchLink.getLayoutParams();
            link.width = Math.round(360 * scale);
            link.height = Math.round(90 * scale);
            link.leftMargin = start;
            link.topMargin = Math.round(2 * scale);
            navigationStart = Math.round(900 * scale);
        }
        int controlWidth = controls.getMeasuredWidth();
        boolean wrap = bottomDisplay && (cardSizeLabel != null && cardSizeLabel.getVisibility() == VISIBLE
                || themePicker != null && themePicker.getParent() == controls && themePicker.getVisibility() == VISIBLE)
                || controlWidth > 0 && start + controlWidth
                + navigation.getMeasuredWidth() + Math.round(12 * density) > width;
        LayoutParams controlPosition = (LayoutParams) controls.getLayoutParams();
        controlPosition.width = controlWidth;
        controlPosition.height = Math.round(40 * density);
        controlPosition.leftMargin = wrap ? 0 : start;
        controlPosition.topMargin = wrap ? height : Math.round(4 * density);
        LayoutParams nav = (LayoutParams) navigation.getLayoutParams();
        nav.leftMargin = bottomDisplay && retroArchLink != null
                ? navigationStart : wrap ? start : start + controlWidth;
        nav.rightMargin = Math.round((bottomDisplay ? 28 : 10) * density);
        nav.topMargin = displayId(getContext()) == 0 ? Math.round(4 * density) : Math.round(4 * scale);
        nav.width = Math.max(0, width - nav.leftMargin - nav.rightMargin);
        nav.height = displayId(getContext()) == 0 ? Math.round(40 * density) : Math.round(80 * scale);
        if (wrap) height += controlPosition.height + Math.round(4 * density);
        LayoutParams line = (LayoutParams) divider.getLayoutParams();
        line.width = width - Math.round(74 * scale);
        line.height = Math.max(1, Math.round(3 * scale));
        line.leftMargin = Math.round(37 * scale);
        line.topMargin = wrap ? height - line.height : Math.round(93 * scale);
        divider.setVisibility(View.VISIBLE);
        super.onMeasure(widthSpec, MeasureSpec.makeMeasureSpec(height, MeasureSpec.EXACTLY));
    }
}
